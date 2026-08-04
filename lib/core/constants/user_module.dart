/// Módulo al que pertenece un usuario del sistema. Se usará a partir de la
/// Fase 2 para segmentar login, navegación y permisos.
enum UserModule {
  ingenieriaClinica('ingenieria_clinica'),
  personalAsistencial('personal_asistencial');

  const UserModule(this.firestoreValue);

  final String firestoreValue;

  static UserModule fromFirestoreValue(String value) {
    return UserModule.values.firstWhere(
      (module) => module.firestoreValue == value,
      orElse: () => throw ArgumentError('Módulo desconocido: $value'),
    );
  }

  /// Igual que [fromFirestoreValue] pero sin lanzar: retorna `null` ante un
  /// valor inesperado, para que el login pueda mostrar un mensaje de negocio
  /// en vez de propagar una excepción no controlada.
  static UserModule? tryParse(String? value) {
    if (value == null) return null;
    for (final module in UserModule.values) {
      if (module.firestoreValue == value) return module;
    }
    return null;
  }
}
