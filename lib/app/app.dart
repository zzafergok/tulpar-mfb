import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../core/localization/locale_controller.dart';
import '../core/providers/update_provider.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_mode_controller.dart';
import 'router/app_router.dart';
import 'screens/force_update_screen.dart';

class FlutterTemplateApp extends ConsumerWidget {
  const FlutterTemplateApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    final locale = ref.watch(localeControllerProvider);
    final router = ref.watch(goRouterProvider);
    final updateStatus = ref.watch(updateStatusProvider);

    return updateStatus.when(
      data: (status) {
        if (status.isUpdateRequired) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeMode,
            locale: locale,
            supportedLocales: AppLocaleSupport.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: ForceUpdateScreen(storeUrl: status.storeUrl ?? ''),
          );
        }

        return MaterialApp.router(
          onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: themeMode,
          locale: locale,
          supportedLocales: AppLocaleSupport.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          routerConfig: router,
        );
      },
      loading: () => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: themeMode,
        locale: locale,
        supportedLocales: AppLocaleSupport.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      error: (_, __) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: themeMode,
        locale: locale,
        supportedLocales: AppLocaleSupport.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    );
  }
}
