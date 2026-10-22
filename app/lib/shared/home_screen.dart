import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aether Eventos')),
      body: const Center(child: Text('Plataforma de planeación de eventos')),
    );
  }
}
