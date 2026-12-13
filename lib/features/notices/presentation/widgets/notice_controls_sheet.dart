import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/debug/mock_behavior_controller.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';
import 'package:notice_101/core/theme/theme_mode_provider.dart';

/// Modal bottom sheet exposing language switching (EN / BN), theme mode
/// (Light / Dark / System), and deterministic mock API controls.
class NoticeControlsSheet extends ConsumerWidget {
  const NoticeControlsSheet({
    super.key,
    required this.onResetMockState,
    required this.onApplyEmptySimulation,
  });

  final Future<void> Function() onResetMockState;
  final Future<void> Function() onApplyEmptySimulation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;
    final currentLocale = context.locale;
    final themeMode = ref.watch(appThemeModeProvider);
    final mockState = ref.watch(mockBehaviorControllerProvider);
    final mockNotifier = ref.read(mockBehaviorControllerProvider.notifier);

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          tokens.spaceLg,
          tokens.spaceSm,
          tokens.spaceLg,
          tokens.spaceXl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: EdgeInsets.only(bottom: tokens.spaceMd),
                decoration: BoxDecoration(
                  color: tokens.borderSubtle,
                  borderRadius: BorderRadius.circular(tokens.spaceXs),
                ),
              ),
            ),
            Text(
              LocaleKeys.preferencesTitle.tr(),
              style: textTheme.titleMedium,
            ),
            SizedBox(height: tokens.spaceLg),
            Text(
              LocaleKeys.languageLabel.tr(),
              style: textTheme.labelMedium?.copyWith(
                color: tokens.inkSecondary,
              ),
            ),
            SizedBox(height: tokens.spaceSm),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(
                  value: 'en',
                  label: Text(LocaleKeys.languageEnglish.tr()),
                ),
                ButtonSegment(
                  value: 'bn',
                  label: Text(LocaleKeys.languageBangla.tr()),
                ),
              ],
              selected: {currentLocale.languageCode},
              onSelectionChanged: (selection) {
                final code = selection.first;
                context.setLocale(Locale(code));
              },
            ),
            SizedBox(height: tokens.spaceLg),
            Text(
              LocaleKeys.themeLabel.tr(),
              style: textTheme.labelMedium?.copyWith(
                color: tokens.inkSecondary,
              ),
            ),
            SizedBox(height: tokens.spaceSm),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text(LocaleKeys.themeSystem.tr()),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text(LocaleKeys.themeLight.tr()),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text(LocaleKeys.themeDark.tr()),
                ),
              ],
              selected: {themeMode},
              onSelectionChanged: (selection) {
                ref
                    .read(appThemeModeProvider.notifier)
                    .setThemeMode(selection.first);
              },
            ),
            SizedBox(height: tokens.spaceLg),
            Divider(color: tokens.borderSubtle),
            SizedBox(height: tokens.spaceSm),
            Text(
              LocaleKeys.debugSectionTitle.tr(),
              style: textTheme.titleMedium,
            ),
            SizedBox(height: tokens.spaceXs),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugFailNextLoad.tr()),
              subtitle: Text(LocaleKeys.debugFailNextLoadDesc.tr()),
              value: mockState.failNextLoad,
              activeTrackColor: tokens.primary,
              onChanged: mockNotifier.setFailNextLoad,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugFailNextSave.tr()),
              subtitle: Text(LocaleKeys.debugFailNextSaveDesc.tr()),
              value: mockState.failNextSave,
              activeTrackColor: tokens.primary,
              onChanged: mockNotifier.setFailNextSave,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugEmptyResponse.tr()),
              subtitle: Text(LocaleKeys.debugEmptyResponseDesc.tr()),
              value: mockState.simulateEmptyList,
              activeTrackColor: tokens.primary,
              onChanged: (value) async {
                mockNotifier.setSimulateEmptyList(value);
                Navigator.of(context).pop();
                await onApplyEmptySimulation();
              },
            ),
            SizedBox(height: tokens.spaceSm),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () async {
                  Navigator.of(context).pop();
                  await onResetMockState();
                },
                icon: const Icon(Icons.restart_alt_rounded, size: 18),
                label: Text(LocaleKeys.debugResetMock.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
