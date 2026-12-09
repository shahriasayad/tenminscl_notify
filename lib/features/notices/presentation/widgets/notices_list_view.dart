import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';
import '../../domain/entities/notice.dart';
import 'notice_card.dart';

class NoticesListView extends StatelessWidget {
  const NoticesListView({
    super.key,
    required this.notices,
    required this.expandedNoticeId,
    required this.languageCode,
    required this.now,
    required this.onNoticeTap,
    required this.onMarkAsRead,
    required this.onToggleRead,
    this.onLinkTap,
  });

  final List<Notice> notices;
  final String? expandedNoticeId;
  final String languageCode;
  final DateTime now;
  final ValueChanged<Notice> onNoticeTap;
  final ValueChanged<Notice> onMarkAsRead;
  final ValueChanged<Notice> onToggleRead;
  final ValueChanged<String>? onLinkTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.md.w,
        AppSpacing.xs.h,
        AppSpacing.md.w,
        AppSpacing.lg.h,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => AppSpacing.sm.vSpace,
      itemBuilder: (context, index) {
        final notice = notices[index];
        final actionLabel = notice.isRead
            ? 'mark_as_unread'.tr()
            : 'mark_as_read'.tr();
        final actionIcon = notice.isRead
            ? Icons.mark_email_unread_outlined
            : Icons.done_rounded;

        return Dismissible(
          key: ValueKey('dismiss_${notice.id}'),
          direction: DismissDirection.horizontal,
          confirmDismiss: (_) async {
            onToggleRead(notice);
            return false;
          },
          background: _SwipeBackground(
            alignment: Alignment.centerLeft,
            color: colorScheme.primaryContainer,
            foregroundColor: colorScheme.primary,
            icon: actionIcon,
            label: actionLabel,
          ),
          secondaryBackground: _SwipeBackground(
            alignment: Alignment.centerRight,
            color: colorScheme.primaryContainer,
            foregroundColor: colorScheme.primary,
            icon: actionIcon,
            label: actionLabel,
          ),
          child: NoticeCard(
            key: ValueKey(notice.id),
            notice: notice,
            isExpanded: expandedNoticeId == notice.id,
            languageCode: languageCode,
            now: now,
            onTap: () => onNoticeTap(notice),
            onMarkAsRead: () => onMarkAsRead(notice),
            onLinkTap: onLinkTap,
          ),
        );
      },
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.color,
    required this.foregroundColor,
    required this.icon,
    required this.label,
  });

  final Alignment alignment;
  final Color color;
  final Color foregroundColor;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final isLeft = alignment == Alignment.centerLeft;
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLeft) ...[
            Icon(icon, color: foregroundColor, size: 18.w),
            AppSpacing.xs.hSpace,
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: foregroundColor, fontWeight: FontWeight.w600),
          ),
          if (!isLeft) ...[
            AppSpacing.xs.hSpace,
            Icon(icon, color: foregroundColor, size: 18.w),
          ],
        ],
      ),
    );
  }
}
