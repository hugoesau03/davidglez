/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aether_client/src/protocol/protocol.dart' as _i4vlbx5d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../quoting/seleccion_campo.dart' as _i5u3f52g;

/// Lo que se cotiza en un evento (P5): sale de la plantilla de su tipo hasta
/// que el planeador lo cambia para ese evento.
abstract class CotizacionDelEvento
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CotizacionDelEvento._({
    this.formId,
    required this.items,
    required this.usesTemplate,
    required this.guestsMin,
    required this.guestsMax,
    required this.customGuests,
  });

  factory CotizacionDelEvento({
    _isc.UuidValue? formId,
    required List<_i5u3f52g.SeleccionCampo> items,
    required bool usesTemplate,
    required int guestsMin,
    required int guestsMax,
    required bool customGuests,
  }) = _CotizacionDelEventoImpl;

  factory CotizacionDelEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return CotizacionDelEvento(
      formId: jsonSerialization['formId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['formId']),
      items: _i4vlbx5d.Protocol().deserialize<List<_i5u3f52g.SeleccionCampo>>(
        jsonSerialization['items'],
      ),
      usesTemplate: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['usesTemplate'],
      ),
      guestsMin: jsonSerialization['guestsMin'] as int,
      guestsMax: jsonSerialization['guestsMax'] as int,
      customGuests: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['customGuests'],
      ),
    );
  }

  /// Plantilla del evento; nula si su tipo no tiene plantilla.
  _isc.UuidValue? formId;

  List<_i5u3f52g.SeleccionCampo> items;

  /// true = aún sigue la plantilla (no se ha cambiado para este evento).
  bool usesTemplate;

  /// Rango de invitados que vale para el evento.
  int guestsMin;

  int guestsMax;

  /// true = el rango lo puso el planeador para este evento.
  bool customGuests;

  /// Returns a shallow copy of this [CotizacionDelEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CotizacionDelEvento copyWith({
    _isc.UuidValue? formId,
    List<_i5u3f52g.SeleccionCampo>? items,
    bool? usesTemplate,
    int? guestsMin,
    int? guestsMax,
    bool? customGuests,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CotizacionDelEvento',
      if (formId != null) 'formId': formId?.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'usesTemplate': usesTemplate,
      'guestsMin': guestsMin,
      'guestsMax': guestsMax,
      'customGuests': customGuests,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CotizacionDelEvento',
      if (formId != null) 'formId': formId?.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'usesTemplate': usesTemplate,
      'guestsMin': guestsMin,
      'guestsMax': guestsMax,
      'customGuests': customGuests,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CotizacionDelEventoImpl extends CotizacionDelEvento {
  _CotizacionDelEventoImpl({
    _isc.UuidValue? formId,
    required List<_i5u3f52g.SeleccionCampo> items,
    required bool usesTemplate,
    required int guestsMin,
    required int guestsMax,
    required bool customGuests,
  }) : super._(
         formId: formId,
         items: items,
         usesTemplate: usesTemplate,
         guestsMin: guestsMin,
         guestsMax: guestsMax,
         customGuests: customGuests,
       );

  /// Returns a shallow copy of this [CotizacionDelEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CotizacionDelEvento copyWith({
    Object? formId = _Undefined,
    List<_i5u3f52g.SeleccionCampo>? items,
    bool? usesTemplate,
    int? guestsMin,
    int? guestsMax,
    bool? customGuests,
  }) {
    return CotizacionDelEvento(
      formId: formId is _isc.UuidValue? ? formId : this.formId,
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      usesTemplate: usesTemplate ?? this.usesTemplate,
      guestsMin: guestsMin ?? this.guestsMin,
      guestsMax: guestsMax ?? this.guestsMax,
      customGuests: customGuests ?? this.customGuests,
    );
  }
}
