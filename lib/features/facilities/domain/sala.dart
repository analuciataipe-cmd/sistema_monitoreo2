class Sala {
  const Sala({
    required this.id,
    required this.nombre,
    required this.pabellonId,
    required this.orden,
  });

  final String id;
  final String nombre;
  final String pabellonId;
  final int orden;

  factory Sala.fromFirestore(String id, Map<String, dynamic> data) {
    return Sala(
      id: id,
      nombre: (data['nombre'] as String?) ?? id,
      pabellonId: (data['pabellonId'] as String?) ?? '',
      orden: (data['orden'] as num?)?.toInt() ?? 999,
    );
  }
}
