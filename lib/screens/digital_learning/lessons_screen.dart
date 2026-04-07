import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/progress_provider.dart';
import '../../services/content/content_service.dart';
import '../../utils/app_localizations.dart';
import '../../utils/app_router.dart';
import '../../widgets/gradient_scaffold.dart';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final content = context.watch<ContentService>();
    final progress = context.watch<ProgressProvider>();
    final lessons = content.lessons();

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(t.tr('lessons')),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: lessons.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final l = lessons[i];
          final completed = progress.lessonCompleted[l.id] == true;
          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => context.go('${AppRoutes.learning}/lesson/${l.id}'),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(l.icon, color: Theme.of(context).colorScheme.primary, size: 30),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l.title,
                                  style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w900),
                                ),
                              ),
                              if (completed)
                                const Icon(Icons.verified_rounded, color: Color(0xFF2E7D32))
                              else
                                const Icon(Icons.chevron_right_rounded),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l.shortDescription,
                            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

