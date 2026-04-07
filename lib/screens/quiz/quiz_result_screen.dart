import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../utils/app_localizations.dart';
import '../../utils/app_router.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/primary_button.dart';

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key, required this.total, required this.score});

  final int total;
  final int score;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final pct = total == 0 ? 0 : (score / total);

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(t.tr('quiz_complete')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Icon(
                        pct >= 0.7 ? Icons.emoji_events_rounded : Icons.check_circle_rounded,
                        size: 44,
                        color: scheme.primary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '${t.tr('score')}: $score / $total',
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: pct.toDouble(),
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      pct >= 0.7 ? 'Great job! Keep learning.' : 'Good try! Review lessons and retry.',
                      style: TextStyle(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Back to Home',
              icon: Icons.home_rounded,
              onPressed: () => context.go(AppRoutes.home),
            ),
          ],
        ),
      ),
    );
  }
}

