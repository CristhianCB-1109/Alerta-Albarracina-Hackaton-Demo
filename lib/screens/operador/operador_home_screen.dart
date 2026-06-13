import 'package:flutter/material.dart';

class OperadorHomeScreen extends StatelessWidget {
  const OperadorHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Operador"),),
      body: const Center(
        child: Text("Pantalla Operador", style: TextStyle(fontSize: 24),),
      ),
    );
  }
}