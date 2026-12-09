import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.languageCode,
    required this.onTap,
  });

  final Notice notice;
  final bool isExpanded;
  final String languageCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isUnread = !notice.isRead;

    final titleStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
      color: isUnread ? colorScheme.onSurface : colorScheme.onSurfaceVariant,
    );

    final subtitleStyle = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Card(
      color: isUnread
          ? colorScheme.surface
          : colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        side: BorderSide(
          color: isUnread
              ? colorScheme.primary.withValues(alpha: 0.35)
              : colorScheme.outline,
          width: isUnread ? 1.2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CategoryIcon(category: notice.category, isUnread: isUnread),
                  AppSpacing.sm.hSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notice.localizedTitle(languageCode),
                          style: titleStyle,
                        ),
                        AppSpacing.xxs.vSpace,
                        Text(
                          '${notice.publishedAt} · ${_localizedCategory(notice.category)}',
                          style: subtitleStyle,
                        ),
                      ],
                    ),
                  ),
                  AppSpacing.xs.hSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isUnread) _NewBadge(),
                      if (isUnread) AppSpacing.xxs.vSpace,
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        size: 20.w,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: isExpanded
                    ? Padding(
                        padding: EdgeInsets.only(top: AppSpacing.sm.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Divider(),
                            AppSpacing.sm.vSpace,
                            Text(
                              notice.localizedBody(languageCode),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _localizedCategory(String category) {
    return switch (category) {
      'classes' => 'category_classes'.tr(),
      'exams' => 'category_exams'.tr(),
      _ => 'category_general'.tr(),
    };
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.category, required this.isUnread});

  final String category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconData = switch (category) {
      'classes' => Icons.videocam_rounded,
      'exams' => Icons.campaign_rounded,
      _ => Icons.event_note_rounded,
    };

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: isUnread
                ? colorScheme.primaryContainer
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm.r),
          ),
          child: Icon(
            iconData,
            size: 20.w,
            color: isUnread
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
        ),
        if (isUnread)
          Positioned(
            top: -3.h,
            right: -3.w,
            child: Container(
              width: 10.w,
              height: 10.w,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                shape: BoxShape.circle,
                border: Border.all(color: colorScheme.surface, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

class _NewBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
      ),
      child: Text(
        'badge_new'.tr(),
        style: theme.textTheme.labelMedium?.copyWith(
          color: colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
