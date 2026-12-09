import 'dart:async';
import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tenminscl_notify/app.dart';
import 'package:tenminscl_notify/core/localization/app_locales.dart';
import 'package:tenminscl_notify/features/notices/data/repositories/notice_repository_provider.dart';
import 'package:tenminscl_notify/features/notices/domain/entities/notice.dart';
import 'package:tenminscl_notify/features/notices/domain/failures/notice_failure.dart';
import 'package:tenminscl_notify/features/notices/domain/repositories/notice_repository.dart';
import 'package:tenminscl_notify/features/notices/presentation/widgets/notices_loading_skeleton.dart';

class _FakeScreenNoticeRepository implements NoticeRepository {
  _FakeScreenNoticeRepository({List<Notice>? initialNotices})
    : _notices = initialNotices ?? _defaultNotices();

  List<Notice> _notices;
  Future<List<Notice>> Function()? onGetNotices;
  Future<Notice> Function(String id)? onMarkAsRead;
  Future<int> Function()? onMarkAllAsRead;

  static List<Notice> _defaultNotices() => const [
    Notice(
      id: 'n_001',
      category: 'classes',
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
      bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      publishedAt: '09:45:00',
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: 'general',
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday for the national holiday.',
      bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
  ];

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    if (onGetNotices != null) return onGetNotices!();
    if (unreadOnly) return _notices.where((n) => !n.isRead).toList();
    return List<Notice>.from(_notices);
  }

  @override
  Future<Notice> markAsRead(String id) async {
    if (onMarkAsRead != null) return onMarkAsRead!(id);
    _notices = [
      for (final n in _notices)
        if (n.id == id) n.copyWith(isRead: true) else n,
    ];
    return _notices.firstWhere((n) => n.id == id);
  }

  @override
  Future<int> markAllAsRead() async {
    if (onMarkAllAsRead != null) return onMarkAllAsRead!();
    final count = _notices.where((n) => !n.isRead).length;
    _notices = [for (final n in _notices) n.copyWith(isRead: true)];
    return count;
  }

  @override
  void scheduleNextLoadFailure() {}

  @override
  void scheduleNextSaveFailure() {}
}

class _CachedAssetLoader extends AssetLoader {
  const _CachedAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations[locale.languageCode];
  }
}

Widget _buildTestApp({
  required NoticeRepository repository,
  required AssetLoader assetLoader,
  Locale locale = AppLocales.english,
}) {
  return EasyLocalization(
    supportedLocales: AppLocales.supportedLocales,
    path: AppLocales.translationsPath,
    fallbackLocale: AppLocales.fallbackLocale,
    startLocale: locale,
    saveLocale: false,
    assetLoader: assetLoader,
    child: ProviderScope(
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
      child: const TenMinSchoolNotifyApp(),
    ),
  );
}

Future<void> _pumpTestApp(
  WidgetTester tester, {
  required NoticeRepository repository,
  required AssetLoader assetLoader,
  Locale locale = AppLocales.english,
}) async {
  await tester.pumpWidget(
    _buildTestApp(
      repository: repository,
      assetLoader: assetLoader,
      locale: locale,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const sharedPrefsChannel = MethodChannel(
    'plugins.flutter.io/shared_preferences',
  );
  late AssetLoader assetLoader;

  setUpAll(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(sharedPrefsChannel, (call) async {
          if (call.method == 'getAll') {
            return <String, Object>{};
          }
          return true;
        });
    await EasyLocalization.ensureInitialized();
    final enRaw = await rootBundle.loadString('assets/translations/en.json');
    final bnRaw = await rootBundle.loadString('assets/translations/bn.json');
    assetLoader = _CachedAssetLoader({
      'en': jsonDecode(enRaw) as Map<String, dynamic>,
      'bn': jsonDecode(bnRaw) as Map<String, dynamic>,
    });
  });

  testWidgets('displays loading skeleton while initial fetch is pending', (
    WidgetTester tester,
  ) async {
    final completer = Completer<List<Notice>>();
    final repo = _FakeScreenNoticeRepository()
      ..onGetNotices = () => completer.future;

    await tester.pumpWidget(
      _buildTestApp(repository: repo, assetLoader: assetLoader),
    );
    await tester.pump();

    expect(find.byType(NoticesLoadingSkeleton), findsOneWidget);

    completer.complete(_FakeScreenNoticeRepository._defaultNotices());
    await tester.pumpAndSettle();

    expect(find.byType(NoticesLoadingSkeleton), findsNothing);
    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('displays error state and retries on tap', (
    WidgetTester tester,
  ) async {
    var shouldFail = true;
    final repo = _FakeScreenNoticeRepository()
      ..onGetNotices = () async {
        if (shouldFail) {
          throw const NoticeFailure.network(message: 'Offline');
        }
        return _FakeScreenNoticeRepository._defaultNotices();
      };

    await _pumpTestApp(tester, repository: repo, assetLoader: assetLoader);

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    shouldFail = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('expands notice in place, marks read, and filters All/Unread', (
    WidgetTester tester,
  ) async {
    final repo = _FakeScreenNoticeRepository();

    await _pumpTestApp(tester, repository: repo, assetLoader: assetLoader);

    expect(find.text('1'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(
      find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
      findsNothing,
    );

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(
      find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
      findsOneWidget,
    );
    expect(find.text('New'), findsNothing);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();

    expect(find.text("You're all caught up"), findsOneWidget);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();

    expect(find.text('Class rescheduled'), findsOneWidget);
    expect(find.text('Holiday notice'), findsOneWidget);
  });

  testWidgets('shows snackbar with Retry on save failure and recovers', (
    WidgetTester tester,
  ) async {
    var failSave = true;
    final repo = _FakeScreenNoticeRepository()
      ..onMarkAllAsRead = () async {
        if (failSave) {
          throw const NoticeFailure.network(message: 'Save failed');
        }
        return 1;
      };

    await _pumpTestApp(tester, repository: repo, assetLoader: assetLoader);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    expect(find.text("Couldn't mark all as read"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    failSave = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsNothing);
  });

  testWidgets('renders Bangla localization and dark theme cleanly', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    final repo = _FakeScreenNoticeRepository();

    await _pumpTestApp(
      tester,
      repository: repo,
      assetLoader: assetLoader,
      locale: AppLocales.bangla,
    );

    expect(find.text('নোটিশ'), findsOneWidget);
    expect(find.text('সব'), findsOneWidget);
    expect(find.text('অপঠিত'), findsOneWidget);
    expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
    expect(find.text('নতুন'), findsOneWidget);
  });
}
