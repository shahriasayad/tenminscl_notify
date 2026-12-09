import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tenminscl_notify/app.dart';
import 'package:tenminscl_notify/core/localization/app_locales.dart';
import 'package:tenminscl_notify/core/theme/app_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const sharedPrefsChannel = MethodChannel(
    'plugins.flutter.io/shared_preferences',
  );

  setUpAll(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(sharedPrefsChannel, (call) async {
          if (call.method == 'getAll') {
            return <String, Object>{};
          }
          return true;
        });
    await EasyLocalization.ensureInitialized();
  });

  testWidgets(
    'App initializes with ProviderScope, GoRouter, themes, and locales',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: AppLocales.supportedLocales,
          path: AppLocales.translationsPath,
          fallbackLocale: AppLocales.fallbackLocale,
          startLocale: AppLocales.english,
          saveLocale: false,
          child: const ProviderScope(child: TenMinSchoolNotifyApp()),
        ),
      );
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme?.brightness, Brightness.light);
      expect(materialApp.darkTheme?.brightness, Brightness.dark);
      expect(
        materialApp.theme?.colorScheme.primary,
        AppTheme.light.colorScheme.primary,
      );
      expect(materialApp.supportedLocales, AppLocales.supportedLocales);
      expect(find.text('Notice 101'), findsOneWidget);
    },
  );

  testWidgets('App renders Bangla localization when locale is bn', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supportedLocales,
        path: AppLocales.translationsPath,
        fallbackLocale: AppLocales.fallbackLocale,
        startLocale: AppLocales.bangla,
        saveLocale: false,
        child: const ProviderScope(child: TenMinSchoolNotifyApp()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('নোটিশ ১০১'), findsOneWidget);
  });
}
