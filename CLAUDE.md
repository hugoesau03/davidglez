# Aether Eventos: instrucciones del proyecto

Plataforma SaaS para planeadores de eventos (bodas, XV años, bautizos, primeras comuniones, empresariales y renta de mobiliario). Cada planeador (tenant) tiene su página web con su marca, un panel de administración, un link de registro para prospectos y un portal privado con su marca para cada cliente. El cliente cotiza por categorías eligiendo opciones con foto y precio. Los invitados confirman asistencia por WhatsApp y el día del evento entran con un código QR.

Producto de **Aether Software Solutions**. El primer cliente es un planeador de eventos, pero el sistema se construye **multi-tenant desde el día uno** para venderse por suscripción a otros planeadores.

Este archivo es la fuente de verdad para desarrollar el proyecto. Léelo completo antes de escribir código.

---

## 1. Principios que no se negocian

1. **Multi-tenant siempre.** Toda tabla de negocio lleva `tenant_id`. Toda consulta se filtra por tenant. En PostgreSQL se refuerza con Row Level Security. Nunca escribas una consulta sin el filtro de tenant.
2. **Todo es configurable; nada de negocio va en código.** Formularios de cotización, categorías, opciones, precios, módulos y plantillas son datos que el admin edita desde el panel. Un planeador de bodas y uno de renta de mobiliario usan el mismo código con distinta configuración.
3. **El cotizador es una función pura y compartida.** Vive en `packages/cotizador` (Dart puro, sin Flutter). Recibe el formulario, las respuestas y los datos del evento, y devuelve líneas, subtotales, ajustes, IVA y total. Corre en la app (precio en vivo) y en el servidor (precio oficial) con **el mismo código Dart**. El servidor **siempre recalcula**; nunca confíes en un total que llegue del cliente.
4. **El planeador tiene la última palabra.** Lo automático propone (cotización, recordatorios, cambios del cliente); el planeador aprueba.
5. **Historial de todo.** Cambios de cotización, estado, pagos y respuestas se registran en `audit_log` con quién, cuándo, antes y después.
6. **Mobile-first para el cliente final.** El cliente entra desde un link de WhatsApp a la versión web, sin descargar app ni crear contraseña. El planeador genera el link del portal desde el panel y lo comparte él mismo (el envío automático por WhatsApp o correo se agrega después). Si tiene la app instalada, el mismo link la abre.
7. **Lo lento o externo va a la cola.** Mensajes de WhatsApp, correos, recordatorios y vencimientos nunca se ejecutan dentro de la petición del usuario: se encolan y se reintentan.
8. **Precios congelados.** Al enviarse una cotización, sus líneas se copian con el precio de ese momento, para que el cliente acepte exactamente el total que vio. Un cambio posterior al catálogo no altera cotizaciones enviadas ni aceptadas; si el planeador quiere otro precio, manda una versión nueva.

---

## 2. Stack

**Un solo código para web y nativo.** Hay **una sola app Flutter** que se compila para web, Android e iOS (y escritorio si se quiere) sin escribir código aparte por plataforma. Dart también corre en el servidor, y el cotizador es el mismo paquete Dart en ambos lados.

**Única excepción: la página web pública del planeador**, hecha con **Next.js + Tailwind CSS**. Flutter Web no sirve para una página que tiene que aparecer en Google y cargar rápido en celular; Next.js sí. La página solo muestra información y manda al prospecto a registrarse; toda la operación vive en la app Flutter.

| Capa | Tecnología |
| --- | --- |
| Lenguaje | Dart 3 (null safety, `strict-casts`, `strict-raw-types`) |
| Monorepo | Melos (workspaces de Dart/Flutter) |
| App única | Flutter: `flutter build web`, `flutter build apk/appbundle`, `flutter build ipa` desde el mismo código |
| Qué contiene la app | Registro de prospectos, panel del planeador, portal del cliente y check-in; la app muestra uno u otro según la ruta y el rol |
| Diseño adaptable | Un layout por tamaño de pantalla (celular, tableta, escritorio) con `LayoutBuilder`/breakpoints, no por plataforma |
| Página web pública | Next.js (App Router, SSR/ISR) + Tailwind CSS + TypeScript, multi-tenant por dominio; desplegada en Vercel |
| Check-in | Misma app; cámara con `mobile_scanner` (funciona en web y nativo); modo sin señal con `drift` |
| Backend | Serverpod (Dart): endpoints, ORM, migraciones, autenticación, caché, tareas programadas y subida de archivos |
| Base de datos | PostgreSQL con filtro por `tenant_id` en cada endpoint (y RLS como segunda barrera) |
| Cola / tareas | Redis + *future calls* de Serverpod (reintentos para WhatsApp, correo y recordatorios) |
| Archivos | Cloudflare R2 (compatible con S3) con URLs firmadas |
| Estado en Flutter | Riverpod (con `riverpod_generator`) |
| Navegación | `go_router` (rutas profundas para el link del portal) |
| Modelos | Clases generadas por Serverpod (`.spy.yaml`); `freezed` solo para estado local |
| Datos sin conexión (check-in) | `drift` (SQLite) con sincronización al volver la red |
| Pruebas | `test` (unitarias), `flutter_test` (widgets), `integration_test` o Patrol (end-to-end) |
| Observabilidad | Sentry (`sentry_flutter` y en servidor) + logs estructurados + respaldos diarios de Postgres |
| Hosting | Serverpod Cloud o VPS con Docker (servidor, Postgres, Redis). Flutter Web se publica **dentro del sitio de cada planeador, en `/app`** (`suempresa.aethereventos.mx/app/...`): `npm run app` en `web/` la compila con `--base-href /app/` y la copia a `web/public/app`, y Next.js la sirve |

