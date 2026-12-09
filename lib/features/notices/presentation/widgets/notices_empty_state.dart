import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';

class NoticesEmptyState extends StatelessWidget {
  const NoticesEmptyState({
    super.key,
    required this.isUnreadFilter,
    this.isCategoryFilter = false,
  });

  final bool isUnreadFilter;
  final bool isCategoryFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final (icon, title, subtitle) = isUnreadFilter
        ? (
            Icons.done_all_rounded,
            'unread_empty_title'.tr(),
            'unread_empty_subtitle'.tr(),
          )
        : isCategoryFilter
        ? (
            Icons.filter_list_off_rounded,
            'category_empty_title'.tr(),
            'category_empty_subtitle'.tr(),
          )
        : (Icons.campaign_rounded, 'empty_title'.tr(), 'empty_subtitle'.tr());

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.xl.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72.w,
                      height: 72.w,
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 36.w, color: colorScheme.primary),
                    ),
                    AppSpacing.md.vSpace,
                    Text(
                      title,
                      style: theme.textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.xs.vSpace,
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
