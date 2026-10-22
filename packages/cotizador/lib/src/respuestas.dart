/// Respuesta de un campo según su [TipoCampo]:
/// - `unica`: `String` con el id de la opción elegida.
/// - `multiple`: `List<String>` con los ids de las opciones elegidas.
/// - `cantidad`: `Map<String, int>` de id de opción a cantidad elegida.
typedef RespuestaCampo = Object;

class RespuestasCotizacion {
  const RespuestasCotizacion({
    required this.invitados,
    required this.categoriasSeleccionadas,
    required this.porCampo,
  });

  final int invitados;
  final Set<String> categoriasSeleccionadas;
  final Map<String, RespuestaCampo> porCampo;

  String? respuestaUnica(String campoId) {
    final valor = porCampo[campoId];
    return valor is String ? valor : null;
  }

  List<String> respuestaMultiple(String campoId) {
    final valor = porCampo[campoId];
    return valor is List<String> ? valor : const [];
  }

  Map<String, int> respuestaCantidad(String campoId) {
    final valor = porCampo[campoId];
    return valor is Map<String, int> ? valor : const {};
  }
}
