import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/notice_repository_provider.dart';
import '../../domain/entities/notice.dart';
import '../../domain/failures/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import '../state/notices_ui_state.dart';
import 'notices_ui_notifier.dart';

part 'notices_notifier.g.dart';

Duration? _noRetry(int retryCount, Object error) => null;

/// Manages canonical notice data, optimistic read mutations, rollback, and
/// refresh/retry coordination.
@Riverpod(retry: _noRetry)
class NoticesNotifier extends _$NoticesNotifier {
  final Set<String> _inFlightNoticeIds = <String>{};
  final Set<String> _succeededDuringMarkAll = <String>{};
  bool _isMarkingAll = false;
  int _loadEpoch = 0;
  int _markAllSuccessEpoch = 0;

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<List<Notice>> build() async {
    final epoch = ++_loadEpoch;
    final notices = await _repository.getNotices();
    if (epoch != _loadEpoch) {
      return state.value ?? notices;
    }
    return notices;
  }

  /// Reloads notices from the repository after an initial fetch failure.
  Future<void> retryLoad() async {
    final epoch = ++_loadEpoch;
    state = const AsyncLoading();
    final nextState = await AsyncValue.guard(() => _repository.getNotices());
    if (!ref.mounted || epoch != _loadEpoch) return;
    state = nextState;
  }

  /// Refreshes notices while preserving existing content on screen.
  Future<void> refresh() async {
    final ui = ref.read(noticesUiProvider.notifier);
    final previous = state.value;
    if (previous == null) {
      await retryLoad();
      return;
    }

    final epoch = ++_loadEpoch;
    ui.setRefreshing(true);
    ui.clearMutationFailure();

    try {
      final fresh = await _repository.getNotices();
      if (!ref.mounted || epoch != _loadEpoch) return;
      state = AsyncData(fresh);
    } on NoticeFailure catch (failure) {
      if (!ref.mounted || epoch != _loadEpoch) return;
      state = AsyncData(previous);
      ui.setMutationFailure(NoticeMutationFailure.refresh(failure: failure));
    } catch (error) {
      if (!ref.mounted || epoch != _loadEpoch) return;
      state = AsyncData(previous);
      ui.setMutationFailure(
        NoticeMutationFailure.refresh(
          failure: NoticeFailure.unexpected(message: error.toString()),
        ),
      );
    } finally {
      if (ref.mounted && epoch == _loadEpoch) {
        ui.setRefreshing(false);
      }
    }
  }

  /// Optimistically marks [id] as read and rolls back only [id] on failure.
  Future<void> markAsRead(String id) async {
    final currentList = state.value;
    if (currentList == null) return;
    if (_inFlightNoticeIds.contains(id) || _isMarkingAll) return;

    final targetIndex = currentList.indexWhere((n) => n.id == id);
    if (targetIndex == -1 || currentList[targetIndex].isRead) return;

    _inFlightNoticeIds.add(id);
    final startLoadEpoch = _loadEpoch;
    final startMarkAllEpoch = _markAllSuccessEpoch;
    final ui = ref.read(noticesUiProvider.notifier);
    ui.clearMutationFailure();

    // Optimistic update for this notice only.
    state = AsyncData([
      for (final notice in currentList)
        if (notice.id == id) notice.copyWith(isRead: true) else notice,
    ]);

    try {
      await _repository.markAsRead(id);
      if (!ref.mounted) return;
      if (_isMarkingAll) {
        _succeededDuringMarkAll.add(id);
      }
    } on NoticeFailure catch (failure) {
      if (!ref.mounted) return;
      _rollbackSingleNotice(
        id: id,
        startLoadEpoch: startLoadEpoch,
        startMarkAllEpoch: startMarkAllEpoch,
      );
      ui.setMutationFailure(
        NoticeMutationFailure.markAsRead(noticeId: id, failure: failure),
      );
    } catch (error) {
      if (!ref.mounted) return;
      _rollbackSingleNotice(
        id: id,
        startLoadEpoch: startLoadEpoch,
        startMarkAllEpoch: startMarkAllEpoch,
      );
      ui.setMutationFailure(
        NoticeMutationFailure.markAsRead(
          noticeId: id,
          failure: NoticeFailure.unexpected(message: error.toString()),
        ),
      );
    } finally {
      _inFlightNoticeIds.remove(id);
    }
  }

