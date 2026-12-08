import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/agenda_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sin_red.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

CitaInfo _cita({
  EstadoCita estado = EstadoCita.pendiente,
  String? cliente = 'Ana López',
  DateTime? inicio,
  ConfirmacionCita confirmacion = ConfirmacionCita.enviada,
  UuidValue? id,
}) => CitaInfo(
  appointment: Appointment(
    id: id ?? _id,
    tenantId: _id,
    type: TipoCita.degustacion,
    title: 'Menú de boda',
    startsAt: inicio ?? DateTime(2027, 3, 5, 16, 30),
    durationMinutes: 90,
    place: 'Salón Aurora',
    status: estado,
    confirmation: confirmacion,
  ),
  clientName: cliente,
  responsibleName: 'Alex',
  eventType: 'boda',
);

class _Falsa implements GestionCitas {
  EstadoCita? estado;
  bool eliminada = false;
  bool reenviada = false;
  DateTime? movida;
  Appointment? creada;

  @override
  Future<void> crear(
    TipoCita tipo,
    String titulo,
    DateTime inicio,
    int minutos,
    String? lugar, {
    UuidValue? eventoId,
    UuidValue? responsableId,
  }) async {}

  @override
  Future<void> reagendar(
    UuidValue id,
    DateTime inicio,
    int minutos,
    String? lugar,
  ) async => movida = inicio;

  @override
  Future<void> reenviarConfirmacion(UuidValue id) async => reenviada = true;

  @override
  Future<void> cambiarEstado(UuidValue id, EstadoCita e) async => estado = e;

  @override
  Future<void> eliminar(UuidValue id) async => eliminada = true;
}

class _CierresFalsos implements GestionDiasCerrados {
  final cerrados = <DateTime, String?>{};

  @override
  Future<void> cerrar(DateTime dia, String? nota) async => cerrados[dia] = nota;

  @override
  Future<void> abrir(DateTime dia) async => cerrados.remove(dia);
}

Widget _app(
  List<CitaInfo> citas, [
  GestionCitas? gestion,
  Role rol = Role.coordinador,
  List<ClosedDay> cerrados = const [],
  GestionDiasCerrados? cierres,
  List<EventSummary> eventos = const [],
]) => ProviderScope(
  overrides: [
    ...sinRedCampana,
    citasProvider.overrideWith((ref, r) async => citas),
    eventosProvider.overrideWith((ref) async => eventos),
    diasCerradosProvider.overrideWith((ref, mes) async => cerrados),
    yoProvider.overrideWith(
      (ref) async => AppUser(id: _id, email: 'a@x.mx', name: 'Alex', role: rol),
    ),
    if (gestion != null) gestionCitasProvider.overrideWithValue(gestion),
    if (cierres != null) gestionDiasCerradosProvider.overrideWithValue(cierres),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: AgendaScreen(hoy: DateTime(2027, 3, 3)),
  ),
);

EventSummary _evento(
  DateTime fecha, {
  EstadoEvento estado = EstadoEvento.confirmado,
  String tipo = 'boda',
}) => EventSummary(
  id: _id,
  type: tipo,
  date: DateTime.utc(fecha.year, fecha.month, fecha.day),
  status: estado,
  clientName: 'Sofía Ruiz',
);

