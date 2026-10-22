import 'package:aether_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('la ruta inicial muestra la pantalla de inicio', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: AetherApp()));

    expect(find.text('Aether Eventos'), findsOneWidget);
  });
}
