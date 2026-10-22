/// Ciclo de vida del evento (ver CLAUDE.md sección 5).
enum EstadoEvento { prospecto, cotizado, confirmado, enPlaneacion, realizado, perdido }

/// Solo estos estados bloquean la fecha del evento en el calendario público.
const Set<EstadoEvento> estadosQueBloqueanFecha = {
  EstadoEvento.confirmado,
  EstadoEvento.enPlaneacion,
  EstadoEvento.realizado,
};

/// Estados de una cotización (ver CLAUDE.md sección 6).
enum EstadoCotizacion { borrador, enviada, aceptada, rechazada, vencida }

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
