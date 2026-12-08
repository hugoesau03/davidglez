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
import '../agenda/confirmacion_cita.dart' as _ikhwtkt8;
import '../agenda/tipo_cita.dart' as _ikfpzdi7;

/// La proxima cita del cliente, tal como la ve en su portal.
abstract class PortalCita
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalCita._({
    required this.id,
    required this.type,
    required this.title,
    required this.startsAt,
    this.place,
    required this.confirmation,
    this.durationMinutes,
  });

  factory PortalCita({
    required _isc.UuidValue id,
    required _ikfpzdi7.TipoCita type,
    required String title,
    required DateTime startsAt,
    String? place,
    required _ikhwtkt8.ConfirmacionCita confirmation,
    int? durationMinutes,
  }) = _PortalCitaImpl;

  factory PortalCita.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalCita(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      type: _ikfpzdi7.TipoCita.fromJson((jsonSerialization['type'] as String)),
      title: jsonSerialization['title'] as String,
      startsAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startsAt'],
      ),
      place: jsonSerialization['place'] as String?,
      confirmation: _ikhwtkt8.ConfirmacionCita.fromJson(
        (jsonSerialization['confirmation'] as String),
      ),
      durationMinutes: jsonSerialization['durationMinutes'] as int?,
    );
  }

  _isc.UuidValue id;

  _ikfpzdi7.TipoCita type;

  String title;

  /// Inicio en UTC.
  DateTime startsAt;

  String? place;

  _ikhwtkt8.ConfirmacionCita confirmation;

  int? durationMinutes;

  /// Returns a shallow copy of this [PortalCita]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalCita copyWith({
    _isc.UuidValue? id,
    _ikfpzdi7.TipoCita? type,
    String? title,
    DateTime? startsAt,
    String? place,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    int? durationMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalCita',
      'id': id.toJson(),
      'type': type.toJson(),
      'title': title,
      'startsAt': startsAt.toJson(),
      if (place != null) 'place': place,
      'confirmation': confirmation.toJson(),
      if (durationMinutes != null) 'durationMinutes': durationMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalCita',
      'id': id.toJson(),
      'type': type.toJson(),
      'title': title,
      'startsAt': startsAt.toJson(),
      if (place != null) 'place': place,
      'confirmation': confirmation.toJson(),
      if (durationMinutes != null) 'durationMinutes': durationMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PortalCitaImpl extends PortalCita {
  _PortalCitaImpl({
    required _isc.UuidValue id,
    required _ikfpzdi7.TipoCita type,
    required String title,
    required DateTime startsAt,
    String? place,
    required _ikhwtkt8.ConfirmacionCita confirmation,
    int? durationMinutes,
  }) : super._(
         id: id,
         type: type,
         title: title,
         startsAt: startsAt,
         place: place,
         confirmation: confirmation,
         durationMinutes: durationMinutes,
       );

  /// Returns a shallow copy of this [PortalCita]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalCita copyWith({
    _isc.UuidValue? id,
    _ikfpzdi7.TipoCita? type,
    String? title,
    DateTime? startsAt,
    Object? place = _Undefined,
    _ikhwtkt8.ConfirmacionCita? confirmation,
    Object? durationMinutes = _Undefined,
  }) {
    return PortalCita(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      startsAt: startsAt ?? this.startsAt,
      place: place is String? ? place : this.place,
      confirmation: confirmation ?? this.confirmation,
      durationMinutes: durationMinutes is int?
          ? durationMinutes
          : this.durationMinutes,
    );
  }
}
