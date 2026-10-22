/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'clients/event_client.dart' as _iq85vlc4;
import 'events/estado_evento.dart' as _ics8ijw6;
import 'events/event.dart' as _iq09ghc5;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'quoting/pricing_rule.dart' as _i8bif7g3;
import 'quoting/quote_calculation_request.dart' as _ik8s2m73;
import 'quoting/quote_category.dart' as _i57el1nf;
import 'quoting/quote_field.dart' as _ixwwd44w;
import 'quoting/quote_form.dart' as _iqn0gqap;
import 'quoting/quote_option.dart' as _ikdmxwmj;
import 'quoting/quote_result.dart' as _itvy3a0h;
import 'quoting/quote_result_adjustment.dart' as _iw6fjhvf;
import 'quoting/quote_result_group.dart' as _ijxh9enp;
import 'quoting/quote_result_line.dart' as _ig7idhnw;
import 'quoting/rol_campo.dart' as _i3xhhcnk;
import 'quoting/tipo_campo.dart' as _i16okwy3;
import 'quoting/tipo_pricing_rule.dart' as _ibknuez2;
import 'quoting/unidad_cobro.dart' as _irft92tb;
import 'tenants/tenant.dart' as _ioi3f3z7;
import 'users/app_user.dart' as _iczy18ft;
import 'users/role.dart' as _ii2q487v;
export 'clients/event_client.dart';
export 'events/estado_evento.dart';
export 'events/event.dart';
export 'greetings/greeting.dart';
export 'quoting/pricing_rule.dart';
export 'quoting/quote_calculation_request.dart';
export 'quoting/quote_category.dart';
export 'quoting/quote_field.dart';
export 'quoting/quote_form.dart';
export 'quoting/quote_option.dart';
export 'quoting/quote_result.dart';
export 'quoting/quote_result_adjustment.dart';
export 'quoting/quote_result_group.dart';
export 'quoting/quote_result_line.dart';
export 'quoting/rol_campo.dart';
export 'quoting/tipo_campo.dart';
export 'quoting/tipo_pricing_rule.dart';
export 'quoting/unidad_cobro.dart';
export 'tenants/tenant.dart';
export 'users/app_user.dart';
export 'users/role.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iq85vlc4.EventClient) {
      return _iq85vlc4.EventClient.fromJson(data) as T;
    }
    if (t == _ics8ijw6.EstadoEvento) {
      return _ics8ijw6.EstadoEvento.fromJson(data) as T;
    }
    if (t == _iq09ghc5.Event) {
      return _iq09ghc5.Event.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i8bif7g3.PricingRule) {
      return _i8bif7g3.PricingRule.fromJson(data) as T;
    }
    if (t == _ik8s2m73.QuoteCalculationRequest) {
      return _ik8s2m73.QuoteCalculationRequest.fromJson(data) as T;
    }
    if (t == _i57el1nf.QuoteCategory) {
      return _i57el1nf.QuoteCategory.fromJson(data) as T;
    }
    if (t == _ixwwd44w.QuoteField) {
      return _ixwwd44w.QuoteField.fromJson(data) as T;
    }
    if (t == _iqn0gqap.QuoteForm) {
      return _iqn0gqap.QuoteForm.fromJson(data) as T;
    }
    if (t == _ikdmxwmj.QuoteOption) {
      return _ikdmxwmj.QuoteOption.fromJson(data) as T;
    }
    if (t == _itvy3a0h.QuoteResult) {
      return _itvy3a0h.QuoteResult.fromJson(data) as T;
    }
    if (t == _iw6fjhvf.QuoteResultAdjustment) {
      return _iw6fjhvf.QuoteResultAdjustment.fromJson(data) as T;
    }
    if (t == _ijxh9enp.QuoteResultGroup) {
      return _ijxh9enp.QuoteResultGroup.fromJson(data) as T;
    }
    if (t == _ig7idhnw.QuoteResultLine) {
      return _ig7idhnw.QuoteResultLine.fromJson(data) as T;
    }
    if (t == _i3xhhcnk.RolCampo) {
      return _i3xhhcnk.RolCampo.fromJson(data) as T;
    }
    if (t == _i16okwy3.TipoCampo) {
      return _i16okwy3.TipoCampo.fromJson(data) as T;
    }
    if (t == _ibknuez2.TipoPricingRule) {
      return _ibknuez2.TipoPricingRule.fromJson(data) as T;
    }
    if (t == _irft92tb.UnidadCobro) {
      return _irft92tb.UnidadCobro.fromJson(data) as T;
    }
    if (t == _ioi3f3z7.Tenant) {
      return _ioi3f3z7.Tenant.fromJson(data) as T;
    }
    if (t == _iczy18ft.AppUser) {
      return _iczy18ft.AppUser.fromJson(data) as T;
    }
    if (t == _ii2q487v.Role) {
      return _ii2q487v.Role.fromJson(data) as T;
    }
    if (t == _isc.getType<_iq85vlc4.EventClient?>()) {
      return (data != null ? _iq85vlc4.EventClient.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ics8ijw6.EstadoEvento?>()) {
      return (data != null ? _ics8ijw6.EstadoEvento.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq09ghc5.Event?>()) {
      return (data != null ? _iq09ghc5.Event.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8bif7g3.PricingRule?>()) {
      return (data != null ? _i8bif7g3.PricingRule.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ik8s2m73.QuoteCalculationRequest?>()) {
      return (data != null
              ? _ik8s2m73.QuoteCalculationRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i57el1nf.QuoteCategory?>()) {
      return (data != null ? _i57el1nf.QuoteCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixwwd44w.QuoteField?>()) {
      return (data != null ? _ixwwd44w.QuoteField.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqn0gqap.QuoteForm?>()) {
      return (data != null ? _iqn0gqap.QuoteForm.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikdmxwmj.QuoteOption?>()) {
      return (data != null ? _ikdmxwmj.QuoteOption.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itvy3a0h.QuoteResult?>()) {
      return (data != null ? _itvy3a0h.QuoteResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw6fjhvf.QuoteResultAdjustment?>()) {
      return (data != null
              ? _iw6fjhvf.QuoteResultAdjustment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijxh9enp.QuoteResultGroup?>()) {
      return (data != null ? _ijxh9enp.QuoteResultGroup.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig7idhnw.QuoteResultLine?>()) {
      return (data != null ? _ig7idhnw.QuoteResultLine.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3xhhcnk.RolCampo?>()) {
      return (data != null ? _i3xhhcnk.RolCampo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i16okwy3.TipoCampo?>()) {
      return (data != null ? _i16okwy3.TipoCampo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibknuez2.TipoPricingRule?>()) {
      return (data != null ? _ibknuez2.TipoPricingRule.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irft92tb.UnidadCobro?>()) {
      return (data != null ? _irft92tb.UnidadCobro.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ioi3f3z7.Tenant?>()) {
      return (data != null ? _ioi3f3z7.Tenant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii2q487v.Role?>()) {
      return (data != null ? _ii2q487v.Role.fromJson(data) : null) as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _isc.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == Map<String, _isc.UuidValue>) {
      return (data as Map).map(
            (k, v) => MapEntry(
              deserialize<String>(k),
              deserialize<_isc.UuidValue>(v),
            ),
          )
          as T;
    }
    if (t == Map<String, List<_isc.UuidValue>>) {
      return (data as Map).map(
            (k, v) => MapEntry(
              deserialize<String>(k),
              deserialize<List<_isc.UuidValue>>(v),
            ),
          )
          as T;
    }
    if (t == Map<String, Map<String, int>>) {
      return (data as Map).map(
            (k, v) => MapEntry(
              deserialize<String>(k),
              deserialize<Map<String, int>>(v),
            ),
          )
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_ig7idhnw.QuoteResultLine>) {
      return (data as List)
              .map((e) => deserialize<_ig7idhnw.QuoteResultLine>(e))
              .toList()
          as T;
    }
    if (t == List<_ijxh9enp.QuoteResultGroup>) {
      return (data as List)
              .map((e) => deserialize<_ijxh9enp.QuoteResultGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_iw6fjhvf.QuoteResultAdjustment>) {
      return (data as List)
              .map((e) => deserialize<_iw6fjhvf.QuoteResultAdjustment>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iq85vlc4.EventClient => 'EventClient',
      _ics8ijw6.EstadoEvento => 'EstadoEvento',
      _iq09ghc5.Event => 'Event',
      _izw8z7ou.Greeting => 'Greeting',
      _i8bif7g3.PricingRule => 'PricingRule',
      _ik8s2m73.QuoteCalculationRequest => 'QuoteCalculationRequest',
      _i57el1nf.QuoteCategory => 'QuoteCategory',
      _ixwwd44w.QuoteField => 'QuoteField',
      _iqn0gqap.QuoteForm => 'QuoteForm',
      _ikdmxwmj.QuoteOption => 'QuoteOption',
      _itvy3a0h.QuoteResult => 'QuoteResult',
      _iw6fjhvf.QuoteResultAdjustment => 'QuoteResultAdjustment',
      _ijxh9enp.QuoteResultGroup => 'QuoteResultGroup',
      _ig7idhnw.QuoteResultLine => 'QuoteResultLine',
      _i3xhhcnk.RolCampo => 'RolCampo',
      _i16okwy3.TipoCampo => 'TipoCampo',
      _ibknuez2.TipoPricingRule => 'TipoPricingRule',
      _irft92tb.UnidadCobro => 'UnidadCobro',
      _ioi3f3z7.Tenant => 'Tenant',
      _iczy18ft.AppUser => 'AppUser',
      _ii2q487v.Role => 'Role',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('aether.', '');
    }

    switch (data) {
      case _iq85vlc4.EventClient():
        return 'EventClient';
      case _ics8ijw6.EstadoEvento():
        return 'EstadoEvento';
      case _iq09ghc5.Event():
        return 'Event';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i8bif7g3.PricingRule():
        return 'PricingRule';
      case _ik8s2m73.QuoteCalculationRequest():
        return 'QuoteCalculationRequest';
      case _i57el1nf.QuoteCategory():
        return 'QuoteCategory';
      case _ixwwd44w.QuoteField():
        return 'QuoteField';
      case _iqn0gqap.QuoteForm():
        return 'QuoteForm';
      case _ikdmxwmj.QuoteOption():
        return 'QuoteOption';
      case _itvy3a0h.QuoteResult():
        return 'QuoteResult';
      case _iw6fjhvf.QuoteResultAdjustment():
        return 'QuoteResultAdjustment';
      case _ijxh9enp.QuoteResultGroup():
        return 'QuoteResultGroup';
      case _ig7idhnw.QuoteResultLine():
        return 'QuoteResultLine';
      case _i3xhhcnk.RolCampo():
        return 'RolCampo';
      case _i16okwy3.TipoCampo():
        return 'TipoCampo';
      case _ibknuez2.TipoPricingRule():
        return 'TipoPricingRule';
      case _irft92tb.UnidadCobro():
        return 'UnidadCobro';
      case _ioi3f3z7.Tenant():
        return 'Tenant';
      case _iczy18ft.AppUser():
        return 'AppUser';
      case _ii2q487v.Role():
        return 'Role';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'EventClient') {
      return deserialize<_iq85vlc4.EventClient>(data['data']);
    }
    if (dataClassName == 'EstadoEvento') {
      return deserialize<_ics8ijw6.EstadoEvento>(data['data']);
    }
    if (dataClassName == 'Event') {
      return deserialize<_iq09ghc5.Event>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'PricingRule') {
      return deserialize<_i8bif7g3.PricingRule>(data['data']);
    }
    if (dataClassName == 'QuoteCalculationRequest') {
      return deserialize<_ik8s2m73.QuoteCalculationRequest>(data['data']);
    }
    if (dataClassName == 'QuoteCategory') {
      return deserialize<_i57el1nf.QuoteCategory>(data['data']);
    }
    if (dataClassName == 'QuoteField') {
      return deserialize<_ixwwd44w.QuoteField>(data['data']);
    }
    if (dataClassName == 'QuoteForm') {
      return deserialize<_iqn0gqap.QuoteForm>(data['data']);
    }
    if (dataClassName == 'QuoteOption') {
      return deserialize<_ikdmxwmj.QuoteOption>(data['data']);
    }
    if (dataClassName == 'QuoteResult') {
      return deserialize<_itvy3a0h.QuoteResult>(data['data']);
    }
    if (dataClassName == 'QuoteResultAdjustment') {
      return deserialize<_iw6fjhvf.QuoteResultAdjustment>(data['data']);
    }
    if (dataClassName == 'QuoteResultGroup') {
      return deserialize<_ijxh9enp.QuoteResultGroup>(data['data']);
    }
    if (dataClassName == 'QuoteResultLine') {
      return deserialize<_ig7idhnw.QuoteResultLine>(data['data']);
    }
    if (dataClassName == 'RolCampo') {
      return deserialize<_i3xhhcnk.RolCampo>(data['data']);
    }
    if (dataClassName == 'TipoCampo') {
      return deserialize<_i16okwy3.TipoCampo>(data['data']);
    }
    if (dataClassName == 'TipoPricingRule') {
      return deserialize<_ibknuez2.TipoPricingRule>(data['data']);
    }
    if (dataClassName == 'UnidadCobro') {
      return deserialize<_irft92tb.UnidadCobro>(data['data']);
    }
    if (dataClassName == 'Tenant') {
      return deserialize<_ioi3f3z7.Tenant>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_iczy18ft.AppUser>(data['data']);
    }
    if (dataClassName == 'Role') {
      return deserialize<_ii2q487v.Role>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'aether';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
