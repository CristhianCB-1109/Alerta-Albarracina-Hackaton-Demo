import 'package:flutter/material.dart';

class SerenoHomeScreen extends StatelessWidget {
  const SerenoHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sereno"),),
      body: const Center(
        child: Text("Pantalla Sereno", style: TextStyle(fontSize: 24),),
      ),
    );
  }
}