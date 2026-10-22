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

/// Link del portal del cliente que el planeador comparte. El token solo se
/// devuelve aquí, una vez; en la base de datos queda su HMAC.
abstract class PortalLink
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalLink._({
    required this.eventId,
    required this.token,
    required this.expiresAt,
  });

  factory PortalLink({
    required _isc.UuidValue eventId,
    required String token,
    required DateTime expiresAt,
  }) = _PortalLinkImpl;

  factory PortalLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalLink(
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      token: jsonSerialization['token'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  _isc.UuidValue eventId;

  /// Va en la ruta `/mi-evento/:token` de la app.
  String token;

  DateTime expiresAt;

  /// Returns a shallow copy of this [PortalLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalLink copyWith({
    _isc.UuidValue? eventId,
    String? token,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalLink',
      'eventId': eventId.toJson(),
      'token': token,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalLink',
      'eventId': eventId.toJson(),
      'token': token,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PortalLinkImpl extends PortalLink {
  _PortalLinkImpl({
    required _isc.UuidValue eventId,
    required String token,
    required DateTime expiresAt,
  }) : super._(
         eventId: eventId,
         token: token,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [PortalLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalLink copyWith({
    _isc.UuidValue? eventId,
    String? token,
    DateTime? expiresAt,
  }) {
    return PortalLink(
      eventId: eventId ?? this.eventId,
      token: token ?? this.token,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
