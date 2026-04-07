import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../utils/app_localizations.dart';
import '../../utils/app_router.dart';
import '../../utils/validators.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/info_banner.dart';
import '../../widgets/primary_button.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _signup = false;
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final auth = context.watch<AuthProvider>();

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(_signup ? t.tr('create_account') : t.tr('sign_in')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        t.tr('welcome'),
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        t.tr('learn_and_access'),
                        style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: t.tr('email'),
                          prefixIcon: const Icon(Icons.email_rounded),
                        ),
                        validator: (v) {
                          final value = (v ?? '').trim();
                          if (value.isEmpty) return t.tr('required');
                          if (!Validators.isEmail(value)) return t.tr('invalid_email');
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _password,
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          labelText: t.tr('password'),
                          prefixIcon: const Icon(Icons.lock_rounded),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => _obscure = !_obscure),
                            icon: Icon(_obscure ? Icons.visibility_rounded : Icons.visibility_off_rounded),
                          ),
                        ),
                        validator: (v) {
                          final value = (v ?? '');
                          if (value.isEmpty) return t.tr('required');
                          if (value.length < 6) return t.tr('weak_password');
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      if (auth.error != null) ...[
                        InfoBanner(text: auth.error!, icon: Icons.error_outline_rounded, color: const Color(0xFFFFE3E3)),
                        const SizedBox(height: 12),
                      ],
                      PrimaryButton(
                        label: _signup ? t.tr('signup') : t.tr('login'),
                        busy: auth.busy,
                        onPressed: () async {
                          FocusScope.of(context).unfocus();
                          if (!(_formKey.currentState?.validate() ?? false)) return;
                          final email = _email.text.trim();
                          final password = _password.text;
                          if (_signup) {
                            await auth.signUpWithEmail(email, password);
                          } else {
                            await auth.signInWithEmail(email, password);
                          }
                          if (!context.mounted) return;
                          if (auth.isLoggedIn) context.go(AppRoutes.home);
                        },
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(t.tr('or')),
                          ),
                          const Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: auth.busy
                              ? null
                              : () async {
                                  await auth.signInWithGoogle();
                                  if (!context.mounted) return;
                                  if (auth.isLoggedIn) context.go(AppRoutes.home);
                                },
                          icon: const Icon(Icons.account_circle_rounded),
                          label: Text(t.tr('google_sign_in')),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: auth.busy ? null : () => setState(() => _signup = !_signup),
                        child: Text(_signup ? t.tr('already_have_account') : t.tr('dont_have_account')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

