import 'package:flutter/material.dart';

/// Sección de acceso rápido por huella. Deshabilitada hasta que exista una
/// implementación real (ver lib/features/auth/data/biometric_service.dart,
/// aún vacío).
class BiometricQuickAccessNotice extends StatelessWidget {
  const BiometricQuickAccessNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: Colors.grey.shade300)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Acceso rápido',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
            ),
            Expanded(child: Divider(color: Colors.grey.shade300)),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: null,
            icon: const Icon(Icons.fingerprint),
            label: const Text('Ingresar con huella'),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'La biometría se habilitará después del primer ingreso.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
