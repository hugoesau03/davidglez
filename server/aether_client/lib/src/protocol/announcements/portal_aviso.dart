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

/// Un aviso tal como lo ve el cliente en su portal (sin datos internos).
abstract class PortalAviso
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PortalAviso._({
    required this.id,
    required this.unread,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  factory PortalAviso({
    required _isc.UuidValue id,
    required bool unread,
    required String title,
    required String body,
    required DateTime createdAt,
  }) = _PortalAvisoImpl;

  factory PortalAviso.fromJson(Map<String, dynamic> jsonSerialization) {
    return PortalAviso(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      unread: _isc.BoolJsonExtension.fromJson(jsonSerialization['unread']),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  _isc.UuidValue id;

  bool unread;

  String title;

  String body;

  DateTime createdAt;

  /// Returns a shallow copy of this [PortalAviso]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PortalAviso copyWith({
    _isc.UuidValue? id,
    bool? unread,
    String? title,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PortalAviso',
      'id': id.toJson(),
      'unread': unread,
      'title': title,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PortalAviso',
      'id': id.toJson(),
      'unread': unread,
      'title': title,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PortalAvisoImpl extends PortalAviso {
  _PortalAvisoImpl({
    required _isc.UuidValue id,
    required bool unread,
    required String title,
    required String body,
    required DateTime createdAt,
  }) : super._(
         id: id,
         unread: unread,
         title: title,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PortalAviso]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PortalAviso copyWith({
    _isc.UuidValue? id,
    bool? unread,
    String? title,
    String? body,
    DateTime? createdAt,
  }) {
    return PortalAviso(
      id: id ?? this.id,
      unread: unread ?? this.unread,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
