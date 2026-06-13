import 'package:flutter/material.dart';
import 'crear_reporte_screen.dart';

class CiudadanoHomeScreen extends StatelessWidget {
  const CiudadanoHomeScreen({super.key});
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

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CrearReporteScreen(),
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}