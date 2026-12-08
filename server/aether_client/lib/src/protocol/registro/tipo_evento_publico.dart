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

/// Tipo de evento activo, tal como lo ve el prospecto al registrarse.
abstract class TipoEventoPublico
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TipoEventoPublico._({
    required this.key,
    required this.name,
  });

  factory TipoEventoPublico({
    required String key,
    required String name,
  }) = _TipoEventoPublicoImpl;

  factory TipoEventoPublico.fromJson(Map<String, dynamic> jsonSerialization) {
    return TipoEventoPublico(
      key: jsonSerialization['key'] as String,
      name: jsonSerialization['name'] as String,
    );
  }

  String key;

  String name;

  /// Returns a shallow copy of this [TipoEventoPublico]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TipoEventoPublico copyWith({
    String? key,
    String? name,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TipoEventoPublico',
      'key': key,
      'name': name,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TipoEventoPublico',
      'key': key,
      'name': name,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TipoEventoPublicoImpl extends TipoEventoPublico {
  _TipoEventoPublicoImpl({
    required String key,
    required String name,
  }) : super._(
         key: key,
         name: name,
       );

  /// Returns a shallow copy of this [TipoEventoPublico]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TipoEventoPublico copyWith({
    String? key,
    String? name,
  }) {
    return TipoEventoPublico(
      key: key ?? this.key,
      name: name ?? this.name,
    );
  }
}
