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

/// Lo que escribe un prospecto en el link de registro (A4 / W4).
abstract class RegistroProspecto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RegistroProspecto._({
    required this.name,
    required this.phone,
    this.email,
    required this.type,
    required this.date,
    this.guests,
    this.place,
    this.comments,
  });

  factory RegistroProspecto({
    required String name,
    required String phone,
    String? email,
    required String type,
    required DateTime date,
    int? guests,
    String? place,
    String? comments,
  }) = _RegistroProspectoImpl;

  factory RegistroProspecto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RegistroProspecto(
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      type: jsonSerialization['type'] as String,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      guests: jsonSerialization['guests'] as int?,
      place: jsonSerialization['place'] as String?,
      comments: jsonSerialization['comments'] as String?,
    );
  }

  String name;

  String phone;

  String? email;

  String type;

  /// Fecha tentativa, como medianoche UTC.
  DateTime date;

  int? guests;

  String? place;

  String? comments;

  /// Returns a shallow copy of this [RegistroProspecto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RegistroProspecto copyWith({
    String? name,
    String? phone,
    String? email,
    String? type,
    DateTime? date,
    int? guests,
    String? place,
    String? comments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegistroProspecto',
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      'type': type,
      'date': date.toJson(),
      if (guests != null) 'guests': guests,
      if (place != null) 'place': place,
      if (comments != null) 'comments': comments,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RegistroProspecto',
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      'type': type,
      'date': date.toJson(),
      if (guests != null) 'guests': guests,
      if (place != null) 'place': place,
      if (comments != null) 'comments': comments,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RegistroProspectoImpl extends RegistroProspecto {
  _RegistroProspectoImpl({
    required String name,
    required String phone,
    String? email,
    required String type,
    required DateTime date,
    int? guests,
    String? place,
    String? comments,
  }) : super._(
         name: name,
         phone: phone,
         email: email,
         type: type,
         date: date,
         guests: guests,
         place: place,
         comments: comments,
       );

  /// Returns a shallow copy of this [RegistroProspecto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RegistroProspecto copyWith({
    String? name,
    String? phone,
    Object? email = _Undefined,
    String? type,
    DateTime? date,
    Object? guests = _Undefined,
    Object? place = _Undefined,
    Object? comments = _Undefined,
  }) {
    return RegistroProspecto(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      type: type ?? this.type,
      date: date ?? this.date,
      guests: guests is int? ? guests : this.guests,
      place: place is String? ? place : this.place,
      comments: comments is String? ? comments : this.comments,
    );
  }
}
