import 'package:flutter/material.dart';
import 'crear_reporte_screen.dart';
import '../../services/mock_data_service.dart';
import 'crear_sms_emergencia_screen.dart';

class CiudadanoHomeScreen extends StatefulWidget {
  const CiudadanoHomeScreen({super.key});

  @override
  State<CiudadanoHomeScreen> createState() =>
      _CiudadanoHomeScreenState();
}

class _CiudadanoHomeScreenState
    extends State<CiudadanoHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ciudadano"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Card(
              child: SwitchListTile(
                secondary: const Icon(
                  Icons.sms,
                  color: Colors.orange,
                ),
                title: const Text(
                  "Modo sin conexión",
                ),
                subtitle: const Text(
                  "Simular envío mediante SMS",
                ),
                value: MockDataService.modoSinConexion,
                onChanged: (value) {

                  setState(() {
                    MockDataService.modoSinConexion =
                        value;
                  });

                },
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(
                  Icons.verified_user,
                  color:
                      MockDataService
                                  .usuarioActual
                                  .nivelConfianza ==
                              "ALTA"
                          ? Colors.green
                          : Colors.orange,
                ),

                title: Text(
                  "Confiabilidad Ciudadana",
                ),

                subtitle: Text(
                  "${MockDataService.usuarioActual.confiabilidad.toStringAsFixed(0)}% "
                  "- ${MockDataService.usuarioActual.nivelConfianza}",
                ),
              ),
            ),
            const SizedBox(height: 20),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 80,
              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.warning,
                  size: 40,
                ),
                label: const Text(
                  "REPORTAR EMERGENCIA",
                ),
                onPressed: () {
                if (MockDataService.modoSinConexion) {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CrearSmsEmergenciaScreen(),
                    ),
                  );

                } else {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CrearReporteScreen(),
                    ),
                  );

                }

              },
              ),
            ),
          ],
        ),
      ),
    );
  }
}