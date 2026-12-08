import 'package:aether_app/shared/en_vivo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('vuelve a pedir el dato mientras se mira, sin parpadear', (
    tester,
  ) async {
    var pedidos = 0;
    final dato = FutureProvider.autoDispose<int>((ref) async {
      refrescarEnVivo(ref);
      return ++pedidos;
    });
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Consumer(
            builder: (context, ref, _) => ref
                .watch(dato)
                .when(
                  data: (n) => Text('Versión $n'),
                  loading: () => const Text('Cargando'),
                  error: (_, _) => const Text('Error'),
                ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Versión 1'), findsOneWidget);

    await tester.pump(cadaCuantoEnVivo);
    // Mientras vuelve a pedir, sigue mostrando lo anterior.
    expect(find.text('Cargando'), findsNothing);
    await tester.pump();
    expect(find.text('Versión 2'), findsOneWidget);

    // Al dejar de mirarlo, deja de pedir.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(cadaCuantoEnVivo * 3);
    expect(pedidos, 2);
  });
}
