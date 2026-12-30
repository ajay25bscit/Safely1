import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../localization/app_localizations.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import '../models/safety_category.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/state_views.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? _selectedCategoryId; // null = mixed
  bool _started = false;
  bool _loading = false;
  List<QuizQuestion> _questions = const [];
  int _index = 0;
  final Map<int, int> _answers = {};
  QuizResult? _result;
  String? _error;

  Future<void> _start() async {
    setState(() {
      _loading = true;
      _error = null;
      _result = null;
      _answers.clear();
      _index = 0;
    });
    try {
      final content = context.read<ContentProvider>();
      final questions = _selectedCategoryId == null
          ? await content.getMixedQuiz(limit: 10)
          : await content.getCategoryQuiz(_selectedCategoryId!, limit: 10);
      setState(() {
        _questions = questions;
        _started = true;
      });
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (_answers.length != _questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.selectAnswerFirst)));
      return;
    }
    int score = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctIndex) score++;
    }
    final categorySlug = _selectedCategoryId == null
        ? 'mixed'
        : (context.read<ContentProvider>().categories.where((c) => c.id == _selectedCategoryId).isNotEmpty
            ? context.read<ContentProvider>().categories.firstWhere((c) => c.id == _selectedCategoryId).slug
            : 'mixed');
    final result = QuizResult(
      categorySlug: categorySlug,
      score: score,
      totalQuestions: _questions.length,
      percentage: _questions.isEmpty ? 0 : (score / _questions.length) * 100,
      completedAt: DateTime.now(),
    );
    await context.read<ContentProvider>().saveQuizResult(result);
    setState(() => _result = result);
  }

  void _reset() {
    setState(() {
      _started = false;
      _questions = const [];
      _answers.clear();
      _index = 0;
      _result = null;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = context.watch<SettingsProvider>().locale.languageCode;
    final categories = context.watch<ContentProvider>().categories;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.quizTitle)),
      body: _loading
          ? LoadingView(message: l10n.loading)
          : _error != null
              ? ErrorStateView(title: l10n.errorTitle, message: l10n.errorBody, retryLabel: l10n.retry, onRetry: _start)
              : !_started
                  ? _buildSetup(context, l10n, lang, categories)
                  : _result != null
                      ? _buildResult(context, l10n, lang)
                      : _buildQuestion(context, l10n, lang),
    );
  }

  Widget _buildSetup(BuildContext context, AppLocalizations l10n, String lang, List<SafetyCategory> categories) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(l10n.quizSubtitle, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.selectCategory, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              DropdownButtonFormField<int?>(
                initialValue: _selectedCategoryId,
                items: [
                  DropdownMenuItem<int?>(value: null, child: Text(l10n.mixedQuiz)),
                  for (final c in categories)
                    DropdownMenuItem<int?>(value: c.id, child: Text(c.name(lang))),
                ],
                onChanged: (v) => setState(() => _selectedCategoryId = v),
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _start,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l10n.startQuiz),
                ),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        _RecentResults(lang: lang),
      ],
    );
  }

  Widget _buildQuestion(BuildContext context, AppLocalizations l10n, String lang) {
    final q = _questions[_index];
    final selected = _answers[_index];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Text(l10n.questionOf(_index + 1, _questions.length), style: Theme.of(context).textTheme.titleMedium),
            const Spacer(),
            Text('${((_index + 1) / _questions.length * 100).round()}%'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: (_index + 1) / _questions.length),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(q.question(lang), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, height: 1.4)),
              const SizedBox(height: 14),
              RadioGroup<int>(
                groupValue: selected,
                onChanged: (v) => setState(() => _answers[_index] = v!),
                child: Column(
                  children: [
                    for (var i = 0; i < q.options(lang).length; i++)
                      RadioListTile<int>(
                        value: i,
                        title: Text(q.options(lang)[i]),
                        contentPadding: EdgeInsets.zero,
                      ),
                  ],
                ),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            if (_index > 0)
              OutlinedButton(onPressed: () => setState(() => _index--), child: Text(l10n.previous)),
            const Spacer(),
            FilledButton(
              onPressed: () {
                if (_answers[_index] == null) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.selectAnswerFirst)));
                  return;
                }
                if (_index < _questions.length - 1) {
                  setState(() => _index++);
                } else {
                  _submit();
                }
              },
              child: Text(_index < _questions.length - 1 ? l10n.next : l10n.submit),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildResult(BuildContext context, AppLocalizations l10n, String lang) {
    final r = _result!;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              Icon(Icons.emoji_events_rounded, size: 56, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 8),
              Text(l10n.yourScore, style: Theme.of(context).textTheme.titleMedium),
              Text('${r.percentage.round()}%', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(l10n.scoreSummary(r.score, r.totalQuestions)),
              const SizedBox(height: 16),
              Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
                FilledButton(onPressed: _start, child: Text(l10n.retakeQuiz)),
                OutlinedButton(onPressed: _reset, child: Text(l10n.backToQuiz)),
              ]),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Text(l10n.reviewAnswers, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        for (var i = 0; i < _questions.length; i++)
          _ReviewCard(question: _questions[i], index: i, selected: _answers[i], lang: lang),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.question, required this.index, required this.selected, required this.lang});
  final QuizQuestion question;
  final int index;
  final int? selected;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final correct = selected == question.correctIndex;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(correct ? Icons.check_circle_rounded : Icons.cancel_rounded, color: correct ? Colors.green : Colors.red),
            const SizedBox(width: 8),
            Expanded(child: Text('${l10n.question} ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold))),
          ]),
          const SizedBox(height: 8),
          Text(question.question(lang)),
          const SizedBox(height: 8),
          Text('${l10n.yourAnswer}: ${selected != null ? question.options(lang)[selected!] : '-'}'),
          Text('${l10n.correctAnswer}: ${question.options(lang)[question.correctIndex]}'),
          const SizedBox(height: 6),
          Text('${l10n.explanation}: ${question.explanation(lang)}', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ]),
      ),
    );
  }
}

class _RecentResults extends StatelessWidget {
  const _RecentResults({required this.lang});
  final String lang;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FutureBuilder<List<QuizResult>>(
      future: context.read<ContentProvider>().recentResults(),
      builder: (context, snapshot) {
        final items = snapshot.data ?? const <QuizResult>[];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l10n.quizHistory, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (items.isEmpty)
                Text(l10n.noQuizHistory)
              else
                for (final r in items.take(5))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.history_rounded),
                    title: Text(l10n.scoreSummary(r.score, r.totalQuestions)),
                    subtitle: Text('${r.percentage.round()}% ? ${r.completedAt.toIso8601String().split('T').first}'),
                  ),
            ]),
          ),
        );
      },
    );
  }
}
