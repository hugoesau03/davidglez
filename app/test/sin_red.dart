import 'package:aether_client/aether_client.dart';
import 'package:aether_app/features/panel/data/notificaciones_providers.dart';
import 'package:aether_app/features/panel/data/panel_providers.dart';

/// Campana sin avisos y tipos de evento base, para pantallas del panel.
final sinRedCampana = [
  noLeidasProvider.overrideWith((ref) => Stream.value(0)),
  tiposEventoProvider.overrideWith((ref) async => <EventType>[]),
];

/// Campana sin avisos y un usuario admin de prueba.
final sinRedPanel = [
  ...sinRedCampana,
  yoProvider.overrideWith(
    (ref) async => AppUser(
      name: 'Ana Prueba',
      email: 'ana@prueba.test',
      role: Role.adminPlaneador,
    ),
  ),
];
