import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';

class NoticesErrorState extends StatelessWidget {
  const NoticesErrorState({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
                        color: colorScheme.errorContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: 36.w,
                        color: colorScheme.error,
                      ),
                    ),
                    AppSpacing.md.vSpace,
                    Text(
                      'error_title'.tr(),
                      style: theme.textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.xs.vSpace,
                    Text(
                      'error_subtitle'.tr(),
                      style: theme.textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.md.vSpace,
                    FilledButton(onPressed: onRetry, child: Text('retry'.tr())),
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
