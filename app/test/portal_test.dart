import 'package:aether_app/features/portal/data/portal_providers.dart';
import 'package:aether_app/features/portal/presentation/portal_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

PortalEvent _evento({
  QuoteDetail? cotizacion,
  List<PortalAviso> avisos = const [],
  List<PortalTarea> tareas = const [],
  PortalCambio? cambio,
  List<PortalPago> pagos = const [],
  List<PortalModulo> modulos = const [],
  List<PortalPrograma> programa = const [],
  PortalCita? cita,
  int? anticipo,
  String? whatsapp,
  EstadoEvento estado = EstadoEvento.confirmado,
  bool invitados = true,
}) => PortalEvent(
  guestsEnabled: invitados,
  eventId: _id,
  tenantName: 'Eventos Aurora',
  primaryColor: '#C2185B',
  eventType: 'boda',
  date: DateTime.utc(2026, 12, 12),
  place: 'Jardín Las Rosas',
  status: estado,
  quoteFormId: _id,
  quote: cotizacion,
  announcements: avisos,
  tasks: tareas,
  pendingChange: cambio,
  payments: pagos,
  modules: modulos,
  program: programa,
  inviteGiftLinks: const [],
  nextAppointment: cita,
  depositHint: anticipo,
  contactWhatsapp: whatsapp,
);

Quote _cotizacion() => Quote(
  id: _id,
  tenantId: _id,
  eventId: _id,
  formId: _id,
  version: 2,
  eventDate: DateTime.utc(2026, 12, 12),
  eventType: 'boda',
  guests: 100,
  selectedCategoryIds: [],
  singleAnswers: {},
  multipleAnswers: {},
  quantityAnswers: {},
  ivaIncluido: false,
  adjustments: [],
  subtotal: 10000000,
  base: 10000000,
  iva: 1600000,
  total: 11600000,
  estimatedCost: 0,
  tables: 10,
  tableCapacity: 10,
);

QuoteDetail _detalle([EstadoCotizacion estado = EstadoCotizacion.enviada]) =>
    QuoteDetail(
      quote: _cotizacion().copyWith(status: estado),
      lines: [
        QuoteLine(
          tenantId: _id,
          quoteId: _id,
          categoryId: _id,
          categoryName: 'Banquete',
          fieldId: _id,
          fieldLabel: 'Menú',
          optionId: _id,
          optionName: 'Menú de tres tiempos',
          unit: UnidadCobro.invitado,
          quantity: 200,
          unitPrice: 50000,
          amount: 10000000,
          unitCost: 0,
          totalCost: 0,
        ),
      ],
      costsHidden: true,
      optionPhotos: {
        _id.toString(): ['https://fotos.test/menu.jpg'],
      },
    );

PortalAviso _aviso({bool sinLeer = true}) => PortalAviso(
  id: _id,
  unread: sinLeer,
  title: 'Prueba de menú',
  body: 'Será el 5 de noviembre.',
  createdAt: DateTime.utc(2026, 10, 20),
);

Widget _app(
  Future<PortalEvent> Function(String) cargar, {
  List<Override> extra = const [],
}) => ProviderScope(
  overrides: [
    portalEventoProvider.overrideWith((ref, token) => cargar(token)),
    ...extra,
  ],
  child: MaterialApp(
    home: PortalScreen(token: 'abc', hoy: DateTime(2026, 10, 26)),
  ),
);

Future<void> _ir(WidgetTester tester, String pestana) async {
  await tester.tap(
    find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text(pestana),
    ),
  );
  await tester.pumpAndSettle();
}

