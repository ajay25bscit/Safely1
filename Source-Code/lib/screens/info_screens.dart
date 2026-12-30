import 'package:material_ui/material_ui.dart';

import '../localization/app_localizations.dart';
import '../widgets/app_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutSafely)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(child: AppLogo(size: 88, showWordmark: true)),
          const SizedBox(height: 16),
          Text(l10n.aboutBody, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 16),
          _InfoCard(title: l10n.missionTitle, body: l10n.missionBody),
          _InfoCard(title: l10n.featuresTitle, body: [
            l10n.featureLearn,
            l10n.featureQuiz,
            l10n.featureSave,
            l10n.featureEmergency,
            l10n.featureProgress,
          ].map((e) => '? $e').join('\n')),
          _InfoCard(title: l10n.sourcesAndReview, body: l10n.lastContentReview),
          _InfoCard(title: l10n.appInfo, body: '${l10n.versionLabel('1.0.0+1')}\n${l10n.offlineReadyBody}'),
        ],
      ),
    );
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyPolicy)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _InfoCard(title: l10n.privacyPolicy, body: l10n.privacyBody),
          _InfoCard(title: l10n.moreInfo, body: [
            l10n.privacyPointLocal,
            l10n.privacyPointNoAccount,
            l10n.privacyPointNoCloud,
            l10n.privacyPointPermissions,
            l10n.privacyPointControl,
          ].map((e) => '? $e').join('\n')),
        ],
      ),
    );
  }
}

class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.educationalDisclaimer)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _InfoCard(title: l10n.disclaimerTitle, body: l10n.disclaimerBody),
          _InfoCard(title: l10n.moreInfo, body: [
            l10n.disclaimerPointVerify,
            l10n.disclaimerPointEmergency,
            l10n.disclaimerPointSources,
          ].map((e) => '? $e').join('\n')),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(body, style: const TextStyle(height: 1.5)),
        ]),
      ),
    );
  }
}
