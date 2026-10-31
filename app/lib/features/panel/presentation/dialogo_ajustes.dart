import 'package:dominio/dominio.dart' as dom;
import 'package:flutter/material.dart';

/// Un ajuste manual: [importe] en centavos, negativo si es descuento.
typedef AjusteManual = ({String nombre, int importe});

/// Agrega líneas libres (cargos) y descuentos con motivo a una nueva versión
/// de la cotización. Devuelve los ajustes capturados.
class DialogoAjustes extends StatefulWidget {
  const DialogoAjustes({super.key});

  @override
  State<DialogoAjustes> createState() => _DialogoAjustesState();
}

class _Fila {
  final nombre = TextEditingController();
  final monto = TextEditingController();
  bool descuento = true;

  void dispose() {
    nombre.dispose();
    monto.dispose();
  }

  AjusteManual? get valor {
    final centavos = dom.centavosDeTexto(monto.text);
    if (nombre.text.trim().isEmpty || centavos == null || centavos <= 0) {
      return null;
    }
    return (
      nombre: nombre.text.trim(),
      importe: descuento ? -centavos : centavos,
    );
  }
}

class _DialogoAjustesState extends State<DialogoAjustes> {
  final _filas = [_Fila()];

  @override
  void dispose() {
    for (final f in _filas) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final valores = [for (final f in _filas) f.valor];
    final valido = valores.isNotEmpty && valores.every((v) => v != null);
    return AlertDialog(
      title: const Text('Nueva versión con ajustes'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Parte de la última cotización y suma tus cargos o descuentos '
                'antes del IVA. Queda como borrador hasta que la envíes.',
              ),
              for (var i = 0; i < _filas.length; i++) ...[
                const SizedBox(height: 16),
                TextField(
                  controller: _filas[i].nombre,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: 'Motivo o concepto',
                    hintText: 'Ej. Descuento por pago de contado',
                    suffixIcon: _filas.length == 1
                        ? null
                        : IconButton(
                            tooltip: 'Quitar ajuste',
                            onPressed: () =>
                                setState(() => _filas.removeAt(i).dispose()),
                            icon: const Icon(Icons.close),
                          ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _filas[i].monto,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Monto',
                          prefixText: r'$ ',
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SegmentedButton<bool>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: true, label: Text('Descuento')),
                        ButtonSegment(value: false, label: Text('Cargo')),
                      ],
                      selected: {_filas[i].descuento},
                      onSelectionChanged: (v) =>
                          setState(() => _filas[i].descuento = v.first),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 8),
              if (_filas.length < 10)
                TextButton.icon(
                  onPressed: () => setState(() => _filas.add(_Fila())),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar otro'),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: valido
              ? () => Navigator.pop(context, <AjusteManual>[
                  for (final v in valores) v!,
                ])
              : null,
          child: const Text('Crear borrador'),
        ),
      ],
    );
  }
}
