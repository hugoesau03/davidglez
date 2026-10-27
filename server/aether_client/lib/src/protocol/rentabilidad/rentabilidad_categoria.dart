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

/// Ingreso y costo estimado por categoria de cotizacion (P19).
abstract class RentabilidadCategoria
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RentabilidadCategoria._({
    required this.name,
    required this.income,
    required this.cost,
  });

  factory RentabilidadCategoria({
    required String name,
    required int income,
    required int cost,
  }) = _RentabilidadCategoriaImpl;

  factory RentabilidadCategoria.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RentabilidadCategoria(
      name: jsonSerialization['name'] as String,
      income: jsonSerialization['income'] as int,
      cost: jsonSerialization['cost'] as int,
    );
  }

  String name;

  /// Centavos, sin IVA, de las cotizaciones aceptadas.
  int income;

  /// Costo estimado con el costo de cada opcion.
  int cost;

  /// Returns a shallow copy of this [RentabilidadCategoria]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RentabilidadCategoria copyWith({
    String? name,
    int? income,
    int? cost,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RentabilidadCategoria',
      'name': name,
      'income': income,
      'cost': cost,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RentabilidadCategoria',
      'name': name,
      'income': income,
      'cost': cost,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RentabilidadCategoriaImpl extends RentabilidadCategoria {
  _RentabilidadCategoriaImpl({
    required String name,
    required int income,
    required int cost,
  }) : super._(
         name: name,
         income: income,
         cost: cost,
       );

  /// Returns a shallow copy of this [RentabilidadCategoria]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RentabilidadCategoria copyWith({
    String? name,
    int? income,
    int? cost,
  }) {
    return RentabilidadCategoria(
      name: name ?? this.name,
      income: income ?? this.income,
      cost: cost ?? this.cost,
    );
  }
}
