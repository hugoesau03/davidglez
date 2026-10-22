import 'package:dominio/dominio.dart';

void main() {
  const estado = EstadoEvento.confirmado;
  print('¿Bloquea la fecha? ${estadosQueBloqueanFecha.contains(estado)}');
  print('Total formateado: ${formatoMxn(406000)}');
}
