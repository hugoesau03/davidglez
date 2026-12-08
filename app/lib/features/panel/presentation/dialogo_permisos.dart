import 'package:aether_client/aether_client.dart';
import 'package:flutter/material.dart';
import 'package:ui/ui.dart';

import '../../../shared/permisos.dart';
import 'etiquetas_evento.dart';

/// Nombre de cada sección para mostrar.
const nombresSeccion = {
  'eventos': 'Eventos',
  'agenda': 'Agenda',
  'clientes': 'Clientes',
  'checkin': 'Check-in',
  'formularios': 'Catálogo',
  'inventario': 'Inventario',
  'rentabilidad': 'Rentabilidad',
};

/// Resumen corto de los permisos para la lista de usuarios.
String resumenPermisos(PermisosUsuario p) {
  final tipos = p.tiposEvento;
  return [
    p.secciones.length == 1 ? '1 sección' : '${p.secciones.length} secciones',
    p.todosLosEventos ? 'todos los eventos' : 'solo sus eventos',
    if (tipos != null)
      tipos.isEmpty ? 'ningún tipo' : tipos.map(etiquetaTipoEvento).join(', '),
    if (p.verDinero) 've dinero',
  ].join(' · ');
}

/// Lo que puede hacer un usuario: secciones, tipos de evento, alcance,
/// dinero y acciones. Devuelve los permisos nuevos o null si se cancela.
class DialogoPermisos extends StatefulWidget {
  const DialogoPermisos({super.key, required this.usuario});

  final AppUser usuario;

  @override
  State<DialogoPermisos> createState() => _DialogoPermisosState();
}

class _DialogoPermisosState extends State<DialogoPermisos> {
  late PermisosUsuario _p = widget.usuario.permissions ?? permisosPorOmision;

  void _cambiar(PermisosUsuario p) => setState(() => _p = p);

  void _alternarSeccion(String s, bool activa) => _cambiar(
    _p.copyWith(
      secciones: [
        for (final x in seccionesConPermiso)
          if (x == s ? activa : _p.secciones.contains(x)) x,
      ],
    ),
  );

  void _alternarTipo(String tipo, bool activo) {
    final actuales = _p.tiposEvento ?? tiposDeEvento;
    _cambiar(
      _p.copyWith(
        tiposEvento: [
          for (final t in tiposDeEvento)
            if (t == tipo ? activo : actuales.contains(t)) t,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    Widget titulo(String texto) =>
        Text(texto, style: tema.textTheme.titleSmall);
    Widget casilla(
      String texto,
      bool valor,
      ValueChanged<bool> alCambiar, {
      String? ayuda,
      bool habilitada = true,
    }) => CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(texto),
      subtitle: ayuda == null ? null : Text(ayuda),
      value: valor,
      onChanged: habilitada ? (v) => alCambiar(v ?? false) : null,
    );
    final tipos = _p.tiposEvento;

    return DialogoAether(
      titulo: Text('Permisos de ${widget.usuario.name}'),
      ancho: 520,
      contenido: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titulo('Secciones'),
            for (final s in seccionesConPermiso)
              casilla(
                nombresSeccion[s]!,
                _p.secciones.contains(s),
                (v) => _alternarSeccion(s, v),
              ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titulo('Tipos de evento'),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Todos los tipos'),
              value: tipos == null,
              onChanged: (todos) => _cambiar(
                _p.copyWith(tiposEvento: todos ? null : tiposDeEvento),
              ),
            ),
            if (tipos != null)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final t in tiposDeEvento)
                    FilterChip(
                      label: Text(etiquetaTipoEvento(t)),
                      selected: tipos.contains(t),
                      onSelected: (v) => _alternarTipo(t, v),
                    ),
                ],
              ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titulo('Eventos que ve'),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Solo asignados')),
                ButtonSegment(value: true, label: Text('Todos')),
              ],
              selected: {_p.todosLosEventos},
              onSelectionChanged: (v) =>
                  _cambiar(_p.copyWith(todosLosEventos: v.first)),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titulo('Dinero y acciones'),
            casilla(
              'Ver precios, pagos y costos',
              _p.verDinero,
              // Sin dinero no puede registrar pagos.
              (v) => _cambiar(
                _p.copyWith(
                  verDinero: v,
                  registrarPagos: v && _p.registrarPagos,
                ),
              ),
            ),
            casilla(
              'Crear y editar eventos',
              _p.editarEventos,
              (v) => _cambiar(_p.copyWith(editarEventos: v)),
            ),
            casilla(
              'Enviar cotizaciones',
              _p.enviarCotizaciones,
              (v) => _cambiar(_p.copyWith(enviarCotizaciones: v)),
              ayuda: 'También aprobar los cambios que pide el cliente.',
            ),
            casilla(
              'Registrar pagos',
              _p.registrarPagos,
              (v) => _cambiar(_p.copyWith(registrarPagos: v)),
              habilitada: _p.verDinero,
              ayuda: _p.verDinero ? null : 'Necesita ver dinero.',
            ),
            casilla(
              'Agendar citas',
              _p.agendarCitas,
              (v) => _cambiar(_p.copyWith(agendarCitas: v)),
            ),
          ],
        ),
      ],
      acciones: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _p),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
