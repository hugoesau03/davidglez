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
import '../modulos/modulo_portal.dart' as _i696chcw;

/// Estado de un modulo tal como lo ve el cliente en su portal.
abstract class PortalModulo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalModulo._({
    required this.module,
    required this.active,
    required this.readOnly,
  });

  factory PortalModulo({
    required _i696chcw.ModuloPortal module,
    required bool active,
    required bool readOnly,
  }) = _PortalModuloImpl;

  factory PortalModulo.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalModulo(
      module: _i696chcw.ModuloPortal.fromJson(
        (jsonSerialization['module'] as String),
      ),
      active: _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      readOnly: _isc.BoolJsonExtension.fromJson(jsonSerialization['readOnly']),
    );
  }

  _i696chcw.ModuloPortal module;

  bool active;

  /// Pasada la fecha de cierre: solo lectura para el cliente.
  bool readOnly;

  /// Returns a shallow copy of this [PortalModulo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalModulo copyWith({
    _i696chcw.ModuloPortal? module,
    bool? active,
    bool? readOnly,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalModulo',
      'module': module.toJson(),
      'active': active,
      'readOnly': readOnly,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalModulo',
      'module': module.toJson(),
      'active': active,
      'readOnly': readOnly,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PortalModuloImpl extends PortalModulo {
  _PortalModuloImpl({
    required _i696chcw.ModuloPortal module,
    required bool active,
    required bool readOnly,
  }) : super._(
         module: module,
         active: active,
         readOnly: readOnly,
       );

  /// Returns a shallow copy of this [PortalModulo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalModulo copyWith({
    _i696chcw.ModuloPortal? module,
    bool? active,
    bool? readOnly,
  }) {
    return PortalModulo(
      module: module ?? this.module,
      active: active ?? this.active,
      readOnly: readOnly ?? this.readOnly,
    );
  }
}
