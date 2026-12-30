import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../models/helpline.dart';
import '../providers/settings_provider.dart';
import '../services/dialer_service.dart';
import '../services/helpline_data.dart';
import '../widgets/state_views.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = context.watch<SettingsProvider>().locale.languageCode;
    final sections = <_Section>[
      _Section(l10n.nationalHelplines, HelplineData.byGroup(HelplineGroup.emergency)),
      _Section(l10n.womenHelplines, [...HelplineData.byGroup(HelplineGroup.women), ...HelplineData.byGroup(HelplineGroup.child)]),
      _Section(l10n.cyberHelplines, HelplineData.byGroup(HelplineGroup.cyber)),
      _Section(l10n.supportServices, [...HelplineData.byGroup(HelplineGroup.senior), ...HelplineData.byGroup(HelplineGroup.health), ...HelplineData.byGroup(HelplineGroup.road), ...HelplineData.byGroup(HelplineGroup.consumer)]),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.emergencyHelp)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.red.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.red),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l10n.notEmergencyService, style: const TextStyle(fontWeight: FontWeight.w700))),
                ]),
                const SizedBox(height: 8),
                Text(l10n.emergencyDisclaimer),
                const SizedBox(height: 12),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                  onPressed: () => _confirmAndDial(context, name: '112', number: '112'),
                  icon: const Icon(Icons.call_rounded),
                  label: Text('${l10n.callNow} 112'),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l10n.safetyGuidance, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                _bullet(context, l10n.emergencyGuidance1),
                _bullet(context, l10n.emergencyGuidance2),
                _bullet(context, l10n.emergencyGuidance3),
                _bullet(context, l10n.emergencyGuidance4),
              ]),
            ),
          ),
          const SizedBox(height: 8),
          for (final section in sections) ...[
            const SizedBox(height: 8),
            SectionHeader(title: section.title),
            const SizedBox(height: 8),
            for (final h in section.items) _HelplineCard(helpline: h, lang: lang),
          ],
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.public_rounded),
              title: Text(l10n.cyberCrimePortal),
              subtitle: const Text('https://cybercrime.gov.in'),
              trailing: TextButton(
                onPressed: () async {
                  final ok = await context.read<DialerService>().openUrl(HelplineData.cyberPortalUrl);
                  if (!ok && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).couldNotOpenLink)));
                  }
                },
                child: Text(l10n.visitWebsite),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _bullet(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Padding(padding: EdgeInsets.only(top: 3), child: Icon(Icons.check_circle_rounded, size: 18)),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
      ]),
    );
  }

  static Future<void> _confirmAndDial(BuildContext context, {required String name, required String number}) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.callHelpline(name)),
        content: Text('${l10n.helplineNumber(number)}\n\n${l10n.notEmergencyService}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.callNow)),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final ok = await context.read<DialerService>().dialNumber(number);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.callFailed)));
    }
  }
}

class _Section {
  const _Section(this.title, this.items);
  final String title;
  final List<Helpline> items;
}

class _HelplineCard extends StatelessWidget {
  const _HelplineCard({required this.helpline, required this.lang});
  final Helpline helpline;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isWeb = helpline.websiteUrl != null;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(helpline.name(lang), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
            if (!isWeb)
              Text(helpline.number, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w800)),
          ]),
          const SizedBox(height: 6),
          Text(helpline.purpose(lang)),
          const SizedBox(height: 6),
          Text(l10n.availability(helpline.availability(lang)), style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 6),
          Text(helpline.guidance(lang), style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          const SizedBox(height: 10),
          Row(children: [
            if (isWeb)
              OutlinedButton.icon(
                onPressed: () async {
                  final ok = await context.read<DialerService>().openUrl(helpline.websiteUrl!);
                  if (!ok && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.couldNotOpenLink)));
                  }
                },
                icon: const Icon(Icons.open_in_new_rounded),
                label: Text(l10n.visitWebsite),
              )
            else
              FilledButton.icon(
                onPressed: () => EmergencyScreen._confirmAndDial(context, name: helpline.name(lang), number: helpline.number),
                icon: const Icon(Icons.call_rounded),
                label: Text(l10n.callNow),
              ),
          ]),
        ]),
      ),
    );
  }
}
