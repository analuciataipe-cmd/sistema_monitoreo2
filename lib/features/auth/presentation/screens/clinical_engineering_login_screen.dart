import 'package:flutter/material.dart';

import '../../../../core/constants/user_module.dart';
import '../widgets/module_login_screen.dart';

class ClinicalEngineeringLoginScreen extends StatelessWidget {
  const ClinicalEngineeringLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleLoginScreen(
      module: UserModule.ingenieriaClinica,
      title: 'Ingeniería Clínica',
      subtitle:
          'Acceso para ingenieros clínicos y personal técnico encargado de '
          'la gestión y mantenimiento de equipos biomédicos.',
    );
  }
}
