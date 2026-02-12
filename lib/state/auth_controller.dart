import 'dart:async';

import 'package:flutter/material.dart';

import '../models/app_user.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';

class AuthController extends ChangeNotifier {
  AuthController({
    required AuthService authService,
    required ProfileService profileService,
  })  : _authService = authService,
        _profileService = profileService;

  final AuthService _authService;
  final ProfileService _profileService;

  StreamSubscription? _authSubscription;

  bool _loading = true;
  bool _isAuthenticated = false;
  String? _error;
  AppUser? _user;

  bool get loading => _loading;
  bool get isAuthenticated => _isAuthenticated;
  String? get error => _error;
  AppUser? get user => _user;

  Future<void> initialize() async {
    _isAuthenticated = _authService.currentSession != null;
    if (_isAuthenticated) {
      await _loadUser();
    }

    _authSubscription = _authService.authStateChanges.listen((_) async {
      _isAuthenticated = _authService.currentSession != null;
      if (_isAuthenticated) {
        await _loadUser();
      } else {
        _user = null;
      }
      notifyListeners();
    });

    _loading = false;
    notifyListeners();
  }

  Future<void> signInWithGoogle() async {
    _error = null;
    notifyListeners();

    try {
      await _authService.signInWithGoogle();
    } catch (e) {
      _error = 'Google girişi başarısız: $e';
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  Future<void> _loadUser() async {
    _user = await _profileService.getCurrentUserProfile();
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
