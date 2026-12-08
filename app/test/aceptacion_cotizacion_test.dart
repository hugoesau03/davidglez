import 'package:aether_app/shared/widgets/aceptacion_cotizacion.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _ver(
  WidgetTester tester,
  EstadoCotizacion estado, {
  bool cliente = false,
}) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: AceptacionCotizacion(estado: estado, vistaCliente: cliente),
    ),
  ),
);

void main() {
  testWidgets('borrador: nadie ha aceptado', (tester) async {
    await _ver(tester, EstadoCotizacion.borrador);
    expect(find.text('Planeador pendiente'), findsOneWidget);
    expect(find.text('Cliente pendiente'), findsOneWidget);
  });

  testWidgets('enviada: el planeador ya, falta el cliente', (tester) async {
    await _ver(tester, EstadoCotizacion.enviada);
    expect(find.text('Planeador aceptó'), findsOneWidget);
    expect(find.text('Cliente pendiente'), findsOneWidget);
  });

  testWidgets('aceptada: los dos, y en el portal habla de tú', (tester) async {
    await _ver(tester, EstadoCotizacion.aceptada, cliente: true);
    expect(find.text('Tu planeador aceptó'), findsOneWidget);
    expect(find.text('Tú aceptaste'), findsOneWidget);
  });

  testWidgets('rechazada: el cliente la rechazó', (tester) async {
    await _ver(tester, EstadoCotizacion.rechazada);
    expect(find.text('Cliente rechazó'), findsOneWidget);
  });
}
