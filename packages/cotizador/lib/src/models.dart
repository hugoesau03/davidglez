/// Tipos de campo de un formulario de cotización (ver CLAUDE.md sección 6).
enum TipoCampo { unica, multiple, cantidad }

/// Forma de cobro de una opción.
enum UnidadCobro { fijo, invitado, mesa, pieza, hora }

/// Rol especial de un campo. Solo los campos `unica` pueden tener rol `mesa`.
enum RolCampo { ninguno, mesa }

class CampoInvitados {
  const CampoInvitados({
    required this.etiqueta,
    required this.minimo,
    required this.maximo,
    required this.paso,
  });

  final String etiqueta;
  final int minimo;
  final int maximo;
  final int paso;
}

class OpcionCotizacion {
  const OpcionCotizacion({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.costo,
    required this.unidad,
    this.capacidad,
    this.inventoryItemId,
    this.maximo,
    this.obligatoria = false,
    this.pidePresupuesto = false,
    this.activo = true,
  });

  final String id;
  final String nombre;

  /// Centavos.
  final int precio;

  /// Centavos.
  final int costo;
  final UnidadCobro unidad;

  /// Personas por mesa. Solo aplica en campos con [RolCampo.mesa].
  final int? capacidad;
  final String? inventoryItemId;

  /// Tope para campos de tipo [TipoCampo.cantidad].
  final int? maximo;
  final bool obligatoria;
  final bool pidePresupuesto;
  final bool activo;
}

class CampoCotizacion {
  const CampoCotizacion({
    required this.id,
    required this.etiqueta,
    required this.tipo,
    required this.opciones,
    this.rol = RolCampo.ninguno,
    this.orden = 0,
    this.fijo,
  });

  final String id;
  final String etiqueta;
  final TipoCampo tipo;
  final RolCampo rol;
  final int orden;
  final List<OpcionCotizacion> opciones;

  /// Respuesta que puso el planeador (producto fijo): el cliente no la
  /// cambia y su categoría siempre se cotiza. Nulo = el cliente elige.
  /// Misma forma que en [RespuestasCotizacion.porCampo].
  final Object? fijo;

  Iterable<OpcionCotizacion> get obligatorias =>
      opciones.where((o) => o.activo && o.obligatoria);

  OpcionCotizacion? opcion(String opcionId) {
    for (final opcion in opciones) {
      if (opcion.id == opcionId) return opcion;
    }
    return null;
  }
}

class CategoriaCotizacion {
  const CategoriaCotizacion({
    required this.id,
    required this.nombre,
    required this.campos,
    this.orden = 0,
  });

  final String id;
  final String nombre;
  final int orden;
  final List<CampoCotizacion> campos;
}

class FormularioCotizacion {
  const FormularioCotizacion({
    required this.id,
    required this.invitados,
    required this.categorias,
  });

  final String id;
  final CampoInvitados invitados;
  final List<CategoriaCotizacion> categorias;
}
