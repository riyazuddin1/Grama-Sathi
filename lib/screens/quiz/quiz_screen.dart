import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../models/quiz_question.dart';
import '../../providers/progress_provider.dart';
import '../../services/content/content_service.dart';
import '../../utils/app_localizations.dart';
import '../../utils/app_router.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/primary_button.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final content = context.watch<ContentService>();
    final progress = context.watch<ProgressProvider>();
    final questions = content.quizQuestions();

    final QuizQuestion q = questions[_index];
    final isLast = _index == questions.length - 1;

    Future<void> persist({required bool completed}) async {
      await progress.setQuizProgress(
        currentIndex: _index,
        score: _score,
        completed: completed,
      );
    }

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(t.tr('quiz')),
        actions: [
          if (progress.quizCompleted)
            IconButton(
              onPressed: () {
                setState(() {
                  _index = 0;
                  _score = 0;
                  _selected = null;
                });
                progress.setQuizProgress(currentIndex: 0, score: 0, completed: false);
              },
              tooltip: 'Reset',
              icon: const Icon(Icons.refresh_rounded),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${_index + 1} / ${questions.length}',
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      q.question,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 14),
                    ...q.options.asMap().entries.map((e) {
                      final idx = e.key;
                      final label = e.value;
                      final selected = _selected == idx;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => setState(() => _selected = idx),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: selected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outlineVariant,
                                width: selected ? 1.4 : 1,
                              ),
                              color: selected ? Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.55) : Colors.white,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                                  color: selected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700))),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 6),
                    PrimaryButton(
                      label: isLast ? t.tr('finish') : t.tr('next'),
                      busy: _busy,
                      onPressed: (_selected == null || _busy)
                          ? null
                          : () async {
                              setState(() => _busy = true);
                              try {
                                if (_selected == q.correctIndex) _score++;
                                if (isLast) {
                                  await persist(completed: true);
                                  if (!context.mounted) return;
                                  context.go(
                                    '${AppRoutes.quiz}/result',
                                    extra: {'total': questions.length, 'score': _score},
                                  );
                                } else {
                                  setState(() {
                                    _index++;
                                    _selected = null;
                                  });
                                  await persist(completed: false);
                                }
                              } finally {
                                if (mounted) setState(() => _busy = false);
                              }
                            },
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

