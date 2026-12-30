import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';

import 'emergency_screen.dart';
import 'info_screens.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsProvider>();
    final content = context.watch<ContentProvider>();
    final lang = settings.locale.languageCode;
    final progress = content.progress;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: RefreshIndicator(
        onRefresh: () => context.read<ContentProvider>().refreshProgress(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l10n.yourProgress, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  if (progress == null)
                    Text(l10n.loadingProgress)
                  else ...[
                    Text(l10n.progressPercent(progress.overallPercentage.round()), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: progress.overallPercentage / 100),
                    const SizedBox(height: 12),
                    Wrap(spacing: 12, runSpacing: 12, children: [
                      _StatChip(label: l10n.topicsCompleted, value: '${progress.topicsCompleted}/${progress.totalTopics}'),
                      _StatChip(label: l10n.quizzesAttempted, value: '${progress.quizzesAttempted}'),
                      _StatChip(label: l10n.bestQuizScore, value: '${progress.bestPercentage.round()}%'),
                    ]),
                  ],
                ]),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(children: [
                ListTile(leading: const Icon(Icons.settings_rounded), title: Text(l10n.settings)),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.language_rounded),
                  title: Text(l10n.language),
                  subtitle: Text(lang == 'ta' ? l10n.tamil : l10n.english),
                  trailing: DropdownButton<String>(
                    value: lang,
                    underline: const SizedBox.shrink(),
                    items: [
                      DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                      DropdownMenuItem(value: 'ta', child: Text(l10n.tamil)),
                    ],
                    onChanged: (v) {
                      if (v == null) return;
                      context.read<SettingsProvider>().setLocale(Locale(v));
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.languageChanged)));
                    },
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: Text(l10n.theme),
                  subtitle: Text(_themeLabel(context, settings.themeMode)),
                  trailing: DropdownButton<String>(
                    value: _themeValue(settings.themeMode),
                    underline: const SizedBox.shrink(),
                    items: [
                      DropdownMenuItem(value: 'system', child: Text(l10n.systemTheme)),
                      DropdownMenuItem(value: 'light', child: Text(l10n.lightTheme)),
                      DropdownMenuItem(value: 'dark', child: Text(l10n.darkTheme)),
                    ],
                    onChanged: (mode) {
                      if (mode == null) return;
                      context.read<SettingsProvider>().setThemeMode(_themeModeFromValue(mode));
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.themeChanged)));
                    },
                  ),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_active_outlined),
                  title: Text(l10n.notifications),
                  subtitle: Text(l10n.notificationsSubtitle),
                  value: settings.notificationsEnabled,
                  onChanged: (v) async {
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      final ok = await context.read<SettingsProvider>().setNotificationsEnabled(
                            v,
                            title: l10n.notificationTitle,
                            body: l10n.notificationBodyDefault,
                          );
                      if (!context.mounted) return;
                      messenger.showSnackBar(SnackBar(content: Text(ok ? (v ? l10n.notificationsEnabled : l10n.notificationsDisabled) : l10n.notificationPermissionDenied)));
                    } catch (_) {
                      messenger.showSnackBar(SnackBar(content: Text(l10n.noNotificationsSupported)));
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.notification_add_outlined),
                  title: Text(l10n.testNotification),
                  onTap: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      await context.read<SettingsProvider>().sendTestNotification(
                            title: l10n.notificationTitle,
                            body: l10n.notificationBodyDefault,
                          );
                      messenger.showSnackBar(SnackBar(content: Text(l10n.testNotificationSent)));
                    } catch (e) {
                      messenger.showSnackBar(SnackBar(content: Text(l10n.notificationPermissionDenied)));
                    }
                  },
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(children: [
                ListTile(
                  leading: const Icon(Icons.emergency_share_outlined),
                  title: Text(l10n.emergencyHelp),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyScreen())),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text(l10n.aboutSafely),
                  subtitle: Text(l10n.aboutSummary),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen())),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: Text(l10n.privacyPolicy),
                  subtitle: Text(l10n.privacySummary),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyScreen())),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.gavel_outlined),
                  title: Text(l10n.educationalDisclaimer),
                  subtitle: Text(l10n.disclaimerSummary),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DisclaimerScreen())),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l10n.appInfo, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(l10n.versionLabel('1.0.0+1')),
                  const SizedBox(height: 4),
                  Text(l10n.offlineReady),
                  const SizedBox(height: 4),
                  Text(l10n.offlineReadyBody, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _themeValue(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  static ThemeMode _themeModeFromValue(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static String _themeLabel(BuildContext context, ThemeMode mode) {
    final l10n = AppLocalizations.of(context);
    switch (mode) {
      case ThemeMode.light:
        return l10n.lightTheme;
      case ThemeMode.dark:
        return l10n.darkTheme;
      case ThemeMode.system:
        return l10n.systemTheme;
    }
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }
}
