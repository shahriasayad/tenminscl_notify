import '../entities/notice.dart';

abstract interface class NoticeRepository {
  /// [unreadOnly] is true.
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  /// Marks the notice with [id] as read and returns the updated [Notice].
  Future<Notice> markAsRead(String id);

  /// Marks the notice with [id] as unread and returns the updated [Notice].
  Future<Notice> markAsUnread(String id);

  /// Marks all unread notices as read and returns the count updated.
  Future<int> markAllAsRead();

  /// Schedules a one-shot failure for the next load operation (debug helper).
  void scheduleNextLoadFailure();

  /// Schedules a one-shot failure for the next save operation (debug helper).
  void scheduleNextSaveFailure();

  void scheduleNextEmptyLoad();
}
