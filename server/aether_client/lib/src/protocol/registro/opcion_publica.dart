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

/// Opcion de cotizacion tal como la ve un visitante (W2). Nunca lleva costo
/// ni precio: la página pública no muestra precios (decisión del negocio).
abstract class OpcionPublica
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OpcionPublica._({
    required this.name,
    this.photoUrl,
    this.photoUrls,
  });

  factory OpcionPublica({
    required String name,
    String? photoUrl,
    List<String>? photoUrls,
  }) = _OpcionPublicaImpl;

  factory OpcionPublica.fromJson(Map<String, dynamic> jsonSerialization) {
    return OpcionPublica(
      name: jsonSerialization['name'] as String,
      photoUrl: jsonSerialization['photoUrl'] as String?,
      photoUrls: jsonSerialization['photoUrls'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['photoUrls'],
            ),
    );
  }

  String name;

  String? photoUrl;

  /// Todas sus fotos; la primera es la portada.
  List<String>? photoUrls;

  /// Returns a shallow copy of this [OpcionPublica]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OpcionPublica copyWith({
    String? name,
    String? photoUrl,
    List<String>? photoUrls,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpcionPublica',
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (photoUrls != null) 'photoUrls': photoUrls?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpcionPublica',
      'name': name,
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (photoUrls != null) 'photoUrls': photoUrls?.toJson(),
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
    List<String>? photoUrls,
  }) : super._(
         name: name,
         photoUrl: photoUrl,
         photoUrls: photoUrls,
       );

  /// Returns a shallow copy of this [OpcionPublica]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OpcionPublica copyWith({
    String? name,
    Object? photoUrl = _Undefined,
    Object? photoUrls = _Undefined,
  }) {
    return OpcionPublica(
      name: name ?? this.name,
      photoUrl: photoUrl is String? ? photoUrl : this.photoUrl,
      photoUrls: photoUrls is List<String>?
          ? photoUrls
          : this.photoUrls?.map((e0) => e0).toList(),
    );
  }
}
