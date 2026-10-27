import 'package:serverpod/serverpod.dart';

import '../audit/auditoria.dart';
import '../auth/contexto.dart';
import '../generated/protocol.dart';

/// Editor de formularios de cotización (P13/P14, ver CLAUDE.md secciones 6 y
/// 8). Solo el admin. Las categorías y opciones no se borran: se marcan
/// inactivas, porque pueden estar en cotizaciones ya enviadas (sección 11).
class FormulariosEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ContextoEquipo> _admin(Session session) =>
      requerirEquipo(session, roles: {Role.adminPlaneador});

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

    final categorias = await QuoteCategory.db.find(
      session,
      where: (t) => t.formId.equals(formId) & t.tenantId.equals(ctx.tenantId),
      orderByList: (t) => [t.orderIndex.asc(), t.createdAt.asc()],
    );
    final ids = {for (final c in categorias) c.id!};
    final campos = ids.isEmpty
        ? <QuoteField>[]
        : await QuoteField.db.find(
            session,
            where: (t) =>
                t.categoryId.inSet(ids) & t.tenantId.equals(ctx.tenantId),
            orderByList: (t) => [t.orderIndex.asc(), t.createdAt.asc()],
          );
    final campoIds = {for (final f in campos) f.id!};
    final opciones = campoIds.isEmpty
        ? <QuoteOption>[]
        : await QuoteOption.db.find(
            session,
            where: (t) =>
                t.fieldId.inSet(campoIds) & t.tenantId.equals(ctx.tenantId),
            orderByList: (t) => [t.createdAt.asc()],
          );

    return FormularioCompleto(
      form: form,
      categories: [
        for (final c in categorias)
          CategoriaCompleta(
            category: c,
            fields: [
              for (final f in campos.where((f) => f.categoryId == c.id))
                CampoCompleto(
                  field: f,
                  options: [
                    for (final o in opciones.where((o) => o.fieldId == f.id)) o,
                  ],
                ),
            ],
          ),
      ],
    );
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
    final form = await _formulario(session, ctx, datos.formId);
    final nombre = _nombre(datos.name, 'de la categoría');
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
            formId: form.id!,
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
      await _subirVersion(session, form, tx);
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
    final form = await _formulario(session, ctx, categoria.formId);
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
      }
      await _subirVersion(session, form, tx);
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
    final categoria = await _categoria(session, ctx, campo.categoryId);
    final form = await _formulario(session, ctx, categoria.formId);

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
      await _subirVersion(session, form, tx);
      await _auditar(session, ctx, tx, 'quote_field', fieldId, 'delete', {
        'label': campo.label,
      });
    });
  }

  Future<QuoteOption> guardarOpcion(Session session, QuoteOption datos) async {
    final ctx = await _admin(session);
    final campo = await _campo(session, ctx, datos.fieldId);
    final categoria = await _categoria(session, ctx, campo.categoryId);
    final form = await _formulario(session, ctx, categoria.formId);
    final nombre = _nombre(datos.name, 'de la opción');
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
    final foto = datos.photoUrl?.trim();

    final valores = (
      nombre: nombre,
      foto: foto == null || foto.isEmpty ? null : foto,
      // La capacidad solo aplica a mesas; el máximo, a campos de cantidad.
      capacidad: campo.role == RolCampo.mesa ? capacidad : null,
      maximo: campo.type == TipoCampo.cantidad ? maximo : null,
    );
    final existente = datos.id == null
        ? null
        : await _opcion(session, ctx, datos.id!);

    return session.db.transaction((tx) async {
      final QuoteOption guardada;
      if (datos.id == null) {
        guardada = await QuoteOption.db.insertRow(
          session,
          QuoteOption(
            tenantId: ctx.tenantId,
            fieldId: campo.id!,
            name: valores.nombre,
            photoUrl: valores.foto,
            price: datos.price,
            cost: datos.cost,
            unit: datos.unit,
            capacity: valores.capacidad,
            inventoryItemId: datos.inventoryItemId,
            maxQuantity: valores.maximo,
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
            price: datos.price,
            cost: datos.cost,
            unit: datos.unit,
            capacity: valores.capacidad,
            inventoryItemId: datos.inventoryItemId,
            maxQuantity: valores.maximo,
            active: datos.active,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
      await _subirVersion(session, form, tx);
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
          'active': guardada.active,
        },
      );
      return guardada;
    });
  }

  Future<void> _subirVersion(
    Session session,
    QuoteForm form,
    Transaction tx,
  ) async {
    final actual = await QuoteForm.db.findById(
      session,
      form.id!,
      transaction: tx,
    );
    await QuoteForm.db.updateRow(
      session,
      actual!.copyWith(
        version: actual.version + 1,
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: tx,
    );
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
