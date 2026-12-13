/// Domain-level failures surfaced to the presentation layer without leaking raw
/// transport or parsing exceptions.
sealed class NoticeFailure implements Exception {
  const NoticeFailure();
}

/// Failure thrown when loading notices fails.
final class NoticeLoadFailure extends NoticeFailure {
  const NoticeLoadFailure();
}

/// Failure thrown when persisting a read/unread state change fails.
final class NoticeSaveFailure extends NoticeFailure {
  const NoticeSaveFailure();
}
