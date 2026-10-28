import 'package:cotizador/cotizador.dart';

void main() {
  final formulario = FormularioCotizacion(
    id: 'form_boda',
    invitados: const CampoInvitados(
      etiqueta: 'Invitados',
      minimo: 10,
      maximo: 500,
      paso: 1,
    ),
    categorias: [
      CategoriaCotizacion(
        id: 'banquete',
        nombre: 'Banquete',
        campos: [
          const CampoCotizacion(
            id: 'menu',
            etiqueta: 'Menú',
            tipo: TipoCampo.unica,
            opciones: [
              OpcionCotizacion(
                id: 'menu_pollo',
                nombre: 'Pollo',
                precio: 35000,
                costo: 15000,
                unidad: UnidadCobro.invitado,
              ),
            ],
          ),
        ],
      ),
    ],
  );

  final resultado = cotizar(
    formulario: formulario,
    respuestas: const RespuestasCotizacion(
      invitados: 120,
      categoriasSeleccionadas: {'banquete'},
      porCampo: {'menu': 'menu_pollo'},
    ),
    fechaEvento: DateTime(2026, 11, 7),
    tipoEvento: 'boda',
    reglas: const [],
    ivaIncluido: false,
  );

  print('Subtotal: ${resultado.subtotal / 100} MXN');
  print('Total con IVA: ${resultado.total / 100} MXN');
}
