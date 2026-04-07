import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/progress_provider.dart';
import '../../providers/sync_provider.dart';
import '../../utils/app_localizations.dart';
import '../../utils/app_router.dart';
import '../../widgets/category_tile.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/info_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final progress = context.watch<ProgressProvider>();
    final sync = context.watch<SyncProvider>();

    final items = [
      (
        title: t.tr('digital_learning'),
        icon: Icons.play_lesson_rounded,
        route: AppRoutes.learning,
        subtitle: '${progress.lessonCompleted.values.where((c) => c).length} / 4',
      ),
      (
        title: t.tr('government_services'),
        icon: Icons.account_balance_rounded,
        route: AppRoutes.services,
        subtitle: '4',
      ),
      (
        title: t.tr('survey'),
        icon: Icons.assignment_rounded,
        route: AppRoutes.survey,
        subtitle: t.tr('offline_mode'),
      ),
      (
        title: t.tr('quiz'),
        icon: Icons.quiz_rounded,
        route: AppRoutes.quiz,
        subtitle: progress.quizCompleted ? '${t.tr('score')}: ${progress.quizScore}' : t.tr('start'),
      ),
      (
        title: t.tr('profile'),
        icon: Icons.person_rounded,
        route: AppRoutes.profile,
        subtitle: t.tr('your_progress'),
      ),
    ]
        .where((it) => _query.isEmpty || it.title.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(t.tr('app_name')),
        actions: [
          IconButton(
            tooltip: t.tr('sync_now'),
            onPressed: sync.busy ? null : () => sync.syncNow(silent: false),
            icon: sync.busy
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.sync_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (!sync.isFirebaseEnabled) ...[
              InfoBanner(text: t.tr('firebase_not_configured')),
              const SizedBox(height: 12),
            ],
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Row(
                  children: [
                    const Icon(Icons.search_rounded),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        onChanged: (v) => setState(() => _query = v),
                        decoration: InputDecoration(
                          hintText: t.tr('search'),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.05,
                ),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final it = items[i];
                  return CategoryTile(
                    title: it.title,
                    subtitle: it.subtitle,
                    icon: it.icon,
                    onTap: () => context.go(it.route),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

