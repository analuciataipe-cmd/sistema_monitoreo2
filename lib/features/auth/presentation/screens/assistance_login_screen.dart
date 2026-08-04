import 'package:flutter/material.dart';

import '../../../../core/constants/user_module.dart';
import '../widgets/module_login_screen.dart';

class AssistanceLoginScreen extends StatelessWidget {
  const AssistanceLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleLoginScreen(
      module: UserModule.personalAsistencial,
      title: 'Personal Asistencial',
      subtitle:
          'Acceso para médicos, enfermeros y demás personal asistencial '
          'encargado del reporte y seguimiento de incidencias.',
    );
  }
}
