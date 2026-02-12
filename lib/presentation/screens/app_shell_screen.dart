import 'package:flutter/material.dart';

import '../../state/auth_controller.dart';
import '../../state/theme_controller.dart';
import 'chat_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'roadmap_screen.dart';

class AppShellScreen extends StatefulWidget {
  const AppShellScreen({
    required this.authController,
    required this.themeController,
    super.key,
  });

  final AuthController authController;
  final ThemeController themeController;

  @override
  State<AppShellScreen> createState() => _AppShellScreenState();
}

class _AppShellScreenState extends State<AppShellScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const ChatScreen(),
      const RoadmapScreen(),
      HomeScreen(authController: widget.authController),
      ProfileScreen(
        authController: widget.authController,
        themeController: widget.themeController,
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.route_outlined), label: 'Yol Haritası'),
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Ana Sayfa'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}
