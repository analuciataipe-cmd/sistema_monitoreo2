import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'map_legend_card.dart';

/// Plano SVG central: pan/zoom con [InteractiveViewer] + leyenda superpuesta.
/// Todavía sin zonas clicables (ver TODO en el plan de la Fase 3) — la
/// selección de pabellón se hace desde [SideNavPanel] mientras tanto.
class InteractiveMapPanel extends StatelessWidget {
  const InteractiveMapPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD7E0EA)),
      ),
      child: Stack(
        children: [
          InteractiveViewer(
            minScale: 0.5,
            maxScale: 8,
            boundaryMargin: const EdgeInsets.all(200),
            child: Center(
              child: SvgPicture.asset(
                'assets/planos/plano_general.svg',
                fit: BoxFit.contain,
                placeholderBuilder: (_) {
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ),
          const Positioned(
            left: 16,
            bottom: 16,
            child: MapLegendCard(),
          ),
        ],
      ),
    );
  }
}
