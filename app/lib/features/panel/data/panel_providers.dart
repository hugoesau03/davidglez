import 'package:aether_client/aether_client.dart';
import 'package:dominio/dominio.dart' as dom;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/servidor.dart';

import '../presentation/etiquetas_evento.dart' show recordarTiposEvento;
import '../../../shared/en_vivo.dart';

/// Quién usa el panel: nombre para el saludo y rol para el menú.
final yoProvider = FutureProvider<AppUser>((ref) => client.equipo.yo());

final tableroProvider = FutureProvider.autoDispose<TableroResumen>(
  (ref) => client.tablero.resumen(),
);

final eventosProvider = FutureProvider.autoDispose<List<EventSummary>>(
  (ref) => client.eventos.listar(),
);

/// Clientes filtrados por el texto del buscador ('' = todos).
final clientesProvider = FutureProvider.autoDispose
    .family<List<ClienteResumen>, String>(
      (ref, busqueda) =>
          client.clientes.listar(busqueda.isEmpty ? null : busqueda),
    );

final clienteProvider = FutureProvider.autoDispose
    .family<ClienteDetalle, UuidValue>(
      (ref, id) => client.clientes.detalle(id),
    );

/// Guarda nombre, teléfono y correo del cliente; los tests lo reemplazan.
final guardarClienteProvider =
    Provider<
      Future<ClienteDetalle> Function(
        UuidValue id,
        String nombre,
        String? telefono,
        String? correo,
      )
    >(
      (ref) => (id, nombre, telefono, correo) async {
        final perfil = await client.clientes.actualizar(
          id,
          nombre,
          telefono,
          correo,
        );
        ref.invalidate(clienteProvider(id));
        ref.invalidate(clientesProvider);
        ref.invalidate(eventosProvider);
        return perfil;
      },
    );

/// Alta manual de un evento; los tests lo reemplazan por uno falso.
final crearEventoProvider =
    Provider<Future<EventSummary> Function(NuevoEvento)>(
      (ref) => (datos) async {
        final creado = await client.eventos.crear(datos);
        ref.invalidate(eventosProvider);
        return creado;
      },
    );

final eventoDetalleProvider = FutureProvider.autoDispose
    .family<EventDetail, UuidValue>((ref, id) {
      refrescarEnVivo(ref);
      return client.eventos.detalle(id);
    });

/// Genera el link del portal del cliente (revoca el anterior).
final generarLinkPortalProvider =
    Provider<Future<PortalLink> Function(UuidValue)>(
      (ref) =>
          (id) => client.equipo.generarLinkPortal(id),
    );

/// Cambio de etapa de un evento; los tests lo reemplazan por uno falso.
final cambiarEtapaProvider =
    Provider<Future<EventDetail> Function(UuidValue, EstadoEvento, String?)>(
      (ref) => (id, hacia, motivo) async {
        final detalle = await client.eventos.cambiarEtapa(id, hacia, motivo);
        ref.invalidate(eventosProvider);
        ref.invalidate(eventoDetalleProvider(id));
        return detalle;
      },
    );

final avisosProvider = FutureProvider.autoDispose
    .family<List<Announcement>, UuidValue>(
      (ref, eventoId) => client.avisos.listar(eventoId),
    );

/// Publica un aviso; los tests lo reemplazan por uno falso.
final crearAvisoProvider =
    Provider<Future<Announcement> Function(UuidValue, String, String)>(
      (ref) => (eventoId, titulo, mensaje) async {
        final aviso = await client.avisos.crear(eventoId, titulo, mensaje);
        ref.invalidate(avisosProvider(eventoId));
        return aviso;
      },
    );

/// Elimina un aviso del evento [eventoId].
final eliminarAvisoProvider =
    Provider<Future<void> Function(UuidValue, UuidValue)>(
      (ref) => (eventoId, avisoId) async {
        await client.avisos.eliminar(avisoId);
        ref.invalidate(avisosProvider(eventoId));
      },
    );

final tareasProvider = FutureProvider.autoDispose
    .family<List<EventTask>, UuidValue>(
      (ref, eventoId) => client.tareas.listar(eventoId),
    );

