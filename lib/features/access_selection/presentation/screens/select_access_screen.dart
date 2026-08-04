import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';
import '../../../../core/widgets/branded_header.dart';
import '../widgets/access_option_card.dart';

class SelectAccessScreen extends StatelessWidget {
  const SelectAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 280,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0D47A1),
                  Color(0xFF1976D2),
                ],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [
                      const SizedBox(height: 28),
                      const BrandedHeader(
                        title: 'Sistema de Monitoreo de Equipos\n'
                            'Biomédicos de Alto Riesgo',
                        subtitle: 'Selecciona tu tipo de acceso.',
                      ),
                      const SizedBox(height: 34),
                      AccessOptionCard(
                        icon: Icons.engineering_outlined,
                        title: 'Ingeniería Clínica',
                        description:
                            'Acceso para ingenieros clínicos y personal '
                            'técnico encargado de la gestión y '
                            'mantenimiento de equipos biomédicos.',
                        onPressed: () =>
                            context.push(RoutePaths.clinicalEngineeringLogin),
                      ),
                      const SizedBox(height: 16),
                      AccessOptionCard(
                        icon: Icons.medical_services_outlined,
                        title: 'Personal Asistencial',
                        description:
                            'Acceso para médicos, enfermeros y demás '
                            'personal asistencial encargado del reporte y '
                            'seguimiento de incidencias.',
                        onPressed: () =>
                            context.push(RoutePaths.assistanceLogin),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
