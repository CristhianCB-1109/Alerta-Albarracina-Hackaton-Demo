import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/mock_data_service.dart';
import '../../models/reporte.dart';

class CierreReporteScreen extends StatefulWidget {
  final Reporte reporte;

  const CierreReporteScreen({
    super.key,
    required this.reporte,
  });

  @override
  State<CierreReporteScreen> createState() =>
      _CierreReporteScreenState();
}

class _CierreReporteScreenState
    extends State<CierreReporteScreen> {

  final picker = ImagePicker();

  Uint8List? imagenBytes;

  final observacionController =
      TextEditingController();

  String resultadoSeleccionado =
      "Situación controlada";

  final resultados = [
    "Situación controlada",
    "Falsa alarma",
    "Persona auxiliada",
    "Accidente atendido",
    "Sin novedad",
    "Otro",
  ];

  Future<void> seleccionarImagen() async {

    final XFile? imagen =
        await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (imagen != null) {

      final bytes =
          await imagen.readAsBytes();

      setState(() {
        imagenBytes = bytes;
      });
    }
  }

  void cerrarCaso() {

    if (imagenBytes == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Debe tomar una fotografía",
          ),
        ),
      );

      return;
    }

    if (observacionController.text
        .trim()
        .isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Ingrese una observación",
          ),
        ),
      );

      return;
    }

    widget.reporte.estado =
        "Resuelto";

    widget.reporte.resultadoFinal =
        resultadoSeleccionado;
    if (resultadoSeleccionado ==
    "Falsa alarma") {

      MockDataService.usuarioActual
          .reportesFalsos++;

    } else {

      MockDataService.usuarioActual
          .reportesValidos++;
    }
    widget.reporte.observacionFinal =
        observacionController.text;

    widget.reporte.fechaCierre =
        DateTime.now().toString();

    widget.reporte.solicitaRefuerzo =
        false;

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Cerrar Reporte",
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            DropdownButtonFormField(
              value:
                  resultadoSeleccionado,

              items: resultados.map(
                (e) {
                  return DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  );
                },
              ).toList(),

              onChanged: (value) {

                setState(() {
                  resultadoSeleccionado =
                      value!;
                });

              },
            ),

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  observacionController,

              maxLines: 4,

              decoration:
                  const InputDecoration(
                labelText:
                    "Observación",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            ElevatedButton.icon(
              icon: const Icon(
                Icons.camera_alt,
              ),

              label: const Text(
                "Tomar Evidencia",
              ),

              onPressed:
                  seleccionarImagen,
            ),

            const SizedBox(
              height: 20,
            ),

            if (imagenBytes != null)
              Container(
                height: 220,
                width: double.infinity,

                decoration:
                    BoxDecoration(
                  border: Border.all(),
                ),

                child: Image.memory(
                  imagenBytes!,
                  fit: BoxFit.cover,
                ),
              ),

            const Spacer(),

            SizedBox(
              width: double.infinity,

              child:
                  ElevatedButton.icon(
                icon: const Icon(
                  Icons.check_circle,
                ),

                label: const Text(
                  "Finalizar Caso",
                ),

                onPressed:
                    cerrarCaso,
              ),
            ),
          ],
        ),
      ),
    );
  }
}