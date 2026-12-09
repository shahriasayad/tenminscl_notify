import 'package:freezed_annotation/freezed_annotation.dart';

part 'read_all_response_dto.freezed.dart';
part 'read_all_response_dto.g.dart';

/// Response payload for `POST /notices/read-all`.
@freezed
abstract class ReadAllResponseDto with _$ReadAllResponseDto {
  const factory ReadAllResponseDto({required int updated}) =
      _ReadAllResponseDto;

  factory ReadAllResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ReadAllResponseDtoFromJson(json);
}
