import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../providers/settings_provider.dart';
import '../services/settings_service.dart';
import '../widgets/app_logo.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final service = await SettingsService.create();
    await service.setOnboardingSeen(true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainShell()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pages = [
      _PageData(Icons.gavel_rounded, l10n.onboardingTitle1, l10n.onboardingBody1),
      _PageData(Icons.health_and_safety_rounded, l10n.onboardingTitle2, l10n.onboardingBody2),
      _PageData(Icons.support_agent_rounded, l10n.onboardingTitle3, l10n.onboardingBody3),
    ];
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  const AppLogo(size: 40),
                  const SizedBox(width: 10),
                  Text('SAFELY', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                  const Spacer(),
                  TextButton(onPressed: _finish, child: Text(l10n.skip)),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  final p = pages[i];
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            color: cs.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(p.icon, size: 84, color: cs.primary),
                        ),
                        const SizedBox(height: 32),
                        Text(p.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                        const SizedBox(height: 14),
                        Text(p.body, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant, height: 1.5), textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (i) {
                final active = i == _index;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? cs.primary : cs.outlineVariant,
                    borderRadius: BorderRadius.circular(8),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    if (_index < pages.length - 1) {
                      await _controller.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
                    } else {
                      await _finish();
                    }
                  },
                  child: Text(_index < pages.length - 1 ? l10n.nextStep : l10n.getStarted),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('English'),
                    selected: context.watch<SettingsProvider>().locale.languageCode == 'en',
                    onSelected: (_) => context.read<SettingsProvider>().setLocale(const Locale('en')),
                  ),
                  ChoiceChip(
                    label: const Text('தமிழ்'),
                    selected: context.watch<SettingsProvider>().locale.languageCode == 'ta',
                    onSelected: (_) => context.read<SettingsProvider>().setLocale(const Locale('ta')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageData {
  const _PageData(this.icon, this.title, this.body);
  final IconData icon;
  final String title;
  final String body;
}