Si una decisión de stack cambia, actualiza esta tabla en el mismo PR.

---

## 3. Estructura del repositorio

```
web/                # Página web pública del planeador (Next.js + Tailwind)
  app/[tenant]/     # Rutas por planeador (el middleware resuelve el tenant por dominio)
  components/
  lib/api.ts        # Cliente HTTP de los endpoints públicos de Serverpod
app/                # La ÚNICA app Flutter (web + Android + iOS)
  lib/
    main.dart
    router.dart     # go_router: /login, /login/:tenant, /registro/:tenant, /mi-evento/:token, /panel/..., /checkin/:evento (bajo /app en producción)
    features/
      registro/     # Link de registro de prospectos
      panel/        # Tablero, eventos, formularios, agenda, inventario, rentabilidad
      portal/       # Portal del cliente: cotizador, pagos, invitados, avisos
      invitados/    # RSVP y lista de invitados
      checkin/      # Escáner QR y modo sin señal
      auth/
    shared/         # Widgets, tema por tenant, layouts adaptables
  web/              # index.html (las etiquetas por tenant las inyecta el servidor)
  android/ ios/     # Generados por Flutter; solo configuración (íconos, permisos de cámara)
server/
  aether_server/    # Serverpod: endpoints, modelos, migraciones, tareas
  aether_client/    # Cliente generado por Serverpod (lo usan las apps)
packages/
  cotizador/        # Dart puro: motor de cotización, sin Flutter ni BD
  dominio/          # Reglas compartidas sin dependencias: estados, permisos, formato MXN, fechas
  ui/               # Widgets y tema compartidos (tema por tenant)
  l10n/             # Textos de la interfaz (es-MX) con ARB
melos.yaml
analysis_options.yaml
```

Reglas:

- `packages/cotizador` y `packages/dominio` son **Dart puro**: no importan `package:flutter`, ni Serverpod, ni nada de `apps/*`. Se usan igual en el servidor y en las apps y se prueban aislados.
- Los modelos que viajan por la red se definen una vez en Serverpod (`.spy.yaml`) y se usan desde el cliente generado.
- Nada de lógica de precios dentro de widgets: los widgets llaman al cotizador o a un *provider*.
- Una carpeta por funcionalidad (`features/panel`, `features/portal`…), con capas `data`, `domain` y `presentation`.
- **Prohibido código por plataforma** salvo que no exista otra forma. Si un paquete no funciona en web o en nativo, búscale reemplazo antes de escribir una versión aparte. Si es inevitable, aíslalo detrás de una interfaz con importación condicional (`if (dart.library.js_interop)`) en `shared/platform/`.
- Antes de agregar un paquete de pub.dev, verifica que soporte **web, Android e iOS**.
- La página web (`web/`) **no tiene lógica de negocio**: solo lee datos públicos (marca, categorías con fotos, fechas ocupadas, galería) y envía el registro. **No muestra precios** (decisión del negocio): el servidor ni siquiera los manda a la página. Los precios de la cotización se calculan siempre en la app y en el servidor.
- La página web usa los mismos colores y logo de `tenant_branding` que la app, con variables CSS en Tailwind. Sus títulos van en fuente cursiva (decisión del negocio); textos, formularios y botones usan la fuente de la app.
- Las rutas deben funcionar como links en web (el link del portal y del check-in se abren directo) y como *deep links* en nativo (App Links / Universal Links).

---

### Comandos

```bash
melos bootstrap                          # instala dependencias de todo el monorepo
cd server/aether_server && docker compose up -d   # Postgres y Redis locales
dart run bin/main.dart --apply-migrations         # arranca el servidor
serverpod generate                       # regenera modelos y cliente tras cambiar .spy.yaml

cd app
flutter run -d chrome                    # web
flutter run -d android                   # Android (emulador o teléfono)
flutter run -d ios                       # iOS (requiere Mac)

flutter build web --release              # publicar web
flutter build appbundle --release        # Google Play
flutter build ipa --release              # App Store (requiere Mac)

melos run test                           # todas las pruebas
melos run analyze                        # análisis estático

cd web
npm install && npm run dev              # página web en http://localhost:3000
npm run build                            # build de producción (Vercel lo hace al hacer push)
```

Para iOS se necesita una Mac con Xcode (o un servicio de compilación como Codemagic). Android y web se compilan desde Windows, Mac o Linux.

---

