import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/constants/firestore_paths.dart';
import '../../../core/constants/user_module.dart';
import '../domain/app_user.dart';
import '../domain/auth_exceptions.dart';

/// Único servicio de autenticación de la app. Lo usan los dos logins
/// (Ingeniería Clínica / Personal Asistencial) y SessionProvider — nadie más
/// habla directo con FirebaseAuth ni con `usuarios/{uid}`.
class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Autentica contra Firebase y valida que el usuario pertenezca a
  /// [expectedModule] y esté activo. Si alguna validación falla, cierra la
  /// sesión recién creada y lanza [AuthValidationException] con el mensaje
  /// a mostrar. Las credenciales inválidas propagan [FirebaseAuthException]
  /// tal cual las lanza FirebaseAuth.
  Future<AppUser> signIn({
    required String email,
    required String password,
    required UserModule expectedModule,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final uid = credential.user!.uid;
    final docRef = _firestore.collection(FirestorePaths.usuarios).doc(uid);
    final doc = await docRef.get();

    if (!doc.exists) {
      await _firebaseAuth.signOut();
      throw const AuthValidationException(
        'No se encontró un perfil de usuario asociado a esta cuenta.',
      );
    }

    final data = doc.data()!;
    final modulo = UserModule.tryParse(data['modulo'] as String?);

    if (modulo == null || modulo != expectedModule) {
      await _firebaseAuth.signOut();
      throw AuthValidationException(_moduleMismatchMessage(expectedModule));
    }

    final activo = (data['activo'] as bool?) ?? false;
    if (!activo) {
      await _firebaseAuth.signOut();
      throw const AuthValidationException(
        'Tu cuenta está inactiva. Contacta al administrador del sistema.',
      );
    }

    final rol = (data['rol'] as String?) ?? '';
    if (rol.isEmpty) {
      await _firebaseAuth.signOut();
      throw const AuthValidationException(
        'Tu perfil no tiene un rol asignado. Contacta al administrador del '
        'sistema.',
      );
    }

    await docRef.update({'ultimoAccesoEn': FieldValue.serverTimestamp()});

    return AppUser.fromFirestore(uid: uid, data: data, modulo: modulo);
  }

  /// Recarga el perfil de una sesión ya iniciada por FirebaseAuth (p. ej. al
  /// reabrir la app con sesión persistida). No exige un módulo esperado —
  /// solo confirma que el perfil siga existiendo y activo. Retorna `null` si
  /// la sesión ya no debe considerarse válida.
  Future<AppUser?> loadActiveProfile(String uid) async {
    final doc = await _firestore.collection(FirestorePaths.usuarios).doc(uid).get();
    if (!doc.exists) return null;

    final data = doc.data()!;
    final modulo = UserModule.tryParse(data['modulo'] as String?);
    final activo = (data['activo'] as bool?) ?? false;
    final rol = (data['rol'] as String?) ?? '';

    if (modulo == null || !activo || rol.isEmpty) return null;

    return AppUser.fromFirestore(uid: uid, data: data, modulo: modulo);
  }

  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }

  String _moduleMismatchMessage(UserModule expectedModule) {
    switch (expectedModule) {
      case UserModule.ingenieriaClinica:
        return 'El usuario ingresado no pertenece al módulo de Ingeniería '
            'Clínica.';
      case UserModule.personalAsistencial:
        return 'El usuario ingresado no pertenece al módulo de Personal '
            'Asistencial.';
    }
  }
}
