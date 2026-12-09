import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';
import '../state/notices_ui_state.dart';
import 'unread_count_badge.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onFilterChanged,
  });

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md.w,
          vertical: AppSpacing.xs.h,
        ),
        child: Row(
          children: [
            _FilterChipItem(
              label: 'filter_all'.tr(),
              selected: selectedFilter == NoticeFilter.all,
              onTap: () => onFilterChanged(NoticeFilter.all),
            ),
            AppSpacing.xs.hSpace,
            _FilterChipItem(
              label: 'filter_unread'.tr(),
              selected: selectedFilter == NoticeFilter.unread,
              badgeCount: unreadCount,
              onTap: () => onFilterChanged(NoticeFilter.unread),
            ),
            AppSpacing.xs.hSpace,
            _FilterChipItem(
              label: 'category_exams'.tr(),
              selected: selectedFilter == NoticeFilter.exams,
              onTap: () => onFilterChanged(NoticeFilter.exams),
            ),
            AppSpacing.xs.hSpace,
            _FilterChipItem(
              label: 'category_classes'.tr(),
              selected: selectedFilter == NoticeFilter.classes,
              onTap: () => onFilterChanged(NoticeFilter.classes),
            ),
            AppSpacing.xs.hSpace,
            _FilterChipItem(
              label: 'category_general'.tr(),
              selected: selectedFilter == NoticeFilter.general,
              onTap: () => onFilterChanged(NoticeFilter.general),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          if (badgeCount > 0) ...[
            AppSpacing.xs.hSpace,
            UnreadCountBadge(count: badgeCount, inverted: selected),
          ],
        ],
      ),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
      selectedColor: colorScheme.primary,
      backgroundColor: colorScheme.surface,
      labelStyle: theme.textTheme.labelLarge?.copyWith(
        color: selected ? colorScheme.onPrimary : colorScheme.onSurface,
      ),
      side: BorderSide(
        color: selected ? colorScheme.primary : colorScheme.outline,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm.w,
        vertical: AppSpacing.xxs.h,
      ),
    );
  }
}
