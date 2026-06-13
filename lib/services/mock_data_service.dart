import '../models/reporte.dart';
import '../models/patrullero.dart';

class MockDataService {
  static final List<Reporte> reportes = [];

  static final List<Patrullero> patrulleros = [

  Patrullero(
    id: 1,
    nombre: "Patrullero Norte",
    estado: "Disponible",
  ),

  Patrullero(
    id: 2,
    nombre: "Patrullero Centro",
    estado: "Disponible",
  ),

  Patrullero(
    id: 3,
    nombre: "Patrullero Sur",
    estado: "Disponible",
  ),
];
}

