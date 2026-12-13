import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/providers/notice_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

/// One-shot UI feedback events emitted by [NoticesController] for snackbars.
@freezed
sealed class NoticeActionFeedback with _$NoticeActionFeedback {
  const factory NoticeActionFeedback.saveReadFailed({
    required int eventId,
    required String noticeId,
  }) = SaveReadFailedFeedback;

  const factory NoticeActionFeedback.saveUnreadFailed({
    required int eventId,
    required String noticeId,
  }) = SaveUnreadFailedFeedback;

  const factory NoticeActionFeedback.markAllFailed({required int eventId}) =
      MarkAllFailedFeedback;

  const factory NoticeActionFeedback.swipeCompleted({
    required int eventId,
    required String noticeId,
    required bool markedAsRead,
  }) = SwipeCompletedFeedback;
}

/// Complete presentation state for the single-screen Notices board.
@freezed
abstract class NoticesViewState with _$NoticesViewState {
  const NoticesViewState._();

  const factory NoticesViewState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> savingIds,
    @Default(false) bool isMarkingAllRead,
    NoticeActionFeedback? feedback,
  }) = _NoticesViewState;

  /// Total unread notices across all categories.
  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  /// Notices visible under [activeFilter].
  List<Notice> get visibleNotices =>
      notices.where(activeFilter.matches).toList();
}

Duration? _noRetry(int retryCount, Object error) => null;

/// Manages notice loading, filtering, in-place expansion, optimistic
/// read-state updates, double-tap protection, and kind rollback on failure.
@Riverpod(retry: _noRetry)
class NoticesController extends _$NoticesController {
  int _feedbackCounter = 0;

  @override
  Future<NoticesViewState> build() async {
    final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
    return NoticesViewState(notices: notices);
  }

