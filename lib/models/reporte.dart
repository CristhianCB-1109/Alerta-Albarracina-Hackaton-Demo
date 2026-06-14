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
  String? motivoDescarte;
  String? fechaDescarte;

  int? patrulleroAsignadoId;
  String? patrulleroAsignado;
  bool solicitaRefuerzo;

  String? resultadoFinal;
  String? observacionFinal;
  String? fotoCierre;
  String? fechaCierre;
  bool enviadoPorSms;

  Reporte({
    required this.id,
    required this.tipo,
    this.foto,
    this.fotoBytes,
    required this.estado,
    required this.latitud,
    required this.longitud,
    required this.direccion,
    this.motivoDescarte,
    this.fechaDescarte,
    this.solicitaRefuerzo = false,
    this.resultadoFinal,
    this.observacionFinal,
    this.fotoCierre,
    this.fechaCierre,
    this.enviadoPorSms = false,
  });
}
