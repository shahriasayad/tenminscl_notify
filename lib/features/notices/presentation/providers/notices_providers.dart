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

  return noticesAsync.whenData((notices) {
    if (filter == NoticeFilter.unread) {
      return notices.where((notice) => !notice.isRead).toList();
    }
    return notices;
  });
}

@riverpod
int unreadNoticeCount(Ref ref) {
  final notices = ref.watch(noticesProvider).value;
  if (notices == null) return 0;
  return notices.where((notice) => !notice.isRead).length;
}
