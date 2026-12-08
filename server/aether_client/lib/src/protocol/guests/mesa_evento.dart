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

abstract class MesaEvento
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MesaEvento._({
    this.id,
    required this.tenantId,
    required this.eventId,
    required this.label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) : capacity = capacity ?? 10,
       x = x ?? 40.0,
       y = y ?? 40.0,
       shape = shape ?? 'redonda',
       width = width ?? 170.0,
       height = height ?? 160.0;

  factory MesaEvento({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    required _isc.UuidValue eventId,
    required String label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) = _MesaEventoImpl;

  factory MesaEvento.fromJson(Map<String, dynamic> jsonSerialization) {
    return MesaEvento(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['tenantId'],
      ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      label: jsonSerialization['label'] as String,
      capacity: jsonSerialization['capacity'] as int?,
      x: (jsonSerialization['x'] as num?)?.toDouble(),
      y: (jsonSerialization['y'] as num?)?.toDouble(),
      shape: jsonSerialization['shape'] as String?,
      width: (jsonSerialization['width'] as num?)?.toDouble(),
      height: (jsonSerialization['height'] as num?)?.toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue tenantId;

  _isc.UuidValue eventId;

  String label;

  int capacity;

  double x;

  double y;

  String shape;

  double width;

  double height;

  /// Returns a shallow copy of this [MesaEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MesaEvento copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _isc.UuidValue? eventId,
    String? label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MesaEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'label': label,
      'capacity': capacity,
      'x': x,
      'y': y,
      'shape': shape,
      'width': width,
      'height': height,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MesaEvento',
      if (id != null) 'id': id?.toJson(),
      'tenantId': tenantId.toJson(),
      'eventId': eventId.toJson(),
      'label': label,
      'capacity': capacity,
      'x': x,
      'y': y,
      'shape': shape,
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

class _MesaEventoImpl extends MesaEvento {
  _MesaEventoImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue tenantId,
    required _isc.UuidValue eventId,
    required String label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) : super._(
         id: id,
         tenantId: tenantId,
         eventId: eventId,
         label: label,
         capacity: capacity,
         x: x,
         y: y,
         shape: shape,
         width: width,
         height: height,
       );

  /// Returns a shallow copy of this [MesaEvento]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MesaEvento copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? tenantId,
    _isc.UuidValue? eventId,
    String? label,
    int? capacity,
    double? x,
    double? y,
    String? shape,
    double? width,
    double? height,
  }) {
    return MesaEvento(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId ?? this.tenantId,
      eventId: eventId ?? this.eventId,
      label: label ?? this.label,
      capacity: capacity ?? this.capacity,
      x: x ?? this.x,
      y: y ?? this.y,
      shape: shape ?? this.shape,
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }
}
