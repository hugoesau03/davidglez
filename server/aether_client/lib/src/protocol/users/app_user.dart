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
import '../tenants/tenant.dart' as _ieya62zs;
import '../users/permisos_usuario.dart' as _ikju1q4k;
import '../users/role.dart' as _il2z27yj;

/// Usuario del sistema: equipo del planeador o super admin de Aether.
/// Ver CLAUDE.md sección 4. El cliente final no es un AppUser: entra con el
/// link del portal, sin cuenta ni contraseña (sección 1, regla 6).
///
/// Un admin crea el AppUser con el correo de la persona (invitación); la
/// primera vez que esa persona inicia sesión con ese correo verificado, su
/// cuenta del módulo de auth queda vinculada por `authUserId`.
abstract class AppUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppUser._({
    this.id,
    this.tenantId,
    this.tenant,
    this.authUserId,
    required this.email,
    required this.name,
    required this.role,
    bool? active,
    this.permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : active = active ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory AppUser({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? authUserId,
    required String email,
    required String name,
    required _il2z27yj.Role role,
    bool? active,
    _ikju1q4k.PermisosUsuario? permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AppUserImpl;

  factory AppUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUser(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      tenantId: jsonSerialization['tenantId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['tenantId']),
      tenant: jsonSerialization['tenant'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ieya62zs.Tenant>(
              jsonSerialization['tenant'],
            ),
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      email: jsonSerialization['email'] as String,
      name: jsonSerialization['name'] as String,
      role: _il2z27yj.Role.fromJson((jsonSerialization['role'] as String)),
      active: jsonSerialization['active'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      permissions: jsonSerialization['permissions'] == null
          ? null
          : _i4vlbx5d.Protocol().deserialize<_ikju1q4k.PermisosUsuario>(
              jsonSerialization['permissions'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  /// Nulo solo para el rol superAdmin: no pertenece a ningún tenant.
  _isc.UuidValue? tenantId;

  _ieya62zs.Tenant? tenant;

  /// `AuthUser` del módulo serverpod_auth; nulo hasta el primer inicio de sesión.
  _isc.UuidValue? authUserId;

  /// En minúsculas.
  String email;

  String name;

  _il2z27yj.Role role;

  /// Falso = sin acceso, sin borrar su historial.
  bool active;

  /// Solo para el rol coordinador ("Usuario"); nulo = permisos por omisión.
  _ikju1q4k.PermisosUsuario? permissions;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppUser copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? authUserId,
    String? email,
    String? name,
    _il2z27yj.Role? role,
    bool? active,
    _ikju1q4k.PermisosUsuario? permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id?.toJson(),
      if (tenantId != null) 'tenantId': tenantId?.toJson(),
      if (tenant != null) 'tenant': tenant?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'email': email,
      'name': name,
      'role': role.toJson(),
      'active': active,
      if (permissions != null) 'permissions': permissions?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id?.toJson(),
      if (tenantId != null) 'tenantId': tenantId?.toJson(),
      if (tenant != null) 'tenant': tenant?.toJsonForProtocol(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'email': email,
      'name': name,
      'role': role.toJson(),
      'active': active,
      if (permissions != null) 'permissions': permissions?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserImpl extends AppUser {
  _AppUserImpl({
    _isc.UuidValue? id,
    _isc.UuidValue? tenantId,
    _ieya62zs.Tenant? tenant,
    _isc.UuidValue? authUserId,
    required String email,
    required String name,
    required _il2z27yj.Role role,
    bool? active,
    _ikju1q4k.PermisosUsuario? permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tenantId: tenantId,
         tenant: tenant,
         authUserId: authUserId,
         email: email,
         name: name,
         role: role,
         active: active,
         permissions: permissions,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppUser copyWith({
    Object? id = _Undefined,
    Object? tenantId = _Undefined,
    Object? tenant = _Undefined,
    Object? authUserId = _Undefined,
    String? email,
    String? name,
    _il2z27yj.Role? role,
    bool? active,
    Object? permissions = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppUser(
      id: id is _isc.UuidValue? ? id : this.id,
      tenantId: tenantId is _isc.UuidValue? ? tenantId : this.tenantId,
      tenant: tenant is _ieya62zs.Tenant? ? tenant : this.tenant?.copyWith(),
      authUserId: authUserId is _isc.UuidValue? ? authUserId : this.authUserId,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      active: active ?? this.active,
      permissions: permissions is _ikju1q4k.PermisosUsuario?
          ? permissions
          : this.permissions?.copyWith(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
