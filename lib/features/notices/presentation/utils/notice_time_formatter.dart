import 'package:easy_localization/easy_localization.dart';

import '../../../../core/localization/localized_digits.dart';

/// Formats a notice's publish time like the wireframes:
/// `Just now`, `12 min ago`, `2 h ago`, `Yesterday`, `Mon`, `3 Dec`.
abstract final class NoticeTimeFormatter {
  static String format(
    DateTime publishedAt, {
    required DateTime now,
    required String languageCode,
  }) {
    final published = publishedAt.toLocal();
    final current = now.toLocal();
    final diff = current.difference(published);
    String digits(int value) => LocalizedDigits.format(value, languageCode);

    final today = DateTime(current.year, current.month, current.day);
    final publishedDay = DateTime(
      published.year,
      published.month,
      published.day,
    );
    // Rounded so a DST shift (23 h / 25 h days) still counts as one day.
    final dayDiff = (today.difference(publishedDay).inHours / 24).round();

    if (dayDiff <= 0) {
      if (diff.inMinutes < 1) return 'time_just_now'.tr();
      if (diff.inHours < 1) {
        return 'time_minutes_ago'.tr(args: [digits(diff.inMinutes)]);
      }
      return 'time_hours_ago'.tr(args: [digits(diff.inHours)]);
    }
    if (dayDiff == 1) return 'time_yesterday'.tr();
    if (dayDiff < 7) return 'weekday_${published.weekday}'.tr();
    return 'date_day_month'.tr(
      args: [digits(published.day), 'month_${published.month}'.tr()],
    );
  }
}
