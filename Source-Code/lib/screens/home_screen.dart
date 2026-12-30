import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';
import '../utils/category_style.dart';
import '../widgets/app_logo.dart';
import '../widgets/state_views.dart';
import 'emergency_screen.dart';
import 'learn_screen.dart';
import 'quiz_screen.dart';
import 'search_screen.dart';
import 'topic_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = context.watch<ContentProvider>();
    final lang = context.watch<SettingsProvider>().locale.languageCode;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const AppLogo(size: 34),
            const SizedBox(width: 10),
            Text(l10n.appName),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            tooltip: l10n.searchTopics,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            tooltip: l10n.emergencyHelp,
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyScreen())),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<ContentProvider>().loadHome(),
        child: Builder(
          builder: (context) {
            if (content.loading && content.categories.isEmpty) {
              return ListView(children: [const SizedBox(height: 200), LoadingView(message: l10n.loading)]);
            }
            if (content.error != null && content.categories.isEmpty) {
              return ListView(
                children: [
                  SizedBox(
                    height: 400,
                    child: ErrorStateView(
                      title: l10n.errorTitle,
                      message: l10n.errorBody,
                      retryLabel: l10n.retry,
                      onRetry: () => context.read<ContentProvider>().loadHome(),
                    ),
                  ),
                ],
              );
            }
            final progress = content.progress;
            final percent = progress?.overallPercentage.round() ?? 0;
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [cs.primary, cs.secondary]),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.homeGreeting, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(l10n.homeSubGreeting, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.95))),
                      const SizedBox(height: 14),
                      FilledButton.tonalIcon(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
                        icon: const Icon(Icons.search_rounded),
                        label: Text(l10n.searchTopics),
                        style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: cs.primary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  color: Colors.red.shade50,
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.red.shade100, child: const Icon(Icons.emergency_rounded, color: Colors.red)),
                    title: Text(l10n.emergencyBannerTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(l10n.emergencyBannerBody),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyScreen())),
                  ),
                ),
                const SizedBox(height: 10),
                if (content.dailyTip != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Icon(Icons.lightbulb_rounded, color: cs.primary),
                            const SizedBox(width: 8),
                            Text(l10n.dailyTip, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                          ]),
                          const SizedBox(height: 10),
                          Text(content.dailyTip!.text(lang), style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5)),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                SectionHeader(title: l10n.categories, actionLabel: l10n.viewAll, onAction: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const LearnScreen()));
                }),
                const SizedBox(height: 8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: content.categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.35,
                  ),
                  itemBuilder: (context, i) {
                    final cat = content.categories[i];
                    final color = hexToColor(cat.colorHex);
                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LearnScreen(initialCategoryId: cat.id))),
                      child: Ink(
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: color.withValues(alpha: 0.25)),
                        ),
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(categoryIcon(cat.iconKey), color: color, size: 28),
                            const Spacer(),
                            Text(cat.name(lang), maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                if (content.featuredTopic != null) ...[
                  SectionHeader(title: l10n.featuredTopic),
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(14),
                      leading: CircleAvatar(backgroundColor: cs.primaryContainer, child: Icon(Icons.star_rounded, color: cs.primary)),
                      title: Text(content.featuredTopic!.title(lang), maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(content.featuredTopic!.summary(lang), maxLines: 2, overflow: TextOverflow.ellipsis),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TopicDetailScreen(topicId: content.featuredTopic!.id))),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                SectionHeader(title: l10n.yourProgress),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.progressPercent(percent), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(value: (progress?.overallPercentage ?? 0) / 100),
                        const SizedBox(height: 10),
                        Text(l10n.completedLessons(progress?.topicsCompleted ?? 0, progress?.totalTopics ?? 0)),
                        const SizedBox(height: 4),
                        Text(progress != null && progress.quizzesAttempted > 0
                            ? l10n.quizScoreLabel(progress.bestPercentage.round())
                            : l10n.noRecentQuiz),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LearnScreen())), icon: const Icon(Icons.menu_book_rounded), label: Text(l10n.startLearning)),
                            FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen())), icon: const Icon(Icons.quiz_rounded), label: Text(l10n.takeQuiz)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