## 4. Roles

| Rol | Puede |
| --- | --- |
| Super admin (Aether) | Alta de tenants, planes de suscripción, soporte |
| Admin del planeador | Todo en su cuenta: formularios, precios, usuarios, cobranza, reportes, rentabilidad |
| Usuario (rol `coordinador`) | Lo que el admin le permita en Configuración → Usuarios → Permisos: qué secciones ve, qué tipos de evento, todos los eventos o solo los asignados, si ve dinero (precios, pagos, costos) y qué acciones hace (crear y editar eventos, enviar cotizaciones, registrar pagos, agendar citas). Por omisión: Eventos, Agenda, Clientes y Check-in, solo sus eventos asignados, sin dinero |
| Cliente | Su portal: cotizador, elecciones, pagos, invitados, avisos, documentos |
| Colaborador del cliente | Lo que el cliente comparta (p. ej. solo invitados); nunca pagos |
| Proveedor (fase 3) | Solo lectura de la hoja del evento que le toca |

Los permisos se validan en el servidor (en cada endpoint de Serverpod), no solo en la interfaz. Ocultar un botón en la app no es seguridad.

El super admin no pertenece a ningún tenant: en `users`, `tenant_id` es nulo solo para este rol. Los endpoints de super admin viven aparte de los endpoints de tenant y nunca comparten el filtro `tenant_id` con el resto del sistema.

El super admin trabaja en `/admin` del dominio principal: es la misma app, servida ahí sin cambiar la dirección (su login aparece en `/admin` mismo): lista de planeadores con sus cifras, alta de planeadores con su subdominio y su primer admin, y el equipo de cada uno (invitar y dar o quitar acceso). Su cuenta se invita con `AETHER_SUPER_ADMIN_EMAIL` (o `superAdminEmail` en `passwords.yaml`) y entra con ese correo verificado; en desarrollo hay un botón "Super admin".

---

## 5. Ciclo de vida del evento

`Prospecto → Cotizado → Confirmado → En planeación → Realizado`, más `Perdido`.

- **Prospecto:** se crea desde la página web, por el link de registro o a mano desde el panel.
- **Cotizado:** el planeador envía o aprueba una cotización.
- **Confirmado:** se registra el anticipo. En ese momento se reserva el inventario y se genera el plan de pagos. La fecha no se cierra sola en el calendario público (ver abajo).
- **En planeación:** se activan los módulos del portal.
- **Realizado:** pasó la fecha del evento. Se activa la encuesta y se pide reseña.
- **Perdido:** cotización rechazada o vencida (el sistema la marca sola al vencer); el planeador puede reabrirla.

Ningún evento cierra su fecha automáticamente: **solo el planeador (admin) cierra o abre días a mano desde el calendario de la Agenda** (tabla `closed_day`), y solo esos días salen ocupados en el calendario público. Un planeador puede tener varios eventos confirmados el mismo día, siempre que no se traslapen en horario, lugar o inventario. Cada cambio de estado se registra en `audit_log` y puede disparar notificaciones.

---

## 6. Cotizaciones por categoría (núcleo del producto)

La cotización **no depende de paquetes cerrados**. El admin arma formularios de cotización y el cliente los llena. Un paquete es solo un caso particular: un campo de opción única cobrado por invitado.

### Estructura

```
Catálogo del planeador (se captura una sola vez)
 └─ Categorías (Banquete, Mobiliario, Decoración, Música y foto…)
     └─ Grupos (campos: Sillas, Menú…)
         └─ Productos o servicios (opciones con foto)

Plantilla (antes "formulario"; asignada a uno o varios tipos de evento)
 ├─ Campo de número de invitados (etiqueta, mínimo, máximo, paso)
 └─ Qué toma del catálogo (`quote_forms.items`): por grupo, qué productos
    ofrece y si van **fijos** (los decide el planeador, siempre se cotizan
    y el cliente no los cambia) o **a elegir** (el cliente elige entre ellos)
```

La sección del panel se llama **Catálogo** (pestañas Productos y Plantillas). Un formulario anterior al catálogo (sin `items`) toma todos los grupos de sus categorías y el cliente elige en todos. La plantilla **solo facilita importar**: un evento no necesita plantilla y se cotiza con lo armado para él (el rango de invitados se pone ahí mismo para el evento, `events.quoteGuestsMin/Max`; si no se pone, vale el de la plantilla o 1 a 5000). En cada evento, **Cotización → Qué se cotiza** arranca con la plantilla de su tipo si la hay (o vacío), tiene **Importar plantilla** para copiar cualquiera (reemplaza lo armado y toma su rango de invitados); el planeador (o quien puede enviar cotizaciones) agrega o quita productos, decide qué va fijo y pone precios especiales solo para ese evento (`events.quoteItems`; nulo = sigue la plantilla). Lo armado aplica a la siguiente versión y al portal del cliente; las cotizaciones ya enviadas no cambian. Quien no ve dinero no ve ni cambia precios. El motor recibe lo fijo en `CampoCotizacion.fijo`.

### Tipos de campo

