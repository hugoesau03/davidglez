const _separadorMesa = '#mesa=';

/// Contenido del QR que se muestra junto a la asignación vigente.
String datosQrInvitado(String token, String? mesa) =>
    mesa == null ? token : '$token$_separadorMesa${Uri.encodeComponent(mesa)}';

/// El check-in valida el token firmado. La mesa del QR es informativa.
String tokenDeQrInvitado(String qr) => qr.split(_separadorMesa).first;
