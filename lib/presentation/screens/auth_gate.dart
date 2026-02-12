import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../../services/profile_service.dart';
import '../../state/auth_controller.dart';
import '../../state/theme_controller.dart';
import 'app_shell_screen.dart';
import 'login_screen.dart';
import 'splash_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({required this.themeController, super.key});

  final ThemeController themeController;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final AuthController _authController;

  @override
  void initState() {
    super.initState();
    _authController = AuthController(
      authService: AuthService(),
      profileService: ProfileService(),
    )..initialize();
  }

  @override
  void dispose() {
    _authController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _authController,
      builder: (_, __) {
        if (_authController.loading) {
          return const SplashScreen();
        }

        if (!_authController.isAuthenticated) {
          return LoginScreen(authController: _authController);
        }

        return AppShellScreen(
          authController: _authController,
          themeController: widget.themeController,
        );
      },
    );
  }
}
