import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';

/// Friendly error view matching the wireframe with a Retry button.
class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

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
                color: tokens.errorTint,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 40,
                color: tokens.error,
              ),
            ),
            SizedBox(height: tokens.spaceLg),
            Text(
              LocaleKeys.errorTitle.tr(),
              textAlign: TextAlign.center,
              style: textTheme.titleMedium,
            ),
            SizedBox(height: tokens.spaceSm),
            Text(
              LocaleKeys.errorSubtitle.tr(),
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: tokens.inkMuted),
            ),
            SizedBox(height: tokens.spaceLg),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: tokens.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: tokens.spaceXl,
                  vertical: tokens.spaceMd,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(tokens.buttonRadius),
                ),
              ),
              child: Text(LocaleKeys.retry.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
