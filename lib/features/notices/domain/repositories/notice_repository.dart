import '../entities/notice.dart';

/// Contract for fetching notices and updating their read state.
abstract interface class NoticeRepository {
  /// Returns all notices, or only unread notices when [unreadOnly] is true.
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  /// Marks the notice with [id] as read and returns the updated [Notice].
  Future<Notice> markAsRead(String id);

  /// Marks all unread notices as read and returns the count updated.
  Future<int> markAllAsRead();

  /// Schedules a one-shot failure for the next load operation (debug helper).
  void scheduleNextLoadFailure();

  /// Schedules a one-shot failure for the next save operation (debug helper).
  void scheduleNextSaveFailure();
}
