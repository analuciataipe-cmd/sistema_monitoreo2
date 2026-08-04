import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../facilities/domain/pabellon.dart';
import '../providers/map_selection_provider.dart';
import 'map_legend_card.dart';

/// Panel izquierdo: desplegable alternativo de pabellón, lista de
/// pabellones y contador de incidencias pendientes.
class SideNavPanel extends StatelessWidget {
  const SideNavPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final pabellones = context.watch<List<Pabellon>>();
    final sorted = [...pabellones]..sort((a, b) => a.orden.compareTo(b.orden));
    final selectedId = context.watch<MapSelectionProvider>().selectedPabellonId;

    return Material(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: DropdownButtonFormField<String>(
                initialValue: selectedId,
                decoration: const InputDecoration(
                  labelText: 'Seleccionar pabellón',
                  prefixIcon: Icon(Icons.apartment_outlined),
                ),
                items: sorted
                    .map(
                      (p) => DropdownMenuItem(value: p.id, child: Text(p.nombre)),
                    )
                    .toList(),
                onChanged: (value) =>
                    context.read<MapSelectionProvider>().selectPabellon(value),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: _IncidentCounterChip(count: 0),
            ),
            const Divider(height: 24),
            Expanded(
              child: sorted.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Todavía no hay pabellones cargados en Firestore.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: sorted.length,
                      itemBuilder: (context, index) {
                        final pabellon = sorted[index];
                        final isSelected = pabellon.id == selectedId;
                        return ListTile(
                          selected: isSelected,
                          selectedTileColor: const Color(0xFFE3F2FD),
                          leading: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: MapLegendCard.colorByEstado[pabellon.estado],
                              shape: BoxShape.circle,
                            ),
                          ),
                          title: Text(pabellon.nombre),
                          onTap: () => context
                              .read<MapSelectionProvider>()
                              .selectPabellon(pabellon.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IncidentCounterChip extends StatelessWidget {
  const _IncidentCounterChip({required this.count});

  // Placeholder fijo: la colección 'incidencias' no existe todavía
  // (Fase 5). Cuando exista, se conecta a un stream real.
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.report_problem_outlined,
            color: Color(0xFFEF6C00),
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Incidencias pendientes',
              style: TextStyle(color: Colors.grey.shade800, fontSize: 13),
            ),
          ),
          Text(
            '$count',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFEF6C00),
            ),
          ),
        ],
      ),
    );
  }
}
