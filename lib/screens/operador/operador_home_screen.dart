import 'package:flutter/material.dart';

import '../../services/mock_data_service.dart';

class OperadorHomeScreen extends StatefulWidget {
  const OperadorHomeScreen({super.key});
  @override
  State<OperadorHomeScreen> createState() =>
      _OperadorHomeScreenState();
}
class _OperadorHomeScreenState
    extends State<OperadorHomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Central de Operaciones"),
      ),
      body: ListView.builder(
        itemCount:
            MockDataService.reportes.length,
        itemBuilder: (context, index) {
          final reporte =
              MockDataService.reportes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(reporte.tipo),
              subtitle: Text(
                reporte.estado,
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  setState(() {
                    reporte.estado =
                        "En atención";
                  });
                },
                child: const Text(
                  "Asignar",
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}