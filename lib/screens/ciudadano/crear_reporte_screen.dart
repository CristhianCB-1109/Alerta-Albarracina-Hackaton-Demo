import 'dart:io';
import 'dart:typed_data'; 
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import '../../models/reporte.dart';
import '../../services/mock_data_service.dart';

class CrearReporteScreen extends StatefulWidget {
  const CrearReporteScreen({super.key});
  @override
  State<CrearReporteScreen> createState() =>
      _CrearReporteScreenState();
}
class _CrearReporteScreenState
    extends State<CrearReporteScreen> {
  String tipoSeleccionado = "Consumo en via publica";
  final tipos = [
    "Peaton ebrio en peligro",
    "Miccion en la via publica",
    "Ruidos molestos",
    "Consumo en via publica",
    "Peleas por ebriedad",
  ];

  Uint8List? imagenBytes;
  String? imagenRuta; 
  final ImagePicker picker = ImagePicker();

  Future<void> seleccionarImagen() async {
    final XFile? imagen = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (imagen != null) {
      final bytes = await imagen.readAsBytes();
      setState(() {
        imagenBytes = bytes;
        imagenRuta = imagen.path;
      });
    }
  }

  void crearReporte() {
    if (imagenBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Debe adjuntar una evidencia fotográfica",
          ),
        ),
      );

      return;
    }

    final nuevoReporte = Reporte(
      id: MockDataService.reportes.length + 1,
      tipo: tipoSeleccionado,
      foto: kIsWeb ? "web_upload_${DateTime.now().millisecondsSinceEpoch}.jpg" : imagenRuta!,
      fotoBytes: imagenBytes,
      estado: "Reporte recibido",
      latitud: -18.014,
      longitud: -70.250,
      direccion: "Mercado Santa Rosa",
    );
    MockDataService.reportes.add(nuevoReporte);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Reporte enviado"),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nuevo Reporte"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: tipoSeleccionado,
              items: tipos.map((tipo) {
                return DropdownMenuItem(
                  value: tipo,
                  child: Text(tipo),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  tipoSeleccionado = value!;
                });

              },
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.location_on,
                  color: Colors.red,
                ),
                title: const Text(
                  "Ubicación del reporte",
                ),
                subtitle: const Text(
                  "Mercado Santa Rosa",
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.photo),
                label: const Text(
                  "Seleccionar Evidencia",
                ),
                onPressed: seleccionarImagen,
              ),
            ),

            const SizedBox(height: 20),
             Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: imagenBytes != null ? Colors.black87 : Colors.grey[100], 
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10), 
                child: imagenBytes != null
                    ? Image.memory(
                        imagenBytes!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.contain, 
                      )
                    : const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image_not_supported_outlined, size: 40, color: Colors.grey),
                          SizedBox(height: 8),
                          Text(
                            "Sin evidencia seleccionada",
                            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.send),
                label: const Text(
                  "Enviar Reporte",
                ),
                onPressed: crearReporte,
              ),
            ),
          ],
        ),
      ),
    );
  }
}