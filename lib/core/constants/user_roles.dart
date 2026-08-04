import 'user_module.dart';

/// Roles conocidos por módulo. Es una lista abierta (no un enum cerrado)
/// porque el negocio espera seguir agregando roles nuevos por módulo.
class UserRoles {
  const UserRoles._();

  static const List<String> ingenieriaClinica = [
    'ingeniero_clinico',
    'tecnico_biomedico',
    'encargado_ingenieria_clinica',
    'administrador',
  ];

  static const List<String> personalAsistencial = [
    'medico',
    'enfermeria',
  ];

  static List<String> forModule(UserModule module) {
    switch (module) {
      case UserModule.ingenieriaClinica:
        return ingenieriaClinica;
      case UserModule.personalAsistencial:
        return personalAsistencial;
    }
  }
}
