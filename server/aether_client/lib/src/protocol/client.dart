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
import 'dart:async' as _ida;
import 'package:aether_client/src/protocol/greetings/greeting.dart'
    as _imeb8z4j;
import 'package:aether_client/src/protocol/quoting/quote_calculation_request.dart'
    as _ig6cuw8e;
import 'package:aether_client/src/protocol/quoting/quote_detail.dart'
    as _iphg37d0;
import 'package:aether_client/src/protocol/quoting/quote_result.dart'
    as _i50v1oq7;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_imeb8z4j.Greeting> hello(String name) =>
      caller.callServerEndpoint<_imeb8z4j.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Cotizaciones por categoría (ver CLAUDE.md sección 6).
///
/// El servidor siempre recalcula a partir de `packages/cotizador`: nunca
/// confía en un total que llegue del cliente (principio 3). Toda consulta se
/// filtra por `tenantId`. Mientras no exista autenticación, el `tenantId`
/// llega en la petición; con auth saldrá de la sesión.
/// {@category Endpoint}
class EndpointQuote extends _isc.EndpointRef {
  EndpointQuote(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'quote';

  /// Precio en vivo, sin guardar nada.
  _ida.Future<_i50v1oq7.QuoteResult> calcular(
    _ig6cuw8e.QuoteCalculationRequest request,
  ) => caller.callServerEndpoint<_i50v1oq7.QuoteResult>(
    'quote',
    'calcular',
    {'request': request},
  );

  /// Guarda una nueva versión en `borrador` para el evento. La fecha y el
  /// tipo de evento salen del evento guardado, no del request, para que el
  /// cliente no pueda esquivar reglas de precio cambiándolos.
  _ida.Future<_iphg37d0.QuoteDetail> crear(
    _isc.UuidValue eventId,
    _ig6cuw8e.QuoteCalculationRequest request,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'quote',
    'crear',
    {
      'eventId': eventId,
      'request': request,
    },
  );

  /// `borrador → enviada`. Si el evento era prospecto, pasa a cotizado
  /// (ver CLAUDE.md sección 5).
  _ida.Future<_iphg37d0.QuoteDetail> enviar(
    _isc.UuidValue tenantId,
    _isc.UuidValue quoteId,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'quote',
    'enviar',
    {
      'tenantId': tenantId,
      'quoteId': quoteId,
    },
  );

  /// `enviada → aceptada`. Recalcula con el catálogo de este momento y
  /// congela líneas y totales: después ya no se recalcula (principio 8).
  _ida.Future<_iphg37d0.QuoteDetail> aceptar(
    _isc.UuidValue tenantId,
    _isc.UuidValue quoteId,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'quote',
    'aceptar',
    {
      'tenantId': tenantId,
      'quoteId': quoteId,
    },
  );

  /// `enviada → rechazada`.
  _ida.Future<_iphg37d0.QuoteDetail> rechazar(
    _isc.UuidValue tenantId,
    _isc.UuidValue quoteId,
  ) => caller.callServerEndpoint<_iphg37d0.QuoteDetail>(
    'quote',
    'rechazar',
    {
      'tenantId': tenantId,
      'quoteId': quoteId,
    },
  );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    greeting = EndpointGreeting(this);
    quote = EndpointQuote(this);
  }

  late final EndpointGreeting greeting;

  late final EndpointQuote quote;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'quote': quote,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
