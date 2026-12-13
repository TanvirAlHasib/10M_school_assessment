import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_controls_sheet.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_empty_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_error_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_header.dart';
import 'package:url_launcher/url_launcher.dart';

/// Single-screen Notice 101 board supporting loading skeletons, empty/unread
/// states, friendly error retry, filter chips, in-place expansion, and
/// optimistic mark-as-read with rollback.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<NoticesViewState>>(noticesControllerProvider, (
      previous,
      next,
    ) {
      final prevFeedback = previous?.asData?.value.feedback;
      final nextFeedback = next.asData?.value.feedback;
      if (nextFeedback != null && nextFeedback != prevFeedback) {
        _showFeedbackSnackBar(context, ref, nextFeedback);
      }
    });

    final noticesAsync = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final viewState = noticesAsync.asData?.value;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NoticesHeader(
              showMarkAllRead:
                  viewState != null && viewState.notices.isNotEmpty,
              canMarkAllRead:
                  viewState != null &&
                  viewState.unreadCount > 0 &&
                  !viewState.isMarkingAllRead,
              onMarkAllRead: controller.markAllAsRead,
              onOpenControls: () => _openControlsSheet(context, controller),
            ),
            if (viewState != null && viewState.notices.isNotEmpty)
              NoticeFilterBar(
                activeFilter: viewState.activeFilter,
                unreadCount: viewState.unreadCount,
                onSelectFilter: controller.selectFilter,
              ),
            Expanded(
              child: noticesAsync.when(
                loading: () => const NoticeSkeletonList(),
                error: (_, _) => NoticeErrorView(
                  onRetry: () => controller.refresh(showSkeleton: true),
                ),
                data: (data) => _NoticesContent(
                  data: data,
                  onRefresh: () => controller.refresh(),
                  onTapNotice: controller.toggleNoticeExpanded,
                  onSwipeToggleRead: controller.swipeToggleRead,
                  onOpenAttachment: (url) => _launchAttachment(context, url),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openControlsSheet(BuildContext context, NoticesController controller) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => NoticeControlsSheet(
        onApplyEmptySimulation: () => controller.refresh(showSkeleton: true),
        onResetMockState: () async {
          await controller.resetDemoState();
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(LocaleKeys.debugResetDone.tr())),
              );
          }
        },
      ),
    );
  }

  void _showFeedbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeActionFeedback feedback,
  ) {
    final controller = ref.read(noticesControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();

    final snackBar = switch (feedback) {
      SaveReadFailedFeedback(:final noticeId) => SnackBar(
        content: Text(LocaleKeys.saveFailedMessage.tr()),
        action: SnackBarAction(
          label: LocaleKeys.retryUpper.tr(),
          onPressed: () => controller.retryMarkAsRead(noticeId),
        ),
      ),
      SaveUnreadFailedFeedback(:final noticeId) => SnackBar(
        content: Text(LocaleKeys.unreadFailedMessage.tr()),
        action: SnackBarAction(
          label: LocaleKeys.retryUpper.tr(),
          onPressed: () => controller.retryMarkAsUnread(noticeId),
        ),
      ),
      MarkAllFailedFeedback() => SnackBar(
        content: Text(LocaleKeys.saveAllFailedMessage.tr()),
        action: SnackBarAction(
          label: LocaleKeys.retryUpper.tr(),
          onPressed: controller.markAllAsRead,
        ),
      ),
      SwipeCompletedFeedback(:final noticeId, :final markedAsRead) => SnackBar(
        content: Text(
          markedAsRead
              ? LocaleKeys.markedAsRead.tr()
              : LocaleKeys.markedAsUnread.tr(),
        ),
        action: SnackBarAction(
          label: LocaleKeys.undo.tr(),
          onPressed: () => controller.undoSwipe(noticeId, !markedAsRead),
        ),
      ),
    };

    messenger.showSnackBar(snackBar);
  }

  Future<void> _launchAttachment(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      _showAttachmentError(context);
      return;
    }
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        _showAttachmentError(context);
      }
    } on Exception {
      if (context.mounted) {
        _showAttachmentError(context);
      }
    }
  }

  void _showAttachmentError(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(LocaleKeys.attachmentOpenFailed.tr())),
      );
  }
}

class _NoticesContent extends StatelessWidget {
  const _NoticesContent({
    required this.data,
    required this.onRefresh,
    required this.onTapNotice,
    required this.onSwipeToggleRead,
    required this.onOpenAttachment,
  });

  final NoticesViewState data;
  final Future<void> Function() onRefresh;
  final ValueChanged<Notice> onTapNotice;
  final ValueChanged<Notice> onSwipeToggleRead;
  final ValueChanged<String> onOpenAttachment;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final visible = data.visibleNotices;

    return RefreshIndicator(
      color: tokens.primary,
      onRefresh: onRefresh,
      child: visible.isEmpty
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: NoticeEmptyView(
                    isUnreadFilterEmpty:
                        data.notices.isNotEmpty &&
                        data.activeFilter == NoticeFilter.unread,
                  ),
                ),
              ),
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                tokens.spaceLg,
                tokens.spaceXs,
                tokens.spaceLg,
                tokens.spaceXl,
              ),
              itemCount: visible.length,
              separatorBuilder: (_, _) => SizedBox(height: tokens.spaceMd),
              itemBuilder: (context, index) {
                final notice = visible[index];
                return NoticeCard(
                  notice: notice,
                  isExpanded: data.expandedIds.contains(notice.id),
                  onTap: () => onTapNotice(notice),
                  onSwipeToggleRead: () => onSwipeToggleRead(notice),
                  onOpenAttachment: onOpenAttachment,
                );
              },
            ),
    );
  }
}