| Tipo | Uso | Ejemplo |
| --- | --- | --- |
| `unica` | El cliente elige una opción | Tipo de mesa, tipo de silla, menú |
| `multiple` | El cliente elige varias | Montajes especiales, extras |
| `cantidad` | El cliente elige cuántas de cada opción | Salas lounge, periqueras, horas de DJ |

### Opción

- `nombre`, `foto`, `precio`, `costo` (para rentabilidad)
- `unidad` (forma de cobro): `fijo` · `invitado` · `mesa` · `pieza` · `hora`
- `capacidad`: solo en campos con rol `mesa` (personas por mesa)
- `inventory_item_id`: artículo del inventario que consume (opcional)
- `maximo`: tope para campos de cantidad (opcional)

### Reglas de cálculo

- `mesas = ceil(invitados / capacidad de la mesa elegida)`; si no hay mesa elegida, capacidad = 10.
- Cantidad por unidad: `fijo` → 1 · `invitado` → invitados · `mesa` → mesas · `pieza` / `hora` → lo que elija el cliente.
- Solo se cotizan las **categorías que el cliente seleccionó**. Puede cotizar el evento completo o solo una categoría (p. ej. solo mobiliario).
- Opciones con precio 0 no generan línea.
- Reglas de precio del tenant (`pricing_rules`), aplicadas en orden sobre el subtotal: recargo por día (sábado +10% en el ejemplo), por temporada, por zona; descuentos con vigencia; mínimos de compra.
- IVA 16% desglosado o incluido, según la configuración del tenant.
- Resultado agrupado por categoría con subtotales.

```
Total = (Σ precio_i × cantidad_i) × (1 + recargos) − descuentos + IVA
```

### Firma del motor

```dart
// packages/cotizador/lib/cotizador.dart
Cotizacion cotizar({
  required FormularioCotizacion formulario,
  required RespuestasCotizacion respuestas, // inv, cats, y por campo: opcionId | List<opcionId> | Map<opcionId, int>
  required DateTime fechaEvento,
  required String tipoEvento,
  required List<PricingRule> reglas,
  required bool ivaIncluido,
});

class Cotizacion {
  final List<LineaCotizacion> lineas;   // categoría, campo, opción, detalle, cantidad, importe, costo, inventoryItemId
  final List<GrupoCategoria> grupos;    // categoriaId, nombre, subtotal
  final List<Ajuste> ajustes;           // nombre, importe
  final int subtotal, base, iva, total; // centavos
  final int costoEstimado, mesas, capacidadMesa;
}
```

Requisitos del motor:

- Función pura: mismo input, mismo output. Sin `DateTime.now()` dentro; la fecha llega como parámetro. Sin `double` para dinero: usa `int` (centavos).
- Montos en **centavos enteros** internamente para evitar errores de punto flotante; formatear solo al mostrar.
- Cobertura de pruebas mínima del 95%. Antes de cerrar la fase 2, replica en pruebas 2 o 3 cotizaciones reales que el planeador ya haya hecho a mano.

### Flujo de cambios del cliente

1. El cliente ajusta su cotización en el portal (borrador local con precio en vivo).
2. Antes de aceptar la cotización base, el cliente puede revisar su selección y proponer un presupuesto total para los productos habilitados. La última selección enviada reemplaza la anterior.
3. El planeador indica el importe de los productos por presupuestar y envía la oferta. El cliente revisa el total con sus ajustes e IVA y confirma esa versión.
4. Después de aceptar la base, cliente y planeador pueden abrir propuestas de extras independientes. Cada una conserva su historial. Los extras aceptados se suman al total confirmado y al plan de pagos.
4. Estados de la cotización: `borrador → enviada → aceptada | rechazada | vencida`. Al enviarse se congela.

---

## 7. Módulos del portal (activables por evento)

Tabla `event_modules` (evento, módulo, activo, config JSON, fecha de cierre). El portal se arma leyendo esa tabla: un módulo inactivo no existe para el cliente.

| Módulo | Fase |
| --- | --- |
| Registro y formulario del evento | 1 |
| Avisos | 1 |
| Documentos | 1 |
| Checklist / pendientes | 1 |
| Cotizador por categoría | 2 |
| Pagos | 2 |
| Contrato y firma simple | 2 |
| Invitados y confirmación por WhatsApp (se habilita en el portal hasta que hay una cotización aceptada) | 3 |
| Programa del día | 3 |
| Proveedores | 3 |
| Encuesta y reseña | 3 |

Un módulo puede tener **fecha de cierre** (p. ej. elecciones de menú hasta 30 días antes). Después queda en solo lectura para el cliente.

---

## 8. Panel del planeador

Secciones:

