import 'package:flutter/material.dart';

/// Encabezado institucional: icono, título y subtítulo. Lo reutilizan
/// SelectAccessScreen y los 2 logins (Ingeniería Clínica / Personal
/// Asistencial), cada uno con su propio título/subtítulo.
class BrandedHeader extends StatelessWidget {
  const BrandedHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.local_hospital,
            size: 48,
            color: Color(0xFF1565C0),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 15,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
