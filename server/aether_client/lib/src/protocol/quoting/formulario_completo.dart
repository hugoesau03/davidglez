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
import 'package:aether_client/src/protocol/protocol.dart' as _i4vlbx5d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../quoting/categoria_completa.dart' as _ii2xjl6l;
import '../quoting/quote_form.dart' as _i7nhazzf;

/// Un formulario de cotización con toda su estructura (P14).
abstract class FormularioCompleto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FormularioCompleto._({
    required this.form,
    required this.categories,
  });

  factory FormularioCompleto({
    required _i7nhazzf.QuoteForm form,
    required List<_ii2xjl6l.CategoriaCompleta> categories,
  }) = _FormularioCompletoImpl;

  factory FormularioCompleto.fromJson(Map<String, dynamic> jsonSerialization) {
    return FormularioCompleto(
      form: _i4vlbx5d.Protocol().deserialize<_i7nhazzf.QuoteForm>(
        jsonSerialization['form'],
      ),
      categories: _i4vlbx5d.Protocol()
          .deserialize<List<_ii2xjl6l.CategoriaCompleta>>(
            jsonSerialization['categories'],
          ),
    );
  }

  _i7nhazzf.QuoteForm form;

  List<_ii2xjl6l.CategoriaCompleta> categories;

  /// Returns a shallow copy of this [FormularioCompleto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FormularioCompleto copyWith({
    _i7nhazzf.QuoteForm? form,
    List<_ii2xjl6l.CategoriaCompleta>? categories,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FormularioCompleto',
      'form': form.toJson(),
      'categories': categories.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FormularioCompleto',
      'form': form.toJsonForProtocol(),
      'categories': categories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FormularioCompletoImpl extends FormularioCompleto {
  _FormularioCompletoImpl({
    required _i7nhazzf.QuoteForm form,
    required List<_ii2xjl6l.CategoriaCompleta> categories,
  }) : super._(
         form: form,
         categories: categories,
       );

  /// Returns a shallow copy of this [FormularioCompleto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FormularioCompleto copyWith({
    _i7nhazzf.QuoteForm? form,
    List<_ii2xjl6l.CategoriaCompleta>? categories,
  }) {
    return FormularioCompleto(
      form: form ?? this.form.copyWith(),
      categories:
          categories ?? this.categories.map((e0) => e0.copyWith()).toList(),
    );
  }
}
