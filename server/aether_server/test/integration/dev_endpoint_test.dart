import 'package:test/test.dart';

import 'support/escenario.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the dev shortcuts', (sessionBuilder, endpoints) {
    test(
      'when not running in development then demo login is refused',
      () async {
        await expectLater(
          () => endpoints.dev.entrarComoDemo(sessionBuilder),
          errorDeNegocio('forbidden'),
        );
      },
    );

    test(
      'when not running in development then the demo client link is refused',
      () async {
        await expectLater(
          () => endpoints.dev.entrarComoClienteDemo(sessionBuilder),
          errorDeNegocio('forbidden'),
        );
      },
    );
  });
}
