import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'localization/app_localizations.dart';
import 'providers/settings_provider.dart';
import 'screens/splash_screen.dart';
import 'themes/app_theme.dart';

class SafelyApp extends StatelessWidget {
  const SafelyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SAFELY',
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: settings.themeMode,
      home: const SplashScreen(),
    );
  }
}
