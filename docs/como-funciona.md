# Cómo funciona Aether Eventos

Resumen de la app tal como está hoy en el código (noviembre 2026), parte por parte. Lo que dice el plan en `CLAUDE.md` pero todavía no existe está marcado como **pendiente**.

---

## 1. Las cuatro piezas

| Pieza | Dónde vive | Para qué |
| --- | --- | --- |
| **Página web del planeador** | `web/` (Next.js) | Vitrina pública: atrae prospectos y los registra |
| **App** | `app/` (Flutter, una sola para web y celular) | Panel del planeador, portal del cliente, invitación del invitado y check-in |
| **Servidor** | `server/aether_server` (Serverpod + PostgreSQL) | Guarda todo, valida permisos, calcula precios oficiales, manda WhatsApp |
| **Paquetes compartidos** | `packages/` | `cotizador` (motor de precios), `dominio` (reglas comunes), `ui` (tema y widgets), `l10n` (textos) |

Cada planeador es un **tenant**. Todo dato lleva `tenant_id` y el servidor filtra por él en cada consulta: un planeador nunca ve datos de otro.

---

## 2. Quién entra y cómo

| Persona | Cómo entra | Qué ve |
| --- | --- | --- |
| **Admin del planeador** | `/login` con correo y contraseña o Google, solo si fue invitado | Todo el panel, incluidos costos y rentabilidad |
| **Coordinador** | Igual que el admin | Solo sus eventos asignados; los costos le llegan en 0 |
| **Cliente** | Link del portal `/mi-evento/:token`, sin contraseña | Su evento, su cotización, pagos, avisos, invitados |
| **Invitado** | Link de invitación `/invitado/:token` | La invitación, su respuesta y su pase QR |
| **Super admin (Aether)** | Sesión sin tenant | Solo da de alta planeadores (`crearTenant`) |

- El tenant y el rol salen siempre de la sesión, nunca de lo que mande la app.
- El link del portal se guarda solo como HMAC del token. Vence 60 días después del evento, y generar uno nuevo revoca el anterior.
- En desarrollo hay atajos de "Entrar como demo" (`dev_endpoint.dart`) que fuera del modo `development` se rechazan.

---

## 3. Página web pública (`web/`)

Una página larga con la marca del planeador, más una página por servicio (`/servicios/[slug]`).

1. **Resuelve el planeador** por el dominio (`lib/tenant.ts`) y lee del servidor su marca, textos, fotos, categorías con precio "desde" y fechas ocupadas.
2. **Secciones:** portada, sobre nosotros, qué nos distingue, celebraciones, video, galería, servicios, forma de trabajar, portal del cliente, reseñas, registro con calendario, preguntas frecuentes, contacto y "Mi evento".
3. **Registro:** el visitante elige fecha en el calendario (las ocupadas aparecen tachadas), llena sus datos y envía. El servidor crea el **cliente + evento en Prospecto** y la página da las gracias.
4. **"Mi evento":** el cliente escribe su teléfono para pedir su link del portal.
5. Todo el contenido se edita desde el panel (**Ajustes**); la web no guarda datos ni calcula precios.
6. Existe además una **versión estática de muestra** (`web/scripts/sitio-estatico.mjs`) para hosting sin Node, que no envía nada.

---

## 4. Registro desde la app (`/registro/:tenant`)

Alternativa a la web: el planeador comparte este link por WhatsApp o redes. Pide los mismos datos, revisa que la fecha esté libre y crea el prospecto.

---

## 5. Panel del planeador (`/panel/...`)

### Tablero
Indicadores (eventos activos, por cobrar, utilidad estimada, prospectos), próximos eventos y aviso de **cambios del cliente por aprobar**.

### Eventos
- Lista con búsqueda y filtros por etapa y tipo, vista **kanban** por etapa y **calendario** mensual.
- **Alta manual** de evento con su cliente (solo admin).
- Ciclo de vida: `Prospecto → Cotizado → Confirmado → En planeación → Realizado`, más `Perdido` (exige motivo).

