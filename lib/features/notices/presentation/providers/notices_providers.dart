import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../state/notices_ui_state.dart';
import 'notices_notifier.dart';
import 'notices_ui_notifier.dart';

part 'notices_providers.g.dart';

@riverpod
AsyncValue<List<Notice>> filteredNotices(Ref ref) {
  final noticesAsync = ref.watch(noticesProvider);
  final filter = ref.watch(noticesUiProvider.select((ui) => ui.filter));
  final expandedId = ref.watch(
    noticesUiProvider.select((ui) => ui.expandedNoticeId),
  );

  return noticesAsync.whenData((notices) {
    return switch (filter) {
      NoticeFilter.all => notices,
      // Keep the notice the user just opened visible: opening marks it read,
      // and it must not vanish from under their finger.
      NoticeFilter.unread =>
        notices.where((n) => !n.isRead || n.id == expandedId).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == 'exams').toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == 'classes').toList(),
      NoticeFilter.general =>
        notices.where((n) => n.category == 'general').toList(),
    };
  });
}

@riverpod
int unreadNoticeCount(Ref ref) {
  final notices = ref.watch(noticesProvider).value;
  if (notices == null) return 0;
  return notices.where((notice) => !notice.isRead).length;
}