/// Alta para que la lista, debajo del calendario, se construya completa.
void _pantallaAlta(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  group('diasDeLaLista', () {
    final hoy = DateTime(2027, 3, 3);
    final mes = DateTime(2027, 3);

    test('próximas: desde hoy, sin canceladas, ordenadas por día y hora', () {
      final dias = diasDeLaLista(
        citas: [
          _cita(inicio: DateTime(2027, 3, 9, 18)),
          _cita(inicio: DateTime(2027, 3, 9, 10)),
          _cita(inicio: DateTime(2027, 3, 1, 10)),
          _cita(inicio: DateTime(2027, 3, 4), estado: EstadoCita.cancelada),
        ],
        eventos: [
          _evento(DateTime(2027, 3, 6)),
          _evento(DateTime(2027, 3, 7), estado: EstadoEvento.perdido),
        ],
        mes: mes,
        hoy: hoy,
      );
      expect(dias.map((d) => d.fecha), [
        DateTime(2027, 3, 6),
        DateTime(2027, 3, 9),
      ]);
      expect(dias[1].citas.map((c) => c.appointment.startsAt.hour), [10, 18]);
    });

    test('otro mes se lista completo', () {
      final dias = diasDeLaLista(
        citas: [_cita(inicio: DateTime(2027, 4, 1, 10))],
        eventos: const [],
        mes: DateTime(2027, 4),
        hoy: hoy,
      );
      expect(dias, hasLength(1));
    });

    test('un día elegido sale aunque esté vacío y con canceladas', () {
      expect(
        diasDeLaLista(
          citas: const [],
          eventos: const [],
          mes: mes,
          hoy: hoy,
          dia: DateTime(2027, 3, 20),
        ).single.citas,
        isEmpty,
      );
      final conCancelada = diasDeLaLista(
        citas: [_cita(estado: EstadoCita.cancelada)],
        eventos: const [],
        mes: mes,
        hoy: hoy,
        dia: DateTime(2027, 3, 5),
      );
      expect(conCancelada.single.citas, hasLength(1));
    });

    test('los filtros dejan solo esas citas y quitan los eventos', () {
      final citas = [
        _cita(inicio: DateTime(2027, 3, 8, 10)),
        _cita(
          inicio: DateTime(2027, 3, 9, 10),
          confirmacion: ConfirmacionCita.reagendar,
        ),
        _cita(
          inicio: DateTime(2027, 3, 10, 10),
          confirmacion: ConfirmacionCita.confirmada,
        ),
      ];
      List<int> dias(FiltroAgenda f) => [
        for (final d in diasDeLaLista(
          citas: citas,
          eventos: [_evento(DateTime(2027, 3, 8))],
          mes: mes,
          hoy: hoy,
          filtro: f,
        ))
          d.fecha.day,
      ];
      expect(dias(FiltroAgenda.sinConfirmar), [8]);
      expect(dias(FiltroAgenda.reagendar), [9]);
      expect(dias(FiltroAgenda.todas), [8, 9, 10]);
    });
  });

  test('tituloDia dice hoy, mañana o el día de la semana', () {
    final hoy = DateTime(2027, 3, 3);
    expect(tituloDia(DateTime(2027, 3, 3), hoy), 'Hoy · miércoles 3 de marzo');
    expect(tituloDia(DateTime(2027, 3, 4), hoy), 'Mañana · jueves 4 de marzo');
    expect(tituloDia(DateTime(2027, 3, 5), hoy), 'viernes 5 de marzo');
  });

  test('avisosDeChoque avisa del evento del día y de citas encimadas', () {
    final avisos = avisosDeChoque(
      inicio: DateTime(2027, 3, 5, 17),
      minutos: 60,
      eventos: [_evento(DateTime(2027, 3, 5))],
      citas: [
        _cita(),
        _cita(inicio: DateTime(2027, 3, 5, 18)),
        _cita(inicio: DateTime(2027, 3, 5, 16), estado: EstadoCita.cancelada),
      ],
    );
    expect(avisos, [
      'Ese día tienes boda de Sofía Ruiz.',
      'A esa hora ya hay degustación (4:30 pm, con Alex).',
    ]);
    expect(
      avisosDeChoque(
        inicio: DateTime(2027, 3, 5, 16, 30),
        minutos: 60,
        eventos: const [],
        citas: [_cita()],
        sinContar: _id,
      ),
      isEmpty,
    );
  });

  testWidgets('sin citas lo explica y el calendario sigue a la vista', (
    tester,
  ) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();
    expect(find.text('No hay citas próximas este mes.'), findsOneWidget);
    expect(find.text('Marzo 2027'), findsOneWidget);
    expect(find.bySemanticsLabel('3'), findsOneWidget);

    await tester.tap(find.byTooltip('Mes siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('Abril 2027'), findsOneWidget);
    expect(find.text('No hay citas este mes.'), findsOneWidget);
  });

  testWidgets('la tarjeta muestra hora, cliente, responsable y WhatsApp', (
    tester,
  ) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app([_cita()]));
    await tester.pumpAndSettle();

    expect(find.text('Menú de boda'), findsOneWidget);
    expect(find.text('Ana López · Boda · con Alex'), findsOneWidget);
    expect(find.text('WhatsApp enviado'), findsOneWidget);
    expect(find.text('4:30'), findsOneWidget);
    expect(find.text('1 h 30 min'), findsOneWidget);
    expect(find.text('Salón Aurora'), findsOneWidget);
    expect(find.text('viernes 5 de marzo'), findsOneWidget);
  });

  testWidgets('mover y reenviar a la vista; estado y eliminar en el menú', (
    tester,
  ) async {
    _pantallaAlta(tester);
    final falsa = _Falsa();
    await tester.pumpWidget(_app([_cita()], falsa));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reenviar confirmación'));
    await tester.pumpAndSettle();
    expect(falsa.reenviada, isTrue);

    Future<void> elegir(String texto) async {
      await tester.tap(find.byTooltip('Acciones de la cita'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(texto));
      await tester.pumpAndSettle();
    }

    await elegir('Marcar Confirmada');
    expect(falsa.estado, EstadoCita.confirmada);
    await elegir('Cancelar cita');
    expect(falsa.estado, EstadoCita.cancelada);
    await elegir('Eliminar');
    expect(falsa.eliminada, isFalse);
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();
    expect(falsa.eliminada, isTrue);
  });

  testWidgets('sin cliente no ofrece reenviar', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app([_cita(cliente: null)]));
    await tester.pumpAndSettle();
    expect(find.text('Reenviar confirmación'), findsNothing);
    expect(find.text('Mover'), findsOneWidget);
  });

  testWidgets('la cancelada solo sale en su día y sin mover', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app([_cita(estado: EstadoCita.cancelada)]));
    await tester.pumpAndSettle();
    expect(find.text('Menú de boda'), findsNothing);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('5'));
    await tester.pumpAndSettle();
    expect(find.text('Menú de boda'), findsOneWidget);
    expect(find.text('Mover'), findsNothing);
  });

  testWidgets('Mover abre el diálogo con los datos de la cita', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app([_cita()], _Falsa()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mover'));
    await tester.pumpAndSettle();

    expect(find.text('Mover cita'), findsOneWidget);
    expect(find.text('Degustación · Menú de boda'), findsOneWidget);
    expect(find.text('4:30 pm'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Mover'))
          .onPressed,
      isNotNull,
    );
  });

  testWidgets('Nueva cita exige motivo y avisa de lo que ya hay', (
    tester,
  ) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app([_cita(inicio: DateTime(2027, 3, 3, 12))]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nueva cita'));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Agendar'))
          .onPressed,
      isNull,
    );
    expect(find.text('Escribe el motivo para poder agendar.'), findsOneWidget);
    expect(
      find.textContaining('A esa hora ya hay degustación'),
      findsOneWidget,
    );
  });

  testWidgets('elegir un día lo lista y ofrece agendar si está libre', (
    tester,
  ) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(_app([_cita()]));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('5, 1 cita'));
    await tester.pumpAndSettle();
    expect(find.text('Ver próximas'), findsOneWidget);
    expect(find.text('viernes 5 de marzo'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('6'));
    await tester.pumpAndSettle();
    expect(find.text('Día libre'), findsOneWidget);
    expect(find.text('Agendar cita este día'), findsOneWidget);

    await tester.tap(find.text('Ver próximas'));
    await tester.pumpAndSettle();
    expect(find.text('Próximas'), findsOneWidget);
  });

  testWidgets('el admin cierra un día libre con una nota', (tester) async {
    _pantallaAlta(tester);
    final cierres = _CierresFalsos();
    await tester.pumpWidget(
      _app([_cita()], null, Role.adminPlaneador, const [], cierres),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('6'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Cerrar día'));
    await tester.pumpAndSettle();
    expect(find.text('¿Cerrar sábado 6 de marzo?'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Boda de Ana');
    await tester.tap(find.widgetWithText(FilledButton, 'Cerrar día'));
    await tester.pumpAndSettle();

    expect(cierres.cerrados, {DateTime(2027, 3, 6): 'Boda de Ana'});
  });

  testWidgets('los filtros cambian el calendario y la lista', (tester) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(
      _app(
        [_cita(inicio: DateTime(2027, 3, 4, 12))],
        null,
        Role.coordinador,
        [ClosedDay(tenantId: _id, date: DateTime.utc(2027, 3, 6))],
        null,
        [
          _evento(DateTime(2027, 3, 5)),
          _evento(DateTime(2027, 3, 7), tipo: 'bautizo'),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, 'Eventos'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('5, 1 evento'), findsOneWidget);
    expect(find.bySemanticsLabel('4, 1 cita'), findsNothing);
    expect(find.text('Día cerrado'), findsNothing);

    await tester.tap(find.byTooltip('Filtrar por tipo de evento'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Boda').last);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('5, 1 evento'), findsOneWidget);
    expect(find.bySemanticsLabel('7, 1 evento'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Fechas bloqueadas'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('5, 1 evento'), findsNothing);
    expect(find.bySemanticsLabel('6, cerrado'), findsOneWidget);
    expect(find.text('Día cerrado'), findsOneWidget);
  });

  testWidgets('un día cerrado se marca y el admin lo puede abrir', (
    tester,
  ) async {
    _pantallaAlta(tester);
    final cierres = _CierresFalsos()..cerrados[DateTime(2027, 3, 6)] = null;
    await tester.pumpWidget(
      _app(
        [_cita()],
        null,
        Role.adminPlaneador,
        [
          ClosedDay(
            tenantId: _id,
            date: DateTime.utc(2027, 3, 6),
            note: 'Vacaciones',
          ),
        ],
        cierres,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('6, cerrado'));
    await tester.pumpAndSettle();
    expect(find.text('Día cerrado'), findsOneWidget);
    expect(find.text('Vacaciones'), findsOneWidget);
    expect(find.text('Día libre'), findsNothing);

    await tester.tap(find.text('Abrir día'));
    await tester.pumpAndSettle();
    expect(cierres.cerrados, isEmpty);
  });

  testWidgets('el coordinador ve el día cerrado pero no lo cambia', (
    tester,
  ) async {
    _pantallaAlta(tester);
    await tester.pumpWidget(
      _app(
        [_cita()],
        null,
        Role.coordinador,
        [ClosedDay(tenantId: _id, date: DateTime.utc(2027, 3, 6))],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('6, cerrado'));
    await tester.pumpAndSettle();
    expect(find.text('Día cerrado'), findsOneWidget);
    expect(find.text('Abrir día'), findsNothing);

    await tester.tap(find.bySemanticsLabel('7'));
    await tester.pumpAndSettle();
    expect(find.text('Cerrar día'), findsNothing);
  });
}
