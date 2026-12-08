import 'package:aether_client/aether_client.dart';

/// Lo que el cliente va eligiendo en el cotizador. Es un valor inmutable:
/// cada cambio devuelve uno nuevo, y [aSolicitud] arma lo que el servidor
/// recalcula. Aquí no hay precios: los calcula el servidor (ver CLAUDE.md
/// sección 1, principio 3).
class RespuestasCotizador {
  const RespuestasCotizador({
    required this.invitados,
    this.categorias = const {},
    this.unica = const {},
    this.multiple = const {},
    this.cantidad = const {},
  });

  /// Lo que ya mandó (su propuesta en revisión), para seguir desde ahí.
  factory RespuestasCotizador.desdeSolicitud(QuoteCalculationRequest r) =>
      RespuestasCotizador._desde(
        r.guests,
        r.selectedCategoryIds,
        r.singleAnswers,
        r.multipleAnswers,
        r.quantityAnswers,
      );

  /// Lo que tiene su cotización actual, para ajustarla desde ahí.
  factory RespuestasCotizador.desdeCotizacion(Quote q) =>
      RespuestasCotizador._desde(
        q.guests,
        q.selectedCategoryIds,
        q.singleAnswers,
        q.multipleAnswers,
        q.quantityAnswers,
      );

  factory RespuestasCotizador._desde(
    int invitados,
    List<UuidValue> categorias,
    Map<String, UuidValue> unica,
    Map<String, List<UuidValue>> multiple,
    Map<String, Map<String, int>> cantidad,
  ) => RespuestasCotizador(
    invitados: invitados,
    categorias: {...categorias},
    unica: {
      for (final e in unica.entries) UuidValue.fromString(e.key): e.value,
    },
    multiple: {
      for (final e in multiple.entries)
        UuidValue.fromString(e.key): {...e.value},
    },
    cantidad: {
      for (final e in cantidad.entries)
        UuidValue.fromString(e.key): {
          for (final o in e.value.entries) UuidValue.fromString(o.key): o.value,
        },
    },
  );

  final int invitados;
  final Set<UuidValue> categorias;

  /// campo → opción elegida.
  final Map<UuidValue, UuidValue> unica;

  /// campo → opciones elegidas.
  final Map<UuidValue, Set<UuidValue>> multiple;

  /// campo → opción → cuántas.
  final Map<UuidValue, Map<UuidValue, int>> cantidad;

  RespuestasCotizador _con({
    int? invitados,
    Set<UuidValue>? categorias,
    Map<UuidValue, UuidValue>? unica,
    Map<UuidValue, Set<UuidValue>>? multiple,
    Map<UuidValue, Map<UuidValue, int>>? cantidad,
  }) => RespuestasCotizador(
    invitados: invitados ?? this.invitados,
    categorias: categorias ?? this.categorias,
    unica: unica ?? this.unica,
    multiple: multiple ?? this.multiple,
    cantidad: cantidad ?? this.cantidad,
  );

  RespuestasCotizador conInvitados(int n) => _con(invitados: n);

  RespuestasCotizador alternarCategoria(UuidValue id) => _con(
    categorias: categorias.contains(id)
        ? (categorias.toSet()..remove(id))
        : {...categorias, id},
  );

  RespuestasCotizador elegirUnica(UuidValue campo, UuidValue opcion) =>
      _con(unica: {...unica, campo: opcion});

  RespuestasCotizador alternarMultiple(UuidValue campo, UuidValue opcion) {
    final actuales = multiple[campo] ?? const <UuidValue>{};
    final nuevas = actuales.contains(opcion)
        ? (actuales.toSet()..remove(opcion))
        : {...actuales, opcion};
    return _con(multiple: {...multiple, campo: nuevas});
  }

  /// Fija cuántas de [opcion] quiere; 0 la quita.
  RespuestasCotizador fijarCantidad(UuidValue campo, UuidValue opcion, int n) {
    final actuales = {...?cantidad[campo]};
    if (n <= 0) {
      actuales.remove(opcion);
    } else {
      actuales[opcion] = n;
    }
    return _con(cantidad: {...cantidad, campo: actuales});
  }

  int cantidadDe(UuidValue campo, UuidValue opcion) =>
      cantidad[campo]?[opcion] ?? 0;

  QuoteCalculationRequest aSolicitud({
    required UuidValue? formId,
    required DateTime fechaEvento,
    required String tipoEvento,
  }) => QuoteCalculationRequest(
    formId: formId,
    eventDate: fechaEvento,
    eventType: tipoEvento,
    guests: invitados,
    selectedCategoryIds: categorias.toList(),
    singleAnswers: {for (final e in unica.entries) '${e.key}': e.value},
    multipleAnswers: {
      for (final e in multiple.entries)
        if (e.value.isNotEmpty) '${e.key}': e.value.toList(),
    },
    quantityAnswers: {
      for (final e in cantidad.entries)
        if (e.value.isNotEmpty)
          '${e.key}': {for (final o in e.value.entries) '${o.key}': o.value},
    },
  );
}
