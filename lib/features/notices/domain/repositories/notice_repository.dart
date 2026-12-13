import 'package:notice_101/features/notices/domain/entities/notice.dart';

/// Abstraction for fetching notices and persisting read-state mutations.
abstract interface class NoticeRepository {
  /// Fetches notices from the API, optionally filtering to unread items only.
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  /// Marks the notice with [id] as read.
  Future<void> markAsRead(String id);

  /// Marks the notice with [id] as unread.
  Future<void> markAsUnread(String id);

  /// Marks all notices as read and returns the count updated.
  Future<int> markAllAsRead();

  /// Resets both local storage and mock API state back to starter flags.
  Future<void> resetReadState();
}
