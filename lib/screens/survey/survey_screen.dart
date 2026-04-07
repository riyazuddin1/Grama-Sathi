import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../utils/app_localizations.dart';
import '../../utils/id_utils.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/primary_button.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _smartphoneUsage;
  String? _internetAccess;
  double _awareness = 3;
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final db = context.read<AppDatabase>();

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(t.tr('survey')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Smartphone usage', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        key: ValueKey('smartphone_$_smartphoneUsage'),
                        initialValue: _smartphoneUsage,
                        items: const [
                          DropdownMenuItem(value: 'daily', child: Text('Daily')),
                          DropdownMenuItem(value: 'weekly', child: Text('Weekly')),
                          DropdownMenuItem(value: 'rarely', child: Text('Rarely')),
                          DropdownMenuItem(value: 'no', child: Text('No smartphone')),
                        ],
                        onChanged: (v) => setState(() => _smartphoneUsage = v),
                        validator: (v) => (v == null) ? t.tr('required') : null,
                        decoration: const InputDecoration(prefixIcon: Icon(Icons.phone_android_rounded)),
                      ),
                      const SizedBox(height: 16),
                      const Text('Internet access', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        key: ValueKey('internet_$_internetAccess'),
                        initialValue: _internetAccess,
                        items: const [
                          DropdownMenuItem(value: 'mobile_data', child: Text('Mobile data')),
                          DropdownMenuItem(value: 'wifi', child: Text('Wi‑Fi')),
                          DropdownMenuItem(value: 'both', child: Text('Both')),
                          DropdownMenuItem(value: 'none', child: Text('No internet')),
                        ],
                        onChanged: (v) => setState(() => _internetAccess = v),
                        validator: (v) => (v == null) ? t.tr('required') : null,
                        decoration: const InputDecoration(prefixIcon: Icon(Icons.wifi_rounded)),
                      ),
                      const SizedBox(height: 18),
                      const Text('Digital awareness level', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Text('Rate from 1 (low) to 5 (high)', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                      Slider(
                        value: _awareness,
                        min: 1,
                        max: 5,
                        divisions: 4,
                        label: _awareness.toStringAsFixed(0),
                        onChanged: (v) => setState(() => _awareness = v),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              PrimaryButton(
                label: t.tr('submit'),
                busy: _busy,
                onPressed: () async {
                  FocusScope.of(context).unfocus();
                  if (!(_formKey.currentState?.validate() ?? false)) return;
                  setState(() => _busy = true);
                  try {
                    final payload = {
                      'smartphoneUsage': _smartphoneUsage,
                      'internetAccess': _internetAccess,
                      'awarenessLevel': _awareness.round(),
                    };
                    await db.insertSurveyResponse(
                      id: IdUtils.newId(),
                      createdAt: DateTime.now(),
                      payload: payload,
                      synced: false,
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.tr('survey_thanks'))));
                    setState(() {
                      _smartphoneUsage = null;
                      _internetAccess = null;
                      _awareness = 3;
                    });
                    _formKey.currentState?.reset();
                  } finally {
                    if (mounted) setState(() => _busy = false);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

