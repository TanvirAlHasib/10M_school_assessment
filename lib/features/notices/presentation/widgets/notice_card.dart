import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

/// Notice card that visually emphasizes unread notices without relying on color
/// alone, expands in place on tap, and supports swipe-to-toggle read state.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onOpenAttachment,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String> onOpenAttachment;

  String _categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => LocaleKeys.categoryExams.tr(),
      NoticeCategory.classes => LocaleKeys.categoryClasses.tr(),
      NoticeCategory.general => LocaleKeys.categoryGeneral.tr(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;
    final languageCode = context.locale.languageCode;
    final isUnread = !notice.isRead;
    final title = notice.titleForLocale(languageCode);
    final body = notice.bodyForLocale(languageCode);
    final subtitle =
        '${notice.formattedTime} · ${_categoryLabel(notice.category)}';

    return Semantics(
      button: true,
      label:
          '${isUnread ? LocaleKeys.accessibilityUnread.tr() : LocaleKeys.accessibilityRead.tr()}, $title',
      child: Dismissible(
        key: ValueKey('dismiss_${notice.id}'),
        direction: DismissDirection.horizontal,
        confirmDismiss: (_) async {
          onSwipeToggleRead();
          return false;
        },
        background: _SwipeActionBackground(
          alignment: Alignment.centerLeft,
          isUnread: isUnread,
        ),
        secondaryBackground: _SwipeActionBackground(
          alignment: Alignment.centerRight,
          isUnread: isUnread,
        ),
        child: Material(
          color: isUnread ? tokens.surfaceCard : tokens.surfaceCardRead,
          borderRadius: BorderRadius.circular(tokens.cardRadius),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(tokens.cardRadius),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.all(tokens.spaceLg - 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(tokens.cardRadius),
                border: Border.all(
                  color: isUnread ? tokens.borderUnread : tokens.borderSubtle,
                  width: isUnread ? 1.2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isUnread
                              ? tokens.iconBoxUnread
                              : tokens.iconBoxRead,
                          borderRadius: BorderRadius.circular(
                            tokens.iconBoxRadius,
                          ),
                        ),
                        child: Icon(
                          Icons.campaign_rounded,
                          size: 22,
                          color: isUnread ? tokens.iconUnread : tokens.iconRead,
                        ),
                      ),
                      SizedBox(width: tokens.spaceMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: textTheme.titleMedium?.copyWith(
                                color: isUnread
                                    ? tokens.inkPrimary
                                    : tokens.inkMuted,
                                fontWeight: isUnread
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: tokens.spaceXs),
                            Text(
                              subtitle,
                              style: textTheme.bodySmall?.copyWith(
                                color: isUnread
                                    ? tokens.inkSecondary
                                    : tokens.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isUnread) ...[
                        SizedBox(width: tokens.spaceSm),
                        _UnreadBadge(label: LocaleKeys.badgeNew.tr()),
                      ],
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topLeft,
                    child: isExpanded
                        ? Padding(
                            padding: EdgeInsets.only(
                              top: tokens.spaceMd,
                              left: 44 + tokens.spaceMd,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(height: 1, color: tokens.borderSubtle),
                                SizedBox(height: tokens.spaceMd),
                                Text(
                                  body,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: tokens.inkPrimary,
                                  ),
                                ),
                                if (notice.attachmentUrl != null) ...[
                                  SizedBox(height: tokens.spaceMd),
                                  _AttachmentChip(
                                    onTap: () =>
                                        onOpenAttachment(notice.attachmentUrl!),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Padding(
      padding: EdgeInsets.only(top: tokens.spaceXs / 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: tokens.primary,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: tokens.spaceXs + 1),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: tokens.primary, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Material(
      color: tokens.primaryTint,
      borderRadius: BorderRadius.circular(tokens.chipRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(tokens.chipRadius),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: tokens.spaceMd,
            vertical: tokens.spaceSm - 2,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.link_rounded, size: 16, color: tokens.primary),
              SizedBox(width: tokens.spaceXs + 2),
              Text(
                LocaleKeys.openAttachment.tr(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: tokens.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.alignment,
    required this.isUnread,
  });

  final Alignment alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final label = isUnread
        ? LocaleKeys.swipeMarkRead.tr()
        : LocaleKeys.swipeMarkUnread.tr();

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: tokens.spaceLg),
      decoration: BoxDecoration(
        color: tokens.primaryTint,
        borderRadius: BorderRadius.circular(tokens.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUnread
                ? Icons.mark_email_read_outlined
                : Icons.mark_email_unread_outlined,
            size: 18,
            color: tokens.primary,
          ),
          SizedBox(width: tokens.spaceSm),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: tokens.primary, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
