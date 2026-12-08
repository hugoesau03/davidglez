import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';
import '../tenants/ajustes_endpoint.dart' show esLinkWeb;
import 'formulario_arbol.dart';

/// Catálogo y plantillas de cotización (P13/P14, ver CLAUDE.md secciones 6 y
/// 8). El catálogo guarda las categorías, campos y productos del planeador una
/// sola vez; cada plantilla (por tipo de evento) elige qué toma de ahí y qué
/// va fijo. Las categorías y productos no se borran: se marcan inactivos,
/// porque pueden estar en cotizaciones ya enviadas (sección 11).
class FormulariosEndpoint extends Endpoint {
  /// Las fotos se muestran en la página pública: solo links http o https.
  void _validarFoto(String? link) {
    final foto = link?.trim() ?? '';
    if (foto.isNotEmpty && !esLinkWeb(foto)) {
      throw _invalida('La foto debe ser un link que empiece con https://.');
    }
  }

  /// Fotos limpias de la opción: sin vacías ni repetidas, todas https y
  /// a lo más [maximoFotos]. Si solo llega [QuoteOption.photoUrl] (apps
  /// anteriores), esa es la única foto.
  List<String> _fotos(QuoteOption datos) {
    final escritas = datos.photoUrls ?? [?datos.photoUrl];
    final fotos = <String>[];
    for (final f in escritas) {
      final foto = f.trim();
      if (foto.isEmpty || fotos.contains(foto)) continue;
      _validarFoto(foto);
      fotos.add(foto);
    }
    if (fotos.length > maximoFotos) {
      throw _invalida('Una opción puede tener hasta $maximoFotos fotos.');
    }
    return fotos;
  }

  static const maximoFotos = 10;

  @override
  bool get requireLogin => true;

  Future<ContextoEquipo> _admin(Session session) async {
    final ctx = await requerirEquipo(session);
    ctx.exigir(ctx.tieneSeccion('formularios'));
    return ctx;
  }

