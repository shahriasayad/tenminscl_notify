import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tenminscl_notify/features/notices/data/repositories/notice_repository_provider.dart';
import 'package:tenminscl_notify/features/notices/domain/entities/notice.dart';
import 'package:tenminscl_notify/features/notices/domain/failures/notice_failure.dart';
import 'package:tenminscl_notify/features/notices/domain/repositories/notice_repository.dart';
import 'package:tenminscl_notify/features/notices/presentation/providers/notices_notifier.dart';
import 'package:tenminscl_notify/features/notices/presentation/providers/notices_providers.dart';
import 'package:tenminscl_notify/features/notices/presentation/providers/notices_ui_notifier.dart';
import 'package:tenminscl_notify/features/notices/presentation/state/notices_ui_state.dart';

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository({List<Notice>? initialNotices})
    : _notices = initialNotices ?? _defaultNotices();

  List<Notice> _notices;
  int getNoticesCalls = 0;
  final Map<String, int> markAsReadCalls = {};
  final Map<String, int> markAsUnreadCalls = {};
  int markAllAsReadCalls = 0;

  Future<List<Notice>> Function()? onGetNotices;
  Future<Notice> Function(String id)? onMarkAsRead;
  Future<Notice> Function(String id)? onMarkAsUnread;
  Future<int> Function()? onMarkAllAsRead;

  static List<Notice> _defaultNotices() => [
    Notice(
      id: 'n_001',
      category: 'classes',
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Math class moved.',
      bodyBn: 'গণিত ক্লাস পরিবর্তিত।',
      publishedAt: DateTime(2026, 12, 9, 9, 45),
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: 'general',
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Monday off.',
      bodyBn: 'সোমবার ছুটি।',
      publishedAt: DateTime(2026, 12, 8, 11, 59, 59),
      isRead: true,
    ),
    Notice(
      id: 'n_003',
      category: 'exams',
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2.',
      bodyBn: 'মডেল টেস্ট ২।',
      publishedAt: DateTime(2026, 12, 9, 16, 0, 1),
      isRead: false,
    ),
  ];

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    getNoticesCalls++;
    if (onGetNotices != null) {
      return onGetNotices!();
    }
    if (unreadOnly) {
      return _notices.where((n) => !n.isRead).toList();
    }
    return List<Notice>.from(_notices);
  }

  @override
  Future<Notice> markAsRead(String id) async {
    markAsReadCalls[id] = (markAsReadCalls[id] ?? 0) + 1;
    if (onMarkAsRead != null) {
      return onMarkAsRead!(id);
    }
    _notices = [
      for (final n in _notices)
        if (n.id == id) n.copyWith(isRead: true) else n,
    ];
    return _notices.firstWhere((n) => n.id == id);
  }

  @override
  Future<Notice> markAsUnread(String id) async {
    markAsUnreadCalls[id] = (markAsUnreadCalls[id] ?? 0) + 1;
    if (onMarkAsUnread != null) {
      return onMarkAsUnread!(id);
    }
    _notices = [
      for (final n in _notices)
        if (n.id == id) n.copyWith(isRead: false) else n,
    ];
    return _notices.firstWhere((n) => n.id == id);
  }

  @override
  Future<int> markAllAsRead() async {
    markAllAsReadCalls++;
    if (onMarkAllAsRead != null) {
      return onMarkAllAsRead!();
    }
    final count = _notices.where((n) => !n.isRead).length;
    _notices = [for (final n in _notices) n.copyWith(isRead: true)];
    return count;
  }

  @override
  void scheduleNextLoadFailure() {}

  @override
  void scheduleNextSaveFailure() {}

  @override
  void scheduleNextEmptyLoad() {}
}

