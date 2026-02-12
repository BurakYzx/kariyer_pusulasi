import 'package:flutter/material.dart';

import '../../state/auth_controller.dart';
import '../../state/theme_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    required this.authController,
    required this.themeController,
    super.key,
  });

  final AuthController authController;
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final user = authController.user;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text(user?.fullName.isNotEmpty == true ? user!.fullName : 'Kullanıcı'),
              subtitle: Text(user?.email ?? '-'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  value: ThemeMode.system,
                  groupValue: themeController.themeMode,
                  onChanged: (value) => themeController.setThemeMode(value!),
                  title: const Text('Sistem Teması'),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.light,
                  groupValue: themeController.themeMode,
                  onChanged: (value) => themeController.setThemeMode(value!),
                  title: const Text('Açık Tema'),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.dark,
                  groupValue: themeController.themeMode,
                  onChanged: (value) => themeController.setThemeMode(value!),
                  title: const Text('Koyu Tema'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: authController.signOut,
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Çıkış Yap'),
          ),
        ],
      ),
    );
  }
}