### Expediente del evento
Una pantalla por evento con secciones:

| Sección | Qué hace |
| --- | --- |
| Datos | Editar lugar, invitados, comentarios, coordinador y cliente |
| Cotizaciones | Versiones, enviar, comparar versiones, PDF, avisar por WhatsApp |
| Pagos | Plan de pagos (se genera solo repartiendo el total), registrar pagos, recibo PDF, recordatorio |
| Módulos del portal | Qué ve el cliente: cotizador, pagos, invitados, avisos, programa, documentos |
| Avisos | Mensajes que el cliente lee en su portal |
| Pendientes | Checklist del evento (se crea uno base al dar de alta) |
| Programa | Horario del día |
| Invitados | Lista, importar CSV, enviar invitaciones y recordatorios |
| Costos | Gastos reales del evento (solo admin) |
| Historial | Todo lo que cambió, quién y cuándo (`audit_log`) |
| Link del portal | Genera el link y lo copia o comparte |

### Formularios de cotización
Editor de **formulario → categorías → campos → opciones** (varias fotos subidas desde el dispositivo, la primera es la portada; precio, costo, forma de cobro, capacidad, inventario). En el cotizador del portal el cliente toca la foto y ve todas en una galería. Botón **"Probar como cliente"**.

### Reglas de precio
Recargos y descuentos en porcentaje, descuento fijo y mínimo de compra, con vigencia y orden.

### Agenda
Citas (visitas, degustaciones, pruebas, juntas) con confirmación por WhatsApp y recordatorio 24 h antes; reagendar, cambiar estado, reenviar.

Desde su calendario el admin **cierra o abre días** (con una nota interna opcional). Solo los días cerrados salen ocupados en la página web; ningún evento cierra un día solo.

### Clientes
Lista de clientes con sus eventos.

### Inventario
Artículos con total y mantenimiento, disponibilidad por fecha, faltantes, **renta externa** (se suma a costos) y lista de carga del evento.

### Rentabilidad
Ingreso sin IVA contra costos por evento y por categoría, real o estimado con el costo de cada opción. Solo admin.

### Usuarios
Invitar al equipo por correo, cambiar rol, desactivar y reactivar.

### Configuración y Ajustes
- **Mi marca:** nombre, logo, colores, tipografía, con vista previa. De aquí sale el tema claro y oscuro de toda la app.
- **Ajustes:** IVA incluido o desglosado, textos y fotos de la página web, galería, reseñas, preguntas frecuentes, pasos de trabajo.

---

## 6. Portal del cliente (`/mi-evento/:token`)

Mobile-first y con la marca del planeador. Solo muestra los módulos que el planeador activó.

1. **Mi evento:** datos, avisos (se marcan como leídos), citas para confirmar, pagos y pendientes.
2. **Cotizador** (`/cotizar`): elige categorías y opciones con foto; el precio se calcula **en vivo en el teléfono** con el mismo motor del servidor.
3. **Enviar cambio:** el ajuste queda **pendiente** con su descripción y nuevo total; el planeador lo aprueba (crea una versión nueva) o lo rechaza.
4. **Aceptar o rechazar** la cotización enviada.
5. **Invitados** (`/invitados`): carga su lista, personaliza la invitación, la envía y manda recordatorios.

El portal nunca muestra costos ni márgenes.

---

## 7. Cómo se calcula una cotización

Motor en `packages/cotizador`, Dart puro, el mismo en la app y en el servidor.

1. Entra el formulario, las respuestas, la fecha, el tipo de evento, las reglas y si el IVA va incluido.
2. Por cada opción elegida calcula la cantidad según su unidad: `fijo` 1, `invitado` el número de invitados, `mesa` las mesas (`invitados ÷ capacidad`, redondeado hacia arriba; 10 si no hay mesa), `pieza`/`hora` lo que elija el cliente.
3. Suma por categoría, aplica las reglas en orden y el IVA de 16 %.
4. Todo en **centavos enteros**; se formatea en pesos solo al mostrar.

