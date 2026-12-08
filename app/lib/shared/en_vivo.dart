import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Cada cuánto se vuelven a pedir los datos que cambian del otro lado (lo que
/// manda el cliente, lo que aprueba el planeador).
const cadaCuantoEnVivo = Duration(seconds: 10);

/// Vuelve a pedir el dato cada [cada] mientras una pantalla lo mira, para que
/// los cambios se vean sin recargar. Al refrescar se conserva lo que ya se
/// mostraba (no parpadea con "cargando").
void refrescarEnVivo(Ref ref, {Duration cada = cadaCuantoEnVivo}) {
  final espera = Timer(cada, ref.invalidateSelf);
  ref.onDispose(espera.cancel);
}
