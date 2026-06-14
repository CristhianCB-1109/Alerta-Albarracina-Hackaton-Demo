import 'package:flutter/material.dart';

import '../../models/reporte.dart';

class DescartarReporteScreen
    extends StatefulWidget {

  final Reporte reporte;

  const DescartarReporteScreen({
    super.key,
    required this.reporte,
  });

  @override
  State<DescartarReporteScreen>
      createState() =>
          _DescartarReporteScreenState();
}

class _DescartarReporteScreenState
    extends State<DescartarReporteScreen> {

  String motivo =
      "Información insuficiente";

  final motivos = [

    "Información insuficiente",

    "Evidencia no válida",

    "Ubicación incorrecta",

    "Incidente inexistente",

    "Reporte duplicado",

    "Falsa alarma",

    "Otro",
  ];

  void descartarReporte() {

    widget.reporte.estado =
        "Descartado";

    widget.reporte.motivoDescarte =
        motivo;

    widget.reporte.fechaDescarte =
        DateTime.now().toString();

    Navigator.pop(
      context,
      true,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Descartar Reporte",
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            DropdownButtonFormField<String>(
              value: motivo,

              decoration:
                  const InputDecoration(
                labelText:
                    "Motivo del descarte",
              ),

              items: motivos.map((e) {

                return DropdownMenuItem(
                  value: e,
                  child: Text(e),
                );

              }).toList(),

              onChanged: (value) {

                setState(() {
                  motivo = value!;
                });

              },
            ),

            const SizedBox(
              height: 30,
            ),

            SizedBox(
              width: double.infinity,

              child:
                  ElevatedButton.icon(
                icon: const Icon(
                  Icons.cancel,
                ),

                label: const Text(
                  "Confirmar Descarte",
                ),

                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.red,
                ),

                onPressed:
                    descartarReporte,
              ),
            ),
          ],
        ),
      ),
    );
  }
}