/// Agrega un pendiente (con fecha límite opcional).
final crearTareaProvider =
    Provider<Future<EventTask> Function(UuidValue, String, DateTime?)>(
      (ref) => (eventoId, titulo, vence) async {
        final tarea = await client.tareas.crear(eventoId, titulo, vence);
        ref.invalidate(tareasProvider(eventoId));
        return tarea;
      },
    );

/// Marca o desmarca un pendiente del evento [eventoId].
final marcarTareaProvider =
    Provider<Future<void> Function(UuidValue, UuidValue, bool)>(
      (ref) => (eventoId, tareaId, hecha) async {
        await client.tareas.marcar(tareaId, hecha);
        ref.invalidate(tareasProvider(eventoId));
      },
    );

final eliminarTareaProvider =
    Provider<Future<void> Function(UuidValue, UuidValue)>(
      (ref) => (eventoId, tareaId) async {
        await client.tareas.eliminar(tareaId);
        ref.invalidate(tareasProvider(eventoId));
      },
    );

final marcaProvider = FutureProvider.autoDispose<MarcaTenant>(
  (ref) => client.marca.obtener(),
);

/// Nombre y logo del planeador para el menú del panel (todo el equipo).
final marcaPanelProvider = FutureProvider<MarcaTenant>(
  (ref) => client.marca.paraPanel(),
);

/// Guarda la marca del planeador; los tests lo reemplazan por uno falso.
final guardarMarcaProvider =
    Provider<Future<MarcaTenant> Function(MarcaTenant)>(
      (ref) => (marca) async {
        final guardada = await client.marca.guardar(marca);
        ref.invalidate(marcaProvider);
        ref.invalidate(marcaPanelProvider);
        return guardada;
      },
    );

final formulariosProvider = FutureProvider.autoDispose<List<QuoteForm>>(
  (ref) => client.formularios.listar(),
);

/// Todo el catálogo del planeador (categorías, campos y productos).
final catalogoProvider = FutureProvider.autoDispose<List<CategoriaCompleta>>(
  (ref) => client.formularios.catalogo(),
);

/// Qué toma cada plantilla del catálogo y qué va fijo.
final seleccionProvider = FutureProvider.autoDispose
    .family<List<SeleccionCampo>, UuidValue>(
      (ref, id) => client.formularios.seleccion(id),
    );

final formularioProvider = FutureProvider.autoDispose
    .family<FormularioCompleto, UuidValue>(
      (ref, id) => client.formularios.obtener(id),
    );

/// Crea un formulario de cotización; los tests lo reemplazan por uno falso.
final crearFormularioProvider =
    Provider<Future<QuoteForm> Function(String, List<String>)>(
      (ref) => (nombre, tipos) async {
        final form = await client.formularios.crear(nombre, tipos);
        ref.invalidate(formulariosProvider);
        return form;
      },
    );

/// Operaciones del catálogo y de las plantillas (P14). Todas recargan lo
/// abierto.
class EditorFormulario {
  EditorFormulario(this._ref);

  final Ref _ref;

  void _recargar() {
    _ref.invalidate(formularioProvider);
    _ref.invalidate(formulariosProvider);
    _ref.invalidate(catalogoProvider);
    _ref.invalidate(seleccionProvider);
  }

  Future<void> guardarSeleccion(
    UuidValue formId,
    List<SeleccionCampo> items,
  ) async {
    await client.formularios.guardarSeleccion(formId, items);
    _recargar();
  }

  Future<void> guardarFormulario(QuoteForm form) async {
    await client.formularios.guardarFormulario(form);
    _recargar();
  }

  Future<void> guardarCategoria(QuoteCategory categoria) async {
    await client.formularios.guardarCategoria(categoria);
    _recargar();
  }

  Future<void> guardarCampo(QuoteField campo) async {
    await client.formularios.guardarCampo(campo);
    _recargar();
  }

  Future<void> eliminarCampo(UuidValue id) async {
    await client.formularios.eliminarCampo(id);
    _recargar();
  }

  Future<void> guardarOpcion(QuoteOption opcion) async {
    await client.formularios.guardarOpcion(opcion);
    _recargar();
  }
}

/// El editor como proveedor para poder reemplazarlo en pruebas.
final editorFormularioProvider = Provider<EditorFormulario>(
  EditorFormulario.new,
);