  /// Optimistically marks all unread notices as read and rolls back only the
  /// notices owned by this operation on failure.
  Future<void> markAllAsRead() async {
    final currentList = state.value;
    if (currentList == null || _isMarkingAll) return;

    final affectedIds = currentList
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toSet();
    if (affectedIds.isEmpty) return;

    _isMarkingAll = true;
    _succeededDuringMarkAll.clear();
    final startLoadEpoch = _loadEpoch;
    final ui = ref.read(noticesUiProvider.notifier);
    ui.clearMutationFailure();

    state = AsyncData([
      for (final notice in currentList)
        if (affectedIds.contains(notice.id))
          notice.copyWith(isRead: true)
        else
          notice,
    ]);

    try {
      await _repository.markAllAsRead();
      if (!ref.mounted) return;
      _markAllSuccessEpoch++;
    } on NoticeFailure catch (failure) {
      if (!ref.mounted) return;
      _rollbackMarkAll(
        affectedIds: affectedIds,
        startLoadEpoch: startLoadEpoch,
      );
      ui.setMutationFailure(
        NoticeMutationFailure.markAllAsRead(failure: failure),
      );
    } catch (error) {
      if (!ref.mounted) return;
      _rollbackMarkAll(
        affectedIds: affectedIds,
        startLoadEpoch: startLoadEpoch,
      );
      ui.setMutationFailure(
        NoticeMutationFailure.markAllAsRead(
          failure: NoticeFailure.unexpected(message: error.toString()),
        ),
      );
    } finally {
      _succeededDuringMarkAll.clear();
      _isMarkingAll = false;
    }
  }

  /// Retries the most recent failed mutation or refresh operation.
  Future<void> retryLastFailedMutation() async {
    final failure = ref.read(noticesUiProvider).mutationFailure;
    if (failure == null) return;

    ref.read(noticesUiProvider.notifier).clearMutationFailure();

    switch (failure) {
      case MarkAsReadMutationFailure(:final noticeId):
        await markAsRead(noticeId);
      case MarkAllAsReadMutationFailure():
        await markAllAsRead();
      case RefreshMutationFailure():
        await refresh();
    }
  }

  /// Triggers the repository's one-shot load failure switch (debug helper).
  void scheduleNextLoadFailure() => _repository.scheduleNextLoadFailure();

  /// Triggers the repository's one-shot save failure switch (debug helper).
  void scheduleNextSaveFailure() => _repository.scheduleNextSaveFailure();

  void _rollbackSingleNotice({
    required String id,
    required int startLoadEpoch,
    required int startMarkAllEpoch,
  }) {
    if (_loadEpoch != startLoadEpoch ||
        _markAllSuccessEpoch != startMarkAllEpoch) {
      return;
    }
    final latest = state.value;
    if (latest == null) return;

    state = AsyncData([
      for (final notice in latest)
        if (notice.id == id) notice.copyWith(isRead: false) else notice,
    ]);
  }

  void _rollbackMarkAll({
    required Set<String> affectedIds,
    required int startLoadEpoch,
  }) {
    if (_loadEpoch != startLoadEpoch) return;
    final latest = state.value;
    if (latest == null) return;

    final rollbackIds = affectedIds.difference(_succeededDuringMarkAll);
    if (rollbackIds.isEmpty) return;

    state = AsyncData([
      for (final notice in latest)
        if (rollbackIds.contains(notice.id))
          notice.copyWith(isRead: false)
        else
          notice,
    ]);
  }
}
