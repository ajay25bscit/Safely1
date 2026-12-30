import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'database/safety_repository.dart';
import 'providers/content_provider.dart';
import 'providers/settings_provider.dart';
import 'services/dialer_service.dart';
import 'services/notification_service.dart';
import 'services/settings_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settingsService = await SettingsService.create();
  final notificationService = NotificationService();
  await notificationService.initialize();
  final repository = SafetyRepository();

  // Warm DB / seed early (non-blocking for UI but safe).
  try {
    await repository.getCategories();
  } catch (_) {}

  runApp(
    MultiProvider(
      providers: [
        Provider<SafetyRepository>.value(value: repository),
        Provider<DialerService>(create: (_) => DialerService()),
        Provider<NotificationService>.value(value: notificationService),
        ChangeNotifierProvider(create: (_) => SettingsProvider(settingsService, notificationService)..load()),
        ChangeNotifierProvider(create: (_) => ContentProvider(repository)..loadHome()),
      ],
      child: const SafelyApp(),
    ),
  );
}
