import '../generated/protocol.dart';

/// Fotos de una opción en orden, la portada primero. Las opciones guardadas
/// antes de admitir varias fotos solo tienen [QuoteOption.photoUrl].
List<String> fotosDeOpcion(QuoteOption o) =>
    o.photoUrls ?? [if (o.photoUrl != null) o.photoUrl!];
