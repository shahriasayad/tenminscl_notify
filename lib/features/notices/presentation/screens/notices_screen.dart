import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/app_locales.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';
import '../../domain/entities/notice.dart';
import '../providers/notices_notifier.dart';
import '../providers/notices_providers.dart';
import '../providers/notices_ui_notifier.dart';
import '../state/notices_ui_state.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notices_empty_state.dart';
import '../widgets/notices_error_state.dart';
import '../widgets/notices_list_view.dart';
import '../widgets/notices_loading_skeleton.dart';
import '../widgets/unread_count_badge.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<NoticeMutationFailure?>(
      noticesUiProvider.select((ui) => ui.mutationFailure),
      (previous, next) {
        if (next == null) return;
        _showMutationErrorSnackBar(context, ref, next);
      },
    );

    final noticesAsync = ref.watch(filteredNoticesProvider);
    final unreadCount = ref.watch(unreadNoticeCountProvider);
    final uiState = ref.watch(noticesUiProvider);
    final languageCode = context.locale.languageCode;

    final canMarkAllRead =
        unreadCount > 0 && !noticesAsync.isLoading && !uiState.isRefreshing;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('notices_title'.tr()),
            AppSpacing.xs.hSpace,
            UnreadCountBadge(count: unreadCount),
          ],
        ),
        actions: [
          TextButton(
            onPressed: canMarkAllRead
                ? () => ref.read(noticesProvider.notifier).markAllAsRead()
                : null,
            child: Text('mark_all_read'.tr()),
          ),
          TextButton(
            onPressed: () {
              final nextLocale = languageCode == AppLocales.bangla.languageCode
                  ? AppLocales.english
                  : AppLocales.bangla;
              context.setLocale(nextLocale);
            },
            child: Text('language_toggle_label'.tr()),
          ),
          if (kDebugMode)
            PopupMenuButton<_DebugAction>(
              icon: const Icon(Icons.bug_report_outlined, size: 20),
              onSelected: (action) {
                final notifier = ref.read(noticesProvider.notifier);
                switch (action) {
                  case _DebugAction.failNextLoad:
                    notifier.scheduleNextLoadFailure();
                  case _DebugAction.failNextSave:
                    notifier.scheduleNextSaveFailure();
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: _DebugAction.failNextLoad,
                  child: Text('debug_fail_next_load'.tr()),
                ),
                PopupMenuItem(
                  value: _DebugAction.failNextSave,
                  child: Text('debug_fail_next_save'.tr()),
                ),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          NoticeFilterBar(
            selectedFilter: uiState.filter,
            onFilterChanged: (filter) =>
                ref.read(noticesUiProvider.notifier).setFilter(filter),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(noticesProvider.notifier).refresh(),
              child: noticesAsync.when(
                skipLoadingOnReload: true,
                loading: () => const NoticesLoadingSkeleton(),
                error: (_, _) => NoticesErrorState(
                  onRetry: () => ref.read(noticesProvider.notifier).retryLoad(),
                ),
                data: (notices) {
                  if (notices.isEmpty) {
                    return NoticesEmptyState(
                      isUnreadFilter: uiState.filter == NoticeFilter.unread,
                    );
                  }
                  return NoticesListView(
                    notices: notices,
                    expandedNoticeId: uiState.expandedNoticeId,
                    languageCode: languageCode,
                    onNoticeTap: (notice) => _onNoticeTap(ref, notice),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onNoticeTap(WidgetRef ref, Notice notice) {
    ref.read(noticesUiProvider.notifier).toggleExpanded(notice.id);
    if (!notice.isRead) {
      ref.read(noticesProvider.notifier).markAsRead(notice.id);
    }
  }

  void _showMutationErrorSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeMutationFailure failure,
  ) {
    final message = switch (failure) {
      MarkAsReadMutationFailure() => 'mutation_error_mark_read'.tr(),
      MarkAllAsReadMutationFailure() => 'mutation_error_mark_all'.tr(),
      RefreshMutationFailure() => 'mutation_error_refresh'.tr(),
    };

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(
          label: 'retry'.tr(),
          onPressed: () {
            ref.read(noticesProvider.notifier).retryLastFailedMutation();
          },
        ),
      ),
    );
  }
}

enum _DebugAction { failNextLoad, failNextSave }
