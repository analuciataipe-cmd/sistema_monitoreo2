import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../facilities/data/salas_repository.dart';
import '../../../facilities/domain/pabellon.dart';
import '../../../facilities/domain/pabellon_estado.dart';
import '../../../facilities/domain/sala.dart';
import '../providers/map_selection_provider.dart';
import 'map_legend_card.dart';

/// Panel derecho: información del pabellón seleccionado (nombre, estado,
/// orden y sus salas). Estado vacío cuando no hay selección todavía.
class ElementDetailPanel extends StatelessWidget {
  const ElementDetailPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedId = context.watch<MapSelectionProvider>().selectedPabellonId;
    final pabellones = context.watch<List<Pabellon>>();

    Pabellon? selected;
    for (final pabellon in pabellones) {
      if (pabellon.id == selectedId) {
        selected = pabellon;
        break;
      }
    }

    return Material(
      color: Colors.white,
      child: SafeArea(
        child: selected == null
            ? const _EmptyState()
            : _PabellonDetails(pabellon: selected),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.touch_app_outlined, size: 40, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              'Selecciona un pabellón en la lista o el desplegable.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

class _PabellonDetails extends StatelessWidget {
  const _PabellonDetails({required this.pabellon});

  final Pabellon pabellon;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pabellon.nombre,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _EstadoChip(estado: pabellon.estado),
          const SizedBox(height: 16),
          Text('Orden: ${pabellon.orden}', style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 24),
          Text(
            'Salas',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700),
          ),
          const SizedBox(height: 8),
          _SalasList(pabellonId: pabellon.id),
        ],
      ),
    );
  }
}

class _SalasList extends StatelessWidget {
  const _SalasList({required this.pabellonId});

  final String pabellonId;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Sala>>(
      stream: SalasRepository().salasStream(pabellonId: pabellonId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: LinearProgressIndicator(),
          );
        }

        final salas = snapshot.data ?? const <Sala>[];
        if (salas.isEmpty) {
          return Text(
            'Todavía no hay salas registradas para este pabellón.',
            style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
          );
        }

        return Column(
          children: salas
              .map(
                (sala) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.meeting_room_outlined),
                  title: Text(sala.nombre),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _EstadoChip extends StatelessWidget {
  const _EstadoChip({required this.estado});

  final PabellonEstado estado;

  @override
  Widget build(BuildContext context) {
    final color = MapLegendCard.colorByEstado[estado] ?? Colors.grey;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            MapLegendCard.labelByEstado[estado] ?? '',
            style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
