import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/aviso_cambios.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _evento = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0001');
final _cambioId = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0002');

QuoteChangeRequest _cambio() => QuoteChangeRequest(
  id: _cambioId,
  tenantId: _evento,
  eventId: _evento,
  proposal: '{}',
  description: '120 invitados · Pollo',
  total: 5800000,
);

class _ResolverFalso extends ResolverCambios {
  _ResolverFalso(super.ref);

  final aprobados = <UuidValue>[];
  final rechazados = <UuidValue>[];

  @override
  Future<void> aprobar(UuidValue eventoId, UuidValue cambioId) async =>
      aprobados.add(cambioId);

  @override
  Future<void> rechazar(UuidValue eventoId, UuidValue cambioId) async =>
      rechazados.add(cambioId);
}

Widget _app(
  List<QuoteChangeRequest> cambios, {
  ResolverCambios Function(Ref)? r,
}) => ProviderScope(
  overrides: [
    cambiosPendientesProvider.overrideWith((ref, id) async => cambios),
    if (r != null) resolverCambiosProvider.overrideWith(r),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: Scaffold(body: AvisoCambios(eventoId: _evento)),
  ),
);

void main() {
  testWidgets('sin propuestas no muestra nada', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    expect(find.text('El cliente propuso una cotización'), findsNothing);
  });

  testWidgets('muestra el detalle y el nuevo total de la propuesta', (
    tester,
  ) async {
    await tester.pumpWidget(_app([_cambio()]));
    await tester.pumpAndSettle();

    expect(find.text('El cliente propuso una cotización'), findsOneWidget);
    expect(find.text('120 invitados · Pollo'), findsOneWidget);
    expect(find.text(r'Estimado: $58,000.00'), findsOneWidget);
  });

  testWidgets('Aprobar y Rechazar llaman al servidor con el cambio', (
    tester,
  ) async {
    late _ResolverFalso falso;
    await tester.pumpWidget(
      _app([_cambio()], r: (ref) => falso = _ResolverFalso(ref)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Enviar oferta al cliente'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rechazar'));
    await tester.pumpAndSettle();

    expect(falso.aprobados, [_cambioId]);
    expect(falso.rechazados, [_cambioId]);
  });
}
