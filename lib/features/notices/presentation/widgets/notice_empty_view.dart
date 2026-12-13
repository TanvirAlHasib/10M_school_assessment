import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';

/// Empty state view supporting both `"No notices yet"` and the unread filter's
/// `"You're all caught up"` view.
class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({super.key, required this.isUnreadFilterEmpty});

  final bool isUnreadFilterEmpty;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

    final title = isUnreadFilterEmpty
        ? LocaleKeys.unreadEmptyTitle.tr()
        : LocaleKeys.emptyTitle.tr();
    final subtitle = isUnreadFilterEmpty
        ? LocaleKeys.unreadEmptySubtitle.tr()
        : LocaleKeys.emptySubtitle.tr();

    return Center(
      child: Padding(
        padding: EdgeInsets.all(tokens.spaceXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: tokens.primaryTint,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isUnreadFilterEmpty
                    ? Icons.mark_email_read_outlined
                    : Icons.campaign_rounded,
                size: 38,
                color: tokens.primary,
              ),
            ),
            SizedBox(height: tokens.spaceLg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.titleMedium,
            ),
            SizedBox(height: tokens.spaceSm),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: tokens.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}
