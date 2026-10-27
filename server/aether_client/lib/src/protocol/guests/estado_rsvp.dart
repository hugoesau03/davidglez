/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Estado de la confirmación de asistencia de un invitado (CLAUDE.md sección 9).
enum EstadoRsvp implements _isc.SerializableModel {
  pendiente,
  enviado,
  confirmado,
  noAsistira,
  sinRespuesta;

  static EstadoRsvp fromJson(String name) {
    switch (name) {
      case 'pendiente':
        return EstadoRsvp.pendiente;
      case 'enviado':
        return EstadoRsvp.enviado;
      case 'confirmado':
        return EstadoRsvp.confirmado;
      case 'noAsistira':
        return EstadoRsvp.noAsistira;
      case 'sinRespuesta':
        return EstadoRsvp.sinRespuesta;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "EstadoRsvp"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
