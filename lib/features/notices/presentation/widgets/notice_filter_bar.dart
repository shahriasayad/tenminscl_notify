import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';
import '../state/notices_ui_state.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final NoticeFilter selectedFilter;
  final ValueChanged<NoticeFilter> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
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
            onTap: () => onFilterChanged(NoticeFilter.unread),
          ),
        ],
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ChoiceChip(
      label: Text(label),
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
