import 'package:flutter/foundation.dart';

/// Estado de selección compartido entre los 3 paneles del plano GIS. Solo
/// guarda qué pabellón está seleccionado — los datos en sí (lista de
/// pabellones, salas) los lee cada widget de su propio repositorio/stream.
class MapSelectionProvider extends ChangeNotifier {
  String? _selectedPabellonId;

  String? get selectedPabellonId => _selectedPabellonId;

  void selectPabellon(String? pabellonId) {
    if (_selectedPabellonId == pabellonId) return;
    _selectedPabellonId = pabellonId;
    notifyListeners();
  }
}
