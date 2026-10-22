import 'package:flutter/material.dart';

class PortalScreen extends StatelessWidget {
  const PortalScreen({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi evento')),
      body: Center(child: Text('Portal del cliente (token: $token)')),
    );
  }
}
