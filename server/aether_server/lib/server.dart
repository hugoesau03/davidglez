import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';
import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/auth/super_admin.dart';
import 'src/generated/serverpod.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  final pod = Serverpod(args);

  // El equipo del planeador entra con correo y contraseña o con Google (ver
  // CLAUDE.md sección 4). El cliente final no usa este módulo: entra con el
  // link del portal (ver PortalEndpoint).
  pod.initializeAuthServices(
    tokenManagerBuilders: [JwtConfigFromPasswords()],
    identityProviderBuilders: [
      // En desarrollo los códigos de verificación se imprimen en consola.
      ServerpodCloudEmailIdpConfig(appDisplayName: 'Aether Eventos'),
      // Google se activa cuando `googleClientSecret` existe en passwords.yaml
      // (JSON descargado de Google Cloud Console).
      if (pod.getPassword('googleClientSecret') != null)
        GoogleIdpConfigFromPasswords(),
    ],
  );

  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  await pod.start();

  // El super admin de Aether se invita con su correo (variable de entorno o
  // passwords.yaml, nunca en el repo). Entra la primera vez con ese correo
  // verificado, igual que un usuario invitado.
  final correoSuperAdmin =
      Platform.environment['AETHER_SUPER_ADMIN_EMAIL'] ??
      pod.getPassword('superAdminEmail');
  if (correoSuperAdmin != null && correoSuperAdmin.trim().isNotEmpty) {
    final session = await pod.createSession();
    try {
      await asegurarSuperAdmin(session, correoSuperAdmin);
    } finally {
      await session.close();
    }
  }

  // Vencimiento diario de cotizaciones. Se cancela y se vuelve a programar en
  // cada arranque para no acumular copias.
  const tareaVencimientos = 'vencer-cotizaciones';
  await pod.futureCalls.cancel(tareaVencimientos);
  await pod.futureCalls
      .callRecurring(identifier: tareaVencimientos)
      .cron('0 9 * * *')
      .vencimientos
      .revisar();

  const tareaWhatsapp = 'cola-whatsapp';
  await pod.futureCalls.cancel(tareaWhatsapp);
  await pod.futureCalls
      .callRecurring(identifier: tareaWhatsapp)
      .every(const Duration(minutes: 1))
      .whatsapp
      .procesarCola();

  const tareaCitas = 'recordatorios-citas';
  await pod.futureCalls.cancel(tareaCitas);
  await pod.futureCalls
      .callRecurring(identifier: tareaCitas)
      .every(const Duration(minutes: 15))
      .citas
      .recordatorios();
}
