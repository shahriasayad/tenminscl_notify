import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../state/notices_ui_state.dart';

part 'notices_ui_notifier.g.dart';

@riverpod
class NoticesUiNotifier extends _$NoticesUiNotifier {
  @override
  NoticesUiState build() => const NoticesUiState();

  void setFilter(NoticeFilter filter) {
    if (state.filter == filter) return;
    state = state.copyWith(filter: filter);
  }

  void toggleExpanded(String noticeId) {
    final nextId = state.expandedNoticeId == noticeId ? null : noticeId;
    state = state.copyWith(expandedNoticeId: nextId);
  }

  void expand(String noticeId) {
    if (state.expandedNoticeId == noticeId) return;
    state = state.copyWith(expandedNoticeId: noticeId);
  }

  /// Collapses [noticeId] if it is the currently opened notice.
  void collapse(String noticeId) {
    if (state.expandedNoticeId != noticeId) return;
    state = state.copyWith(expandedNoticeId: null);
  }

  void setRefreshing(bool isRefreshing) {
    if (state.isRefreshing == isRefreshing) return;
    state = state.copyWith(isRefreshing: isRefreshing);
  }

  void setMutationFailure(NoticeMutationFailure? failure) {
    state = state.copyWith(mutationFailure: failure);
  }

  void clearMutationFailure() {
    if (state.mutationFailure == null) return;
    state = state.copyWith(mutationFailure: null);
  }
}
