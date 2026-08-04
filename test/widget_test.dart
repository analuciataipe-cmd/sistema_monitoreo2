// Test del tema de la app.
//
// Nota: LoginScreen y GeneralMapScreen dependen de Firebase (FirebaseAuth /
// Firestore) y no se pueden probar aquí sin inicializar Firebase o usar
// mocks (p. ej. paquetes firebase_auth_mocks / fake_cloud_firestore).

import 'package:flutter_test/flutter_test.dart';

import 'package:sistema_monitoreo2/core/theme/app_theme.dart';

void main() {
  test('AppTheme.lightTheme usa Material 3 y el fondo esperado', () {
    final theme = AppTheme.lightTheme;

    expect(theme.useMaterial3, isTrue);
    expect(theme.scaffoldBackgroundColor, AppTheme.lightBackground);
  });
}