- **Tablero:** indicadores (eventos activos, por cobrar, utilidad estimada, prospectos), kanban por etapa y avisos de cambios por aprobar.
- **Eventos:** lista con búsqueda y filtros por etapa y tipo, vista de calendario mensual (eventos por color de etapa y citas) y alta manual de eventos con envío opcional del link del portal por WhatsApp.
- **Expediente del evento:** datos, cotización por categoría, plan de pagos, módulos del portal y rentabilidad.
- **Catálogo:** pestaña Productos (categorías → grupos → productos con foto, precio, costo, forma de cobro, capacidad e inventario) y pestaña Plantillas (por tipo de evento: qué toma del catálogo y qué va fijo o a elegir). Botón "Probar como cliente".
- **Agenda de citas:** visitas, degustaciones, pruebas y juntas, con confirmación y recordatorio por WhatsApp.
- **Inventario:** disponibilidad por fecha, faltantes y renta externa.
- **Rentabilidad:** ingreso sin IVA contra costos por evento, real o estimado, y margen.

---

## 9. Módulos de operación

### Rentabilidad por evento

- Ingresos = cotización aceptada (sin IVA) + ajustes posteriores.
- Costos = `event_costs` (proveedor, concepto, categoría, monto, IVA, pagado/pendiente, comprobante). Si no hay costos registrados, se estima con el `costo` de cada opción.
- Solo visible para el rol admin.

### Inventario de mobiliario

- `inventory_items` (nombre, categoría, total, costo, foto, en mantenimiento) e `inventory_reservations` (artículo, evento, cantidad, salida, regreso, estado).
- Disponible por fecha = total − en mantenimiento − reservado en eventos que se traslapan (incluye días de montaje y regreso).
- Las reservas se generan al confirmar el evento, a partir de las líneas de la cotización con `inventory_item_id`.
- Si falta, se alerta y se puede marcar renta externa, que se suma a `event_costs`.

### Agenda de citas

- `appointments` (evento/cliente, tipo, fecha, duración, lugar, responsable, estado).
- WhatsApp: plantilla al agendar y recordatorio 24 h antes, con botones "Confirmo" / "Reagendar".
- Evitar choques con otras citas o eventos del responsable.

### Confirmación de asistencia por WhatsApp

1. El cliente carga invitados (nombre, teléfono, lugares asignados), a mano o importando Excel/CSV. Los teléfonos se normalizan a E.164 (+52…).
2. La cola envía una plantilla aprobada con los botones **Sí asistiré / No podré asistir / Ver invitación**.
3. Si responde "Sí" y tiene más de un lugar, el bot pregunta cuántos asistirán (1 a N).
4. Un webhook actualiza `guests` y responde con la confirmación y el QR de entrada.
5. Recordatorios automáticos a quien no responde; al vencer la fecha límite queda como "Sin respuesta".
6. Estados: `pendiente → enviado → entregado → leído → confirmado | no asistirá | sin respuesta`, más `error de envío` y `no molestar` (BAJA).

**Invitación web:** cada invitado tiene su página en el sitio de su planeador, `<subdominio>/invitacion/<token>` (Next.js, `web/app/invitacion/[token]`), personalizada con su nombre, sus lugares y su texto personal, más fecha, lugar (Maps), calendario, programa, vestimenta y regalos. Si la invitación es para varias personas pregunta cuántas asistirán. Guarda cuándo la abre (primera y última vez, cuántas veces; solo desde el navegador, la vista previa de WhatsApp no cuenta) y cuándo responde (`guests.openedAt`, `lastOpenedAt`, `openCount`, `respondedAt`). Solo se ve en el subdominio de su planeador y no se indexa. Los links de WhatsApp usan `AETHER_SITE_URL` / `siteUrl` (`https://{sub}.aethereventos.mx`). El panel y el portal muestran invitados, confirmados y pendientes, y el seguimiento de cada invitación.

Reglas técnicas: idempotencia por id de mensaje de Meta; la ventana de 24 h solo admite plantillas fuera de ella; tabla `whatsapp_messages` con estados de entrega; link de confirmación web como respaldo, que escribe el mismo estado.

### Check-in con QR

- Un QR por invitación (token firmado ligado a `guests`), no por persona.
- Escáner dentro de la misma app (nativa o web) en el celular del equipo, con descarga previa de la lista para validar **sin señal** y sincronizar después.
- `guest_checkins` (invitado, personas que entraron, hora, quién escaneó). Entrada parcial, búsqueda manual y alerta de QR ya usado.

---

## 10. Página web, registro y marca del planeador

### Página web del planeador (Next.js + Tailwind)

Es la puerta de entrada pública: con la marca y el dominio de cada planeador, pensada para aparecer en Google y cargar rápido en celular. Vende al planeador y sus eventos, no la herramienta: no explica cómo funciona el sistema (el portal del cliente sí se presenta, como parte del servicio y solo con lo que ya hace) y sus textos transmiten una experiencia, sin repetir la palabra "evento" (decisión del negocio).

