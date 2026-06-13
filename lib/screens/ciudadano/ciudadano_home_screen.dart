import 'package:flutter/material.dart';

class CiudadanoHomeScreen extends StatelessWidget {
  const CiudadanoHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ciudadano"),
      ),
      body: const Center(
        child: Text("Pantalla Ciudadano", style: TextStyle(fontSize: 24),),
      ),
    );
  }
}