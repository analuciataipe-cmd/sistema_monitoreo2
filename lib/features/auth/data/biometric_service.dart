import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  Future<bool> authenticate() async {
    try {
      final bool supported = await _localAuth.isDeviceSupported();

      if (!supported) {
        return false;
      }

      return await _localAuth.authenticate(
        localizedReason: 'Use su huella para ingresar al sistema',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
    } catch (error) {
      return false;
    }
  }
}
