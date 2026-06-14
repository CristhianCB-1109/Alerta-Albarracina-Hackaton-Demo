import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'descartar_reporte_screen.dart';

import '../../models/reporte.dart';
import '../../services/mock_data_service.dart';

class OperadorHomeScreen extends StatefulWidget {
  const OperadorHomeScreen({super.key});

  @override
  State<OperadorHomeScreen> createState() =>
      _OperadorHomeScreenState();
}

class _OperadorHomeScreenState
    extends State<OperadorHomeScreen> {

  void mostrarDetalle(Reporte reporte) {

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,

      builder: (_) {

        return Padding(
          padding: const EdgeInsets.all(16),

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  reporte.tipo,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    const Icon(
                      Icons.location_on,
                      color: Colors.red,
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        reporte.direccion,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Text(
                  "Estado: ${reporte.estado}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                if (reporte.estado == "Descartado")
                  Container(
                    margin: const EdgeInsets.only(
                      top: 10,
                    ),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Motivo del descarte",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          reporte.motivoDescarte ??
                              "No especificado",
                        ),
                      ],
                    ),
                  ),
                if (reporte.solicitaRefuerzo)
                  Container(
                    margin: const EdgeInsets.only(
                      top: 10,
                    ),

                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),

                    child: const Row(
                      children: [

                        Icon(
                          Icons.warning,
                          color: Colors.orange,
                        ),

                        SizedBox(width: 8),

                        Expanded(
                          child: Text(
                            "Patrullero solicita refuerzo",
                          ),
                        ),
                      ],
                    ),
                  ),
                if (reporte.patrulleroAsignado != null)
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                    ),
                    child: Text(
                      "Patrullero: ${reporte.patrulleroAsignado}",
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                const SizedBox(height: 20),

                if (reporte.fotoBytes != null)

                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(12),

                    child: Image.memory(
                      reporte.fotoBytes!,
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                const SizedBox(height: 20),

                if (reporte.estado != "Descartado")
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    icon: const Icon(
                      Icons.local_police,
                    ),

                    label: const Text(
                      "Asignar Sereno",
                    ),

                    onPressed: () {
                      mostrarPatrulleros(
                        reporte,
                      );
                    }
                  ),
                ),
                const SizedBox(height: 10),
                if (reporte.estado != "Descartado")
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      icon: const Icon(
                        Icons.cancel,
                      ),

                      label: const Text(
                        "Descartar Reporte",
                      ),

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.red,
                        foregroundColor:
                            Colors.white,
                      ),

                      onPressed: () async {

                        final resultado =
                            await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DescartarReporteScreen(
                              reporte: reporte,
                            ),
                          ),
                        );

                        if (resultado == true) {

                          setState(() {});

                          Navigator.pop(context);

                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Reporte descartado",
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
  void mostrarPatrulleros(Reporte reporte) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            "Seleccionar Patrullero",
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount:
                  MockDataService.patrulleros.length,
              itemBuilder: (context, index) {
                final patrullero =
                    MockDataService.patrulleros[index];
                return ListTile(
                  leading: const Icon(
                    Icons.local_police,
                  ),
                  title:
                      Text(patrullero.nombre),
                  subtitle:
                      Text(patrullero.estado),
                  onTap: () {
                    setState(() {
                      reporte.estado =
                          "Asignado";
                      reporte.patrulleroAsignado =
                          patrullero.nombre;
                      reporte.patrulleroAsignadoId =
                          patrullero.id;
                      patrullero.estado =
                          "Asignado";
                    });

                    Navigator.pop(context);
                    Navigator.pop(context);

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                          "${patrullero.nombre} asignado",
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Central de Operaciones",
        ),
      ),

      body: Stack(
        children: [

          FlutterMap(

            options: MapOptions(

              initialCenter: LatLng(
                -18.014,
                -70.250,
              ),

              initialZoom: 14,
            ),

            children: [

              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              ),

              MarkerLayer(

                markers:
                    MockDataService.reportes.map(
                  (reporte) {

                    return Marker(

                      point: LatLng(
                        reporte.latitud,
                        reporte.longitud,
                      ),

                      width: 60,
                      height: 60,

                      child: GestureDetector(

                        onTap: () {

                          mostrarDetalle(
                            reporte,
                          );

                        },

                        child: Icon(
                        Icons.location_on,
                        color: reporte.estado ==
                                "Descartado"
                            ? Colors.grey
                            : reporte.solicitaRefuerzo
                                ? Colors.orange
                                : Colors.red,
                        size: 45,
                      ),
                      ),
                    );
                  },
                ).toList(),
              ),
            ],
          ),

          Positioned(
            top: 15,
            left: 15,
            right: 15,

            child: Card(
              elevation: 5,

              child: Padding(
                padding:
                    const EdgeInsets.all(12),

                child: Row(
                  children: [

                    const Icon(
                      Icons.warning,
                      color: Colors.orange,
                    ),

                    const SizedBox(width: 10),

                    Text(
                      "Incidencias activas: ${MockDataService.reportes.where((r) => r.estado != "Descartado").length}",
                      style:
                          const TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),                  
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}