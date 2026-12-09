import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/localized_digits.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';

class UnreadCountBadge extends StatelessWidget {
  const UnreadCountBadge({
    super.key,
    required this.count,
    this.inverted = false,
  });

  final int count;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: inverted ? colorScheme.onPrimary : colorScheme.primary,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
      ),
      child: Text(
        LocalizedDigits.format(count, context.locale.languageCode),
        style: theme.textTheme.labelMedium?.copyWith(
          color: inverted ? colorScheme.primary : colorScheme.onPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
