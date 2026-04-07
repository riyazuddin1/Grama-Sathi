import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/app_settings_provider.dart';
import '../../utils/app_localizations.dart';
import '../../utils/app_router.dart';
import '../../utils/locale_utils.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/primary_button.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  Locale _selected = LocaleUtils.defaultLocale;

  @override
  void initState() {
    super.initState();
    final existing = context.read<AppSettingsProvider>().locale;
    if (existing != null) _selected = existing;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final settings = context.watch<AppSettingsProvider>();

    Widget tile({required Locale locale, required String label, required String nativeLabel}) {
      final selected = _selected.languageCode == locale.languageCode;
      return InkWell(
        onTap: () => setState(() => _selected = locale),
        borderRadius: BorderRadius.circular(18),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    selected ? Icons.check_circle_rounded : Icons.language_rounded,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(nativeLabel, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(t.tr('select_language')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            tile(locale: LocaleUtils.en, label: 'English', nativeLabel: 'English'),
            const SizedBox(height: 12),
            tile(locale: LocaleUtils.te, label: 'Telugu', nativeLabel: 'తెలుగు'),
            const SizedBox(height: 12),
            tile(locale: LocaleUtils.hi, label: 'Hindi', nativeLabel: 'हिन्दी'),
            const Spacer(),
            PrimaryButton(
              label: t.tr('continue'),
              onPressed: () async {
                await settings.setLocale(_selected);
                if (!context.mounted) return;
                context.go(AppRoutes.auth);
              },
            ),
          ],
        ),
      ),
    );
  }
}

