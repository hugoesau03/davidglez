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
    this.categories,
    this.source,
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
    List<String>? categories,
    String? source,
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
      categories: jsonSerialization['categories'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<List<String>>(
              jsonSerialization['categories'],
            ),
      source: jsonSerialization['source'] as String?,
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

  /// Categorias que quiere cotizar (nombres).
  List<String>? categories;

  /// Canal que lo trajo (utm_source).
  String? source;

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
    List<String>? categories,
    String? source,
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
      if (categories != null) 'categories': categories?.toJson(),
      if (source != null) 'source': source,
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
      if (categories != null) 'categories': categories?.toJson(),
      if (source != null) 'source': source,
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
    List<String>? categories,
    String? source,
  }) : super._(
         name: name,
         phone: phone,
         email: email,
         type: type,
         date: date,
         guests: guests,
         place: place,
         comments: comments,
         categories: categories,
         source: source,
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
    Object? categories = _Undefined,
    Object? source = _Undefined,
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
      categories: categories is List<String>?
          ? categories
          : this.categories?.map((e0) => e0).toList(),
      source: source is String? ? source : this.source,
    );
  }
}