- **Stack:** Next.js (App Router) con renderizado en servidor e ISR, Tailwind CSS y TypeScript. Imágenes con `next/image` desde R2. Desplegada en Vercel con dominios propios y SSL automático.
- **Multi-tenant por dominio:** un `middleware.ts` resuelve el planeador por el host (`suempresa.com` o `suempresa.aethereventos.mx`) y carga su marca.
- **Un subdominio por planeador, con la app en `/app`:** al dar de alta un planeador se le asigna su subdominio. La página vive en la raíz y la app en `/app` del mismo subdominio; la app lee el planeador del host (`DOMINIO_BASE`, igual que `BASE_DOMAIN` de la página), así que su login, el cierre de sesión y los links del portal llevan su marca. `/login/:tenant` queda para entrar desde otro dominio.
- **Dominio principal:** `aethereventos.mx` (y `www`) muestra la página de Aether, que vende la plataforma a planeadores; un subdominio que no es de ningún planeador muestra "No encontramos esta página". Solo `localhost` en desarrollo cae en el planeador de `DEFAULT_TENANT`. `web/proxy.ts` hace que cada pieza viva solo en su dominio: `/app/...` solo en los subdominios de planeador (en el dominio principal responde 404) y `/admin` solo en el dominio principal.
- **Páginas:** inicio, sobre el planeador, tipos de celebración, video, servicios (categorías con fotos, sin precios), forma de trabajar, portal del cliente, galería de eventos, disponibilidad de fechas, preguntas frecuentes, contacto y botón "Mi evento" que abre el portal en la app.
- **Botón principal ("Diseñemos la tuya", "Comenzar" en la barra):** muestra el formulario de registro en la propia página (o lleva a `/registro/:tenant` de la app) y, al enviarlo, crea el prospecto en el panel: la página confirma, y el planeador contacta a la persona y le genera el link de su portal. La fecha se elige en el calendario de la misma sección.
- **Datos:** lee endpoints públicos de solo lectura de Serverpod (marca, categorías, fechas ocupadas, galería) y uno para crear el registro. La página no guarda datos propios ni calcula precios de cotización.
- **Contenido editable desde el panel:** `site_settings` (textos de inicio, redes, SEO: título, descripción, imagen para compartir) y `site_pages` (secciones en JSON). Al guardar en el panel se revalida la caché de Next.js.
- **SEO:** metadatos por planeador, `sitemap.xml`, `robots.txt`, datos estructurados `LocalBusiness`/`EventVenue` y etiquetas Open Graph.
- **Medición:** Google Analytics o Plausible y píxel de Meta; el origen (`utm_source`) se guarda en el cliente para saber qué canal trae ventas.

### Link de registro

El planeador también puede mandar el **link de registro** directo por WhatsApp, redes o después de una llamada.

- Link de registro por planeador (`/registro/:tenant`) y, si se quiere, uno único por prospecto. Es una pantalla de la app Flutter.
- El formulario de registro pide los datos del cliente y del evento (tipo, fecha tentativa, invitados, lugar, comentarios) y revisa si la fecha está libre.
- Al enviarlo se crea `client` + evento en `Prospecto`, se avisa al planeador y se abre el portal del cliente directo en el cotizador.
- El servidor entrega el `index.html` con título, imagen y etiquetas Open Graph del planeador, para que los links compartidos por WhatsApp se vean con su marca.
- Captcha (Cloudflare Turnstile) y límite de envíos en el formulario de registro.

### Marca del planeador en la app

La app lleva la marca de cada planeador (marca blanca); Aether Eventos no aparece frente al cliente final.

- `tenant_branding`: nombre comercial, logo, ícono, color principal y secundario, tipografía (de Google Fonts), imagen de portada y datos de contacto. Se editan desde el panel en **Configuración → Mi marca**, con vista previa.
- El tema se arma en tiempo de ejecución: al abrir un link de registro, del portal o del check-in, la app identifica al planeador y construye su `ThemeData` (claro y oscuro) a partir de sus colores. **Nada de marca va escrito en el código.**
- Se aplica en todas las pantallas: registro, portal del cliente, invitación digital, pase QR, check-in y panel del planeador; también en PDF de cotización, contrato, recibos, correos y plantillas de WhatsApp.
- Pantalla de carga con el logo del planeador; el ícono y el título de la pestaña en web también cambian según el planeador.
- El logo y las imágenes se guardan en R2 y se cachean en el dispositivo para que la app no parpadee con la marca equivocada.
- **App en tiendas:** una sola app publicada por Aether que toma la marca del planeador al abrir su link o al iniciar sesión. Si un planeador quiere su propia app con su nombre e ícono en la tienda, se compila con *flavors* de Flutter (mismo código, otra configuración de nombre, ícono e identificador); se cotiza como extra.

---

## 11. Modelo de datos (resumen)

Todas las tablas llevan `id` (UUID), `tenant_id`, `created_at`, `updated_at`.

