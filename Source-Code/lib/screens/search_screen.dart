import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../models/safety_topic.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/state_views.dart';
import 'topic_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  Future<List<SafetyTopic>>? _future;
  String _query = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      setState(() {
        _query = value.trim();
        _future = _query.isEmpty ? null : context.read<ContentProvider>().search(_query);
      });
    });
  }

  void _retry() {
    setState(() {
      _future = _query.isEmpty ? null : context.read<ContentProvider>().search(_query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = context.watch<SettingsProvider>().locale.languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.searchTopics)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _controller.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _controller.clear();
                          _onChanged('');
                        },
                      ),
              ),
              onChanged: _onChanged,
              textInputAction: TextInputAction.search,
            ),
          ),
          Expanded(
            child: _query.isEmpty
                ? EmptyStateView(
                    icon: Icons.search_rounded,
                    title: l10n.searchTopics,
                    message: l10n.typeToSearch,
                  )
                : FutureBuilder<List<SafetyTopic>>(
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
                          onRetry: _retry,
                        );
                      }
                      final items = snapshot.data ?? const <SafetyTopic>[];
                      if (items.isEmpty) {
                        return EmptyStateView(
                          icon: Icons.search_off_rounded,
                          title: l10n.searchEmptyTitle,
                          message: l10n.searchEmptyBody,
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final topic = items[index];
                          return Card(
                            child: ListTile(
                              title: Text(topic.title(lang)),
                              subtitle: Text(topic.summary(lang), maxLines: 2, overflow: TextOverflow.ellipsis),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TopicDetailScreen(topicId: topic.id))),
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
}
