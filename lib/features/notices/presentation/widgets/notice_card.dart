import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';
import '../../domain/entities/notice.dart';
import '../utils/notice_time_formatter.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.languageCode,
    required this.now,
    required this.onTap,
    this.onMarkAsRead,
    this.onLinkTap,
  });

  final Notice notice;
  final bool isExpanded;
  final String languageCode;
  final DateTime now;
  final VoidCallback onTap;
  final VoidCallback? onMarkAsRead;
  final ValueChanged<String>? onLinkTap;

  static const Duration _animationDuration = Duration(milliseconds: 220);
  static const double _readOpacity = 0.45;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isUnread = !notice.isRead;
    final isFaded = !isUnread && !isExpanded;

    final titleStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: isUnread ? FontWeight.w700 : FontWeight.w600,
      color: colorScheme.onSurface,
    );
    final subtitleStyle = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );
    final publishedLabel = NoticeTimeFormatter.format(
      notice.publishedAt,
      now: now,
      languageCode: languageCode,
    );

    return Semantics(
      button: true,
      expanded: isExpanded,
      label: isUnread ? 'semantics_unread'.tr() : null,
      child: AnimatedOpacity(
        opacity: isFaded ? _readOpacity : 1,
        duration: _animationDuration,
        curve: Curves.easeOutCubic,
        child: Material(
          color: colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
            side: BorderSide(color: colorScheme.outline),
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
                    children: [
                      _CategoryIcon(
                        category: notice.category,
                        isUnread: isUnread,
                      ),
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
                              '$publishedLabel · '
                              '${_localizedCategory(notice.category)}',
                              style: subtitleStyle,
                            ),
                          ],
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: _animationDuration,
                        child: isUnread
                            ? Padding(
                                key: ValueKey('new_${notice.id}'),
                                padding: EdgeInsets.only(left: AppSpacing.xs.w),
                                child: Text(
                                  'badge_new'.tr(),
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  ClipRect(
                    child: AnimatedSize(
                      duration: _animationDuration,
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? _ExpandedBody(
                              notice: notice,
                              languageCode: languageCode,
                              onMarkAsRead: onMarkAsRead,
                              onLinkTap: onLinkTap,
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ),
                ],
              ),
            ),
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

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({
    required this.notice,
    required this.languageCode,
    required this.onMarkAsRead,
    required this.onLinkTap,
  });

  final Notice notice;
  final String languageCode;
  final VoidCallback? onMarkAsRead;
  final ValueChanged<String>? onLinkTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final link = notice.link;

    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.sm.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          AppSpacing.sm.vSpace,
          SizedBox(
            width: double.infinity,
            child: Text(
              notice.localizedBody(languageCode),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                height: 1.45,
              ),
            ),
          ),
          if (notice.hasLink && link != null) ...[
            AppSpacing.sm.vSpace,
            ActionChip(
              avatar: Icon(
                Icons.attach_file_rounded,
                size: 16.w,
                color: colorScheme.primary,
              ),
              label: Text(
                '${'attachment'.tr()} · ${_linkName(link)}',
                overflow: TextOverflow.ellipsis,
              ),
              labelStyle: theme.textTheme.labelMedium?.copyWith(
                color: colorScheme.primary,
              ),
              backgroundColor: colorScheme.primaryContainer,
              side: BorderSide.none,
              onPressed: onLinkTap == null ? null : () => onLinkTap!(link),
            ),
          ],
          if (!notice.isRead && onMarkAsRead != null) ...[
            AppSpacing.sm.vSpace,
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm.w,
                    vertical: AppSpacing.xxs.h,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: onMarkAsRead,
                icon: Icon(Icons.done_rounded, size: 16.w),
                label: Text('mark_as_read'.tr()),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _linkName(String link) {
    final segments = Uri.tryParse(link)?.pathSegments ?? const <String>[];
    final last = segments.where((s) => s.isNotEmpty).lastOrNull;
    return last ?? link;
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
      _ => Icons.description_rounded,
    };

    return Container(
      width: 44.w,
      height: 44.w,
      decoration: BoxDecoration(
        color: isUnread
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm.r),
      ),
      child: Icon(
        iconData,
        size: 22.w,
        color: isUnread ? colorScheme.primary : colorScheme.onSurfaceVariant,
      ),
    );
  }
}
