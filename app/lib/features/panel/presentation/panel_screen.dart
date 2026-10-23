import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../shared/servidor.dart';

class PanelScreen extends StatelessWidget {
  const PanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tablero'),
        actions: [
          TextButton(
            onPressed: () => client.auth.signOutDevice(),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
      body: const Center(child: Text('Panel del planeador')),
    );
  }
}