| Entidad | Notas |
| --- | --- |
| `tenants` | nombre, subdominio, dominio propio, logo, colores, plan |
| `users` | rol, tenant |
| `clients` | nombre, teléfono, correo, origen |
| `events` | tipo, fecha, lugar, estado, coordinador, `quote_form_id`, token del portal |
| `event_type` | clave estable, nombre, activo, orden; cada planeador los edita en Configuración → Tipos de evento (empieza con los seis tipos base). Un tipo usado no se borra: se desactiva |
| `event_modules` | módulo, activo, config, fecha de cierre |
| `quote_forms` | plantilla: nombre, tipos de evento, configuración de invitados, `items` (qué toma del catálogo y qué va fijo), versión |
| `quote_categories` | categoría del catálogo del planeador: nombre, orden, imagen; `formId` solo en las anteriores al catálogo |
| `quote_fields` | categoría, tipo (`unica`/`multiple`/`cantidad`), etiqueta, rol, orden |
| `quote_options` | campo, nombre, foto, precio, costo, unidad, capacidad, máximo, `inventory_item_id`, activo |
| `pricing_rules` | tipo, condición, valor, vigencia, orden |
| `quotes` / `quote_lines` | versión, estado, respuestas JSON, total; líneas con precio congelado |
| `quote_change_requests` | cotización, respuestas propuestas, descripción, estado |
| `payment_plans` / `payments` | monto, vencimiento, estado, método, comprobante |
| `guests` | nombre, teléfono E.164, lugares asignados y confirmados, mesa, estado RSVP, canal, opt-out |
| `whatsapp_messages` | invitado o cliente, plantilla, id de Meta, estado, respuesta |
| `guest_checkins` | invitado, personas, hora, escaneado por |
| `appointments` | tipo, fecha, responsable, estado |
| `inventory_items` / `inventory_reservations` | ver sección 9 |
| `event_costs` | proveedor, concepto, monto, estado |
| `announcements`, `tasks`, `documents` | portal y operación |
| `vendors` | proveedor externo (nombre, contacto, categoría), ligado a `event_costs` y, en fase 3, con acceso de solo lectura a la hoja del evento que le toca (rol Proveedor, sección 4) |
| `tenant_branding` | logo, colores, tipografía y nombre comercial del planeador |
| `site_settings`, `site_pages` | contenido y SEO de la página web |
| `audit_log` | entidad, acción, antes/después, usuario, fecha |

Las opciones y categorías **no se borran físicamente** si ya se usaron en una cotización: se marcan como inactivas.

---

## 12. Integraciones

| Integración | Proveedor sugerido | Notas |
| --- | --- | --- |
| WhatsApp | WhatsApp Cloud API (o Twilio / 360dialog) | Plantillas por tenant e idioma; en SaaS, cada planeador conecta su número con Embedded Signup |
| Correo | Resend o Amazon SES | Confirmaciones, PDF de cotización, recibos |
| Pagos | Mercado Pago, Stripe, Conekta u Openpay | Tarjeta, OXXO, SPEI; los webhooks registran el pago |
| Facturación | Facturama o FacturAPI (CFDI 4.0) | Solo si el planeador factura |
| Calendario | Feed iCal de solo lectura | Para el equipo |
| Archivos | Cloudflare R2 | URLs firmadas y miniaturas optimizadas |

Las credenciales van en variables de entorno y en un gestor de secretos, nunca en el repositorio. Cada tenant guarda sus credenciales de WhatsApp y pagos cifradas.

---

## 13. Seguridad y privacidad

- Aviso de privacidad conforme a la LFPDPPP; datos de invitados solo para el fin del evento.
- HTTPS en todo, cookies `httpOnly` y `secure`, tokens de portal con expiración y revocables.
- Tokens de QR firmados (HMAC) y no adivinables.
- Rate limiting en endpoints públicos y webhooks verificados por firma.
- El portal del cliente nunca expone costos, márgenes ni datos de otros clientes o invitados.

---

## 14. Fases

### Fase 1 · Base

- Multi-tenant, autenticación, roles
- Marca del planeador en toda la app (tema dinámico, logo, colores, PDF y mensajes)
- Página web del planeador en Next.js + Tailwind (dominio, categorías, disponibilidad, registro, "Mi evento")
- Plantillas por tipo de evento
- Link de registro y creación de cliente + evento
- Tablero, sección Eventos (lista, filtros, calendario, alta manual)
- Portal del cliente con link mágico
- Módulos: avisos, documentos, checklist
- Correo transaccional y botón para compartir por WhatsApp

**Cierre:** el planeador registra sus próximos eventos reales en el sistema.

### Fase 2 · Ventas y cobranza

- Editor de formularios de cotización por categoría (opciones con foto, precio, costo, unidad)
- Motor de cotización + cotizador del portal + cambios con aprobación
- Reglas de precio, versiones y congelamiento
- PDF de cotización, contrato y firma simple
- Plan de pagos, comprobantes y recordatorios por WhatsApp Cloud API
- Agenda de citas con confirmación por WhatsApp
- Vista de cobranza y feed iCal

**Cierre:** cotizaciones aceptadas y anticipos registrados en el sistema.

### Fase 3 · Operación completa

- Invitados y confirmación de asistencia por WhatsApp
- Check-in con QR (sin señal)
- Invitación digital de cada evento (dentro del portal, con RSVP)
- Programa del día y proveedores
- Inventario con reservas por fecha
- Costos por evento y reportes de rentabilidad
- Pagos en línea y CFDI (si aplica)
- Encuesta, reseñas y reportes
- Alta de nuevos planeadores (suscripción)

