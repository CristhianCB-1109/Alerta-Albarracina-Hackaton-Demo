import 'package:flutter/material.dart';

import '../../models/reporte.dart';
import '../../services/mock_data_service.dart';

class CrearSmsEmergenciaScreen extends StatefulWidget {
  const CrearSmsEmergenciaScreen({super.key});

  @override
  State<CrearSmsEmergenciaScreen> createState() =>
      _CrearSmsEmergenciaScreenState();
}

class _CrearSmsEmergenciaScreenState
    extends State<CrearSmsEmergenciaScreen> {

  String tipoSeleccionado =
      "Consumo en via publica";

  final descripcionController =
      TextEditingController();

  final tipos = [
    "Peaton ebrio en peligro",
    "Miccion en la via publica",
    "Ruidos molestos",
    "Consumo en via publica",
    "Peleas por ebriedad",
  ];

  final double latitud = -18.014;
  final double longitud = -70.250;

  void enviarSms() {

    final nuevoReporte = Reporte(
      id: MockDataService.reportes.length + 1,
      tipo: tipoSeleccionado,
      estado: "Pendiente",
      latitud: latitud,
      longitud: longitud,
      direccion: "Mercado Santa Rosa",
      enviadoPorSms: true,
    );

    MockDataService.reportes.add(
      nuevoReporte,
    );

    final confianza =
        MockDataService
            .usuarioActual
            .confiabilidad
            .toStringAsFixed(0);

    showDialog(
      context: context,
      builder: (_) {

        return AlertDialog(
          title: const Text(
            "SMS de Emergencia",
          ),

          content: SingleChildScrollView(
            child: Text(
'''
ALERTA ALBARRACINA

Tipo:
$tipoSeleccionado

Descripción:
${descripcionController.text}

Latitud:
$latitud

Longitud:
$longitud

Confiabilidad:
$confianza %

Nivel:
${MockDataService.usuarioActual.nivelConfianza}

Estado:
Pendiente de sincronización
''',
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {

                Navigator.pop(context);
                Navigator.pop(context);

              },
              child: const Text(
                "Aceptar",
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "SMS de Emergencia",
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.signal_wifi_off,
                  color: Colors.orange,
                ),

                title: const Text(
                  "Modo sin conexión",
                ),

                subtitle: const Text(
                  "Reporte mediante SMS",
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.verified_user,
                  color: Colors.green,
                ),

                title: const Text(
                  "Confiabilidad Ciudadana",
                ),

                subtitle: Text(
                  "${MockDataService.usuarioActual.confiabilidad.toStringAsFixed(0)}%"
                  " - ${MockDataService.usuarioActual.nivelConfianza}",
                ),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: tipoSeleccionado,

              decoration:
                  const InputDecoration(
                labelText:
                    "Tipo de incidencia",
                border:
                    OutlineInputBorder(),
              ),

              items: tipos.map((tipo) {

                return DropdownMenuItem(
                  value: tipo,
                  child: Text(tipo),
                );

              }).toList(),

              onChanged: (value) {

                setState(() {
                  tipoSeleccionado =
                      value!;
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
                  "Ubicación GPS",
                ),

                subtitle: Text(
                  "Lat: $latitud\nLon: $longitud",
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  descripcionController,

              maxLength: 50,

              decoration:
                  const InputDecoration(
                labelText:
                    "Descripción breve",
                hintText:
                    "Ejemplo: 3 personas peleando",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child:
                  ElevatedButton.icon(
                icon: const Icon(
                  Icons.sms,
                ),

                label: const Text(
                  "Enviar SMS",
                ),

                onPressed:
                    enviarSms,
              ),
            ),
          ],
        ),
      ),
    );
  }
}