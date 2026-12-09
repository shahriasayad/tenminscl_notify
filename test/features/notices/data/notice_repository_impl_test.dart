import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenminscl_notify/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:tenminscl_notify/features/notices/data/datasources/notice_local_storage.dart';
import 'package:tenminscl_notify/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:tenminscl_notify/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:tenminscl_notify/features/notices/domain/failures/notice_failure.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  NoticeRepositoryImpl createRepository() {
    final adapter = MockNoticeAdapter(
      assetLoader: () =>
          rootBundle.loadString(MockNoticeAdapter.defaultAssetPath),
      responseDelay: Duration.zero,
    );
    final dio = Dio()..httpClientAdapter = adapter;
    final remote = DioNoticeRemoteDataSource(dio);
    final storage = SharedPreferencesNoticeLocalStorage();

    return NoticeRepositoryImpl(
      remoteDataSource: remote,
      localStorage: storage,
      mockAdapter: adapter,
    );
  }

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  group('NoticeRepositoryImpl', () {
    test(
      'fetches all 12 notices with server-provided initial read states',
      () async {
        final repo = createRepository();

        final notices = await repo.getNotices();

        expect(notices, hasLength(12));
        expect(notices.where((n) => !n.isRead), hasLength(6));
        expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
        expect(notices.firstWhere((n) => n.id == 'n_002').isRead, isTrue);
        for (var i = 0; i < notices.length - 1; i++) {
          expect(
            notices[i].publishedAt.isBefore(notices[i + 1].publishedAt),
            isFalse,
          );
        }
      },
    );

    test('fetches only unread notices when unreadOnly is true', () async {
      final repo = createRepository();

      final unread = await repo.getNotices(unreadOnly: true);

      expect(unread, hasLength(6));
      expect(unread.every((n) => !n.isRead), isTrue);
    });

    test('marks a single notice as read and updates subsequent GETs', () async {
      final repo = createRepository();

      final updated = await repo.markAsRead('n_001');
      expect(updated.id, 'n_001');
      expect(updated.isRead, isTrue);

      final unread = await repo.getNotices(unreadOnly: true);
      expect(unread.any((n) => n.id == 'n_001'), isFalse);
      expect(unread, hasLength(5));
    });

    test(
      'marks all unread notices as read and returns updated count',
      () async {
        final repo = createRepository();

        final updatedCount = await repo.markAllAsRead();
        expect(updatedCount, 6);

        final unread = await repo.getNotices(unreadOnly: true);
        expect(unread, isEmpty);
      },
    );

    test(
      'restores saved read overrides while preserving non-overridden defaults',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{
          SharedPreferencesNoticeLocalStorage.storageKey: '{"n_001": true}',
        });

        final repo = createRepository();
        final notices = await repo.getNotices();

        final n1 = notices.firstWhere((n) => n.id == 'n_001');
        final n2 = notices.firstWhere((n) => n.id == 'n_002');
        final n3 = notices.firstWhere((n) => n.id == 'n_003');

        expect(n1.isRead, isTrue); // Restored override
        expect(n2.isRead, isTrue); // Server default
        expect(n3.isRead, isFalse); // Server default
      },
    );

    test('persists read state across repository reinitialization', () async {
      final firstRepo = createRepository();
      await firstRepo.markAsRead('n_001');

      // Simulate app restart with fresh Dio, MockNoticeAdapter, and Repository
      final secondRepo = createRepository();
      final notices = await secondRepo.getNotices();
      final n1 = notices.firstWhere((n) => n.id == 'n_001');
      expect(n1.isRead, isTrue);
    });

    test(
      'one-shot mock API load failure fails once then succeeds on retry',
      () async {
        final repo = createRepository();
        repo.scheduleNextLoadFailure();

        await expectLater(
          repo.getNotices(),
          throwsA(isA<NoticeNetworkFailure>()),
        );

        final notices = await repo.getNotices();
        expect(notices, hasLength(12));
      },
    );

    test('one-shot mock API save failure does not persist state and recovers on retry', () async {
      final repo = createRepository();
      repo.scheduleNextSaveFailure();

      await expectLater(
        repo.markAsRead('n_001'),
        throwsA(isA<NoticeNetworkFailure>()),
      );

      // Verify state was neither persisted nor mutated in mock memory
      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getString(SharedPreferencesNoticeLocalStorage.storageKey),
        isNull,
      );
      final noticesAfterFailure = await repo.getNotices();
      expect(
        noticesAfterFailure.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );

      // Retry succeeds
      final retried = await repo.markAsRead('n_001');
      expect(retried.isRead, isTrue);
    });

    test('marks a notice as unread and persists across restart', () async {
      final repo = createRepository();
      await repo.getNotices();

      final unread = await repo.markAsUnread('n_002');
      expect(unread.id, 'n_002');
      expect(unread.isRead, isFalse);

      final restarted = createRepository();
      final notices = await restarted.getNotices();
      expect(notices.firstWhere((n) => n.id == 'n_002').isRead, isFalse);
    });

    test('one-shot empty load returns empty list once then recovers', () async {
      final repo = createRepository();
      repo.scheduleNextEmptyLoad();

      expect(await repo.getNotices(), isEmpty);
      expect(await repo.getNotices(), hasLength(12));
    });

    test('propagates NoticeNotFoundFailure for unknown notice id', () async {
      final repo = createRepository();

      await expectLater(
        repo.markAsRead('unknown_id'),
        throwsA(isA<NoticeNotFoundFailure>()),
      );
    });
  });
}
