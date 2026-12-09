import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_failure.freezed.dart';

/// Domain-level failures propagated by [NoticeRepository].
@freezed
sealed class NoticeFailure with _$NoticeFailure implements Exception {
  const factory NoticeFailure.network({required String message}) =
      NoticeNetworkFailure;

  const factory NoticeFailure.notFound({required String id}) =
      NoticeNotFoundFailure;

  const factory NoticeFailure.storage({required String message}) =
      NoticeStorageFailure;

  const factory NoticeFailure.unexpected({required String message}) =
      NoticeUnexpectedFailure;
}