ProviderContainer _createContainer(_FakeNoticeRepository repo) {
  final container = ProviderContainer(
    overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('Notices Riverpod providers', () {
    test(
      'initial loading resolves to data and computes unread count',
      () async {
        final completer = Completer<List<Notice>>();
        final repo = _FakeNoticeRepository()
          ..onGetNotices = () => completer.future;
        final container = _createContainer(repo);

        // Keep provider alive during async load.
        final sub = container.listen(noticesProvider, (_, _) {});
        addTearDown(sub.close);

        expect(container.read(noticesProvider).isLoading, isTrue);
        expect(container.read(unreadNoticeCountProvider), 0);

        completer.complete(_FakeNoticeRepository._defaultNotices());
        final notices = await container.read(noticesProvider.future);

        expect(notices, hasLength(3));
        expect(container.read(unreadNoticeCountProvider), 2);
        expect(container.read(filteredNoticesProvider).value, hasLength(3));
      },
    );

    test('handles empty notice list cleanly', () async {
      final repo = _FakeNoticeRepository(initialNotices: const []);
      final container = _createContainer(repo);

      final notices = await container.read(noticesProvider.future);
      expect(notices, isEmpty);
      expect(container.read(unreadNoticeCountProvider), 0);
      expect(container.read(filteredNoticesProvider).value, isEmpty);
    });

    test('handles fetch failure and supports retryLoad', () async {
      var shouldFail = true;
      final repo = _FakeNoticeRepository()
        ..onGetNotices = () async {
          if (shouldFail) {
            throw const NoticeFailure.network(message: 'Offline');
          }
          return _FakeNoticeRepository._defaultNotices();
        };
      final container = _createContainer(repo);
      final sub = container.listen(noticesProvider, (_, _) {});
      addTearDown(sub.close);

      await expectLater(
        container.read(noticesProvider.future),
        throwsA(isA<NoticeNetworkFailure>()),
      );
      expect(container.read(noticesProvider).hasError, isTrue);

      shouldFail = false;
      await container.read(noticesProvider.notifier).retryLoad();

      expect(container.read(noticesProvider).hasValue, isTrue);
      expect(container.read(noticesProvider).value, hasLength(3));
    });

    test(
      'filters All/Unread without triggering API calls and toggles expansion',
      () async {
        final repo = _FakeNoticeRepository();
        final container = _createContainer(repo);

        await container.read(noticesProvider.future);
        expect(repo.getNoticesCalls, 1);

        container
            .read(noticesUiProvider.notifier)
            .setFilter(NoticeFilter.unread);
        final unread = container.read(filteredNoticesProvider).value!;
        expect(unread.map((n) => n.id), ['n_001', 'n_003']);
        expect(repo.getNoticesCalls, 1);

        container.read(noticesUiProvider.notifier).setFilter(NoticeFilter.all);
        expect(container.read(filteredNoticesProvider).value, hasLength(3));
        expect(repo.getNoticesCalls, 1);

        container.read(noticesUiProvider.notifier).toggleExpanded('n_001');
        expect(container.read(noticesUiProvider).expandedNoticeId, 'n_001');
        container.read(noticesUiProvider.notifier).toggleExpanded('n_001');
        expect(container.read(noticesUiProvider).expandedNoticeId, isNull);
      },
    );

    test(
      'optimistic single-read updates immediately and persists on success',
      () async {
        final completer = Completer<Notice>();
        final repo = _FakeNoticeRepository()
          ..onMarkAsRead = (_) => completer.future;
        final container = _createContainer(repo);
        final sub = container.listen(noticesProvider, (_, _) {});
        addTearDown(sub.close);

        await container.read(noticesProvider.future);

        final future = container
            .read(noticesProvider.notifier)
            .markAsRead('n_001');

        // Immediately updated before repo future resolves.
        expect(container.read(unreadNoticeCountProvider), 1);
        expect(
          container
              .read(noticesProvider)
              .value!
              .firstWhere((n) => n.id == 'n_001')
              .isRead,
          isTrue,
        );

        completer.complete(
          _FakeNoticeRepository._defaultNotices().first.copyWith(isRead: true),
        );
        await future;

        expect(container.read(unreadNoticeCountProvider), 1);
        expect(container.read(noticesUiProvider).mutationFailure, isNull);
      },
    );

    test(
      'single-read failure rolls back only that notice and supports retry',
      () async {
        var failNext = true;
        final repo = _FakeNoticeRepository()
          ..onMarkAsRead = (id) async {
            if (failNext) {
              throw const NoticeFailure.network(message: 'Save failed');
            }
            return _FakeNoticeRepository._defaultNotices()
                .firstWhere((n) => n.id == id)
                .copyWith(isRead: true);
          };
        final container = _createContainer(repo);
        final sub = container.listen(noticesProvider, (_, _) {});
        addTearDown(sub.close);

        await container.read(noticesProvider.future);
        await container.read(noticesProvider.notifier).markAsRead('n_001');

        expect(container.read(unreadNoticeCountProvider), 2);
        expect(
          container
              .read(noticesProvider)
              .value!
              .firstWhere((n) => n.id == 'n_001')
              .isRead,
          isFalse,
        );
        expect(
          container.read(noticesUiProvider).mutationFailure,
          isA<MarkAsReadMutationFailure>(),
        );

        failNext = false;
        await container
            .read(noticesProvider.notifier)
            .retryLastFailedMutation();

        expect(container.read(unreadNoticeCountProvider), 1);
        expect(container.read(noticesUiProvider).mutationFailure, isNull);
      },
    );

    test(
      'optimistic mark-all updates immediately and rolls back on failure',
      () async {
        var failMarkAll = true;
        final repo = _FakeNoticeRepository()
          ..onMarkAllAsRead = () async {
            if (failMarkAll) {
              throw const NoticeFailure.network(message: 'Mark all failed');
            }
            return 2;
          };
        final container = _createContainer(repo);
        final sub = container.listen(noticesProvider, (_, _) {});
        addTearDown(sub.close);

        await container.read(noticesProvider.future);
        final future = container.read(noticesProvider.notifier).markAllAsRead();

        expect(container.read(unreadNoticeCountProvider), 0);

        await future;

        // Rolled back on failure.
        expect(container.read(unreadNoticeCountProvider), 2);
        expect(
          container.read(noticesUiProvider).mutationFailure,
          isA<MarkAllAsReadMutationFailure>(),
        );

        failMarkAll = false;
        await container
            .read(noticesProvider.notifier)
            .retryLastFailedMutation();
        expect(container.read(unreadNoticeCountProvider), 0);
        expect(container.read(noticesUiProvider).mutationFailure, isNull);
      },
    );

    test(
      'prevents duplicate single-read and overlapping mark-all mutations',
      () async {
        final singleCompleter = Completer<Notice>();
        final markAllCompleter = Completer<int>();
        final repo = _FakeNoticeRepository();
        repo.onMarkAsRead = (_) => singleCompleter.future;
        repo.onMarkAllAsRead = () => markAllCompleter.future;
        final container = _createContainer(repo);
        final sub = container.listen(noticesProvider, (_, _) {});
        addTearDown(sub.close);

        await container.read(noticesProvider.future);

        final firstSingle = container
            .read(noticesProvider.notifier)
            .markAsRead('n_001');
        final duplicateSingle = container
            .read(noticesProvider.notifier)
            .markAsRead('n_001');

        expect(repo.markAsReadCalls['n_001'], 1);
        singleCompleter.complete(
          _FakeNoticeRepository._defaultNotices().first.copyWith(isRead: true),
        );
        await Future.wait([firstSingle, duplicateSingle]);

        final firstAll = container
            .read(noticesProvider.notifier)
            .markAllAsRead();
        final duplicateAll = container
            .read(noticesProvider.notifier)
            .markAllAsRead();
        expect(repo.markAllAsReadCalls, 1);

        markAllCompleter.complete(1);
        await Future.wait([firstAll, duplicateAll]);
      },
    );

    test(
      'concurrent single-read rollback does not overwrite sibling mutation',
      () async {
        final c1 = Completer<Notice>();
        final c3 = Completer<Notice>();
        final repo = _FakeNoticeRepository()
          ..onMarkAsRead = (id) => id == 'n_001' ? c1.future : c3.future;
        final container = _createContainer(repo);
        final sub = container.listen(noticesProvider, (_, _) {});
        addTearDown(sub.close);

        await container.read(noticesProvider.future);

        final f1 = container.read(noticesProvider.notifier).markAsRead('n_001');
        final f3 = container.read(noticesProvider.notifier).markAsRead('n_003');

        expect(container.read(unreadNoticeCountProvider), 0);

        // n_003 succeeds, n_001 fails.
        c3.complete(
          _FakeNoticeRepository._defaultNotices()[2].copyWith(isRead: true),
        );
        c1.completeError(const NoticeFailure.network(message: 'Failed n_001'));

        await Future.wait([f1, f3]);

        final list = container.read(noticesProvider).value!;
        expect(list.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
        expect(list.firstWhere((n) => n.id == 'n_003').isRead, isTrue);
        expect(container.read(unreadNoticeCountProvider), 1);
      },
    );

    test('refresh preserves existing content during load and handles refresh failure', () async {
      final refreshCompleter = Completer<List<Notice>>();
      var initialDone = false;
      final repo = _FakeNoticeRepository()
        ..onGetNotices = () {
          if (!initialDone) {
            initialDone = true;
            return Future.value(_FakeNoticeRepository._defaultNotices());
          }
          return refreshCompleter.future;
        };
      final container = _createContainer(repo);
      final sub = container.listen(noticesProvider, (_, _) {});
      addTearDown(sub.close);

      await container.read(noticesProvider.future);

      final refreshFuture = container.read(noticesProvider.notifier).refresh();
      expect(container.read(noticesUiProvider).isRefreshing, isTrue);
      expect(container.read(noticesProvider).value, hasLength(3));

      refreshCompleter.completeError(
        const NoticeFailure.network(message: 'Refresh failed'),
      );
      await refreshFuture;

      expect(container.read(noticesUiProvider).isRefreshing, isFalse);
      expect(container.read(noticesProvider).hasError, isTrue);
      expect(
        container.read(noticesProvider).error,
        isA<NoticeNetworkFailure>(),
      );
    });
  });
}