final extrasEventoProvider = FutureProvider.autoDispose
    .family<List<ExtraEvento>, UuidValue>((ref, id) {
      refrescarEnVivo(ref);
      return client.cambios.extras(id);
    });

final cambiosPendientesProvider = FutureProvider.autoDispose
    .family<List<QuoteChangeRequest>, UuidValue>((ref, eventoId) {
      // Lo que manda el cliente aparece sin recargar.
      refrescarEnVivo(ref);
      return client.cambios.pendientes(eventoId);
    });

/// Aprueba (crea y envía una nueva versión) o rechaza la propuesta del
/// cliente. Los tests lo reemplazan por uno falso.
class ResolverCambios {
  ResolverCambios(this._ref);

  final Ref _ref;

  Future<void> aprobar(UuidValue eventoId, UuidValue cambioId) async {
    await client.cambios.aprobar(cambioId);
    _ref.invalidate(cotizacionesProvider(eventoId));
    _ref.invalidate(cambiosPendientesProvider(eventoId));
  }

  Future<void> enviarConPrecios(
    UuidValue eventoId,
    UuidValue cambioId,
    Map<String, int> precios,
  ) async {
    await client.cambios.aprobar(cambioId, precios: precios);
    _ref.invalidate(cambiosPendientesProvider(eventoId));
    _ref.invalidate(cotizacionesProvider(eventoId));
  }

  Future<void> rechazar(UuidValue eventoId, UuidValue cambioId) async {
    await client.cambios.rechazar(cambioId);
    _ref.invalidate(cambiosPendientesProvider(eventoId));
  }
}

final resolverCambiosProvider = Provider<ResolverCambios>(ResolverCambios.new);

final pagosProvider = FutureProvider.autoDispose
    .family<ResumenPagos, UuidValue>(
      (ref, eventoId) => client.pagos.resumen(eventoId),
    );

/// Altas, cobros y bajas del plan de pagos; refrescan el resumen del evento.
class GestionPagos {
  GestionPagos(this._ref);

  final Ref _ref;

  Future<void> agregar(
    UuidValue eventoId,
    String concepto,
    int monto,
    DateTime vence,
  ) async {
    await client.pagos.agregar(eventoId, concepto, monto, vence);
    _ref.invalidate(pagosProvider(eventoId));
  }

  Future<void> enviarRecordatorio(UuidValue pagoId) =>
      client.pagos.enviarRecordatorio(pagoId);

  /// Crea el plan con la plantilla del planeador sobre la última cotización.
  Future<void> generarPlanBase(UuidValue eventoId) async {
    await client.pagos.generarPlanBase(eventoId);
    _ref.invalidate(pagosProvider(eventoId));
  }

  Future<void> registrar(
    UuidValue eventoId,
    UuidValue pagoId,
    String metodo,
  ) async {
    await client.pagos.registrarPago(pagoId, metodo, null);
    _ref.invalidate(pagosProvider(eventoId));
  }

  Future<void> eliminar(UuidValue eventoId, UuidValue pagoId) async {
    await client.pagos.eliminar(pagoId);
    _ref.invalidate(pagosProvider(eventoId));
  }
}

final gestionPagosProvider = Provider<GestionPagos>(GestionPagos.new);

/// Qué se cotiza en el evento (lo armado para él o su plantilla).
final armadoEventoProvider = FutureProvider.autoDispose
    .family<CotizacionDelEvento, UuidValue>(
      (ref, eventoId) => client.quote.armadoDelEvento(eventoId),
    );

/// Productos activos del catálogo para armar la cotización del evento.
final catalogoEventoProvider = FutureProvider.autoDispose
    .family<List<CategoriaCompleta>, UuidValue>(
      (ref, eventoId) => client.quote.catalogoDelEvento(eventoId),
    );

/// Guardar lo que se cotiza en un evento o volver a su plantilla. Los tests
/// lo reemplazan por uno falso.
class GestionArmado {
  GestionArmado(this._ref);

  final Ref _ref;

  Future<void> guardar(UuidValue eventoId, List<SeleccionCampo> items) async {
    await client.quote.guardarArmadoDelEvento(eventoId, items);
    _ref.invalidate(armadoEventoProvider(eventoId));
  }

