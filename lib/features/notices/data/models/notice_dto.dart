import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(includeIfNull: false) String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  /// Maps to the domain entity.
  ///
  /// [serverTime] anchors time-only `published_at` values (e.g. `09:45:00`)
  /// to an absolute date. Defaults to the device clock.
  Notice toDomain({DateTime? serverTime, bool? isReadOverride}) => Notice(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: resolvePublishedAt(publishedAt, serverTime ?? DateTime.now()),
    isRead: isReadOverride ?? isRead,
    link: link,
  );

  /// Resolves the API's `published_at` into a local [DateTime].
  ///
  /// Full ISO-8601 timestamps are used as-is. Time-only values (`HH:mm[:ss]`)
  /// are treated as the most recent occurrence of that time at or before
  /// [serverNow]: today if already passed, otherwise yesterday.
  static DateTime resolvePublishedAt(String raw, DateTime serverNow) {
    final now = serverNow.toLocal();
    final parts = raw.split(':');
    final isTimeOnly =
        (parts.length == 2 || parts.length == 3) &&
        parts.every((p) => int.tryParse(p) != null);

    if (!isTimeOnly) {
      return DateTime.tryParse(raw)?.toLocal() ?? now;
    }

    final candidate = DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
      parts.length == 3 ? int.parse(parts[2]) : 0,
    );
    return candidate.isAfter(now)
        ? candidate.subtract(const Duration(days: 1))
        : candidate;
  }
}
