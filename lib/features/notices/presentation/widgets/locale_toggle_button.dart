import 'package:flutter/material.dart';

import '../../../../core/localization/app_locales.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/screen_util.dart';

class LocaleToggleButton extends StatelessWidget {
  const LocaleToggleButton({
    super.key,
    required this.languageCode,
    required this.onLocaleChanged,
  });

  final String languageCode;
  final ValueChanged<Locale> onLocaleChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isBangla = languageCode == AppLocales.bangla.languageCode;
    final toggleWidth = 76.w;
    final toggleHeight = 30.h;
    final innerPadding = 2.w;
    final thumbWidth = (toggleWidth - innerPadding * 2) / 2;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxs.w),
      child: SizedBox(
        width: toggleWidth,
        height: toggleHeight,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
            border: Border.all(color: colorScheme.outline),
          ),
          child: Padding(
            padding: EdgeInsets.all(innerPadding),
            child: Stack(
              children: [
                AnimatedAlign(
                  alignment: isBangla
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  child: Container(
                    width: thumbWidth,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull.r,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    _LocaleSegment(
                      label: 'EN',
                      selected: !isBangla,
                      onTap: () {
                        if (isBangla) onLocaleChanged(AppLocales.english);
                      },
                    ),
                    _LocaleSegment(
                      label: 'BN',
                      selected: isBangla,
                      onTap: () {
                        if (!isBangla) onLocaleChanged(AppLocales.bangla);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LocaleSegment extends StatelessWidget {
  const _LocaleSegment({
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

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            style: (theme.textTheme.labelMedium ?? const TextStyle()).copyWith(
              color: selected
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}
