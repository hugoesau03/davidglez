/// Ciclo de vida del evento (ver CLAUDE.md sección 5).
enum EstadoEvento {
  prospecto,
  cotizado,
  confirmado,
  enPlaneacion,
  realizado,
  perdido,
}

/// Solo estos estados bloquean la fecha del evento en el calendario público.
const Set<EstadoEvento> estadosQueBloqueanFecha = {
  EstadoEvento.confirmado,
  EstadoEvento.enPlaneacion,
  EstadoEvento.realizado,
};

/// `Prospecto → Cotizado → Confirmado → En planeación → Realizado`. Solo se
/// pierde un evento que aún no se confirma, y un perdido se puede reabrir
/// (ver CLAUDE.md sección 5).
const Map<EstadoEvento, Set<EstadoEvento>> _transicionesEvento = {
  EstadoEvento.prospecto: {
    EstadoEvento.cotizado,
    EstadoEvento.confirmado,
    EstadoEvento.perdido,
  },
  EstadoEvento.cotizado: {EstadoEvento.confirmado, EstadoEvento.perdido},
  EstadoEvento.confirmado: {EstadoEvento.enPlaneacion},
  EstadoEvento.enPlaneacion: {EstadoEvento.realizado},
  EstadoEvento.perdido: {EstadoEvento.prospecto, EstadoEvento.cotizado},
};

bool puedeCambiarEvento(EstadoEvento desde, EstadoEvento hacia) =>
    _transicionesEvento[desde]?.contains(hacia) ?? false;

/// La etapa que sigue en el flujo normal; nula si no hay (realizado, perdido).
EstadoEvento? siguienteEtapa(EstadoEvento actual) => switch (actual) {
  EstadoEvento.prospecto => EstadoEvento.cotizado,
  EstadoEvento.cotizado => EstadoEvento.confirmado,
  EstadoEvento.confirmado => EstadoEvento.enPlaneacion,
  EstadoEvento.enPlaneacion => EstadoEvento.realizado,
  EstadoEvento.realizado || EstadoEvento.perdido => null,
};

/// Estados de una cotización (ver CLAUDE.md sección 6).
enum EstadoCotizacion { borrador, enviada, aceptada, rechazada, vencida }

/// Una cotización rechazada o vencida se puede reabrir como enviada.
const Map<EstadoCotizacion, Set<EstadoCotizacion>> _transicionesCotizacion = {
  EstadoCotizacion.borrador: {EstadoCotizacion.enviada},
  EstadoCotizacion.enviada: {
    EstadoCotizacion.aceptada,
    EstadoCotizacion.rechazada,
    EstadoCotizacion.vencida,
  },
  EstadoCotizacion.rechazada: {EstadoCotizacion.enviada},
  EstadoCotizacion.vencida: {EstadoCotizacion.enviada},
};

bool puedeCambiarCotizacion(EstadoCotizacion desde, EstadoCotizacion hacia) =>
    _transicionesCotizacion[desde]?.contains(hacia) ?? false;

/// Estados de confirmación de asistencia por WhatsApp (ver CLAUDE.md sección 9).
enum EstadoRsvp {
  pendiente,
  enviado,
  entregado,
  leido,
  confirmado,
  noAsistira,
  sinRespuesta,
  errorDeEnvio,
  noMolestar,
}
