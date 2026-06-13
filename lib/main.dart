import 'package:flutter/material.dart';
import 'screens/role_selector_screen.dart';

void main() {
  runApp(const AlertaAlbarracinaApp());
}

class AlertaAlbarracinaApp extends StatelessWidget {
  const AlertaAlbarracinaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alerta Albarracina',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true,),
      home: const RoleSelectorScreen(),
    );
  }
}
