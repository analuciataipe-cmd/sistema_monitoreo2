import 'package:flutter/material.dart';

import '../../../facilities/domain/pabellon_estado.dart';

/// Leyenda de estados superpuesta sobre el mapa (estilo GIS). También expone
/// [colorByEstado]/[labelByEstado] como fuente única de verdad de color y
/// texto por estado, reutilizada por el panel izquierdo y el derecho.
class MapLegendCard extends StatelessWidget {
  const MapLegendCard({super.key});

  static const Map<PabellonEstado, Color> colorByEstado = {
    PabellonEstado.operativo: Color(0xFF2E7D32),
    PabellonEstado.enMantenimiento: Color(0xFFF9A825),
    PabellonEstado.fueraDeServicio: Color(0xFFC62828),
    PabellonEstado.desconocido: Color(0xFF9E9E9E),
  };

  static const Map<PabellonEstado, String> labelByEstado = {
    PabellonEstado.operativo: 'Operativo',
    PabellonEstado.enMantenimiento: 'En mantenimiento',
    PabellonEstado.fueraDeServicio: 'Fuera de servicio',
    PabellonEstado.desconocido: 'Sin datos',
  };

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Leyenda',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 6),
            for (final estado in PabellonEstado.values) _LegendRow(estado: estado),
          ],
        ),
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.estado});

  final PabellonEstado estado;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: MapLegendCard.colorByEstado[estado],
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            MapLegendCard.labelByEstado[estado] ?? '',
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
