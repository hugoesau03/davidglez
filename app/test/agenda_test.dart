import 'package:aether_app/features/panel/data/panel_providers.dart';
import 'package:aether_app/features/panel/presentation/agenda_screen.dart';
import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

final _id = UuidValue.fromString('01a1662e-18a6-7d46-ab6f-34358e4a0337');

CitaInfo _cita({
  EstadoCita estado = EstadoCita.pendiente,
  String? cliente = 'Ana López',
}) => CitaInfo(
  appointment: Appointment(
    id: _id,
    tenantId: _id,
    type: TipoCita.degustacion,
    title: 'Menú de boda',
    startsAt: DateTime(2027, 3, 5, 16, 30),
    durationMinutes: 90,
    place: 'Salón Aurora',
    status: estado,
    confirmation: ConfirmacionCita.enviada,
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

Widget _app(List<CitaInfo> citas, [GestionCitas? gestion]) => ProviderScope(
  overrides: [
    citasProvider.overrideWith((ref, r) async => citas),
    eventosProvider.overrideWith((ref) async => const []),
    yoProvider.overrideWith(
      (ref) async => AppUser(
        id: _id,
        email: 'a@x.mx',
        name: 'Alex',
        role: Role.coordinador,
      ),
    ),
    if (gestion != null) gestionCitasProvider.overrideWithValue(gestion),
  ],
  child: MaterialApp(
    theme: temaAether(brillo: Brightness.dark, familiaFuente: null),
    home: AgendaScreen(hoy: DateTime(2027, 3, 3)),
  ),
);

void main() {
  test('rangoDeAgenda cubre día, semana desde lunes y mes', () {
    final ancla = DateTime(2027, 3, 3); // miércoles
    expect(rangoDeAgenda(VistaAgenda.dia, ancla), (
      desde: DateTime(2027, 3, 3),
      hasta: DateTime(2027, 3, 4),
    ));
    expect(rangoDeAgenda(VistaAgenda.semana, ancla), (
      desde: DateTime(2027, 3, 1),
      hasta: DateTime(2027, 3, 8),
    ));
    expect(rangoDeAgenda(VistaAgenda.lista, ancla), (
      desde: DateTime(2027, 3),
      hasta: DateTime(2027, 4),
    ));
    expect(moverAncla(VistaAgenda.semana, ancla, 1), DateTime(2027, 3, 10));
    expect(moverAncla(VistaAgenda.lista, ancla, -1), DateTime(2027, 2));
  });

  testWidgets('sin citas lo explica según la vista', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();
    expect(find.text('No hay citas este mes.'), findsOneWidget);

    await tester.tap(find.text('Semana'));
    await tester.pumpAndSettle();
    expect(find.text('No hay citas en este periodo.'), findsOneWidget);
    expect(find.text('1 Marzo – 7 Marzo'), findsOneWidget);
  });

  testWidgets('muestra cliente, responsable y estado de WhatsApp', (
    tester,
  ) async {
    await tester.pumpWidget(_app([_cita()]));
    await tester.pumpAndSettle();

    expect(find.text('Degustación · Menú de boda'), findsOneWidget);
    expect(find.textContaining('Ana López · con Alex'), findsOneWidget);
    expect(find.textContaining('WhatsApp: enviada'), findsOneWidget);
    expect(
      find.textContaining('16:30 · 90 min · Salón Aurora'),
      findsOneWidget,
    );
  });

  testWidgets('acciones: estado, reenviar y eliminar', (tester) async {
    final falsa = _Falsa();
    await tester.pumpWidget(_app([_cita()], falsa));
    await tester.pumpAndSettle();

    Future<void> elegir(String texto) async {
      await tester.tap(find.byTooltip('Acciones de la cita'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(texto));
      await tester.pumpAndSettle();
    }

    await elegir('Marcar Confirmada');
    expect(falsa.estado, EstadoCita.confirmada);
    await elegir('Reenviar confirmación');
    expect(falsa.reenviada, isTrue);
    await elegir('Cancelar cita');
    expect(falsa.estado, EstadoCita.cancelada);
    await elegir('Eliminar');
    expect(falsa.eliminada, isFalse);
    await tester.tap(find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();
    expect(falsa.eliminada, isTrue);
  });

  testWidgets('sin cliente no ofrece reenviar la confirmación', (tester) async {
    await tester.pumpWidget(_app([_cita(cliente: null)]));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Acciones de la cita'));
    await tester.pumpAndSettle();

    expect(find.text('Reenviar confirmación'), findsNothing);
    expect(find.text('Mover'), findsOneWidget);
  });

  testWidgets('Mover abre el diálogo con los datos de la cita', (tester) async {
    await tester.pumpWidget(_app([_cita()], _Falsa()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Acciones de la cita'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mover'));
    await tester.pumpAndSettle();

    expect(find.text('Mover cita'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Mover'))
          .onPressed,
      isNotNull,
    );
  });

  testWidgets('Nueva cita exige motivo y fecha', (tester) async {
    await tester.pumpWidget(_app([]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Nueva cita'));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Agendar'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('el calendario marca los días con citas y lista el elegido', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app([_cita()]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Calendario'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('5, 1 cita'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('5, 1 cita'));
    await tester.pumpAndSettle();

    expect(find.text('5 de marzo'), findsOneWidget);
    expect(find.text('Degustación · Menú de boda'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('6'));
    await tester.pumpAndSettle();
    expect(find.text('No hay citas este día.'), findsOneWidget);
  });

  test('citasPorDia agrupa por día y omite canceladas', () {
    final r = citasPorDia([
      _cita(),
      _cita(estado: EstadoCita.cancelada),
    ], DateTime(2027, 3));
    expect(r.keys, [5]);
    expect(r[5], hasLength(1));
  });
}