  /// Reloads notices from the repository.
  ///
  /// Set [showSkeleton] to `true` when retrying from an error or resetting demo
  /// state so the loading skeleton is shown.
  Future<void> refresh({bool showSkeleton = false}) async {
    final previous = state.asData?.value;
    if (showSkeleton || previous == null) {
      state = const AsyncLoading();
    }

    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      state = AsyncData(
        NoticesViewState(
          notices: notices,
          activeFilter: previous?.activeFilter ?? NoticeFilter.all,
          expandedIds: previous?.expandedIds ?? const {},
        ),
      );
    } on NoticeFailure catch (failure, stackTrace) {
      if (showSkeleton || previous == null) {
        state = AsyncError(failure, stackTrace);
      } else {
        state = AsyncData(
          previous.copyWith(
            feedback: NoticeActionFeedback.markAllFailed(
              eventId: ++_feedbackCounter,
            ),
          ),
        );
      }
    }
  }

  /// Switches the active filter chip (`All`, `Unread`, or a category).
  void selectFilter(NoticeFilter filter) {
    final current = state.asData?.value;
    if (current == null || current.activeFilter == filter) return;
    state = AsyncData(current.copyWith(activeFilter: filter));
  }

  /// Expands or collapses [notice] in place and optimistically marks it read
  /// on first open.
  Future<void> toggleNoticeExpanded(Notice notice) async {
    final current = state.asData?.value;
    if (current == null) return;

    final nextExpanded = Set<String>.from(current.expandedIds);
    if (!nextExpanded.add(notice.id)) {
      nextExpanded.remove(notice.id);
    }

    if (notice.isRead ||
        current.savingIds.contains(notice.id) ||
        current.isMarkingAllRead) {
      state = AsyncData(current.copyWith(expandedIds: nextExpanded));
      return;
    }

    await _optimisticallySetRead(
      current.copyWith(expandedIds: nextExpanded),
      noticeId: notice.id,
      targetRead: true,
      emitSuccessSwipeFeedback: false,
    );
  }

  /// Retries marking [noticeId] as read after a rollback.
  Future<void> retryMarkAsRead(String noticeId) async {
    final current = state.asData?.value;
    if (current == null) return;
    final target = current.notices.where((n) => n.id == noticeId).firstOrNull;
    if (target == null ||
        target.isRead ||
        current.savingIds.contains(noticeId)) {
      return;
    }

    await _optimisticallySetRead(
      current,
      noticeId: noticeId,
      targetRead: true,
      emitSuccessSwipeFeedback: false,
    );
  }

  /// Retries marking [noticeId] as unread after a rollback.
  Future<void> retryMarkAsUnread(String noticeId) async {
    final current = state.asData?.value;
    if (current == null) return;
    final target = current.notices.where((n) => n.id == noticeId).firstOrNull;
    if (target == null ||
        !target.isRead ||
        current.savingIds.contains(noticeId)) {
      return;
    }

    await _optimisticallySetRead(
      current,
      noticeId: noticeId,
      targetRead: false,
      emitSuccessSwipeFeedback: false,
    );
  }

  /// Toggles read/unread state from a swipe gesture with undo support.
  Future<void> swipeToggleRead(Notice notice) async {
    final current = state.asData?.value;
    if (current == null ||
        current.savingIds.contains(notice.id) ||
        current.isMarkingAllRead) {
      return;
    }

    await _optimisticallySetRead(
      current,
      noticeId: notice.id,
      targetRead: !notice.isRead,
      emitSuccessSwipeFeedback: true,
    );
  }

  /// Reverts a swipe read/unread change when the user taps Undo.
  Future<void> undoSwipe(String noticeId, bool targetRead) async {
    final current = state.asData?.value;
    if (current == null || current.savingIds.contains(noticeId)) return;

    await _optimisticallySetRead(
      current,
      noticeId: noticeId,
      targetRead: targetRead,
      emitSuccessSwipeFeedback: false,
    );
  }

  /// Optimistically marks every unread notice as read, rolling back cleanly if
  /// the mock save fails.
  Future<void> markAllAsRead() async {
    final current = state.asData?.value;
    if (current == null ||
        current.isMarkingAllRead ||
        current.unreadCount == 0) {
      return;
    }

    final previousNotices = current.notices;
    final optimisticNotices = previousNotices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList();

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        isMarkingAllRead: true,
        feedback: null,
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(isMarkingAllRead: false));
    } on NoticeFailure {
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          notices: previousNotices,
          isMarkingAllRead: false,
          feedback: NoticeActionFeedback.markAllFailed(
            eventId: ++_feedbackCounter,
          ),
        ),
      );
    }
  }

  /// Clears local & in-memory mock read flags and reloads notices.
  Future<void> resetDemoState() async {
    await ref.read(noticeRepositoryProvider).resetReadState();
    await refresh(showSkeleton: true);
  }

  Future<void> _optimisticallySetRead(
    NoticesViewState baseState, {
    required String noticeId,
    required bool targetRead,
    required bool emitSuccessSwipeFeedback,
  }) async {
    final savingIds = Set<String>.from(baseState.savingIds)..add(noticeId);
    final optimisticNotices = baseState.notices
        .map((n) => n.id == noticeId ? n.copyWith(isRead: targetRead) : n)
        .toList();

    state = AsyncData(
      baseState.copyWith(
        notices: optimisticNotices,
        savingIds: savingIds,
        feedback: null,
      ),
    );

    try {
      final repository = ref.read(noticeRepositoryProvider);
      if (targetRead) {
        await repository.markAsRead(noticeId);
      } else {
        await repository.markAsUnread(noticeId);
      }

      final latest = state.asData?.value;
      if (latest == null) return;
      final remainingSaving = Set<String>.from(latest.savingIds)
        ..remove(noticeId);
      state = AsyncData(
        latest.copyWith(
          savingIds: remainingSaving,
          feedback: emitSuccessSwipeFeedback
              ? NoticeActionFeedback.swipeCompleted(
                  eventId: ++_feedbackCounter,
                  noticeId: noticeId,
                  markedAsRead: targetRead,
                )
              : null,
        ),
      );
    } on NoticeFailure {
      final latest = state.asData?.value;
      if (latest == null) return;
      final remainingSaving = Set<String>.from(latest.savingIds)
        ..remove(noticeId);
      final rolledBackNotices = latest.notices
          .map((n) => n.id == noticeId ? n.copyWith(isRead: !targetRead) : n)
          .toList();
      state = AsyncData(
        latest.copyWith(
          notices: rolledBackNotices,
          savingIds: remainingSaving,
          feedback: targetRead
              ? NoticeActionFeedback.saveReadFailed(
                  eventId: ++_feedbackCounter,
                  noticeId: noticeId,
                )
              : NoticeActionFeedback.saveUnreadFailed(
                  eventId: ++_feedbackCounter,
                  noticeId: noticeId,
                ),
        ),
      );
    }
  }
}