  Future<void> usarPlantilla(UuidValue eventoId) async {
    await client.quote.usarPlantilla(eventoId);
    _ref.invalidate(armadoEventoProvider(eventoId));
  }

  Future<void> guardarInvitados(UuidValue eventoId, int min, int max) async {
    await client.quote.guardarInvitadosDelEvento(eventoId, min, max);
    _ref.invalidate(armadoEventoProvider(eventoId));
  }

  Future<void> importar(UuidValue eventoId, UuidValue formId) async {
    await client.quote.importarPlantilla(eventoId, formId);
    _ref.invalidate(armadoEventoProvider(eventoId));
  }
}

/// Plantillas que se pueden importar a la cotización de un evento.
final plantillasEventoProvider = FutureProvider.autoDispose
    .family<List<QuoteForm>, UuidValue>(
      (ref, eventoId) => client.quote.plantillasDelEvento(eventoId),
    );

final gestionArmadoProvider = Provider<GestionArmado>(GestionArmado.new);

final cotizacionesProvider = FutureProvider.autoDispose
    .family<List<QuoteDetail>, UuidValue>((ref, eventoId) {
      refrescarEnVivo(ref);
      return client.quote.delEvento(eventoId);
    });

/// Envía una versión en borrador o registra que el cliente aceptó o rechazó
/// fuera del portal. Refresca cotizaciones y el expediente (la etapa puede
/// cambiar al enviar).
class GestionCotizaciones {
  GestionCotizaciones(this._ref);

  final Ref _ref;

  Future<void> enviar(UuidValue eventoId, UuidValue quoteId) async {
    await client.quote.enviar(quoteId);
    _refrescar(eventoId);
  }

  Future<void> reabrir(UuidValue eventoId, UuidValue quoteId) async {
    await client.quote.reabrir(quoteId);
    _refrescar(eventoId);
  }

  /// Nueva versión en borrador con cargos o descuentos manuales (centavos,
  /// negativos para descuentos).
  Future<void> crearVersionConAjustes(
    UuidValue eventoId,
    List<({String nombre, int importe})> ajustes,
  ) async {
    await client.quote.crearVersionConAjustes(eventoId, [
      for (final a in ajustes)
        QuoteResultAdjustment(name: a.nombre, amount: a.importe),
    ]);
    _refrescar(eventoId);
  }

  /// Avisa al cliente por WhatsApp que su cotización está lista.
  Future<void> enviarPorWhatsApp(UuidValue quoteId) =>
      client.quote.enviarPorWhatsApp(quoteId);

  Future<void> resolver(
    UuidValue eventoId,
    UuidValue quoteId,
    bool acepta,
  ) async {
    if (acepta) {
      await client.quote.aceptar(quoteId);
    } else {
      await client.quote.rechazar(quoteId);
    }
    _refrescar(eventoId);
  }

  void _refrescar(UuidValue eventoId) {
    _ref.invalidate(cotizacionesProvider(eventoId));
    _ref.invalidate(eventoDetalleProvider(eventoId));
    _ref.invalidate(eventosProvider);
  }
}

final gestionCotizacionesProvider = Provider<GestionCotizaciones>(
  GestionCotizaciones.new,
);

/// Rango de la agenda: [desde] inclusive, [hasta] exclusive (hora local).
typedef RangoAgenda = ({DateTime desde, DateTime hasta});

final citasProvider = FutureProvider.autoDispose
    .family<List<CitaInfo>, RangoAgenda>(
      (ref, r) => client.citas.listar(r.desde.toUtc(), r.hasta.toUtc()),
    );

/// Días cerrados a mano por el planeador en el mes de [mes] (primer día).
final diasCerradosProvider = FutureProvider.autoDispose
    .family<List<ClosedDay>, DateTime>(
      (ref, mes) => client.diasCerrados.listar(
        dom.fechaParaServidor(mes),
        dom.fechaParaServidor(DateTime(mes.year, mes.month + 1, 0)),
      ),
    );

/// Cierra o abre un día de la agenda; los tests lo reemplazan.
class GestionDiasCerrados {
  GestionDiasCerrados(this._ref);

  final Ref _ref;

