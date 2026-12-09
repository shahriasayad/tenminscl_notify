import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Centralized route paths.
abstract final class AppRoutes {
  static const String home = '/';
}

/// Provides the application-wide [GoRouter] configuration.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: Text('app_title'.tr())),
          body: const SizedBox.shrink(),
        ),
      ),
    ],
  );
}
