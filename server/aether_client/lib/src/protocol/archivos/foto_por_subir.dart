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

/// Permiso para subir una foto: dónde quedará y la descripción que usa el
/// FileUploader de la app.
abstract class FotoPorSubir
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FotoPorSubir._({
    required this.path,
    required this.uploadDescription,
  });

  factory FotoPorSubir({
    required String path,
    required String uploadDescription,
  }) = _FotoPorSubirImpl;

  factory FotoPorSubir.fromJson(Map<String, dynamic> jsonSerialization) {
    return FotoPorSubir(
      path: jsonSerialization['path'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
    );
  }

  String path;

  String uploadDescription;

  /// Returns a shallow copy of this [FotoPorSubir]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FotoPorSubir copyWith({
    String? path,
    String? uploadDescription,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FotoPorSubir',
      'path': path,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FotoPorSubir',
      'path': path,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FotoPorSubirImpl extends FotoPorSubir {
  _FotoPorSubirImpl({
    required String path,
    required String uploadDescription,
  }) : super._(
         path: path,
         uploadDescription: uploadDescription,
       );

  /// Returns a shallow copy of this [FotoPorSubir]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FotoPorSubir copyWith({
    String? path,
    String? uploadDescription,
  }) {
    return FotoPorSubir(
      path: path ?? this.path,
      uploadDescription: uploadDescription ?? this.uploadDescription,
    );
  }
}
