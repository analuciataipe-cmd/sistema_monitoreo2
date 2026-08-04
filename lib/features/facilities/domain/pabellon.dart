import 'pabellon_estado.dart';

class Pabellon {
  const Pabellon({
    required this.id,
    required this.nombre,
    this.estado = PabellonEstado.desconocido,
    this.orden = 999,
    this.posX,
    this.posY,
    this.zoomInicial,
  });

  final String id;
  final String nombre;
  final PabellonEstado estado;

  /// Orden de despliegue en listas/desplegables. Los documentos sin `orden`
  /// se envían al final.
  final int orden;

  /// Coordenadas relativas (0–1) sobre `plano_general.svg`, y zoom sugerido
  /// al centrar la vista en este pabellón. Todos opcionales y sin usar
  /// todavía por ninguna pantalla — quedan listos para cuando se calibren
  /// desde Firestore con el plano definitivo del Centro Quirúrgico.
  final double? posX;
  final double? posY;
  final double? zoomInicial;

  factory Pabellon.fromFirestore(String id, Map<String, dynamic> data) {
    return Pabellon(
      id: id,
      nombre: (data['nombre'] as String?) ?? id,
      estado: PabellonEstado.fromFirestoreValue(data['estado'] as String?),
      orden: (data['orden'] as num?)?.toInt() ?? 999,
      posX: (data['posX'] as num?)?.toDouble(),
      posY: (data['posY'] as num?)?.toDouble(),
      zoomInicial: (data['zoomInicial'] as num?)?.toDouble(),
    );
  }
}
