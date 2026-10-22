import 'package:flutter/material.dart';

class PanelScreen extends StatelessWidget {
  const PanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tablero')),
      body: const Center(child: Text('Panel del planeador')),
    );
  }
}
