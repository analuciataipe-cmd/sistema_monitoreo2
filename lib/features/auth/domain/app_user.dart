import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/user_module.dart';

/// Perfil de negocio del usuario autenticado, leído de `usuarios/{uid}`.
/// Distinto del `User` de FirebaseAuth (que solo tiene uid/email/etc.):
/// este modelo agrega módulo, rol y estado, que son los que gobiernan a qué
/// parte del sistema puede entrar.
class AppUser {
  const AppUser({
    required this.uid,
    required this.nombre,
    required this.correo,
    required this.modulo,
    required this.rol,
    required this.activo,
    required this.ultimoAccesoEn,
    required this.creadoEn,
  });

  final String uid;
  final String nombre;
  final String correo;
  final UserModule modulo;
  final String rol;
  final bool activo;
  final DateTime? ultimoAccesoEn;
  final DateTime? creadoEn;

  factory AppUser.fromFirestore({
    required String uid,
    required Map<String, dynamic> data,
    required UserModule modulo,
  }) {
    return AppUser(
      uid: uid,
      nombre: (data['nombre'] as String?) ?? '',
      correo: (data['correo'] as String?) ?? '',
      modulo: modulo,
      rol: (data['rol'] as String?) ?? '',
      activo: (data['activo'] as bool?) ?? false,
      ultimoAccesoEn: (data['ultimoAccesoEn'] as Timestamp?)?.toDate(),
      creadoEn: (data['creadoEn'] as Timestamp?)?.toDate(),
    );
  }
}
