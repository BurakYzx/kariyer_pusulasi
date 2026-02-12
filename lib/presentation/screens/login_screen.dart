import 'package:flutter/material.dart';

import '../../state/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({required this.authController, super.key});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(Icons.explore_rounded, size: 72, color: scheme.primary),
              const SizedBox(height: 20),
              Text(
                'Kariyer Pusulası',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Sadece Google hesabınla güvenli şekilde giriş yap.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                onPressed: authController.signInWithGoogle,
                icon: const Icon(Icons.login_rounded),
                label: const Text('Google ile Giriş Yap'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
              if (authController.error != null) ...[
                const SizedBox(height: 12),
                Text(
                  authController.error!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: scheme.error),
                ),
              ],
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