  Future<void> cerrar(DateTime dia, String? nota) async {
    await client.diasCerrados.cerrar(dom.fechaParaServidor(dia), nota);
    _ref.invalidate(diasCerradosProvider);
  }

  Future<void> abrir(DateTime dia) async {
    await client.diasCerrados.abrir(dom.fechaParaServidor(dia));
    _ref.invalidate(diasCerradosProvider);
  }
}

final gestionDiasCerradosProvider = Provider<GestionDiasCerrados>(
  GestionDiasCerrados.new,
);

class GestionCitas {
  GestionCitas(this._ref);

  final Ref _ref;

  Future<void> crear(
    TipoCita tipo,
    String titulo,
    DateTime inicio,
    int minutos,
    String? lugar, {
    UuidValue? eventoId,
    UuidValue? responsableId,
  }) async {
    await client.citas.crear(
      tipo,
      titulo,
      inicio,
      minutos,
      lugar,
      eventoId,
      responsableId,
    );
    _ref.invalidate(citasProvider);
  }

  Future<void> reagendar(
    UuidValue id,
    DateTime inicio,
    int minutos,
    String? lugar,
  ) async {
    await client.citas.reagendar(id, inicio, minutos, lugar);
    _ref.invalidate(citasProvider);
  }

  Future<void> reenviarConfirmacion(UuidValue id) async {
    await client.citas.reenviarConfirmacion(id);
    _ref.invalidate(citasProvider);
  }

  Future<void> cambiarEstado(UuidValue id, EstadoCita estado) async {
    await client.citas.cambiarEstado(id, estado);
    _ref.invalidate(citasProvider);
  }

  Future<void> eliminar(UuidValue id) async {
    await client.citas.eliminar(id);
    _ref.invalidate(citasProvider);
  }
}

final gestionCitasProvider = Provider<GestionCitas>(GestionCitas.new);

/// Inventario con disponibilidad en [fecha] (medianoche UTC).
final inventarioProvider = FutureProvider.autoDispose
    .family<List<DisponibilidadArticulo>, DateTime>(
      (ref, fecha) => client.inventario.listar(fecha),
    );

final guardarArticuloProvider =
    Provider<
      Future<void> Function(
        UuidValue?,
        String,
        String?,
        int,
        int,
        int,
        bool,
        String?,
      )
    >(
      (ref) =>
          (
            id,
            nombre,
            categoria,
            total,
            costo,
            mantenimiento,
            activo,
            foto,
          ) async {
            await client.inventario.guardar(
              id,
              nombre,
              categoria,
              total,
              costo,
              mantenimiento,
              activo,
              foto,
            );
            ref.invalidate(inventarioProvider);
          },
    );

final invitadosProvider = FutureProvider.autoDispose
    .family<List<InvitadoInfo>, UuidValue>(
      (ref, eventoId) => client.invitados.listar(eventoId),
    );

class GestionInvitados {
  GestionInvitados(this._ref);

  final Ref _ref;

  Future<void> agregar(UuidValue eventoId, List<NuevoInvitado> nuevos) async {
    await client.invitados.agregar(eventoId, nuevos);
    _ref.invalidate(invitadosProvider(eventoId));
  }

  Future<void> actualizar(
    UuidValue eventoId,
    UuidValue invitadoId,
    String nombre,
    String? telefono,
    int lugares,
    String? mesa, [
    String? mensaje,
  ]) async {
    await client.invitados.actualizar(
      invitadoId,
      nombre,
      telefono,
      lugares,
      mesa,
      mensaje,
    );
    _ref.invalidate(invitadosProvider(eventoId));
  }

  /// Recuerda por WhatsApp a quienes no han respondido; devuelve cuántos.
  Future<int> recordarPendientes(UuidValue eventoId) async {
    final n = await client.invitados.recordarPendientes(eventoId);
    _ref.invalidate(invitadosProvider(eventoId));
    return n;
  }

  /// Encola la invitación por WhatsApp; devuelve cuántas quedaron en la cola.
  Future<int> enviarInvitaciones(UuidValue eventoId) async {
    final n = await client.invitados.enviarInvitaciones(eventoId);
    _ref.invalidate(invitadosProvider(eventoId));
    return n;
  }

