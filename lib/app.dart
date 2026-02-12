import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'presentation/screens/auth_gate.dart';
import 'state/theme_controller.dart';

class KariyerPusulasiApp extends StatefulWidget {
  const KariyerPusulasiApp({super.key});

  @override
  State<KariyerPusulasiApp> createState() => _KariyerPusulasiAppState();
}

class _KariyerPusulasiAppState extends State<KariyerPusulasiApp> {
  final ThemeController _themeController = ThemeController();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _themeController,
      builder: (_, __) {
        return MaterialApp(
          title: 'Kariyer Pusulası',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _themeController.themeMode,
          home: AuthGate(themeController: _themeController),
        );
      },
    );
  }
}
