import 'package:flutter/material.dart';

class InvitadoScreen extends StatelessWidget {
  const InvitadoScreen({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirma tu asistencia')),
      body: Center(child: Text('RSVP del invitado (token: $token)')),
    );
  }
}