  Future<void> eliminar(UuidValue eventoId, UuidValue invitadoId) async {
    await client.invitados.eliminar(invitadoId);
    _ref.invalidate(invitadosProvider(eventoId));
  }
}

final gestionInvitadosProvider = Provider<GestionInvitados>(
  GestionInvitados.new,
);

final rentabilidadProvider =
    FutureProvider.autoDispose<List<RentabilidadEvento>>(
      (ref) => client.rentabilidad.reporte(),
    );

final costosProvider = FutureProvider.autoDispose
    .family<CostosEvento, UuidValue>(
      (ref, eventoId) => client.rentabilidad.costos(eventoId),
    );

class GestionCostos {
  GestionCostos(this._ref);

  final Ref _ref;

  Future<void> agregar(
    UuidValue eventoId,
    String? proveedor,
    String concepto,
    String? categoria,
    int monto,
  ) async {
    await client.rentabilidad.agregarCosto(
      eventoId,
      proveedor,
      concepto,
      categoria,
      monto,
    );
    _refrescar(eventoId);
  }

  Future<void> marcarPagado(
    UuidValue eventoId,
    UuidValue id,
    bool pagado,
  ) async {
    await client.rentabilidad.marcarCostoPagado(id, pagado);
    _refrescar(eventoId);
  }

  Future<void> eliminar(UuidValue eventoId, UuidValue id) async {
    await client.rentabilidad.eliminarCosto(id);
    _refrescar(eventoId);
  }

  void _refrescar(UuidValue eventoId) {
    _ref.invalidate(costosProvider(eventoId));
    _ref.invalidate(rentabilidadProvider);
  }
}

final gestionCostosProvider = Provider<GestionCostos>(GestionCostos.new);

final reglasProvider = FutureProvider.autoDispose<List<PricingRule>>(
  (ref) => client.reglas.listar(),
);

final guardarReglaProvider = Provider<Future<void> Function(PricingRule)>(
  (ref) => (regla) async {
    await client.reglas.guardar(regla);
    ref.invalidate(reglasProvider);
  },
);

final equipoProvider = FutureProvider.autoDispose<List<AppUser>>(
  (ref) => client.equipo.listar(),
);

class GestionEquipo {
  GestionEquipo(this._ref);

  final Ref _ref;

  Future<void> invitar(String correo, String nombre, Role rol) async {
    await client.equipo.invitar(correo, nombre, rol);
    _ref.invalidate(equipoProvider);
  }

  Future<void> cambiarRol(UuidValue id, Role rol) async {
    await client.equipo.cambiarRol(id, rol);
    _ref.invalidate(equipoProvider);
  }

  Future<void> cambiarPermisos(UuidValue id, PermisosUsuario permisos) async {
    await client.equipo.cambiarPermisos(id, permisos);
    _ref.invalidate(equipoProvider);
  }

  Future<void> activar(UuidValue id, bool activo) async {
    if (activo) {
      await client.equipo.reactivar(id);
    } else {
      await client.equipo.desactivar(id);
    }
    _ref.invalidate(equipoProvider);
  }
}

final gestionEquipoProvider = Provider<GestionEquipo>(GestionEquipo.new);

final historialProvider = FutureProvider.autoDispose
    .family<List<MovimientoHistorial>, UuidValue>(
      (ref, eventoId) => client.historial.delEvento(eventoId),
    );

final modulosProvider = FutureProvider.autoDispose
    .family<List<EventModule>, UuidValue>(
      (ref, eventoId) => client.modulos.listar(eventoId),
    );

final guardarModuloProvider =
    Provider<Future<void> Function(UuidValue, ModuloPortal, bool, DateTime?)>(
      (ref) => (eventoId, modulo, activo, cierre) async {
        await client.modulos.guardar(eventoId, modulo, activo, cierre);
        ref.invalidate(modulosProvider(eventoId));
      },
    );

final ajustesProvider = FutureProvider.autoDispose<AjustesTenant>(
  (ref) => client.ajustes.obtener(),
);

final guardarTelefonoPlaneadorProvider =
    Provider<Future<void> Function(String?)>(
      (ref) => (telefono) async {
        await client.ajustes.guardarTelefono(telefono);
        ref.invalidate(ajustesProvider);
      },
    );