---

## 15. Convenciones de código

- Código, nombres de variables, tablas y commits en **inglés**; textos de la interfaz en **español de México**, centralizados para poder traducir después.
- Moneda MXN y zona horaria `America/Mexico_City`. Las fechas de evento se guardan como fecha (sin hora) y las marcas de tiempo en UTC.
- Montos en centavos enteros en BD y en el motor.
- Componentes pequeños; la lógica de negocio vive en servicios o en paquetes, no en la UI.
- Cada endpoint de Serverpod valida su entrada y verifica rol y tenant al inicio.
- Migraciones con `serverpod create-migration`; nunca editar una migración ya aplicada.
- Código generado (`serverpod generate`, `build_runner`) no se edita a mano.
- `dart format` y `flutter analyze` sin advertencias antes de cada commit; `very_good_analysis` o `flutter_lints` como reglas base.
- En `web/` (Next.js): TypeScript en modo `strict`, solo clases de Tailwind (sin CSS suelto salvo variables de tema), componentes de servidor por defecto y `"use client"` solo donde haga falta; ESLint y Prettier sin advertencias.
- Commits pequeños y descriptivos (Conventional Commits: `feat:`, `fix:`, `chore:`…).

## 16. Definición de terminado

Una tarea está terminada cuando:

1. Cumple lo descrito en este archivo y en la especificación técnica.
2. Tiene pruebas (unitarias para lógica y e2e para flujos críticos: registro → cotización → aprobación → pago → RSVP → check-in).
3. Respeta el aislamiento por tenant (incluye una prueba de que un tenant no ve datos de otro).
4. Funciona en celular (ancho de 390 px), tableta y escritorio, y en modo oscuro.
5. Compila y funciona en **web, Android e iOS** con el mismo código, sin errores en consola ni advertencias de `flutter analyze`.
6. Actualiza este archivo si cambió una decisión.

---

## 17. Referencias

- **Especificación técnica** (documento vivo): roles, ciclo de vida, módulos, modelo de datos, arquitectura, integraciones, fases y riesgos.
- **Propuesta al cliente:** alcance comercial por fases.
- **Especificación UX/UI** (`Especificación UX_UI de Aether Eventos.png`, en la raíz del repo): cómo debe verse cada pantalla de la página web (W1–W5), el panel (P1–P21), el portal del cliente (C1–C5), el invitado, el check-in (K1) y los temas claro y oscuro. Es la referencia visual obligatoria.
- **Demo interactivo "Aether Eventos":** prototipo navegable con página web, panel (tablero, eventos, formularios, agenda, inventario, rentabilidad), portal con cotizador por categorías, WhatsApp RSVP y check-in. Úsalo como referencia de flujos y pantallas, no como código base.

## 18. Decisiones del negocio

- **Modelo:** SaaS. Aether es dueño de la plataforma y la vende por suscripción a planeadores. Este primer planeador es **cliente fundador**: condiciones especiales (precio preferencial, prioridad en roadmap) definidas en contrato, pero paga como cliente SaaS, no como dueño del software.
- **Propiedad:** Aether es dueño del código. Cada tenant es dueño de sus propios datos (clientes, eventos, cotizaciones, invitados) y puede exportarlos o pedir su borrado.
- **Eventos por día:** un planeador puede tener **varios eventos el mismo día**. El inventario bloquea por evento (fecha + traslape de horas), no por día completo.
- **Días cerrados:** los días del calendario público no se cierran solos al confirmar eventos; solo el planeador los cierra o abre a mano desde el calendario de la Agenda. Ver nota en sección 5 y en `inventory_reservations` (sección 9).
- **Facturación (CFDI):** no se activa para el primer cliente por ahora. Se mantiene como lo describe la sección 12: opcional por tenant, vía Facturama o FacturAPI, cuando algún tenant la necesite.
- **Hosting:** el costo de infraestructura (servidor, Postgres, Redis, R2) va incluido en el precio de la suscripción; no se cobra aparte.
- **Acceso del equipo:** admin y coordinadores entran con correo y contraseña o con Google (módulo `serverpod_auth_idp`). Solo entra quien fue invitado: el admin crea la invitación con el correo, y el primer inicio de sesión con ese correo verificado la vincula. El tenant y el rol salen siempre de la sesión, nunca de los parámetros. Los permisos de cada usuario se guardan en `app_user.permissions` y el servidor los revisa en cada endpoint (`ContextoEquipo` en `auth/contexto.dart`); la configuración del planeador (marca, ajustes, tipos de evento, reglas, equipo, días cerrados) es solo del admin.
- **Acceso del cliente:** el planeador genera el link del portal y lo comparte. En la base se guarda solo el HMAC del token; el link vence 60 días después de la fecha del evento y generar uno nuevo revoca el anterior.
- **Publicación en tiendas:** se lanza **solo en Flutter Web** en fase 1 y fase 2. La publicación nativa en App Store / Google Play se evalúa una vez validado el producto (ver sección 10, "App en tiendas"); los trámites de cuenta de desarrollador no bloquean el arranque.
