import '../models/reporte.dart';
import '../models/patrullero.dart';
import '../models/usuario.dart';

class MockDataService {
  static bool modoSinConexion = false;
  static Usuario usuarioActual =
    Usuario(
      id: 1,
      nombre: "Ciudadano Demo",

      reportesValidos: 8,
      reportesFalsos: 1,
    );
  static final List<Reporte> reportes = [];
  
  static final List<Patrullero> patrulleros = [

  Patrullero(
    id: 1,
    nombre: "Patrullero Norte",
    estado: "Disponible",
    latitud: -18.016062,
    longitud: -70.253483,
  ),

  Patrullero(
    id: 2,
    nombre: "Patrullero Centro",
    estado: "Disponible",
    latitud: -18.017,
    longitud: -70.248,
  ),

  Patrullero(
    id: 3,
    nombre: "Patrullero Sur",
    estado: "Disponible",
    latitud: -18.021,
    longitud: -70.245,
  ),
];
}

