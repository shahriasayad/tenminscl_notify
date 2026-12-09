import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/failures/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_adapter.dart';
import '../datasources/notice_local_storage.dart';
import '../datasources/notice_remote_data_source.dart';

/// Concrete [NoticeRepository] coordinating remote API calls, mock-memory
/// hydration, and local read-state persistence.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required NoticeRemoteDataSource remoteDataSource,
    required NoticeLocalStorage localStorage,
    MockNoticeAdapter? mockAdapter,
  }) : this._(
         remoteDataSource: remoteDataSource,
         localStorage: localStorage,
         mockAdapter: mockAdapter,
       );

  NoticeRepositoryImpl._({
    required this._remoteDataSource,
    required this._localStorage,
    this._mockAdapter,
  });

  final NoticeRemoteDataSource _remoteDataSource;
  final NoticeLocalStorage _localStorage;
  final MockNoticeAdapter? _mockAdapter;

  bool _isHydrated = false;
  final Set<String> _knownNoticeIds = <String>{};

  /// Last notices returned by the API, used to build mutation results without
  /// an extra (slow) `GET /notices` round trip.
  final Map<String, Notice> _lastKnown = <String, Notice>{};

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) {
    return _guard(() async {
      final overrides = await _ensureHydrated();
      final response = await _remoteDataSource.fetchNotices(
        unreadOnly: unreadOnly,
      );
      final serverTime = DateTime.tryParse(response.serverTime);

      final notices = response.notices.map((dto) {
        _knownNoticeIds.add(dto.id);
        final notice = dto.toDomain(
          serverTime: serverTime,
          isReadOverride: overrides[dto.id],
        );
        _lastKnown[dto.id] = notice;
        return notice;
      }).toList()..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

      if (unreadOnly) {
        return notices.where((notice) => !notice.isRead).toList();
      }
      return notices;
    });
  }

  @override
  Future<Notice> markAsRead(String id) => _setReadState(id, isRead: true);

  @override
  Future<Notice> markAsUnread(String id) => _setReadState(id, isRead: false);

  Future<Notice> _setReadState(String id, {required bool isRead}) {
    return _guard(() async {
      await _ensureHydrated();
      final result = isRead
          ? await _remoteDataSource.markAsRead(id)
          : await _remoteDataSource.markAsUnread(id);
      await _localStorage.saveReadOverride(result.id, result.isRead);

      final cached = _lastKnown[result.id];
      if (cached != null) {
        final updated = cached.copyWith(isRead: result.isRead);
        _lastKnown[result.id] = updated;
        return updated;
      }

      final response = await _remoteDataSource.fetchNotices();
      final serverTime = DateTime.tryParse(response.serverTime);
      for (final dto in response.notices) {
        _knownNoticeIds.add(dto.id);
        if (dto.id == result.id) {
          return dto.toDomain(
            serverTime: serverTime,
            isReadOverride: result.isRead,
          );
        }
      }

      throw NoticeFailure.notFound(id: id);
    });
  }

  @override
  Future<int> markAllAsRead() {
    return _guard(() async {
      await _ensureHydrated();
      final result = await _remoteDataSource.markAllAsRead();

      if (_knownNoticeIds.isEmpty) {
        final response = await _remoteDataSource.fetchNotices();
        for (final dto in response.notices) {
          _knownNoticeIds.add(dto.id);
        }
      }

      if (_knownNoticeIds.isNotEmpty) {
        await _localStorage.saveReadOverrides({
          for (final id in _knownNoticeIds) id: true,
        });
        for (final id in _knownNoticeIds) {
          final cached = _lastKnown[id];
          if (cached != null) _lastKnown[id] = cached.copyWith(isRead: true);
        }
      }

      return result.updated;
    });
  }

  @override
  void scheduleNextLoadFailure() {
    _mockAdapter?.scheduleNextLoadFailure();
  }

  @override
  void scheduleNextSaveFailure() {
    _mockAdapter?.scheduleNextSaveFailure();
  }

  @override
  void scheduleNextEmptyLoad() {
    _mockAdapter?.scheduleNextEmptyLoad();
  }

  Future<Map<String, bool>> _ensureHydrated() async {
    final overrides = await _localStorage.loadReadOverrides();
    if (!_isHydrated) {
      await _mockAdapter?.applyReadOverrides(overrides);
      _isHydrated = true;
    }
    return overrides;
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on NoticeFailure {
      rethrow;
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        throw NoticeFailure.notFound(id: error.requestOptions.path);
      }
      throw NoticeFailure.network(
        message: error.message ?? 'Network request failed',
      );
    } catch (error) {
      throw NoticeFailure.unexpected(message: error.toString());
    }
  }
}
