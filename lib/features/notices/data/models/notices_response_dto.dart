import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice_dto.dart';

part 'notices_response_dto.freezed.dart';
part 'notices_response_dto.g.dart';

/// Response payload for `GET /notices` and `GET /notices?filter=unread`.
@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  const factory NoticesResponseDto({
    @JsonKey(name: 'server_time') required String serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}
