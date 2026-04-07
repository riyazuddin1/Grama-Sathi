import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/app_settings_provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/app_localizations.dart';
import '../../utils/app_router.dart';
import '../../utils/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _controller.forward();

    _timer = Timer(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      _routeNext();
    });
  }

  void _routeNext() {
    final settings = context.read<AppSettingsProvider>();
    final auth = context.read<AuthProvider>();

    if (!settings.loaded) return;
    if (!settings.hasChosenLocale) {
      context.go(AppRoutes.language);
      return;
    }
    context.go(auth.isLoggedIn ? AppRoutes.home : AppRoutes.auth);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // If settings finish loading while splash is visible, route.
    final settings = context.watch<AppSettingsProvider>();
    if (settings.loaded && mounted) {
      // Let the animation breathe a bit; redirect handler also protects routes.
      Future.microtask(_routeNext);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.gradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: ScaleTransition(
            scale: _scale,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.hub_rounded, size: 64, color: Color(0xFF5B5FEF)),
                  const SizedBox(height: 10),
                  Text(
                    t.tr('app_name'),
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    t.tr('learn_and_access'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