Reglas del servidor:
- **Siempre recalcula**; nunca usa el total que mande la app.
- Usa la fecha, el tipo y el formulario guardados del evento, para que nadie esquive reglas cambiándolos.
- Estados: `borrador → enviada → aceptada | rechazada | vencida`.
- **Al enviar se congela:** líneas y precios se copian, y cambiar el catálogo después no las altera.
- Si el evento era Prospecto, al enviar pasa a **Cotizado**.

---

## 8. Al confirmar un evento

Cuando pasa a Confirmado:
- Reserva el inventario de las líneas de la cotización (salida un día antes, regreso un día después).
- Puede tener varios eventos el mismo día.

---

## 9. Invitados y confirmación

1. El cliente o el planeador cargan invitados (a mano o CSV). Los teléfonos se normalizan a `+52…`.
2. La cola manda la invitación por WhatsApp a quien tiene teléfono y no pidió BAJA.
3. El invitado abre su link, confirma cuántos van (1 a sus lugares) o avisa que no irá.
4. Recibe su **pase QR**, uno por invitación.
5. Estados: `pendiente → enviado → confirmado | no asistirá | sin respuesta`.

---

## 10. Check-in (`/checkin`)

1. El equipo elige el evento y **descarga la lista** antes de llegar.
2. Escanea el QR con la cámara (web o celular).
3. Valida **sin señal** con lo guardado en el dispositivo y sincroniza al volver la red.
4. Permite entrada parcial, búsqueda manual y avisa si el QR ya se usó.

---

## 11. Lo que corre solo (tareas programadas)

Nada lento se hace dentro de la petición del usuario:

| Tarea | Cada cuánto | Qué hace |
| --- | --- | --- |
| Cola de WhatsApp | 1 minuto | Envía lo pendiente; reintenta hasta 5 veces. Sin credenciales de Meta, los mensajes esperan |
| Recordatorios de citas | 15 minutos | Encola el aviso 24 h antes de cada cita |
| Vencimientos | Diario | Marca como vencidas las cotizaciones enviadas que pasaron su vigencia |

---

## 12. PDF y Excel

Desde la app se generan el **PDF de la cotización**, el **recibo de pago** y la exportación a Excel (por ejemplo, la lista de invitados).

---

## 13. Pruebas

- 78 archivos de prueba: motor de cotización, reglas de dominio, pantallas y endpoints del servidor.
- Las pruebas de integración del servidor cubren eventos, cotizaciones, cambios, pagos, invitados, check-in, inventario, rentabilidad, registro y aislamiento por tenant.
- Comandos: `melos run test` y `melos run analyze`.

---

## 14. Pendiente o incompleto

Lo que el plan pide y el código aún no tiene:

| Cosa | Estado hoy |
| --- | --- |
| Módulo **Documentos** | Aparece en la lista de módulos, pero no tiene pantalla ni guardado |
| **Correo** transaccional | No hay envío de correos |
| **Webhook de WhatsApp** | No llega la respuesta de los botones de WhatsApp; el invitado responde por su link web |
| Estados de entrega de WhatsApp | Solo `enviado`; faltan entregado, leído, error de envío |
| **Subir fotos** a Cloudflare R2 | Las fotos de las **opciones** ya se suben desde el dispositivo (varias por opción) al almacenamiento de Serverpod; en desarrollo quedan en la base de datos. Falta conectar R2 y pasar a subida las fotos de categorías y de la página web, que siguen como link |
| **Contrato y firma** | No existe |
| **Pagos en línea** y CFDI | Los pagos se registran a mano |
| **Row Level Security** en PostgreSQL | El filtro por tenant está en cada endpoint, pero sin RLS como segunda barrera |
| **Captcha** (Turnstile) y límite de envíos en el registro | No están |
| Check-in sin señal con `drift` | Funciona, pero guarda en `shared_preferences` en lugar de `drift` |
| Encuesta, reseñas y proveedores | No existen |
| Alta de planeadores por suscripción | Solo el endpoint `crearTenant`, sin pantalla ni cobro |
