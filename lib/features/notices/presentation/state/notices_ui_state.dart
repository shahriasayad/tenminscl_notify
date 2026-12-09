import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/failures/notice_failure.dart';

part 'notices_ui_state.freezed.dart';

enum NoticeFilter { all, unread, exams, classes, general }

@freezed
sealed class NoticeMutationFailure with _$NoticeMutationFailure {
  const factory NoticeMutationFailure.markAsRead({
    required String noticeId,
    required NoticeFailure failure,
  }) = MarkAsReadMutationFailure;

  const factory NoticeMutationFailure.markAsUnread({
    required String noticeId,
    required NoticeFailure failure,
  }) = MarkAsUnreadMutationFailure;

  const factory NoticeMutationFailure.markAllAsRead({
    required NoticeFailure failure,
  }) = MarkAllAsReadMutationFailure;

  const factory NoticeMutationFailure.refresh({
    required NoticeFailure failure,
  }) = RefreshMutationFailure;
}

@freezed
abstract class NoticesUiState with _$NoticesUiState {
  const factory NoticesUiState({
    @Default(NoticeFilter.all) NoticeFilter filter,
    String? expandedNoticeId,
    @Default(false) bool isRefreshing,
    NoticeMutationFailure? mutationFailure,
  }) = _NoticesUiState;
}
