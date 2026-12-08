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
import '../agenda/appointment.dart' as _ii0fohc4;
import '../events/event_summary.dart' as _irw1zm6z;

/// Perfil de un cliente en el panel: contacto, sus eventos y sus citas.
abstract class ClienteDetalle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClienteDetalle._({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.origin,
    this.utmSource,
    required this.createdAt,
    required this.events,
    required this.appointments,
  });

  factory ClienteDetalle({
    required _isc.UuidValue id,
    required String name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    required DateTime createdAt,
    required List<_irw1zm6z.EventSummary> events,
    required List<_ii0fohc4.Appointment> appointments,
  }) = _ClienteDetalleImpl;

  factory ClienteDetalle.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClienteDetalle(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String?,
      email: jsonSerialization['email'] as String?,
      origin: jsonSerialization['origin'] as String?,
      utmSource: jsonSerialization['utmSource'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      events: _i4vlbx5d.Protocol().deserialize<List<_irw1zm6z.EventSummary>>(
        jsonSerialization['events'],
      ),
      appointments: _i4vlbx5d.Protocol()
          .deserialize<List<_ii0fohc4.Appointment>>(
            jsonSerialization['appointments'],
          ),
    );
  }

  _isc.UuidValue id;

  String name;

  String? phone;

  String? email;

  String? origin;

  String? utmSource;

  DateTime createdAt;

  /// Sus eventos, del más próximo al más lejano. Sin montos: el perfil no
  /// muestra cobranza (quotedTotal y paidAmount van nulos).
  List<_irw1zm6z.EventSummary> events;

  /// Citas ligadas a sus eventos, ordenadas por inicio.
  List<_ii0fohc4.Appointment> appointments;

  /// Returns a shallow copy of this [ClienteDetalle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClienteDetalle copyWith({
    _isc.UuidValue? id,
    String? name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    DateTime? createdAt,
    List<_irw1zm6z.EventSummary>? events,
    List<_ii0fohc4.Appointment>? appointments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClienteDetalle',
      'id': id.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      if (utmSource != null) 'utmSource': utmSource,
      'createdAt': createdAt.toJson(),
      'events': events.toJson(valueToJson: (v) => v.toJson()),
      'appointments': appointments.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClienteDetalle',
      'id': id.toJson(),
      'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (origin != null) 'origin': origin,
      if (utmSource != null) 'utmSource': utmSource,
      'createdAt': createdAt.toJson(),
      'events': events.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'appointments': appointments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClienteDetalleImpl extends ClienteDetalle {
  _ClienteDetalleImpl({
    required _isc.UuidValue id,
    required String name,
    String? phone,
    String? email,
    String? origin,
    String? utmSource,
    required DateTime createdAt,
    required List<_irw1zm6z.EventSummary> events,
    required List<_ii0fohc4.Appointment> appointments,
  }) : super._(
         id: id,
         name: name,
         phone: phone,
         email: email,
         origin: origin,
         utmSource: utmSource,
         createdAt: createdAt,
         events: events,
         appointments: appointments,
       );

  /// Returns a shallow copy of this [ClienteDetalle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClienteDetalle copyWith({
    _isc.UuidValue? id,
    String? name,
    Object? phone = _Undefined,
    Object? email = _Undefined,
    Object? origin = _Undefined,
    Object? utmSource = _Undefined,
    DateTime? createdAt,
    List<_irw1zm6z.EventSummary>? events,
    List<_ii0fohc4.Appointment>? appointments,
  }) {
    return ClienteDetalle(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone is String? ? phone : this.phone,
      email: email is String? ? email : this.email,
      origin: origin is String? ? origin : this.origin,
      utmSource: utmSource is String? ? utmSource : this.utmSource,
      createdAt: createdAt ?? this.createdAt,
      events: events ?? this.events.map((e0) => e0.copyWith()).toList(),
      appointments:
          appointments ?? this.appointments.map((e0) => e0.copyWith()).toList(),
    );
  }
}