final guardarAjustesProvider = Provider<Future<void> Function(AjustesTenant)>(
  (ref) => (a) async {
    await client.ajustes.guardar(a);
    ref.invalidate(ajustesProvider);
  },
);

final programaProvider = FutureProvider.autoDispose
    .family<List<ProgramItem>, UuidValue>(
      (ref, eventoId) => client.programa.listar(eventoId),
    );

class GestionPrograma {
  GestionPrograma(this._ref);

  final Ref _ref;

  Future<void> agregar(
    UuidValue eventoId,
    int minuto,
    String titulo,
    String? notas,
  ) async {
    await client.programa.agregar(eventoId, minuto, titulo, notas);
    _ref.invalidate(programaProvider(eventoId));
  }

  Future<void> eliminar(UuidValue eventoId, UuidValue id) async {
    await client.programa.eliminar(id);
    _ref.invalidate(programaProvider(eventoId));
  }
}

final gestionProgramaProvider = Provider<GestionPrograma>(GestionPrograma.new);

/// Lo que sale y regresa en un evento (lista de carga).
final cargaProvider = FutureProvider.autoDispose
    .family<List<CargaArticulo>, UuidValue>(
      (ref, eventoId) => client.inventario.listaDeCarga(eventoId),
    );

/// Renta externa para cubrir un faltante; se suma a los costos del evento.
final rentarFueraProvider =
    Provider<Future<void> Function(UuidValue, UuidValue, int, int, String?)>(
      (ref) => (eventoId, articuloId, piezas, costo, proveedor) async {
        await client.inventario.rentarFuera(
          eventoId,
          articuloId,
          piezas,
          costo,
          proveedor,
        );
        ref.invalidate(costosProvider(eventoId));
        ref.invalidate(rentabilidadProvider);
      },
    );

/// El dato de un [AsyncValue] si ya cargó; nulo mientras carga o si falló
/// (a diferencia de `.value`, no lanza el error).
T? datoSiCargo<T>(AsyncValue<T> v) => switch (v) {
  AsyncData(:final value) => value,
  _ => null,
};

final rentabilidadCategoriasProvider =
    FutureProvider.autoDispose<List<RentabilidadCategoria>>(
      (ref) => client.rentabilidad.porCategoria(),
    );

/// Guarda los datos editables del expediente y refresca su detalle.
final actualizarEventoProvider =
    Provider<
      Future<void> Function(
        UuidValue,
        String?,
        int?,
        String?,
        UuidValue?,
        String,
        String?,
      )
    >(
      (ref) =>
          (id, lugar, invitados, notas, coordinador, cliente, telefono) async {
            await client.eventos.actualizar(
              id,
              lugar,
              invitados,
              notas,
              coordinador,
              cliente,
              telefono,
            );
            ref.invalidate(eventoDetalleProvider(id));
            ref.invalidate(eventosProvider);
          },
    );

/// Tipos de evento del planeador (activos e inactivos), en su orden. Al
/// cargarse quedan guardados para nombrarlos en toda la app.
final tiposEventoProvider = FutureProvider<List<EventType>>((ref) async {
  final tipos = await client.tiposEvento.listar();
  recordarTiposEvento(tipos);
  return tipos;
});

/// Acciones de Configuración → Tipos de evento (solo el admin).
class GestionTiposEvento {
  GestionTiposEvento(this._ref);

  final Ref _ref;

  Future<void> _y(Future<Object?> accion) async {
    await accion;
    _ref.invalidate(tiposEventoProvider);
    await _ref.read(tiposEventoProvider.future);
  }

  Future<void> crear(String nombre) => _y(client.tiposEvento.crear(nombre));

  Future<void> cambiarColor(UuidValue id, String color) =>
      _y(client.tiposEvento.cambiarColor(id, color));

  Future<void> renombrar(UuidValue id, String nombre) =>
      _y(client.tiposEvento.renombrar(id, nombre));

  Future<void> cambiarActivo(UuidValue id, bool activo) =>
      _y(client.tiposEvento.cambiarActivo(id, activo));

  Future<void> ordenar(List<UuidValue> ids) =>
      _y(client.tiposEvento.ordenar(ids));
}

final gestionTiposEventoProvider = Provider<GestionTiposEvento>(
  GestionTiposEvento.new,
);
