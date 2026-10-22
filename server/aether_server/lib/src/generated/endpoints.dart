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
import 'package:aether_server/src/generated/quoting/quote_calculation_request.dart'
    as _itjv174v;
import 'package:serverpod/serverpod.dart' as _is;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../quoting/quote_endpoint.dart' as _iekrs4o0;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'quote': _iekrs4o0.QuoteEndpoint()
        ..initialize(
          server,
          'quote',
          null,
        ),
    };
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['quote'] = _is.EndpointConnector(
      name: 'quote',
      endpoint: endpoints['quote']!,
      methodConnectors: {
        'calcular': _is.MethodConnector(
          name: 'calcular',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_itjv174v.QuoteCalculationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).calcular(
                    session,
                    params['request'],
                  ),
        ),
        'crear': _is.MethodConnector(
          name: 'crear',
          params: {
            'eventId': _is.ParameterDescription(
              name: 'eventId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_itjv174v.QuoteCalculationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).crear(
                session,
                params['eventId'],
                params['request'],
              ),
        ),
        'enviar': _is.MethodConnector(
          name: 'enviar',
          params: {
            'tenantId': _is.ParameterDescription(
              name: 'tenantId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).enviar(
                session,
                params['tenantId'],
                params['quoteId'],
              ),
        ),
        'aceptar': _is.MethodConnector(
          name: 'aceptar',
          params: {
            'tenantId': _is.ParameterDescription(
              name: 'tenantId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).aceptar(
                    session,
                    params['tenantId'],
                    params['quoteId'],
                  ),
        ),
        'rechazar': _is.MethodConnector(
          name: 'rechazar',
          params: {
            'tenantId': _is.ParameterDescription(
              name: 'tenantId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'quoteId': _is.ParameterDescription(
              name: 'quoteId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quote'] as _iekrs4o0.QuoteEndpoint).rechazar(
                    session,
                    params['tenantId'],
                    params['quoteId'],
                  ),
        ),
      },
    );
  }
}
