import 'package:material_ui/material_ui.dart';

/// Custom design tokens for colors, spacing, and radii used across Notice 101.
///
/// Follows the brief's calm, scannable palette (`#0891B2`, `#E6F6FA`, `#0F2530`,
/// `#E5484D`) in both light and dark themes.
@immutable
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  const AppThemeTokens({
    required this.primary,
    required this.primaryTint,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.surfaceBackground,
    required this.surfaceCard,
    required this.surfaceCardRead,
    required this.surfaceChip,
    required this.iconBoxUnread,
    required this.iconBoxRead,
    required this.iconUnread,
    required this.iconRead,
    required this.borderSubtle,
    required this.borderUnread,
    required this.error,
    required this.errorTint,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarSurface,
    required this.snackbarText,
    required this.snackbarAction,
    required this.spaceXs,
    required this.spaceSm,
    required this.spaceMd,
    required this.spaceLg,
    required this.spaceXl,
    required this.cardRadius,
    required this.chipRadius,
    required this.iconBoxRadius,
    required this.buttonRadius,
  });

  final Color primary;
  final Color primaryTint;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color surfaceBackground;
  final Color surfaceCard;
  final Color surfaceCardRead;
  final Color surfaceChip;
  final Color iconBoxUnread;
  final Color iconBoxRead;
  final Color iconUnread;
  final Color iconRead;
  final Color borderSubtle;
  final Color borderUnread;
  final Color error;
  final Color errorTint;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarSurface;
  final Color snackbarText;
  final Color snackbarAction;

  final double spaceXs;
  final double spaceSm;
  final double spaceMd;
  final double spaceLg;
  final double spaceXl;

  final double cardRadius;
  final double chipRadius;
  final double iconBoxRadius;
  final double buttonRadius;

  static const light = AppThemeTokens(
    primary: Color(0xFF0891B2),
    primaryTint: Color(0xFFE6F6FA),
    inkPrimary: Color(0xFF0F2530),
    inkSecondary: Color(0xFF475569),
    inkMuted: Color(0xFF8A99A8),
    surfaceBackground: Color(0xFFFFFFFF),
    surfaceCard: Color(0xFFFFFFFF),
    surfaceCardRead: Color(0xFFFAFBFD),
    surfaceChip: Color(0xFFFFFFFF),
    iconBoxUnread: Color(0xFFE6F6FA),
    iconBoxRead: Color(0xFFF1F5F9),
    iconUnread: Color(0xFF0F2530),
    iconRead: Color(0xFFB0BEC5),
    borderSubtle: Color(0xFFE6ECF2),
    borderUnread: Color(0xFFD0EAF1),
    error: Color(0xFFE5484D),
    errorTint: Color(0xFFFDECEC),
    skeletonBase: Color(0xFFE2E8F0),
    skeletonHighlight: Color(0xFFF1F5F9),
    snackbarSurface: Color(0xFF1E293B),
    snackbarText: Color(0xFFFFFFFF),
    snackbarAction: Color(0xFF22D3EE),
    spaceXs: 4,
    spaceSm: 8,
    spaceMd: 12,
    spaceLg: 16,
    spaceXl: 24,
    cardRadius: 14,
    chipRadius: 20,
    iconBoxRadius: 10,
    buttonRadius: 24,
  );

  static const dark = AppThemeTokens(
    primary: Color(0xFF22B8CF),
    primaryTint: Color(0xFF103744),
    inkPrimary: Color(0xFFF1F5F9),
    inkSecondary: Color(0xFFCBD5E1),
    inkMuted: Color(0xFF64748B),
    surfaceBackground: Color(0xFF0B161E),
    surfaceCard: Color(0xFF12232F),
    surfaceCardRead: Color(0xFF0F1D27),
    surfaceChip: Color(0xFF12232F),
    iconBoxUnread: Color(0xFF133B49),
    iconBoxRead: Color(0xFF172835),
    iconUnread: Color(0xFFE6F6FA),
    iconRead: Color(0xFF526675),
    borderSubtle: Color(0xFF1E3240),
    borderUnread: Color(0xFF1B4D5E),
    error: Color(0xFFF06569),
    errorTint: Color(0xFF3A1B1E),
    skeletonBase: Color(0xFF1B2E3B),
    skeletonHighlight: Color(0xFF243B4B),
    snackbarSurface: Color(0xFF1E293B),
    snackbarText: Color(0xFFF8FAFC),
    snackbarAction: Color(0xFF38BDF8),
    spaceXs: 4,
    spaceSm: 8,
    spaceMd: 12,
    spaceLg: 16,
    spaceXl: 24,
    cardRadius: 14,
    chipRadius: 20,
    iconBoxRadius: 10,
    buttonRadius: 24,
  );

  @override
  AppThemeTokens copyWith({
    Color? primary,
    Color? primaryTint,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkMuted,
    Color? surfaceBackground,
    Color? surfaceCard,
    Color? surfaceCardRead,
    Color? surfaceChip,
    Color? iconBoxUnread,
    Color? iconBoxRead,
    Color? iconUnread,
    Color? iconRead,
    Color? borderSubtle,
    Color? borderUnread,
    Color? error,
    Color? errorTint,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarSurface,
    Color? snackbarText,
    Color? snackbarAction,
    double? spaceXs,
    double? spaceSm,
    double? spaceMd,
    double? spaceLg,
    double? spaceXl,
    double? cardRadius,
    double? chipRadius,
    double? iconBoxRadius,
    double? buttonRadius,
  }) {
    return AppThemeTokens(
      primary: primary ?? this.primary,
      primaryTint: primaryTint ?? this.primaryTint,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkMuted: inkMuted ?? this.inkMuted,
      surfaceBackground: surfaceBackground ?? this.surfaceBackground,
      surfaceCard: surfaceCard ?? this.surfaceCard,
      surfaceCardRead: surfaceCardRead ?? this.surfaceCardRead,
      surfaceChip: surfaceChip ?? this.surfaceChip,
      iconBoxUnread: iconBoxUnread ?? this.iconBoxUnread,
      iconBoxRead: iconBoxRead ?? this.iconBoxRead,
      iconUnread: iconUnread ?? this.iconUnread,
      iconRead: iconRead ?? this.iconRead,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderUnread: borderUnread ?? this.borderUnread,
      error: error ?? this.error,
      errorTint: errorTint ?? this.errorTint,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarSurface: snackbarSurface ?? this.snackbarSurface,
      snackbarText: snackbarText ?? this.snackbarText,
      snackbarAction: snackbarAction ?? this.snackbarAction,
      spaceXs: spaceXs ?? this.spaceXs,
      spaceSm: spaceSm ?? this.spaceSm,
      spaceMd: spaceMd ?? this.spaceMd,
      spaceLg: spaceLg ?? this.spaceLg,
      spaceXl: spaceXl ?? this.spaceXl,
      cardRadius: cardRadius ?? this.cardRadius,
      chipRadius: chipRadius ?? this.chipRadius,
      iconBoxRadius: iconBoxRadius ?? this.iconBoxRadius,
      buttonRadius: buttonRadius ?? this.buttonRadius,
    );
  }

  @override
  AppThemeTokens lerp(ThemeExtension<AppThemeTokens>? other, double t) {
    if (other is! AppThemeTokens) {
      return this;
    }
    return AppThemeTokens(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primaryTint: Color.lerp(primaryTint, other.primaryTint, t) ?? primaryTint,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t) ?? inkPrimary,
      inkSecondary:
          Color.lerp(inkSecondary, other.inkSecondary, t) ?? inkSecondary,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t) ?? inkMuted,
      surfaceBackground:
          Color.lerp(surfaceBackground, other.surfaceBackground, t) ??
          surfaceBackground,
      surfaceCard: Color.lerp(surfaceCard, other.surfaceCard, t) ?? surfaceCard,
      surfaceCardRead:
          Color.lerp(surfaceCardRead, other.surfaceCardRead, t) ??
          surfaceCardRead,
      surfaceChip: Color.lerp(surfaceChip, other.surfaceChip, t) ?? surfaceChip,
      iconBoxUnread:
          Color.lerp(iconBoxUnread, other.iconBoxUnread, t) ?? iconBoxUnread,
      iconBoxRead: Color.lerp(iconBoxRead, other.iconBoxRead, t) ?? iconBoxRead,
      iconUnread: Color.lerp(iconUnread, other.iconUnread, t) ?? iconUnread,
      iconRead: Color.lerp(iconRead, other.iconRead, t) ?? iconRead,
      borderSubtle:
          Color.lerp(borderSubtle, other.borderSubtle, t) ?? borderSubtle,
      borderUnread:
          Color.lerp(borderUnread, other.borderUnread, t) ?? borderUnread,
      error: Color.lerp(error, other.error, t) ?? error,
      errorTint: Color.lerp(errorTint, other.errorTint, t) ?? errorTint,
      skeletonBase:
          Color.lerp(skeletonBase, other.skeletonBase, t) ?? skeletonBase,
      skeletonHighlight:
          Color.lerp(skeletonHighlight, other.skeletonHighlight, t) ??
          skeletonHighlight,
      snackbarSurface:
          Color.lerp(snackbarSurface, other.snackbarSurface, t) ??
          snackbarSurface,
      snackbarText:
          Color.lerp(snackbarText, other.snackbarText, t) ?? snackbarText,
      snackbarAction:
          Color.lerp(snackbarAction, other.snackbarAction, t) ?? snackbarAction,
      spaceXs: spaceXs,
      spaceSm: spaceSm,
      spaceMd: spaceMd,
      spaceLg: spaceLg,
      spaceXl: spaceXl,
      cardRadius: cardRadius,
      chipRadius: chipRadius,
      iconBoxRadius: iconBoxRadius,
      buttonRadius: buttonRadius,
    );
  }
}

/// Convenience accessor for [AppThemeTokens] on [BuildContext].
extension AppThemeContextX on BuildContext {
  AppThemeTokens get tokens =>
      Theme.of(this).extension<AppThemeTokens>() ?? AppThemeTokens.light;
}
