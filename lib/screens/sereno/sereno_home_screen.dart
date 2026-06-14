import 'package:flutter/material.dart';
import 'dart:async';
import 'package:latlong2/latlong.dart';
import '../../services/mock_data_service.dart';
import 'package:flutter_map/flutter_map.dart';
import 'cierre_reporte_screen.dart';

class SerenoHomeScreen extends StatefulWidget {
  const SerenoHomeScreen({super.key});
  @override
  State<SerenoHomeScreen> createState() =>
      _SerenoHomeScreenState();
}

class _SerenoHomeScreenState
    extends State<SerenoHomeScreen> {
      String obtenerProtocolo(String tipo) {
        switch (tipo) {
          case "Peleas por ebriedad":
            return """
            1. Evaluar riesgos.
            2. Mantener distancia segura.
            3. Intentar disuasión verbal.
            4. Solicitar apoyo si existe agresión.
            5. Coordinar con PNP si corresponde.
            """;

          case "Consumo en via publica":
            return """
            1. Identificar involucrados.
            2. Informar ordenanza municipal.
            3. Registrar observaciones.
            4. Dispersar concentración.
            """;

          case "Ruidos molestos":
            return """
            1. Verificar origen.
            2. Dialogar con responsables.
            3. Informar normativa.
            4. Registrar reincidencias.
            """;

          default:
            return """
          Seguir protocolo general de serenazgo.
          """;
        }
      }

  final int patrulleroActual = 1;
  List<LatLng> rutaRecorrida = [];
  void iniciarDespliegue(reporte) {
    final patrullero =
        MockDataService.patrulleros.firstWhere(
      (p) => p.id == patrulleroActual,
    );

    final ruta = [
      // Posición inicial patrullero
      const LatLng(-18.015904, -70.253302),
      const LatLng(-18.015658, -70.252972),
      const LatLng(-18.015524, -70.252815),
      const LatLng(-18.015282, -70.252523),
      const LatLng(-18.015385, -70.252333),
      const LatLng(-18.015493, -70.252123),
      const LatLng(-18.015549, -70.252002),
      const LatLng(-18.015570, -70.251954),
      const LatLng(-18.015452, -70.251835),
      const LatLng(-18.015365, -70.251746),
      const LatLng(-18.015230, -70.251604),
      const LatLng(-18.015072, -70.251384),
      const LatLng(-18.014932, -70.251191),
      const LatLng(-18.014842, -70.251078),
      const LatLng(-18.014553, -70.250650),
      const LatLng(-18.014332, -70.250342),
      const LatLng(-18.014103, -70.250036),
      const LatLng(-18.014,-70.250,),
    ];

    int paso = 0;
    Timer.periodic(
      const Duration(seconds: 2),
      (timer) {
        if (paso >= ruta.length) {
          timer.cancel();
          setState(() {
            reporte.estado =
                "En atencion";
            patrullero.estado =
                "Atendiendo";
          });
          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content: Text(
                "Patrullero llegó al incidente",
              ),
            ),
          );

          return;
        }

        setState(() {
          patrullero.latitud =
              ruta[paso].latitude;
          patrullero.longitud =
              ruta[paso].longitude;
          rutaRecorrida.add(
            ruta[paso],
          );
        });
        paso++;
      },
    );
  }
  @override
  
  Widget build(BuildContext context) {

    final reportesAsignados =
        MockDataService.reportes.where(
      (reporte) =>
          reporte.patrulleroAsignadoId ==
          patrulleroActual,
    ).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Patrullero Norte",
        ),
      ),

      body: reportesAsignados.isEmpty

          ? const Center(
              child: Text(
                "No hay incidencias asignadas",
              ),
            )

          : ListView.builder(
              itemCount:
                  reportesAsignados.length,

              itemBuilder: (context, index) {
                final reporte =
                    reportesAsignados[index];

                return Card(
                  margin:
                      const EdgeInsets.all(10),

                  child: Padding(
                    padding:
                        const EdgeInsets.all(12),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          reporte.tipo,
                          style:
                              const TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          reporte.direccion,
                        ),
                        const SizedBox(height: 15),
                        SizedBox(
                          height: 250,

                          child: FlutterMap(
                            options: MapOptions(
                              initialCenter: LatLng(
                                reporte.latitud,
                                reporte.longitud,
                              ),
                              initialZoom: 15,
                            ),

                            children: [
                              TileLayer(
                                urlTemplate:
                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                              ),

                              MarkerLayer(
                                markers: [

                                  Marker(
                                    point: LatLng(
                                      reporte.latitud,
                                      reporte.longitud,
                                    ),
                                    width: 50,
                                    height: 50,
                                    child: const Icon(
                                      Icons.location_on,
                                      color: Colors.red,
                                      size: 40,
                                    ),
                                  ),
                                  Marker(
                                    point: LatLng(
                                      MockDataService
                                          .patrulleros
                                          .firstWhere(
                                            (p) =>
                                                p.id ==
                                                patrulleroActual,
                                          )
                                          .latitud,
                                      MockDataService
                                          .patrulleros
                                          .firstWhere(
                                            (p) =>
                                                p.id ==
                                                patrulleroActual,
                                          )
                                          .longitud,
                                    ),
                                    width: 50,
                                    height: 50,
                                    child: const Icon(
                                      Icons.local_police,
                                      color: Colors.blue,
                                      size: 40,
                                    ),
                                  ),
                                ],
                              ),

                              if (rutaRecorrida.length >= 2)
                                PolylineLayer(
                                  polylines: [
                                    Polyline(
                                      points: rutaRecorrida,
                                      strokeWidth: 5,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Estado: ${reporte.estado}",
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Patrullero: ${reporte.patrulleroAsignado ?? 'Sin asignar'}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),

                        if (reporte.estado == "Asignado")
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.check),
                            label: const Text(
                              "Aceptar Atención",
                            ),
                            onPressed: () {

                              setState(() {
                                reporte.estado =
                                    "Despliegue";

                              });
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Incidencia aceptada",
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        if (reporte.estado == "Despliegue")
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(
                              Icons.directions_car,
                            ),
                            label: const Text(
                              "Simular Avance",
                            ),
                            onPressed: () {
                              iniciarDespliegue(
                                reporte,
                              );

                            },
                          ),
                        ),
                        if (reporte.estado == "En atencion")
                        Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                icon: const Icon(
                                  Icons.menu_book,
                                ),
                                label: const Text(
                                  "Consultar Protocolo",
                                ),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text(
                                        "Protocolo de Atención",
                                      ),
                                      content: Text(
                                        obtenerProtocolo(
                                          reporte.tipo,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                icon: const Icon(
                                  Icons.support_agent,
                                ),
                                label: const Text(
                                  "Solicitar Refuerzo",
                                ),
                                onPressed: () {
                                  setState(() {
                                    reporte.solicitaRefuerzo =
                                        true;
                                  });
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Refuerzo solicitado",
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 10),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                icon: const Icon(
                                  Icons.check_circle,
                                ),
                                label: const Text(
                                  "Situación Controlada",
                                ),
                                onPressed: () async {

                                  final resultado =
                                      await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          CierreReporteScreen(
                                        reporte: reporte,
                                      ),
                                    ),
                                  );

                                  if (resultado == true) {
                                    setState(() {});
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
