import 'package:aether_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../test_tools/serverpod_test_tools.dart';

/// Un tenant con su admin, un coordinador asignado al evento, otro sin
/// asignar y un formulario con una opción de menú por invitado.
class Escenario {
  Escenario._(
    this.tenant,
    this.admin,
    this.coordinador,
    this.otroCoordinador,
    this.evento,
    this.form,
    this.categoria,
    this.campo,
    this.opcion,
  );

  final Tenant tenant;
  final AppUser admin;
  final AppUser coordinador;
  final AppUser otroCoordinador;
  final Event evento;
  final QuoteForm form;
  final QuoteCategory categoria;
  final QuoteField campo;
  final QuoteOption opcion;

  static const precioMenu = 35000;
  static const costoMenu = 15000;

  static Future<Escenario> sembrar(
    Session session,
    String subdominio, {
    DateTime? fechaEvento,
  }) async {
    final tenant = await Tenant.db.insertRow(
      session,
      Tenant(name: 'Planeador $subdominio', subdomain: subdominio),
    );
    Future<AppUser> usuario(String nombre, Role rol) => AppUser.db.insertRow(
      session,
      AppUser(
        tenantId: tenant.id!,
        authUserId: const Uuid().v4obj(),
        email: '$nombre@$subdominio.mx',
        name: nombre,
        role: rol,
      ),
    );
    final admin = await usuario('admin', Role.adminPlaneador);
    final coordinador = await usuario('coordinador', Role.coordinador);
    final otroCoordinador = await usuario('otro', Role.coordinador);

    final cliente = await EventClient.db.insertRow(
      session,
      EventClient(tenantId: tenant.id!, name: 'Ana López'),
    );
    final form = await QuoteForm.db.insertRow(
      session,
      QuoteForm(tenantId: tenant.id!, name: 'Formulario de boda'),
    );
    final evento = await Event.db.insertRow(
      session,
      Event(
        tenantId: tenant.id!,
        clientId: cliente.id!,
        type: 'boda',
        date: fechaEvento ?? DateTime.utc(2027, 11, 7), // domingo
        quoteFormId: form.id!,
        coordinatorUserId: coordinador.id!,
      ),
    );
    final categoria = await QuoteCategory.db.insertRow(
      session,
      QuoteCategory(tenantId: tenant.id!, formId: form.id!, name: 'Banquete'),
    );
    final campo = await QuoteField.db.insertRow(
      session,
      QuoteField(
        tenantId: tenant.id!,
        categoryId: categoria.id!,
        label: 'Menú',
        type: TipoCampo.unica,
      ),
    );
    final opcion = await QuoteOption.db.insertRow(
      session,
      QuoteOption(
        tenantId: tenant.id!,
        fieldId: campo.id!,
        name: 'Pollo',
        price: precioMenu,
        cost: costoMenu,
        unit: UnidadCobro.invitado,
      ),
    );
    return Escenario._(
      tenant,
      admin,
      coordinador,
      otroCoordinador,
      evento,
      form,
      categoria,
      campo,
      opcion,
    );
  }

  QuoteCalculationRequest solicitud({int invitados = 100, DateTime? fecha}) =>
      QuoteCalculationRequest(
        formId: form.id!,
        eventDate: fecha ?? evento.date,
        eventType: evento.type,
        guests: invitados,
        selectedCategoryIds: [categoria.id!],
        singleAnswers: {campo.id!.toString(): opcion.id!},
        multipleAnswers: const {},
        quantityAnswers: const {},
      );
}

/// Deja al evento con una cotización aceptada (habilita Invitados en el
/// portal del cliente).
Future<void> aceptarCotizacion(
  TestSessionBuilder builder,
  TestEndpoints endpoints,
  Escenario e,
) async {
  final admin = como(builder, e.admin);
  final borrador = await endpoints.quote.crear(
    admin,
    e.evento.id!,
    e.solicitud(),
  );
  await endpoints.quote.enviar(admin, borrador.quote.id!);
  await endpoints.quote.aceptar(admin, borrador.quote.id!);
}

/// La sesión de [usuario], como si hubiera iniciado sesión.
TestSessionBuilder como(TestSessionBuilder builder, AppUser usuario) =>
    builder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        usuario.authUserId!.toString(),
        {},
      ),
    );

Matcher errorDeNegocio(String code) =>
    throwsA(isA<AetherException>().having((e) => e.code, 'code', code));
