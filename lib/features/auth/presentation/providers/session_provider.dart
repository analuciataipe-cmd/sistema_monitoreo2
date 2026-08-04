import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/constants/user_module.dart';
import '../../data/auth_service.dart';
import '../../domain/app_user.dart';

/// Expone el perfil de sesión (`AppUser?`) a toda la app y sirve como
/// `refreshListenable` de go_router para disparar sus redirects.
class SessionProvider extends ChangeNotifier {
  SessionProvider({AuthService? authService})
      : _authService = authService ?? AuthService() {
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen(
      _handleAuthStateChanged,
    );
  }

  final AuthService _authService;
  late final StreamSubscription<User?> _authSubscription;

  AppUser? _appUser;
  bool _isInitializing = true;

  AppUser? get appUser => _appUser;
  bool get isAuthenticated => _appUser != null;
  bool get isInitializing => _isInitializing;

  Future<void> _handleAuthStateChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _appUser = null;
      _isInitializing = false;
      notifyListeners();
      return;
    }

    // Si el cambio vino de signIn() explícito, _appUser ya quedó seteado
    // para este mismo uid — no hace falta releer Firestore.
    if (_appUser?.uid == firebaseUser.uid) {
      _isInitializing = false;
      notifyListeners();
      return;
    }

    // Sesión persistida (p. ej. reinicio de la app): recargar el perfil y
    // revalidar que siga activo, sin exigir un módulo esperado.
    final appUser = await _authService.loadActiveProfile(firebaseUser.uid);
    if (appUser == null) {
      await _authService.signOut();
      _appUser = null;
    } else {
      _appUser = appUser;
    }
    _isInitializing = false;
    notifyListeners();
  }

  Future<AppUser> signIn({
    required String email,
    required String password,
    required UserModule expectedModule,
  }) async {
    final appUser = await _authService.signIn(
      email: email,
      password: password,
      expectedModule: expectedModule,
    );
    _appUser = appUser;
    notifyListeners();
    return appUser;
  }

  Future<void> signOut() {
    return _authService.signOut();
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    super.dispose();
  }
}
