/// Error de negocio del login (módulo incorrecto, cuenta inactiva, perfil
/// inexistente o incompleto) — distinto de [FirebaseAuthException], que solo
/// cubre errores de credenciales.
class AuthValidationException implements Exception {
  const AuthValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}
