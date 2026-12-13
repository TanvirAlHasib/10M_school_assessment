import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';

/// Top header bar matching the wireframe: `"Notices"` on the left,
/// `"Mark all read"` action and subtle controls trigger on the right.
class NoticesHeader extends StatelessWidget {
  const NoticesHeader({
    super.key,
    required this.showMarkAllRead,
    required this.canMarkAllRead,
    required this.onMarkAllRead,
    required this.onOpenControls,
  });

  final bool showMarkAllRead;
  final bool canMarkAllRead;
  final VoidCallback onMarkAllRead;
  final VoidCallback onOpenControls;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        tokens.spaceLg,
        tokens.spaceMd,
        tokens.spaceSm,
        tokens.spaceSm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              LocaleKeys.noticesTitle.tr(),
              style: textTheme.headlineSmall,
            ),
          ),
          if (showMarkAllRead)
            TextButton(
              onPressed: canMarkAllRead ? onMarkAllRead : null,
              style: TextButton.styleFrom(
                foregroundColor: tokens.primary,
                disabledForegroundColor: tokens.inkMuted,
                padding: EdgeInsets.symmetric(
                  horizontal: tokens.spaceSm,
                  vertical: tokens.spaceXs,
                ),
              ),
              child: Text(
                LocaleKeys.markAllRead.tr(),
                style: textTheme.labelLarge?.copyWith(
                  color: canMarkAllRead ? tokens.primary : tokens.inkMuted,
                ),
              ),
            ),
          IconButton(
            onPressed: onOpenControls,
            tooltip: LocaleKeys.accessibilityControls.tr(),
            icon: Icon(
              Icons.tune_rounded,
              color: tokens.inkSecondary,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
