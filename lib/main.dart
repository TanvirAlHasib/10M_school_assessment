import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/router/app_router.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/theme_mode_provider.dart';
import 'package:notice_101/features/notices/data/providers/notice_data_providers.dart';
import 'package:notice_101/features/notices/domain/providers/notice_repository_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWith(
            (ref) => ref.watch(noticeRepositoryImplProvider),
          ),
        ],
        child: const Notice101App(),
      ),
    ),
  );
}

/// Root widget wiring localization, theme mode, and [GoRouter].
class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(appThemeModeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (_) => LocaleKeys.appTitle.tr(),
      localizationsDelegates: [
        ...context.localizationDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
