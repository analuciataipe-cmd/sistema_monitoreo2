import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/providers/session_provider.dart';

/// Placeholder mínimo del módulo Personal Asistencial: solo confirma que el
/// login/roles funcionan y da un punto de salida (logout). La interfaz real
/// (selección de sala, equipos, reporte de incidencias) es la Fase 4.
class AssistanceHomeScreen extends StatelessWidget {
  const AssistanceHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appUser = context.watch<SessionProvider>().appUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Asistencial'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<SessionProvider>().signOut(),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.medical_services_outlined, size: 56),
              const SizedBox(height: 16),
              Text(
                'Hola, ${appUser?.nombre ?? ''}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'El módulo de Personal Asistencial está en construcción.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
