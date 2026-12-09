import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,

    /// Absolute publish moment, resolved against the API's `server_time`.
    required DateTime publishedAt,
    required bool isRead,

    /// Optional attachment link shown as a chip when the notice is opened.
    String? link,
  }) = _Notice;

  bool get hasLink => link != null && link!.isNotEmpty;

  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;
}
