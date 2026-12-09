abstract final class LocalizedDigits {
  static const List<String> _bangla = [
    '০',
    '১',
    '২',
    '৩',
    '৪',
    '৫',
    '৬',
    '৭',
    '৮',
    '৯',
  ];

  /// Replaces ASCII digits with the native digits of [languageCode].
  static String format(Object value, String languageCode) {
    final text = value.toString();
    if (languageCode != 'bn') return text;
    return text.replaceAllMapped(
      RegExp(r'[0-9]'),
      (m) => _bangla[int.parse(m.group(0)!)],
    );
  }
}
