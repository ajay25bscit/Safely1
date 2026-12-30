import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../models/safety_category.dart';
import '../models/safety_topic.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';
import '../utils/category_style.dart';
import '../widgets/state_views.dart';
import 'topic_detail_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key, this.initialCategoryId});
  final int? initialCategoryId;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  int? _selectedCategoryId;
  late Future<List<SafetyTopic>> _future;

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.initialCategoryId;
    _future = _load();
  }

  Future<List<SafetyTopic>> _load() {
    return context.read<ContentProvider>().getTopics(categoryId: _selectedCategoryId);
  }

  void _reload() {
    setState(() {
      _future = _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = context.watch<SettingsProvider>().locale.languageCode;
    final content = context.watch<ContentProvider>();
    final categories = content.categories;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.learnTabTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(l10n.learnTabBody, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(l10n.all),
                    selected: _selectedCategoryId == null,
                    onSelected: (_) {
                      _selectedCategoryId = null;
                      _reload();
                    },
                  ),
                ),
                for (final cat in categories)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(cat.name(lang)),
                      selected: _selectedCategoryId == cat.id,
                      onSelected: (_) {
                        _selectedCategoryId = cat.id;
                        _reload();
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<SafetyTopic>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return LoadingView(message: l10n.loading);
                }
                if (snapshot.hasError) {
                  return ErrorStateView(
                    title: l10n.errorTitle,
                    message: l10n.errorBody,
                    retryLabel: l10n.retry,
                    onRetry: _reload,
                  );
                }
                final topics = snapshot.data ?? const <SafetyTopic>[];
                if (topics.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.menu_book_outlined,
                    title: l10n.noTopicsTitle,
                    message: _selectedCategoryId == null ? l10n.noTopicsBody : l10n.noCategoryTopics,
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: topics.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final topic = topics[index];
                    final cat = _categoryFor(categories, topic.categoryId);
                    final color = cat == null ? Theme.of(context).colorScheme.primary : hexToColor(cat.colorHex);
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(14),
                        leading: CircleAvatar(
                          backgroundColor: color.withValues(alpha: 0.12),
                          child: Icon(cat == null ? Icons.shield_outlined : categoryIcon(cat.iconKey), color: color),
                        ),
                        title: Text(topic.title(lang)),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(topic.summary(lang), maxLines: 2, overflow: TextOverflow.ellipsis),
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () async {
                          await Navigator.push(context, MaterialPageRoute(builder: (_) => TopicDetailScreen(topicId: topic.id)));
                          _reload();
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  SafetyCategory? _categoryFor(List<SafetyCategory> cats, int id) {
    for (final c in cats) {
      if (c.id == id) return c;
    }
    return null;
  }
}
