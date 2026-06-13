class Reporte {
  final int id;
  final String tipo;
  final String? foto;
  String estado;
  final double latitud;
  final double longitud;
  final String direccion;

  Reporte({
    required this.id,
    required this.tipo,
    this.foto,
    required this.estado,
    required this.latitud,
    required this.longitud,
    required this.direccion,
  });
}