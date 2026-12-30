import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../models/safety_topic.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/state_views.dart';
import 'topic_detail_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  late Future<List<SafetyTopic>> _future;

  @override
  void initState() {
    super.initState();
    _future = context.read<ContentProvider>().bookmarks();
  }

  void _reload() {
    setState(() {
      _future = context.read<ContentProvider>().bookmarks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = context.watch<SettingsProvider>().locale.languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.savedTopics)),
      body: FutureBuilder<List<SafetyTopic>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingView(message: l10n.loading);
          }
          if (snapshot.hasError) {
            return ErrorStateView(title: l10n.errorTitle, message: l10n.errorBody, retryLabel: l10n.retry, onRetry: _reload);
          }
          final items = snapshot.data ?? const <SafetyTopic>[];
          if (items.isEmpty) {
            return EmptyStateView(icon: Icons.bookmark_border_rounded, title: l10n.noBookmarksTitle, message: l10n.noBookmarksBody);
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final topic = items[index];
              return Card(
                child: ListTile(
                  title: Text(topic.title(lang)),
                  subtitle: Text(topic.summary(lang), maxLines: 2, overflow: TextOverflow.ellipsis),
                  onTap: () async {
                    await Navigator.push(context, MaterialPageRoute(builder: (_) => TopicDetailScreen(topicId: topic.id)));
                    _reload();
                  },
                  trailing: IconButton(
                    tooltip: l10n.removeBookmark,
                    icon: const Icon(Icons.delete_outline_rounded),
                    onPressed: () async {
                      final content = context.read<ContentProvider>();
                      final messenger = ScaffoldMessenger.of(context);
                      final undoLabel = l10n.undo;
                      final removedMsg = l10n.bookmarkRemoved;
                      await content.removeBookmark(topic.id);
                      if (!mounted) return;
                      messenger.clearSnackBars();
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(removedMsg),
                          action: SnackBarAction(
                            label: undoLabel,
                            onPressed: () async {
                              await content.addBookmark(topic.id);
                              _reload();
                            },
                          ),
                        ),
                      );
                      _reload();
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
