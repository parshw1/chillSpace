import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/planet_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final _float =
      AnimationController(vsync: this, duration: const Duration(seconds: 2));
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Stand-in for the session check we add with Supabase.
    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) context.go('/sign-in');
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _float.stop();
    } else if (!_float.isAnimating) {
      _float.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const Spacer(flex: 2),
              SlideTransition(
                position: Tween(
                  begin: const Offset(0, -.05),
                  end: const Offset(0, .05),
                ).animate(
                    CurvedAnimation(parent: _float, curve: Curves.easeInOut)),
                child: const PlanetLogo(size: 160),
              ),
              const SizedBox(height: 16),
              const Text.rich(
                TextSpan(text: 'chill', children: [
                  TextSpan(
                      text: 'Space',
                      style: TextStyle(color: AppColors.accent)),
                ]),
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800),
              ),
              const Text('Chat. Meet. Chill.',
                  style: TextStyle(color: AppColors.muted, fontSize: 16)),
              const Spacer(flex: 2),
              const CircularProgressIndicator(strokeWidth: 3),
              const SizedBox(height: 16),
              const Text('Connecting you to the community...',
                  style: TextStyle(color: AppColors.muted, fontSize: 12)),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
