import 'package:flutter/material.dart';

/// Pantalla de carga simple, reutilizada mientras se resuelve el estado de
/// sesión u otras esperas iniciales de la app.
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
