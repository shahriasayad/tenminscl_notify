import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/failures/notice_failure.dart';

part 'notices_ui_state.freezed.dart';

/// Available notice list filters.
enum NoticeFilter { all, unread }

/// Recoverable mutation or refresh error surfaced to the UI.
@freezed
sealed class NoticeMutationFailure with _$NoticeMutationFailure {
  const factory NoticeMutationFailure.markAsRead({
    required String noticeId,
    required NoticeFailure failure,
  }) = MarkAsReadMutationFailure;

  const factory NoticeMutationFailure.markAllAsRead({
    required NoticeFailure failure,
  }) = MarkAllAsReadMutationFailure;

  const factory NoticeMutationFailure.refresh({
    required NoticeFailure failure,
  }) = RefreshMutationFailure;
}

/// UI interaction state for the notices feature.
@freezed
abstract class NoticesUiState with _$NoticesUiState {
  const factory NoticesUiState({
    @Default(NoticeFilter.all) NoticeFilter filter,
    String? expandedNoticeId,
    @Default(false) bool isRefreshing,
    NoticeMutationFailure? mutationFailure,
  }) = _NoticesUiState;
}