/// El portal es mobile-first: casi todas las pruebas lo ven en un celular.
void _enCelular(String nombre, WidgetTesterCallback cuerpo) =>
    testWidgets(nombre, (tester) async {
      tester.view.physicalSize = const Size(390, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await cuerpo(tester);
    });

void main() {
  _enCelular('agenda muestra las próximas para confirmar y las pasadas', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento().copyWith(
          appointments: [
            PortalCita(
              id: _id,
              type: TipoCita.visita,
              title: 'Recorrido del salón',
              startsAt: DateTime.utc(2026, 1, 5, 17),
              confirmation: ConfirmacionCita.confirmada,
            ),
            PortalCita(
              id: _id,
              type: TipoCita.degustacion,
              title: 'Menú',
              startsAt: DateTime.utc(2026, 12, 1, 18),
              durationMinutes: 90,
              place: 'Cocina central',
              confirmation: ConfirmacionCita.sinConfirmar,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Agenda');

    expect(find.text('Próximas'), findsOneWidget);
    expect(find.text('Pasadas'), findsOneWidget);
    expect(find.textContaining('Menú'), findsWidgets);
    expect(find.textContaining('90 min · Cocina central'), findsOneWidget);
    // Solo la próxima se puede confirmar.
    expect(find.text('Confirmar'), findsOneWidget);
  });

  _enCelular('inicio avisa del próximo pago y si ya venció', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          pagos: [
            PortalPago(
              concept: 'Anticipo',
              amount: 1000000,
              dueDate: DateTime.utc(2026, 1, 10),
              paid: true,
            ),
            PortalPago(
              concept: 'Segundo pago',
              amount: 500000,
              dueDate: DateTime.utc(2026, 2, 10),
              paid: false,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tu próximo pago'), findsOneWidget);
    expect(find.text(r'$5,000.00 · Segundo pago'), findsOneWidget);
    expect(find.textContaining('Venció el'), findsOneWidget);
  });

  testWidgets('en tableta y escritorio usa menú lateral, sin barra abajo', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1300, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app((_) async => _evento()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    // Desplegado en escritorio: con el nombre del planeador y Salir.
    expect(find.text('Eventos Aurora'), findsOneWidget);
    expect(find.text('Salir'), findsOneWidget);
  });

  test('colorDeMarca lee #RRGGBB y descarta lo inválido', () {
    expect(colorDeMarca('#C2185B'), const Color(0xFFC2185B));
    expect(colorDeMarca('c2185b'), const Color(0xFFC2185B));
    expect(colorDeMarca('rojo'), isNull);
    expect(colorDeMarca(null), isNull);
  });

  test('pestanasDelPortal respeta los módulos encendidos', () {
    // Avisos no es pestaña: va arriba, en la campana.
    final todas = pestanasDelPortal(_evento());
    expect(todas, [
      for (final p in PestanaPortal.values)
        if (p != PestanaPortal.avisos) p,
    ]);
    // Cinco como máximo, para que quepan a 390 px.
    expect(todas.length, lessThanOrEqualTo(5));

    final sin = pestanasDelPortal(
      _evento(
        modulos: [
          PortalModulo(
            module: ModuloPortal.pagos,
            active: false,
            readOnly: false,
          ),
          PortalModulo(
            module: ModuloPortal.programa,
            active: false,
            readOnly: false,
          ),
        ],
      ),
    );
    expect(sin, isNot(contains(PestanaPortal.pagos)));
    expect(sin, contains(PestanaPortal.inicio));

    // Invitados se habilita hasta que hay una cotización aceptada.
    expect(
      pestanasDelPortal(_evento(invitados: false)),
      isNot(contains(PestanaPortal.invitados)),
    );
  });

  test('totalesDePagos suma total, pagado y saldo', () {
    final t = totalesDePagos([
      PortalPago(
        concept: 'A',
        amount: 500000,
        dueDate: DateTime.utc(2026),
        paid: true,
      ),
      PortalPago(
        concept: 'B',
        amount: 800000,
        dueDate: DateTime.utc(2026),
        paid: false,
      ),
    ]);
    expect((t.total, t.pagado, t.saldo), (1300000, 500000, 800000));
  });

  _enCelular('portada con evento, días que faltan y barra de pagado', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          pagos: [
            PortalPago(
              concept: 'Anticipo',
              amount: 500000,
              dueDate: DateTime.utc(2026, 11),
              paid: true,
            ),
            PortalPago(
              concept: 'Liquidación',
              amount: 500000,
              dueDate: DateTime.utc(2026, 12),
              paid: false,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Eventos Aurora'), findsOneWidget);
    expect(find.text('Boda'), findsOneWidget);
    expect(find.textContaining('Jardín Las Rosas'), findsOneWidget);
    expect(find.text('En 47 días'), findsOneWidget);
    expect(find.text(r'Pagado $5,000.00 de $10,000.00'), findsOneWidget);
  });

  _enCelular('inicio: pendientes, último aviso, resumen y WhatsApp', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Uri? abierta;
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cotizacion: _detalle(),
          whatsapp: '5512345678',
          tareas: [
            PortalTarea(
              title: 'Elegir el menú',
              dueDate: DateTime.utc(2026, 11, 5),
              done: false,
            ),
            PortalTarea(title: 'Ya hecho', done: true),
          ],
          avisos: [_aviso()],
        ).copyWith(contactPhone: '+525598765432'),
        extra: [abrirUrlProvider.overrideWithValue((u) async => abierta = u)],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Elegir el menú'), findsOneWidget);
    expect(find.text('Para el 5 nov 2026'), findsOneWidget);
    expect(find.text('Ya hecho'), findsNothing);
    expect(find.text('Prueba de menú'), findsOneWidget);
    // El total va en "Tu cotización", con quién la aceptó.
    expect(find.text(r'$116,000.00'), findsWidgets);
    expect(find.text('Tu cotización'), findsOneWidget);
    expect(find.text('Así va tu evento'), findsOneWidget);
    await tester.tap(find.text('Escribir a mi planeador'));
    await tester.pumpAndSettle();
    expect(abierta?.host, 'wa.me');
    await tester.tap(find.text('Llamar al planeador · +525598765432'));
    await tester.pumpAndSettle();
    expect(abierta.toString(), 'tel:+525598765432');
  });

  _enCelular('la próxima cita se confirma o se pide reagendar', (tester) async {
    bool? confirma;
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cita: PortalCita(
            id: _id,
            type: TipoCita.degustacion,
            title: 'Menú',
            startsAt: DateTime(2026, 11, 3, 17),
            place: 'Salón',
            confirmation: ConfirmacionCita.enviada,
          ),
        ),
        extra: [
          responderCitaProvider.overrideWithValue((t, c, v) async {
            confirma = v;
          }),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tu próxima cita'), findsOneWidget);
    await tester.tap(find.text('Reagendar'));
    await tester.pumpAndSettle();
    expect(confirma, isFalse);
    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();
    expect(confirma, isTrue);
  });

  _enCelular('cotización: aceptar la enviada y descargar PDF', (tester) async {
    UuidValue? aceptada;
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cotizacion: _detalle(
            aceptada == null
                ? EstadoCotizacion.enviada
                : EstadoCotizacion.aceptada,
          ),
          invitados: aceptada != null,
        ),
        extra: [
          portalInvitadosProvider.overrideWith((ref, token) async => []),
          responderCotizacionProvider.overrideWith(
            (ref) => (t, q, acepta) async {
              if (acepta) aceptada = q;
              ref.invalidate(portalEventoProvider(t));
            },
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Invitados'), findsNothing);
    expect(
      find.text('Podrás agregar invitados cuando la cotización esté aceptada.'),
      findsOneWidget,
    );
    await _ir(tester, 'Cotización');

    // El desglose con lo que eligió y su foto.
    expect(find.text('Menú de tres tiempos'), findsOneWidget);
    expect(find.text('Banquete'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
    expect(find.text('Descargar PDF'), findsOneWidget);
    await tester.tap(find.text('Aceptar cotización'));
    await tester.pumpAndSettle();
    // Pide confirmar antes de aceptar, mostrando el total.
    expect(find.text('¿Aceptar tu cotización?'), findsOneWidget);
    expect(find.textContaining(r'$116,000.00'), findsWidgets);
    expect(aceptada, isNull);
    await tester.tap(find.widgetWithText(FilledButton, 'Aceptar'));
    await tester.pumpAndSettle();
    expect(aceptada, _id);
    await _ir(tester, 'Invitados');
    expect(find.text('Aún no has agregado invitados.'), findsOneWidget);
  });

  _enCelular('cotización aceptada ya no ofrece responder', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(cotizacion: _detalle(EstadoCotizacion.aceptada)),
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Cotización');

    expect(find.text('Aceptar cotización'), findsNothing);
    expect(find.text('Tu cotización · versión 2'), findsOneWidget);
    expect(find.text('Aceptada'), findsOneWidget);
    expect(find.text('Solicitar algo'), findsOneWidget);
  });

  _enCelular('envía una solicitud desde una cotización todavía sin aceptar', (
    tester,
  ) async {
    final solicitudes = <(EstadoExtra, String, String, int?)>[];
    await tester.pumpWidget(
      _app(
        (_) async => _evento(cotizacion: _detalle()),
        extra: [
          guardarExtraPortalProvider.overrideWith(
            (ref, token) =>
                (id, revision, accion, servicio, detalle, monto, fotos) async {
                  solicitudes.add((accion, servicio, detalle, monto));
                },
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Cotización');
    await tester.tap(find.text('Solicitar algo'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Servicio'),
      'Flores',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Qué incluye y en qué cantidad'),
      'Diez centros de mesa',
    );
    await tester.pump();
    await tester.tap(find.text('Enviar'));
    await tester.pumpAndSettle();
    expect(solicitudes, [
      (EstadoExtra.solicitado, 'Flores', 'Diez centros de mesa', null),
    ]);
    expect(find.text('Solicitud enviada a tu planeador.'), findsOneWidget);
  });

  _enCelular('cotización cerrada queda en solo lectura', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cotizacion: _detalle(),
          modulos: [
            PortalModulo(
              module: ModuloPortal.cotizador,
              active: true,
              readOnly: true,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Cotización');

    expect(find.text('Aceptar cotización'), findsNothing);
    expect(find.text('Ajustar mi cotización'), findsNothing);
    expect(find.text('Solicitar algo'), findsNothing);
    expect(find.text('Tu cotización · versión 2'), findsOneWidget);
  });

  _enCelular('cotización: propuesta en revisión', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          cambio: PortalCambio(
            description: '120 invitados · Pollo',
            total: 5800000,
            createdAt: DateTime.utc(2026, 10, 20),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Cotización');

    expect(find.text('Tu cambio está en revisión'), findsOneWidget);
    // Con un cambio en revisión no se muestra el estado vacío.
    expect(find.text('Aún no tienes cotización'), findsNothing);
    expect(find.text('120 invitados · Pollo'), findsOneWidget);
    expect(find.text(r'$58,000.00'), findsOneWidget);
  });

  _enCelular('pagos: total, pagado, saldo y plan', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          pagos: [
            PortalPago(
              concept: 'Anticipo',
              amount: 500000,
              dueDate: DateTime.utc(2026, 11, 1),
              paid: true,
            ),
            PortalPago(
              concept: 'Liquidación',
              amount: 800000,
              dueDate: DateTime.utc(2026, 12, 1),
              paid: false,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Pagos');

    expect(find.text('Te falta pagar'), findsOneWidget);
    expect(find.text(r'$8,000.00'), findsWidgets);
    expect(find.text(r'Pagado $5,000.00 de $13,000.00'), findsOneWidget);
    expect(find.text('Próximo pago'), findsOneWidget);
    expect(find.text(r'Liquidación · $8,000.00'), findsOneWidget);
    expect(find.text('Vence el 1 dic 2026'), findsWidgets);
    expect(find.byTooltip('Opciones del recibo'), findsOneWidget);
    await tester.tap(find.byTooltip('Opciones del recibo'));
    await tester.pumpAndSettle();
    expect(find.text('Descargar recibo'), findsOneWidget);
    expect(find.text('Compartir recibo'), findsOneWidget);
    // La portada solo va en Inicio.
    expect(find.text('En 47 días'), findsNothing);
  });

  _enCelular('pagos sin plan explica y muestra el anticipo', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(estado: EstadoEvento.cotizado, anticipo: 3480000),
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Pagos');

    expect(
      find.text('Tu plan de pagos aparece cuando confirmes tu evento.'),
      findsOneWidget,
    );
    expect(find.text(r'Tu anticipo será de $34,800.00.'), findsOneWidget);
  });

  _enCelular('avisos: insignia de sin leer y se marcan al abrir', (
    tester,
  ) async {
    var marcados = 0;
    await tester.pumpWidget(
      _app(
        (_) async => _evento(avisos: [_aviso()]),
        extra: [
          marcarAvisosLeidosProvider.overrideWithValue((t) async => marcados++),
        ],
      ),
    );
    await tester.pumpAndSettle();

    // Avisos va arriba, como notificaciones, con los que no ha leído.
    expect(find.byTooltip('Avisos, 1 sin leer'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Avisos'),
      ),
      findsNothing,
    );
    await tester.tap(find.byTooltip('Avisos, 1 sin leer'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Será el 5 de noviembre.'), findsOneWidget);
    expect(marcados, 1);
  });

  _enCelular('el programa del día va dentro de Inicio', (tester) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          programa: [
            PortalPrograma(
              minuteOfDay: 1050,
              title: 'Ceremonia',
              notes: 'Jardín',
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Programa del día'), findsOneWidget);

    expect(find.text('17:30'), findsOneWidget);
    expect(find.text('Ceremonia'), findsOneWidget);
  });

  _enCelular('un módulo apagado no tiene pestaña', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => _evento(
          modulos: [
            PortalModulo(
              module: ModuloPortal.invitados,
              active: false,
              readOnly: false,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Invitados'),
      ),
      findsNothing,
    );
  });

  _enCelular('un link vencido muestra el mensaje del servidor', (tester) async {
    await tester.pumpWidget(
      _app(
        (_) async => throw AetherException(
          code: 'invalid_link',
          message: 'Este link no es válido o ya venció.',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Este link no es válido o ya venció.'), findsOneWidget);
  });

  _enCelular('rechazar pide confirmación y cancelar no envía nada', (
    tester,
  ) async {
    var llamadas = 0;
    await tester.pumpWidget(
      _app(
        (_) async => _evento(cotizacion: _detalle()),
        extra: [
          responderCotizacionProvider.overrideWithValue(
            (t, q, acepta) async => llamadas++,
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await _ir(tester, 'Cotización');

    // El desglose empuja los botones hacia abajo.
    await tester.ensureVisible(find.text('Rechazar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rechazar'));
    await tester.pumpAndSettle();
    expect(find.text('¿Rechazar la cotización?'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(llamadas, 0);
  });

  _enCelular('salir del portal avisa que se necesita el link', (tester) async {
    await tester.pumpWidget(_app((_) async => _evento()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Salir'));
    await tester.pumpAndSettle();
    expect(find.text('¿Salir de tu portal?'), findsOneWidget);
    expect(find.textContaining('Eventos Aurora'), findsWidgets);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('¿Salir de tu portal?'), findsNothing);
  });

  _enCelular('sin avisos muestra un estado vacío que explica', (tester) async {
    await tester.pumpWidget(_app((_) async => _evento()));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Avisos'));
    await tester.pumpAndSettle();

    expect(find.text('Aún no tienes avisos.'), findsOneWidget);
    expect(
      find.text('Aquí verás lo que tu planeador te comparta.'),
      findsOneWidget,
    );
  });

  _enCelular('con el evento confirmado, pagos no pide confirmarlo', (
    tester,
  ) async {
    await tester.pumpWidget(_app((_) async => _evento()));
    await tester.pumpAndSettle();
    await _ir(tester, 'Pagos');

    expect(find.textContaining('cuando confirmes'), findsNothing);
    expect(
      find.text('Tu planeador está preparando tu plan de pagos.'),
      findsOneWidget,
    );
  });
}
