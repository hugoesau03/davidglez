import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';

/// Cuántos invitados hay, cuántos confirmaron y cuántos faltan por responder
/// (en personas). Lo usan el panel del planeador y el portal del cliente.
class ContadoresInvitados extends StatelessWidget {
  const ContadoresInvitados({super.key, required this.lista, this.cupo});

  final List<InvitadoInfo> lista;

  /// Lugares que puede repartir el cliente; nulo = sin tope.
  final int? cupo;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final invitados = lista.fold<int>(0, (s, i) => s + i.guest.seatsAssigned);
    final confirmados = lista
        .where((i) => i.guest.rsvp == EstadoRsvp.confirmado)
        .fold<int>(0, (s, i) => s + (i.guest.seatsConfirmed ?? 0));
    final pendientes = lista
        .where(
          (i) =>
              i.guest.rsvp != EstadoRsvp.confirmado &&
              i.guest.rsvp != EstadoRsvp.noAsistira,
        )
        .fold<int>(0, (s, i) => s + i.guest.seatsAssigned);
    Widget dato(String valor, String etiqueta, Color? color) => Expanded(
      child: Column(
        children: [
          Text(
            valor,
            style: tema.textTheme.headlineSmall?.copyWith(color: color),
          ),
          Text(
            etiqueta,
            textAlign: TextAlign.center,
            style: tema.textTheme.bodySmall?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
    return Semantics(
      label:
          '$invitados invitados, $confirmados confirmados, '
          '$pendientes pendientes',
      excludeSemantics: true,
      child: Card(
        // Separado de la lista de invitados que va debajo.
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Row(
            children: [
              dato(
                cupo == null ? '$invitados' : '$invitados/$cupo',
                lista.length == 1
                    ? 'invitados · 1 invitación'
                    : 'invitados · ${lista.length} invitaciones',
                null,
              ),
              dato('$confirmados', 'confirmados', tema.colorScheme.primary),
              dato('$pendientes', 'pendientes', tema.colorScheme.secondary),
            ],
          ),
        ),
      ),
    );
  }
}

/// Qué pasó con la invitación web: si respondió, si la abrió (cuántas veces
/// y cuándo por última vez) o si aún no la abre.
String seguimientoInvitacion(Guest g) {
  String dia(DateTime d) =>
      dom.formatoFechaEvento(dom.fechaParaServidor(d.toLocal()));
  final respondio = g.respondedAt;
  if (respondio != null) return 'Respondió el ${dia(respondio)}';
  final ultima = g.lastOpenedAt;
  if (ultima == null) return 'No ha abierto su invitación';
  return g.openCount == 1
      ? 'Abrió su invitación el ${dia(ultima)}'
      : 'Abrió su invitación ${g.openCount} veces · última el ${dia(ultima)}';
}
