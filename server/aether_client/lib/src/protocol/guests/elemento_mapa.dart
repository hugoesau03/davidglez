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

abstract class ElementoMapa
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ElementoMapa._({
    this.id,
    required this.tenantId,
    required this.eventId,
    required this.shape,
    required this.label,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  factory ElementoMapa({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    required _isc.UuidValue eventId,
    required String shape,
    required String label,
    required double x,
    required double y,
    required double width,
    required double height,
  }) = _ElementoMapaImpl;

  factory ElementoMapa.fromJson(Map<String, dynamic> jsonSerialization) {
    return ElementoMapa(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      shape: jsonSerialization['shape'] as String,
      label: jsonSerialization['label'] as String,
      x: (jsonSerialization['x'] as num).toDouble(),
      y: (jsonSerialization['y'] as num).toDouble(),
      width: (jsonSerialization['width'] as num).toDouble(),
      height: (jsonSerialization['height'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _isc.UuidValue eventId;

  String shape;

  String label;

  double x;

  double y;

  double width;

  double height;

  /// Returns a shallow copy of this [ElementoMapa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ElementoMapa copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _isc.UuidValue? eventId,
    String? shape,
    String? label,
    double? x,
    double? y,
    double? width,
    double? height,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ElementoMapa',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'shape': shape,
      'label': label,
      'x': x,
      'y': y,
      'width': width,
      'height': height,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ElementoMapa',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'shape': shape,
      'label': label,
      'x': x,
      'y': y,
      'width': width,
      'height': height,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ElementoMapaImpl extends ElementoMapa {
  _ElementoMapaImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    required _isc.UuidValue eventId,
    required String shape,
    required String label,
    required double x,
    required double y,
    required double width,
    required double height,
  }) : super._(
         id: id,
         tenantId: tenantId,
         eventId: eventId,
         shape: shape,
         label: label,
         x: x,
         y: y,
         width: width,
         height: height,
       );

  /// Returns a shallow copy of this [ElementoMapa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ElementoMapa copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    _isc.UuidValue? eventId,
    String? shape,
    String? label,
    double? x,
    double? y,
    double? width,
    double? height,
  }) {
    return ElementoMapa(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      eventId: eventId ?? this.eventId,
      shape: shape ?? this.shape,
      label: label ?? this.label,
      x: x ?? this.x,
      y: y ?? this.y,
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }
}
