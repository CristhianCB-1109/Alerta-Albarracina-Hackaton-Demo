class Usuario {
  final int id;
  final String nombre;
  int reportesValidos;
  int reportesFalsos;

  Usuario({
    required this.id,
    required this.nombre,
    this.reportesValidos = 0,
    this.reportesFalsos = 0,
  });

  double get confiabilidad {

    final total =
        reportesValidos + reportesFalsos;
    if (total == 0) {
      return 100;
    }
    return (reportesValidos / total) * 100;
  }

  String get nivelConfianza {

    if (confiabilidad >= 80) {
      return "ALTA";
    }
    if (confiabilidad >= 50) {
      return "MEDIA";
    }
    return "BAJA";
  }
}