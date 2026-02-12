import 'package:flutter/material.dart';

import '../../state/auth_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.authController, super.key});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    final user = authController.user;
    final displayName = (user?.fullName.isNotEmpty ?? false)
        ? user!.fullName
        : 'Kullanıcı';

    return Scaffold(
      appBar: AppBar(title: const Text('Ana Sayfa')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Hoş geldin,', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(displayName, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 16),
                Text(
                  'Google hesabınla giriş yaptın. Profil bilgilerin Supabase üzerinden başarıyla yüklendi.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
