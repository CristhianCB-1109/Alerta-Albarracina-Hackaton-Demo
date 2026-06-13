import 'package:flutter/material.dart';

import '../../services/mock_data_service.dart';

class SerenoHomeScreen extends StatefulWidget {
  const SerenoHomeScreen({super.key});
  @override
  State<SerenoHomeScreen> createState() =>
      _SerenoHomeScreenState();
}

class _SerenoHomeScreenState
    extends State<SerenoHomeScreen> {
  final int patrulleroActual = 1;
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
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Estado: ${reporte.estado}",
                        ),
                        const SizedBox(
                          height: 15,
                        ),

                        if (reporte.estado ==
                            "Asignado")

                          SizedBox(
                            width:
                                double.infinity,

                            child:
                                ElevatedButton.icon(
                              icon: const Icon(
                                Icons.check,
                              ),

                              label: const Text(
                                "Aceptar Atención",
                              ),

                              onPressed: () {
                                setState(() {
                                  reporte.estado =
                                      "Despliegue";

                                });
                                ScaffoldMessenger.of(
                                        context)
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
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}