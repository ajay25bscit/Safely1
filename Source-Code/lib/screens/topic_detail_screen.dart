import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../models/safety_topic.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';
import '../services/dialer_service.dart';
import '../widgets/state_views.dart';

class TopicDetailScreen extends StatefulWidget {
  const TopicDetailScreen({super.key, required this.topicId});
  final int topicId;

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late Future<_TopicState> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_TopicState> _load() async {
    final content = context.read<ContentProvider>();
    final topic = await content.getTopic(widget.topicId);
    final bookmarked = await content.isBookmarked(widget.topicId);
    final completed = await content.isCompleted(widget.topicId);
    return _TopicState(topic: topic, bookmarked: bookmarked, completed: completed);
  }

  void _reload() => setState(() => _future = _load());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = context.watch<SettingsProvider>().locale.languageCode;
    return FutureBuilder<_TopicState>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(appBar: AppBar(), body: LoadingView(message: l10n.loading));
        }
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(),
            body: ErrorStateView(title: l10n.errorTitle, message: l10n.errorBody, retryLabel: l10n.retry, onRetry: _reload),
          );
        }
        final state = snapshot.data;
        final topic = state?.topic;
        if (topic == null) {
          return Scaffold(appBar: AppBar(), body: EmptyStateView(icon: Icons.search_off_rounded, title: l10n.topicNotFound, message: l10n.noTopicsBody));
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(topic.title(lang), maxLines: 1, overflow: TextOverflow.ellipsis),
            actions: [
              IconButton(
                tooltip: state!.bookmarked ? l10n.removeBookmark : l10n.save,
                icon: Icon(state.bookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded),
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final added = l10n.bookmarkAdded;
                  final removed = l10n.bookmarkRemoved;
                  final nowSaved = await context.read<ContentProvider>().toggleBookmark(topic.id);
                  if (!mounted) return;
                  messenger.showSnackBar(SnackBar(content: Text(nowSaved ? added : removed)));
                  _reload();
                },
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final doneMsg = l10n.lessonCompleted;
              final undoneMsg = l10n.lessonNotCompleted;
              final next = !state.completed;
              await context.read<ContentProvider>().markCompleted(topic.id, next);
              if (!mounted) return;
              messenger.showSnackBar(SnackBar(content: Text(next ? doneMsg : undoneMsg)));
              _reload();
            },
            icon: Icon(state.completed ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded),
            label: Text(state.completed ? l10n.completed : l10n.markCompleted),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            children: [
              _SectionCard(title: topic.title(lang), child: Text(topic.summary(lang), style: const TextStyle(height: 1.5))),
              _ListSection(title: l10n.rights, items: topic.rights(lang), icon: Icons.gavel_rounded),
              _SectionCard(title: l10n.realLifeExample, child: Text(topic.example(lang), style: const TextStyle(height: 1.5))),
              _ListSection(title: l10n.whatToDo, items: topic.actions(lang), icon: Icons.check_circle_outline_rounded),
              _ListSection(title: l10n.precautions, items: topic.precautions(lang), icon: Icons.warning_amber_rounded),
              _ReferencesSection(topic: topic, lang: lang),
              Card(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(l10n.disclaimerShort, style: Theme.of(context).textTheme.bodySmall),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TopicState {
  const _TopicState({required this.topic, required this.bookmarked, required this.completed});
  final SafetyTopic? topic;
  final bool bookmarked;
  final bool completed;
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          child,
        ]),
      ),
    );
  }
}

class _ListSection extends StatelessWidget {
  const _ListSection({required this.title, required this.items, required this.icon});
  final String title;
  final List<String> items;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: title,
      child: Column(
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(padding: const EdgeInsets.only(top: 2), child: Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary)),
                const SizedBox(width: 10),
                Expanded(child: Text(item, style: const TextStyle(height: 1.45))),
              ]),
            ),
        ],
      ),
    );
  }
}

class _ReferencesSection extends StatelessWidget {
  const _ReferencesSection({required this.topic, required this.lang});
  final SafetyTopic topic;
  final String lang;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _SectionCard(
      title: l10n.officialReferences,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final ref in topic.references)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.open_in_new_rounded),
              title: Text(ref.title(lang)),
              subtitle: Text('${ref.authority}\n${l10n.lastReviewed(topic.lastReviewed)}'),
              isThreeLine: true,
              onTap: () async {
                final ok = await context.read<DialerService>().openUrl(ref.url);
                if (!ok && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.couldNotOpenLink)));
                }
              },
            ),
        ],
      ),
    );
  }
}
