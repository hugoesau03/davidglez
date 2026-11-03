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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../quoting/unidad_cobro.dart' as _intpdhxa;

/// Opcion de cotizacion tal como la ve un visitante (W2). Nunca lleva costo.
abstract class OpcionPublica
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OpcionPublica._({
    required this.name,
    this.photoUrl,
    required this.price,
    required this.unit,
  });

  factory OpcionPublica({
    required String name,
    String? photoUrl,
    required int price,
    required _intpdhxa.UnidadCobro unit,
  }) = _OpcionPublicaImpl;

  factory OpcionPublica.fromJson(Map<String, dynamic> jsonSerialization) {
    return OpcionPublica(
      name: jsonSerialization['name'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      price: jsonSerialization['price'] as int,
      unit: _intpdhxa.UnidadCobro.fromJson(
        (jsonSerialization['unit'] as String),
      ),
    );
  }

  String name;

  String? photoUrl;

  /// Precio de referencia antes de IVA, en centavos.
  int price;

  _intpdhxa.UnidadCobro unit;

  /// Returns a shallow copy of this [OpcionPublica]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OpcionPublica copyWith({
    String? name,
    String? photoUrl,
    int? price,
    _intpdhxa.UnidadCobro? unit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpcionPublica',
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'price': price,
      'unit': unit.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpcionPublica',
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      'price': price,
      'unit': unit.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OpcionPublicaImpl extends OpcionPublica {
  _OpcionPublicaImpl({
    required String name,
    String? photoUrl,
    required int price,
    required _intpdhxa.UnidadCobro unit,
  }) : super._(
         name: name,
         photoUrl: photoUrl,
         price: price,
         unit: unit,
       );

  /// Returns a shallow copy of this [OpcionPublica]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OpcionPublica copyWith({
    String? name,
    Object? photoUrl = _Undefined,
    int? price,
    _intpdhxa.UnidadCobro? unit,
  }) {
    return OpcionPublica(
      name: name ?? this.name,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      price: price ?? this.price,
      unit: unit ?? this.unit,
    );
  }
}
