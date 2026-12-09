import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';
import '../../domain/entities/notice.dart';
import '../providers/notices_notifier.dart';
import '../providers/notices_providers.dart';
import '../providers/notices_ui_notifier.dart';
import '../state/notices_ui_state.dart';
import '../widgets/locale_toggle_button.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notices_empty_state.dart';
import '../widgets/notices_error_state.dart';
import '../widgets/notices_list_view.dart';
import '../widgets/notices_loading_skeleton.dart';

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

    final canonicalNoticesAsync = ref.watch(noticesProvider);
    final noticesAsync = ref.watch(filteredNoticesProvider);
    final unreadCount = ref.watch(unreadNoticeCountProvider);
    final uiState = ref.watch(noticesUiProvider);
    final languageCode = context.locale.languageCode;

    final hasCanonicalNotices =
        (canonicalNoticesAsync.value?.isNotEmpty ?? false) &&
        !canonicalNoticesAsync.hasError;
    final showMarkAllRead =
        hasCanonicalNotices && !canonicalNoticesAsync.isLoading;
    final canMarkAllRead =
        showMarkAllRead && unreadCount > 0 && !uiState.isRefreshing;

    return Scaffold(
      appBar: AppBar(
        title: Text('notices_title'.tr()),
        actions: [
          if (showMarkAllRead)
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: canMarkAllRead
                  ? () => ref.read(noticesProvider.notifier).markAllAsRead()
                  : null,
              child: Text('mark_all_read'.tr()),
            ),
          LocaleToggleButton(
            languageCode: languageCode,
            onLocaleChanged: context.setLocale,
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
                  case _DebugAction.emptyNextLoad:
                    notifier.scheduleNextEmptyLoad();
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
                PopupMenuItem(
                  value: _DebugAction.emptyNextLoad,
                  child: Text('debug_empty_next_load'.tr()),
                ),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          if (hasCanonicalNotices)
            NoticeFilterBar(
              selectedFilter: uiState.filter,
              unreadCount: unreadCount,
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
                      isUnreadFilter:
                          hasCanonicalNotices &&
                          uiState.filter == NoticeFilter.unread,
                      isCategoryFilter:
                          hasCanonicalNotices &&
                          uiState.filter != NoticeFilter.all &&
                          uiState.filter != NoticeFilter.unread,
                    );
                  }
                  return NoticesListView(
                    notices: notices,
                    expandedNoticeId: uiState.expandedNoticeId,
                    languageCode: languageCode,
                    now: DateTime.now(),
                    onNoticeTap: (notice) => _onNoticeTap(ref, notice),
                    onMarkAsRead: (notice) => ref
                        .read(noticesProvider.notifier)
                        .markAsRead(notice.id),
                    onToggleRead: (notice) =>
                        _onToggleRead(context, ref, notice),
                    onLinkTap: (link) => _onLinkTap(context, link),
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
  }

  Future<void> _onToggleRead(
    BuildContext context,
    WidgetRef ref,
    Notice notice,
  ) async {
    final wasRead = notice.isRead;
    await ref.read(noticesProvider.notifier).toggleRead(notice.id);
    if (!context.mounted) return;
    if (ref.read(noticesUiProvider).mutationFailure != null) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(wasRead ? 'marked_unread'.tr() : 'marked_read'.tr()),
        action: SnackBarAction(
          label: 'undo'.tr().toUpperCase(),
          onPressed: () {
            ref.read(noticesProvider.notifier).toggleRead(notice.id);
          },
        ),
      ),
    );
  }

  Future<void> _onLinkTap(BuildContext context, String link) async {
    await Clipboard.setData(ClipboardData(text: link));
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text('link_copied'.tr())));
  }

  void _showMutationErrorSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeMutationFailure failure,
  ) {
    final message = switch (failure) {
      MarkAsReadMutationFailure() => 'mutation_error_mark_read'.tr(),
      MarkAsUnreadMutationFailure() => 'mutation_error_mark_unread'.tr(),
      MarkAllAsReadMutationFailure() => 'mutation_error_mark_all'.tr(),
      RefreshMutationFailure() => 'mutation_error_refresh'.tr(),
    };

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(
          label: 'retry'.tr().toUpperCase(),
          onPressed: () {
            ref.read(noticesProvider.notifier).retryLastFailedMutation();
          },
        ),
      ),
    );
  }
}

enum _DebugAction { failNextLoad, failNextSave, emptyNextLoad }
