import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/planet_logo.dart';
import '../../auth/data/auth_respository.dart';
import 'auth_providers.dart';
import 'email_sheet.dart';

class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  Future<void> _signIn(BuildContext context, WidgetRef ref,
      Future<void> Function(AuthRepository) action) async {
    final ok = await ref.read(authControllerProvider.notifier).run(action);
    if (!context.mounted) return;
    if (ok) {
      context.go('/setup');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Couldn't sign in. Check your connection and retry.")));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loading = ref.watch(authControllerProvider).isLoading;
    final outlined = OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52));

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                children: [
                  const PlanetLogo(),
                  const SizedBox(height: 16),
                  const Text('Find your chill space',
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.w700)),
                  const Text('Others only see your nickname.',
                      style: TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: loading
                        ? null
                        : () => _signIn(context, ref, (r) => r.signInAsGuest()),
                    child: const Text('Continue as guest'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: outlined,
                    icon: const Icon(Icons.g_mobiledata, size: 28),
                    label: const Text('Continue with Google'),
                    onPressed: loading
                        ? null
                        : () =>
                            _signIn(context, ref, (r) => r.signInWithGoogle()),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: outlined,
                    icon: const Icon(Icons.mail_outline),
                    label: const Text('Continue with email'),
                    onPressed: loading
                        ? null
                        : () async {
                            final result = await showEmailSheet(context);
                            if (result == null || !context.mounted) return;
                            await _signIn(
                                context,
                                ref,
                                (r) => r.signInWithEmail(
                                    result.email, result.password));
                          },
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 4,
                    child: loading ? const LinearProgressIndicator() : null,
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