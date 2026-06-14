import 'dart:typed_data';

class Reporte {
  final int id;
  final String tipo;
  final String? foto;
  final Uint8List? fotoBytes;
  String estado;
  final double latitud;
  final double longitud;
  final String direccion;

  int? patrulleroAsignadoId;
  String? patrulleroAsignado;
  bool solicitaRefuerzo;
  Reporte({
    required this.id,
    required this.tipo,
    this.foto,
    this.fotoBytes,
    required this.estado,
    required this.latitud,
    required this.longitud,
    required this.direccion,
    this.solicitaRefuerzo = false,
  });
}
