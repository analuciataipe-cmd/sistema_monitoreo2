import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../auth/presentation/providers/session_provider.dart';
import '../../../facilities/data/pabellones_repository.dart';
import '../../../facilities/domain/pabellon.dart';
import '../providers/map_selection_provider.dart';
import '../widgets/element_detail_panel.dart';
import '../widgets/interactive_map_panel.dart';
import '../widgets/side_nav_panel.dart';

/// Pantalla principal de Ingeniería Clínica: plano GIS con panel izquierdo,
/// mapa central y panel derecho. Responsive: 3 columnas en desktop/web,
/// drawer + panel inferior en mobile (ver core/responsive/breakpoints.dart).
class ClinicalEngineeringHomeScreen extends StatelessWidget {
  const ClinicalEngineeringHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MapSelectionProvider()),
        StreamProvider<List<Pabellon>>(
          create: (_) => PabellonesRepository().pabellonesStream(),
          initialData: const [],
        ),
      ],
      child: const ResponsiveLayout(
        mobile: _MobileLayout(),
        desktop: _DesktopLayout(),
      ),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _clinicalEngineeringAppBar(context),
      body: const Row(
        children: [
          SizedBox(width: 280, child: SideNavPanel()),
          Expanded(child: InteractiveMapPanel()),
          SizedBox(width: 320, child: ElementDetailPanel()),
        ],
      ),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  const _MobileLayout();

  @override
  Widget build(BuildContext context) {
    final hasSelection =
        context.watch<MapSelectionProvider>().selectedPabellonId != null;

    return Scaffold(
      appBar: _clinicalEngineeringAppBar(context),
      drawer: const Drawer(child: SideNavPanel()),
      body: Column(
        children: [
          const Expanded(child: InteractiveMapPanel()),
          if (hasSelection)
            const SizedBox(height: 260, child: ElementDetailPanel()),
        ],
      ),
    );
  }
}

PreferredSizeWidget _clinicalEngineeringAppBar(BuildContext context) {
  return AppBar(
    title: const Text('Plano general'),
    centerTitle: true,
    actions: [
      IconButton(
        tooltip: 'Cerrar sesión',
        icon: const Icon(Icons.logout),
        onPressed: () => context.read<SessionProvider>().signOut(),
      ),
    ],
  );
}
