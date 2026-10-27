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
import '../guests/guest.dart' as _inwk3jth;

/// Un invitado con su token firmado y cuántas personas ya entraron.
abstract class InvitadoInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InvitadoInfo._({
    required this.guest,
    required this.token,
    required this.entered,
  });

  factory InvitadoInfo({
    required _inwk3jth.Guest guest,
    required String token,
    required int entered,
  }) = _InvitadoInfoImpl;

  factory InvitadoInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return InvitadoInfo(
      guest: _i4vlbx5d.Protocol().deserialize<_inwk3jth.Guest>(
        jsonSerialization['guest'],
      ),
      token: jsonSerialization['token'] as String,
      entered: jsonSerialization['entered'] as int,
    );
  }

  _inwk3jth.Guest guest;

  /// Token firmado de la invitación (para el link y el QR).
  String token;

  int entered;

  /// Returns a shallow copy of this [InvitadoInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InvitadoInfo copyWith({
    _inwk3jth.Guest? guest,
    String? token,
    int? entered,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InvitadoInfo',
      'guest': guest.toJson(),
      'token': token,
      'entered': entered,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InvitadoInfo',
      'guest': guest.toJsonForProtocol(),
      'token': token,
      'entered': entered,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _InvitadoInfoImpl extends InvitadoInfo {
  _InvitadoInfoImpl({
    required _inwk3jth.Guest guest,
    required String token,
    required int entered,
  }) : super._(
         guest: guest,
         token: token,
         entered: entered,
       );

  /// Returns a shallow copy of this [InvitadoInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InvitadoInfo copyWith({
    _inwk3jth.Guest? guest,
    String? token,
    int? entered,
  }) {
    return InvitadoInfo(
      guest: guest ?? this.guest.copyWith(),
      token: token ?? this.token,
      entered: entered ?? this.entered,
    );
  }
}
