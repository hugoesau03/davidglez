import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/cliente_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');
final _evento = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0338');

ClienteDetalle _perfil({String nombre = 'Ana López', String? telefono}) =>
    ClienteDetalle(
      id: _id,
      name: nombre,
      phone: telefono ?? '+525512345678',
      email: 'ana@correo.mx',
      origin: 'pagina_web',
      createdAt: DateTime.utc(2026, 10, 1, 18),
      events: [
        EventSummary(
          id: _evento,
          type: 'boda',
          date: DateTime.utc(2026, 12, 12),
          place: 'Hacienda',
          status: EstadoEvento.cotizado,
          clientName: nombre,
          guests: 150,
        ),
      ],
      appointments: [
        Appointment(
          tenantId: _id,
          eventId: _evento,
          type: TipoCita.degustacion,
          title: 'Menú',
          startsAt: DateTime(2026, 11, 20, 17),
          durationMinutes: 60,
          status: EstadoCita.pendiente,
          confirmation: ConfirmacionCita.sinConfirmar,
        ),
      ],
    );

Widget _app({required Role rol, List<(String, String?, String?)>? guardados}) {
  var perfil = _perfil();
  return ProviderScope(
    overrides: [
      ...sinRedCampana,
      yoProvider.overrideWith(
        (ref) async =>
            AppUser(id: _id, name: 'Yo', email: 'yo@correo.mx', role: rol),
      ),
      clienteProvider.overrideWith((ref, id) async => perfil),
      guardarClienteProvider.overrideWith(
        (ref) => (id, nombre, telefono, correo) async {
          guardados?.add((nombre, telefono, correo));
          perfil = _perfil(nombre: nombre);
          ref.invalidate(clienteProvider(id));
          return perfil;
        },
      ),
    ],
    child: MaterialApp(
      theme: temaAether(brillo: Brightness.light, familiaFuente: null),
      home: ClienteScreen(clienteId: _id),
    ),
  );
}

void main() {
  testWidgets('muestra contacto, eventos y citas del cliente', (tester) async {
    await tester.pumpWidget(_app(rol: Role.adminPlaneador));
    await tester.pumpAndSettle();

    expect(find.text('Ana López'), findsOneWidget);
    expect(find.text('+525512345678'), findsOneWidget);
    expect(find.text('ana@correo.mx'), findsOneWidget);
    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('Llamar'), findsOneWidget);
    expect(find.text('Eventos (1)'), findsOneWidget);
    expect(find.text('Boda · 12 dic 2026'), findsOneWidget);
    expect(find.text('Cotizado · Hacienda · 150 invitados'), findsOneWidget);
    expect(find.text('Degustación · Menú'), findsOneWidget);
    expect(find.textContaining('5:00 pm'), findsOneWidget);
  });

  testWidgets('el admin edita el cliente y valida los datos', (tester) async {
    final guardados = <(String, String?, String?)>[];
    await tester.pumpWidget(
      _app(rol: Role.adminPlaneador, guardados: guardados),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Editar cliente'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Teléfono'),
      '12',
    );
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('El teléfono no es válido.'), findsOneWidget);
    expect(guardados, isEmpty);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Teléfono'),
      '55 8765 4321',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre'),
      'Ana López Ruiz',
    );
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();

    expect(guardados, [('Ana López Ruiz', '55 8765 4321', 'ana@correo.mx')]);
    expect(find.text('Cliente actualizado.'), findsOneWidget);
    expect(find.text('Ana López Ruiz'), findsOneWidget);
  });

  testWidgets('el coordinador no puede editar', (tester) async {
    await tester.pumpWidget(_app(rol: Role.coordinador));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Editar cliente'), findsNothing);
  });
}
