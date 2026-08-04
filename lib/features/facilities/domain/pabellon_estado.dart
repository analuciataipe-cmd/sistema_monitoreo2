/// Estado operativo de un pabellón, usado para el color en el mapa y la
/// leyenda. `desconocido` cubre documentos sin `estado` válido en Firestore
/// todavía, para que datos incompletos no rompan la UI.
enum PabellonEstado {
  operativo('operativo'),
  enMantenimiento('en_mantenimiento'),
  fueraDeServicio('fuera_de_servicio'),
  desconocido(null);

  const PabellonEstado(this.firestoreValue);

  final String? firestoreValue;

  static PabellonEstado fromFirestoreValue(String? value) {
    if (value == null) return PabellonEstado.desconocido;
    for (final estado in PabellonEstado.values) {
      if (estado.firestoreValue == value) return estado;
    }
    return PabellonEstado.desconocido;
  }
}