  Future<List<QuoteForm>> listar(Session session) async {
    final ctx = await _admin(session);
    return QuoteForm.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.name.asc()],
    );
  }

  Future<FormularioCompleto> obtener(Session session, UuidValue formId) async {
    final ctx = await _admin(session);
    final form = await _formulario(session, ctx, formId);
    return construirFormularioCompleto(session, form);
  }

  /// Todo el catálogo, con lo inactivo, para editarlo.
  Future<List<CategoriaCompleta>> catalogo(Session session) async {
    final ctx = await _admin(session);
    return cargarCatalogo(session, ctx.tenantId);
  }

  /// Qué toma la plantilla del catálogo y qué va fijo.
  Future<List<SeleccionCampo>> seleccion(
    Session session,
    UuidValue formId,
  ) async {
    final ctx = await _admin(session);
    return seleccionDe(session, await _formulario(session, ctx, formId));
  }

  /// Guarda lo que la plantilla toma del catálogo.
  Future<QuoteForm> guardarSeleccion(
    Session session,
    UuidValue formId,
    List<SeleccionCampo> items,
  ) async {
    final ctx = await _admin(session);
    final actual = await _formulario(session, ctx, formId);
    final error = validarSeleccion(
      items,
      await cargarCatalogo(session, ctx.tenantId),
    );
    if (error != null) throw _invalida(error);
    final limpios = [
      for (final i in items)
        SeleccionCampo(
          fieldId: i.fieldId,
          optionIds: [...i.optionIds],
          fixed: i.fixed,
          quantities: i.fixed && i.quantities != null
              ? Map<String, int>.of(i.quantities!)
              : null,
        ),
    ];
    return session.db.transaction((tx) async {
      final nuevo = await QuoteForm.db.updateRow(
        session,
        actual.copyWith(
          items: limpios,
          version: actual.version + 1,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _auditar(session, ctx, tx, 'quote_form', formId, 'template', {
        'fields': limpios.length,
        'fixed': limpios.where((i) => i.fixed).length,
        'version': nuevo.version,
      });
      return nuevo;
    });
  }

  Future<QuoteForm> crear(
    Session session,
    String name,
    List<String> eventTypes,
  ) async {
    final ctx = await _admin(session);
    final nombre = _nombre(name, 'del formulario');
    return session.db.transaction((tx) async {
      final form = await QuoteForm.db.insertRow(
        session,
        QuoteForm(
          tenantId: ctx.tenantId,
          name: nombre,
          eventTypes: [...eventTypes],
          // Plantilla nueva: empieza vacía y toma productos del catálogo.
          items: const [],
        ),
        transaction: tx,
      );
      await _auditar(session, ctx, tx, 'quote_form', form.id!, 'create', {
        'name': nombre,
      });
      return form;
    });
  }

  /// Cambia nombre, tipos de evento y configuración de invitados.
  Future<QuoteForm> guardarFormulario(Session session, QuoteForm datos) async {
    final ctx = await _admin(session);
    final actual = await _formulario(session, ctx, datos.id);
    final nombre = _nombre(datos.name, 'del formulario');
    if (datos.guestsMin < 1 ||
        datos.guestsMax < datos.guestsMin ||
        datos.guestsStep < 1) {
      throw _invalida('Revisa el mínimo, máximo y paso de invitados.');
    }
    return session.db.transaction((tx) async {
      final nuevo = await QuoteForm.db.updateRow(
        session,
        actual.copyWith(
          name: nombre,
          eventTypes: datos.eventTypes == null ? null : [...datos.eventTypes!],
          guestsLabel: datos.guestsLabel.trim().isEmpty
              ? actual.guestsLabel
              : datos.guestsLabel.trim(),
          guestsMin: datos.guestsMin,
          guestsMax: datos.guestsMax,
          guestsStep: datos.guestsStep,
          version: actual.version + 1,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      await _auditar(session, ctx, tx, 'quote_form', actual.id!, 'update', {
        'name': nombre,
        'version': nuevo.version,
      });
      return nuevo;
    });
  }

  Future<QuoteCategory> guardarCategoria(
    Session session,
    QuoteCategory datos,
  ) async {
    final ctx = await _admin(session);
    final nombre = _nombre(datos.name, 'de la categoría');
    _validarFoto(datos.imageUrl);
    final existente = datos.id == null
        ? null
        : await _categoria(session, ctx, datos.id!);

    return session.db.transaction((tx) async {
      final QuoteCategory guardada;
      if (datos.id == null) {
        guardada = await QuoteCategory.db.insertRow(
          session,
          QuoteCategory(
            tenantId: ctx.tenantId,
            name: nombre,
            orderIndex: datos.orderIndex,
            imageUrl: datos.imageUrl,
            active: datos.active,
          ),
          transaction: tx,
        );
      } else {
        guardada = await QuoteCategory.db.updateRow(
          session,
          existente!.copyWith(
            name: nombre,
            orderIndex: datos.orderIndex,
            imageUrl: datos.imageUrl,
            active: datos.active,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
      await _subirVersiones(session, ctx, tx);
      await _auditar(
        session,
        ctx,
        tx,
        'quote_category',
        guardada.id!,
        datos.id == null ? 'create' : 'update',
        {'name': nombre, 'active': guardada.active},
      );
      return guardada;
    });
  }

  Future<QuoteField> guardarCampo(Session session, QuoteField datos) async {
    final ctx = await _admin(session);
    final categoria = await _categoria(session, ctx, datos.categoryId);
    final etiqueta = _nombre(datos.label, 'del campo');
    if (datos.role == RolCampo.mesa && datos.type != TipoCampo.unica) {
      throw _invalida('El campo de mesa debe ser de opción única.');
    }
    final existente = datos.id == null
        ? null
        : await _campo(session, ctx, datos.id!);

    return session.db.transaction((tx) async {
      final QuoteField guardado;
      if (datos.id == null) {
        guardado = await QuoteField.db.insertRow(
          session,
          QuoteField(
            tenantId: ctx.tenantId,
            categoryId: categoria.id!,
            label: etiqueta,
            type: datos.type,
            role: datos.role,
            orderIndex: datos.orderIndex,
          ),
          transaction: tx,
        );
      } else {
        guardado = await QuoteField.db.updateRow(
          session,
          existente!.copyWith(
            label: etiqueta,
            type: datos.type,
            role: datos.role,
            orderIndex: datos.orderIndex,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
        if (guardado.type == TipoCampo.unica &&
            await QuoteOption.db.count(
                  session,
                  where: (t) =>
                      t.fieldId.equals(guardado.id!) &
                      t.active.equals(true) &
                      t.requiredInQuote.equals(true),
                  transaction: tx,
                ) >
                1) {
          throw _invalida('Deja un solo producto obligatorio en este grupo.');
        }
      }
      await _subirVersiones(session, ctx, tx);
      await _auditar(
        session,
        ctx,
        tx,
        'quote_field',
        guardado.id!,
        datos.id == null ? 'create' : 'update',
        {'label': etiqueta, 'type': guardado.type.name},
      );
      return guardado;
    });
  }

  /// Solo se borra un campo sin opciones; con opciones hay que desactivarlas.
  Future<void> eliminarCampo(Session session, UuidValue fieldId) async {
    final ctx = await _admin(session);
    final campo = await _campo(session, ctx, fieldId);

    final opciones = await QuoteOption.db.count(
      session,
      where: (t) => t.fieldId.equals(fieldId),
    );
    if (opciones > 0) {
      throw _invalida(
        'Este campo tiene opciones. Desactívalas en lugar de borrar el campo.',
      );
    }
    await session.db.transaction((tx) async {
      await QuoteField.db.deleteRow(session, campo, transaction: tx);
      await _subirVersiones(session, ctx, tx);
      await _auditar(session, ctx, tx, 'quote_field', fieldId, 'delete', {
        'label': campo.label,
      });
    });
  }

  Future<QuoteOption> guardarOpcion(Session session, QuoteOption datos) async {
    final ctx = await _admin(session);
    final existente = datos.id == null
        ? null
        : await _opcion(session, ctx, datos.id!);
    final fieldId = existente?.fieldId ?? datos.fieldId;
    final nombre = _nombre(datos.name, 'de la opción');
    final fotos = _fotos(datos);
    if (datos.price < 0 || datos.cost < 0) {
      throw _invalida('El precio y el costo no pueden ser negativos.');
    }
    final capacidad = datos.capacity;
    if (capacidad != null && capacidad < 1) {
      throw _invalida('La capacidad debe ser al menos 1.');
    }
    final maximo = datos.maxQuantity;
    if (maximo != null && maximo < 1) {
      throw _invalida('El máximo debe ser al menos 1.');
    }
    return session.db.transaction((tx) async {
      final campo = await QuoteField.db.findFirstRow(
        session,
        where: (t) => t.id.equals(fieldId) & t.tenantId.equals(ctx.tenantId),
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (campo == null) {
        throw _invalida('Ese grupo ya no está en tu catálogo.');
      }
      if (campo.type == TipoCampo.unica &&
          datos.active &&
          datos.requiredInQuote) {
        final otros = await QuoteOption.db.find(
          session,
          where: (t) =>
              t.fieldId.equals(fieldId) &
              t.active.equals(true) &
              t.requiredInQuote.equals(true),
          transaction: tx,
        );
        if (otros.any((o) => o.id != datos.id)) {
          throw _invalida(
            'En un grupo de opción única solo puede haber un producto obligatorio.',
          );
        }
      }
      final valores = (
        nombre: nombre,
        foto: fotos.firstOrNull,
        fotos: fotos.isEmpty ? null : fotos,
        capacidad: campo.role == RolCampo.mesa ? capacidad : null,
        maximo: campo.type == TipoCampo.cantidad ? maximo : null,
      );
      final QuoteOption guardada;
      if (datos.id == null) {
        guardada = await QuoteOption.db.insertRow(
          session,
          QuoteOption(
            tenantId: ctx.tenantId,
            fieldId: campo.id!,
            name: valores.nombre,
            photoUrl: valores.foto,
            photoUrls: valores.fotos,
            price: datos.price,
            cost: datos.cost,
            unit: datos.unit,
            capacity: valores.capacidad,
            inventoryItemId: datos.inventoryItemId,
            maxQuantity: valores.maximo,
            requiredInQuote: datos.requiredInQuote,
            acceptsBudget: datos.acceptsBudget,
            active: datos.active,
          ),
          transaction: tx,
        );
      } else {
        guardada = await QuoteOption.db.updateRow(
          session,
          existente!.copyWith(
            name: valores.nombre,
            photoUrl: valores.foto,
            photoUrls: valores.fotos,
            price: datos.price,
            cost: datos.cost,
            unit: datos.unit,
            capacity: valores.capacidad,
            inventoryItemId: datos.inventoryItemId,
            maxQuantity: valores.maximo,
            requiredInQuote: datos.requiredInQuote,
            acceptsBudget: datos.acceptsBudget,
            active: datos.active,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
      await _subirVersiones(session, ctx, tx);
      await _auditar(
        session,
        ctx,
        tx,
        'quote_option',
        guardada.id!,
        datos.id == null ? 'create' : 'update',
        {
          'name': valores.nombre,
          'price': guardada.price,
          'requiredInQuote': guardada.requiredInQuote,
          'active': guardada.active,
        },
      );
      return guardada;
    });
  }

  /// Un cambio del catálogo puede tocar cualquier plantilla: todas suben de
  /// versión.
  Future<void> _subirVersiones(
    Session session,
    ContextoEquipo ctx,
    Transaction tx,
  ) async {
    final formularios = await QuoteForm.db.find(
      session,
      where: (t) => t.tenantId.equals(ctx.tenantId),
      transaction: tx,
    );
    if (formularios.isEmpty) return;
    final ahora = DateTime.now().toUtc();
    await QuoteForm.db.update(session, [
      for (final f in formularios)
        f.copyWith(version: f.version + 1, updatedAt: ahora),
    ], transaction: tx);
  }

  Future<void> _auditar(
    Session session,
    ContextoEquipo ctx,
    Transaction tx,
    String entity,
    UuidValue id,
    String action,
    Map<String, Object?> after,
  ) => registrarAuditoria(
    session,
    tenantId: ctx.tenantId,
    actor: Actor.equipo(ctx.userId),
    entity: entity,
    entityId: id,
    action: action,
    after: after,
    transaction: tx,
  );

  String _nombre(String valor, String de) {
    final v = valor.trim();
    if (v.isEmpty) throw _invalida('Escribe el nombre $de.');
    return v;
  }

  AetherException _invalida(String mensaje) =>
      AetherException(code: 'invalid_request', message: mensaje);

  AetherException _noExiste(String que) =>
      AetherException(code: 'not_found', message: 'No existe $que.');

  Future<QuoteForm> _formulario(
    Session session,
    ContextoEquipo ctx,
    UuidValue? id,
  ) async {
    final f = id == null
        ? null
        : await QuoteForm.db.findFirstRow(
            session,
            where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
          );
    if (f == null) throw _noExiste('el formulario');
    return f;
  }

  Future<QuoteCategory> _categoria(
    Session session,
    ContextoEquipo ctx,
    UuidValue id,
  ) async {
    final c = await QuoteCategory.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
    );
    if (c == null) throw _noExiste('la categoría');
    return c;
  }

  Future<QuoteField> _campo(
    Session session,
    ContextoEquipo ctx,
    UuidValue id,
  ) async {
    final c = await QuoteField.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
    );
    if (c == null) throw _noExiste('el campo');
    return c;
  }

  Future<QuoteOption> _opcion(
    Session session,
    ContextoEquipo ctx,
    UuidValue id,
  ) async {
    final o = await QuoteOption.db.findFirstRow(
      session,
      where: (t) => t.id.equals(id) & t.tenantId.equals(ctx.tenantId),
    );
    if (o == null) throw _noExiste('la opción');
    return o;
  }
}
