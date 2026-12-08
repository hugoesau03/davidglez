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

/// Foto de un evento realizado en la pagina web del planeador (W5).
abstract class FotoGaleria
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FotoGaleria._({
    required this.url,
    this.eventLabel,
    this.caption,
    this.album,
  });

  factory FotoGaleria({
    required String url,
    String? eventLabel,
    String? caption,
    String? album,
  }) = _FotoGaleriaImpl;

  factory FotoGaleria.fromJson(Map<String, dynamic> jsonSerialization) {
    return FotoGaleria(
      url: jsonSerialization['url'] as String,
      eventLabel: jsonSerialization['eventLabel'] as String?,
      caption: jsonSerialization['caption'] as String?,
      album: jsonSerialization['album'] as String?,
    );
  }

  String url;

  /// Tipo de evento para filtrar la galeria (p. ej. "Boda").
  String? eventLabel;

  String? caption;

  /// Publicación a la que pertenece: las fotos con el mismo valor se muestran
  /// en un solo cuadro de la galería y se recorren en carrusel.
  String? album;

  /// Returns a shallow copy of this [FotoGaleria]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FotoGaleria copyWith({
    String? url,
    String? eventLabel,
    String? caption,
    String? album,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FotoGaleria',
      'url': url,
      if (eventLabel != null) 'eventLabel': eventLabel,
      if (caption != null) 'caption': caption,
      if (album != null) 'album': album,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FotoGaleria',
      'url': url,
      if (eventLabel != null) 'eventLabel': eventLabel,
      if (caption != null) 'caption': caption,
      if (album != null) 'album': album,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FotoGaleriaImpl extends FotoGaleria {
  _FotoGaleriaImpl({
    required String url,
    String? eventLabel,
    String? caption,
    String? album,
  }) : super._(
         url: url,
         eventLabel: eventLabel,
         caption: caption,
         album: album,
       );

  /// Returns a shallow copy of this [FotoGaleria]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FotoGaleria copyWith({
    String? url,
    Object? eventLabel = _Undefined,
    Object? caption = _Undefined,
    Object? album = _Undefined,
  }) {
    return FotoGaleria(
      url: url ?? this.url,
      eventLabel: eventLabel is String? ? eventLabel : this.eventLabel,
      caption: caption is String? ? caption : this.caption,
      album: album is String? ? album : this.album,
    );
  }
}
