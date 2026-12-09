import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_read_response_dto.freezed.dart';
part 'mark_read_response_dto.g.dart';

/// Response payload for `POST /notices/{id}/read`.
@freezed
abstract class MarkReadResponseDto with _$MarkReadResponseDto {
  const factory MarkReadResponseDto({
    required String id,
    @JsonKey(name: 'is_read') required bool isRead,
  }) = _MarkReadResponseDto;

  factory MarkReadResponseDto.fromJson(Map<String, dynamic> json) =>
      _$MarkReadResponseDtoFromJson(json);
}
