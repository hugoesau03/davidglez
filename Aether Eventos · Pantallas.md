# Aether Eventos · Pantallas

Oct 23, 2026 · @Someone

Descripción de cada pantalla del sistema: para qué sirve, quién la usa, qué muestra y qué se puede hacer en ella. Complementa el CLAUDE.md y la especificación técnica.

## Mapa de pantallas

Cada pantalla tiene un código para referirse a ella: **W** página web, **A** acceso y registro, **P** panel del planeador, **C** portal del cliente, **I** invitado y **K** check-in.

&#91;embedded content: mapa de pantallas · 4 tipos de usuario\]

El registro (W4 o A4) abre el cotizador del cliente (C2). Los invitados que carga el cliente (C4) reciben el WhatsApp (I1) y su pase QR (I3), que el equipo escanea en el check-in. El panel aprueba los cambios del cliente y decide qué módulos ve en su portal.

## Reglas para todas las pantallas

Toda pantalla que ve un cliente o invitado lleva la marca del planeador; ninguna muestra "Aether Eventos". Estas reglas aplican a todas las pantallas descritas abajo.

- **Marca:** logo, colores y tipografía de `tenant_branding`. Tema claro y oscuro generados a partir de esos colores.
- **Tamaños:** cada pantalla tiene diseño para celular (desde 360 px), tableta y escritorio. En celular, las tablas se convierten en tarjetas y la navegación lateral en barra inferior o menú.
- **Un solo código:** la app Flutter es la misma en web, Android e iOS. Solo la página web pública es Next.js.
- **Estado vacío:** cuando no hay datos, la pantalla dice qué aparecerá ahí y ofrece el botón para crear el primero ("Aún no tienes eventos. Crea el primero o comparte tu link de registro").
- **Carga:** esqueletos (bloques grises) en lugar de spinners en pantalla completa.
- **Errores:** dicen qué pasó y cómo resolverlo, sin códigos técnicos. Si se pierde la conexión, se avisa con una barra y se reintenta solo.
- **Confirmaciones:** acciones que no se deshacen (eliminar, rechazar cotización, marcar como perdido) piden confirmación en un diálogo propio de la app.
- **Avisos breves:** cada acción confirma con un mensaje corto ("Pago registrado", "Cotización enviada por WhatsApp").
- **Dinero y fechas:** pesos mexicanos con formato `$12,500`, fechas como "sábado 12 de diciembre de 2026" y horas en formato de 12 horas ("5:00 pm").
- **Permisos:** lo que un rol no puede hacer no se muestra; además, el servidor lo bloquea.

## Página web del planeador (Next.js + Tailwind)

Es una sola página larga con secciones y algunas páginas aparte. Convierte visitantes en prospectos registrados. La usa cualquier persona que llega desde Google, redes o un link.

### W1 · Inicio

**Objetivo:** presentar al planeador y llevar al visitante a cotizar.

- **Muestra:** encabezado con logo y menú (Qué cotizar, Galería, Disponibilidad, Contacto), botón "Mi evento". Portada con frase principal, tipos de evento que organiza y botones **Cotiza tu evento** y **Revisar mi fecha**. Cifras de confianza editables (eventos realizados, calificación). Reseñas de clientes.
- **Acciones:** ir a cotizar, revisar fecha, abrir WhatsApp del planeador, entrar a "Mi evento".
- **Reglas:** todo el texto e imágenes vienen de `site_settings` y `site_pages`; el planeador los edita en el panel (P21).

### W2 · ¿Qué quieres cotizar?

**Objetivo:** mostrar lo que ofrece el planeador, por categoría.

- **Muestra:** una tarjeta por categoría (Banquete, Mobiliario, Decoración, Música y foto…) con foto, ejemplos de opciones, número de opciones y precio "desde". Al abrir una categoría se ven sus opciones con foto y precio de referencia.
- **Acciones:** "Cotizar esta categoría" lleva al registro con esa categoría marcada.
- **Reglas:** los datos vienen de los formularios de cotización (P13 y P14). Las opciones inactivas no se muestran. Precios antes de IVA, indicado en la pantalla.

### W3 · Disponibilidad

**Objetivo:** que el visitante sepa si su fecha está libre antes de escribir.

- **Muestra:** calendario mensual con días ocupados tachados y días pasados deshabilitados; leyenda de colores.
- **Acciones:** elegir una fecha libre la lleva al formulario de registro.
- **Reglas:** ocupado = evento confirmado, en planeación o realizado. Nunca muestra nombres ni datos del otro evento. Si el planeador acepta varios eventos por día, se marca ocupado solo al llegar al límite.

### W4 · Cotiza tu evento (registro)

**Objetivo:** convertir al visitante en prospecto.

- **Muestra:** formulario con nombre, WhatsApp, correo (opcional), tipo de evento, fecha tentativa, invitados aproximados, lugar si ya lo tiene, categorías que quiere cotizar y comentarios.
- **Acciones:** **Enviar y cotizar mi evento**.
- **Al enviar:** se crea cliente y evento en Prospecto, se avisa al planeador, el cliente recibe por WhatsApp el link de su portal y la página lo lleva directo al cotizador (C2).
- **Validaciones:** WhatsApp con 10 dígitos (se guarda con +52); si la fecha ya está ocupada, se avisa y se ofrece elegir otra; captcha invisible.

### W5 · Galería, preguntas frecuentes y contacto

- **Galería:** fotos de eventos realizados por tipo de evento.
- **Preguntas frecuentes:** anticipo, formas de pago, qué incluye, cancelaciones.
- **Contacto:** WhatsApp, teléfono, correo, dirección con link a Google Maps y redes. El teléfono y el correo se muestran como texto que se puede copiar.

### W6 · Mi evento

**Objetivo:** que un cliente que ya se registró vuelva a su portal.

- **Muestra:** campo para su WhatsApp.
- **Acciones:** **Enviarme mi link**; el sistema le manda por WhatsApp un link de acceso al portal (C1). Nunca se muestra el portal sin ese link.

## App: acceso y link de registro

La app Flutter abre una pantalla distinta según el link: el equipo del planeador inicia sesión, el cliente entra con su link y el prospecto se registra.

### A1 · Iniciar sesión (equipo del planeador)

- **Muestra:** logo del planeador (si se entra desde su dominio) o de Aether Eventos, campos de correo y contraseña, "Olvidé mi contraseña".
- **Acciones:** iniciar sesión; en celular se ofrece entrar con huella o rostro después del primer acceso.
- **Reglas:** si la persona trabaja con varios planeadores, después de entrar elige la cuenta. Tras 5 intentos fallidos se pide esperar 15 minutos.

### A2 · Recuperar contraseña

- **Muestra:** campo de correo y confirmación de envío.
- **Acciones:** recibir un link por correo que vence en 1 hora y definir nueva contraseña.

### A3 · Entrada del cliente (link mágico)

- **Muestra:** mientras valida el link, pantalla de carga con la marca del planeador.
- **Si el link es válido:** abre el portal (C1), o el cotizador (C2) si es un prospecto.
- **Si el link venció:** "Tu link ya no es válido" con botón **Enviarme uno nuevo por WhatsApp**.
- **Reglas:** el link no pide contraseña; caduca a los 30 días sin uso y el planeador puede revocarlo.

### A4 · Link de registro

**Objetivo:** que el planeador mande un link por WhatsApp y el prospecto se registre sin pasar por la página web.

- **Muestra:** los mismos campos que el registro de la página (W4), con la marca del planeador y una frase de bienvenida editable.
- **Acciones:** **Enviar y cotizar mi evento**; al terminar, abre el cotizador (C2).
- **Reglas:** puede ser el link general del planeador o uno único por prospecto con nombre y teléfono ya llenos.

## Panel del planeador: tablero y eventos

El panel tiene menú lateral en escritorio y barra inferior en celular: **Tablero, Eventos, Formularios, Agenda, Inventario, Rentabilidad, Configuración**. Inventario, Rentabilidad y Configuración solo los ve el admin.

### P1 · Tablero

**Objetivo:** que el planeador vea en 10 segundos qué necesita atención hoy.

- **Muestra:**
  - Alertas arriba: cambios de cotización por aprobar, pagos vencidos, prospectos nuevos sin atender, faltantes de inventario.
  - Indicadores: eventos activos, por cobrar, utilidad estimada (solo admin), prospectos.
  - Kanban por etapa (Prospecto, Cotizado, Confirmado, En planeación, Realizado). Cada tarjeta: tipo, cliente, fecha, invitados, categorías cotizadas, total y margen (solo admin), etiqueta "Nuevo" o "Por aprobar".
  - Citas de hoy y de mañana.
- **Acciones:** abrir un evento (P5), atender una alerta, arrastrar una tarjeta a otra etapa (pide confirmación si pasa a Confirmado), compartir el link de registro.
- **Reglas:** el coordinador solo ve sus eventos asignados y no ve montos de utilidad.

### P2 · Eventos (lista)

**Objetivo:** encontrar cualquier evento rápido.

- **Muestra:** buscador (cliente, lugar o teléfono), filtros por etapa (Activos por defecto, Todos o una etapa), tipo y coordinador, y el conteo con total cotizado. Tabla con cliente y teléfono, tipo, fecha y días que faltan, lugar, invitados, etapa, total con categorías y barra de pagado.
- **Acciones:** abrir un evento, cambiar a calendario (P3), **+ Nuevo evento** (P4), exportar la lista a Excel.
- **Celular:** cada evento es una tarjeta; los filtros se abren en una hoja inferior.

### P3 · Eventos (calendario)

- **Muestra:** mes con cada evento como etiqueta del color de su etapa, más las citas de la agenda; flechas de mes anterior y siguiente; leyenda de colores. En celular, vista de lista por día.
- **Acciones:** tocar un evento abre su expediente; tocar un día vacío abre **Nuevo evento** con esa fecha.
- **Reglas:** respeta los mismos filtros de P2.

### P4 · Nuevo evento

**Objetivo:** dar de alta un evento cuando el cliente llama o escribe.

- **Muestra:** cliente (buscar existente o nuevo), WhatsApp, tipo de evento, fecha, invitados, lugar, etapa inicial (Prospecto, Cotizado o Confirmado) y coordinador. Casilla "Enviar al cliente el link de su portal por WhatsApp".
- **Acciones:** **Crear evento**.
- **Reglas:** el formulario de cotización se asigna según el tipo de evento. Si la fecha ya tiene un evento confirmado, se avisa (no bloquea). Si se crea como Confirmado, se genera el plan de pagos y se reserva inventario.

## Panel del planeador: expediente del evento

Todo lo de un evento en un solo lugar. Encabezado fijo con etapa, tipo, días que faltan, nombre del cliente y botones **Mover a \[siguiente etapa\]**, **Enviar WhatsApp** y **Ver portal del cliente**. Debajo, pestañas.

### P5 · Resumen

- **Muestra:** datos del cliente y del evento (fecha, lugar, invitados, coordinador, formulario de cotización), pendientes del evento, próximas citas y última actividad.
- **Acciones:** editar datos, cambiar coordinador, agendar cita, marcar como Perdido (pide motivo).
- **Reglas:** si el cliente pidió un cambio de cotización, aparece arriba un aviso con el detalle y el nuevo total, y botones **Aprobar** y **Rechazar**.

### P6 · Cotización

**Objetivo:** ver y ajustar lo que se le cobra al cliente.

- **Muestra:** versión y estado (borrador, enviada, aceptada, rechazada, vencida). Tabla agrupada por categoría con subtotal: opción, campo, cálculo ("$350 × 18 mesas") e importe. Debajo, recargos (sábado, temporada), descuentos, IVA y total. Historial de versiones.
- **Acciones:** editar la cotización con el mismo cotizador del cliente, agregar línea libre o descuento con motivo, **Enviar por WhatsApp**, **Descargar PDF**, comparar dos versiones.
- **Reglas:** una cotización aceptada queda congelada; cualquier cambio crea una versión nueva que el cliente debe aceptar.

### P7 · Pagos

- **Muestra:** total, pagado y saldo; plan de pagos con concepto, monto, vencimiento y estado (pagado, pendiente, vencido); comprobantes recibidos.
- **Acciones:** registrar pago manual (monto, fecha, método, comprobante), validar comprobante que subió el cliente, editar el plan, enviar recordatorio, generar recibo.
- **Reglas:** el primer pago registrado mueve el evento a Confirmado si aún no lo está (pide confirmación).

### P8 · Invitados

- **Muestra:** resumen (invitaciones, personas confirmadas de lugares asignados, no asistirán, sin respuesta) y la lista con teléfono, lugares, mesa y estado de confirmación.
- **Acciones:** importar Excel/CSV, agregar a mano, asignar mesas, **Enviar confirmaciones por WhatsApp**, **Recordar a quienes no han respondido**, ver la conversación con un invitado, exportar para el banquete.
- **Reglas:** el cliente edita la misma lista desde su portal (C4).

### P9 · Avisos y documentos

- **Avisos:** lista de avisos enviados y si el cliente los leyó; botón **Nuevo aviso** con canal (portal, correo, WhatsApp).
- **Documentos:** contrato, cotizaciones, recibos y archivos; cada uno marcado como visible u oculto para el cliente; subir archivo.
- **Contrato:** generar desde plantilla, enviar para aceptación y ver quién lo aceptó y cuándo.

### P10 · Módulos del portal

- **Muestra:** un interruptor por módulo (Cotizador, Pagos, Invitados y confirmaciones, Avisos, Documentos, Programa del día) con su descripción y fecha de cierre opcional.
- **Acciones:** encender o apagar, poner fecha de cierre, **Abrir el portal del cliente** para ver cómo quedó.
- **Reglas:** un módulo apagado desaparece del portal al instante. Pasada la fecha de cierre, el cliente lo ve en solo lectura.

### P11 · Rentabilidad del evento (solo admin)

- **Muestra:** ingreso sin IVA, costos (registrados o estimados con el costo de cada opción), utilidad y margen con barra. Tabla de costos con proveedor, concepto, monto y estado de pago.
- **Acciones:** agregar costo, adjuntar comprobante, marcar como pagado.

### P12 · Historial

- **Muestra:** línea de tiempo de todo lo que pasó: cambios de etapa, versiones de cotización, pagos, mensajes enviados, cambios del cliente; con quién y cuándo.
- **Acciones:** filtrar por tipo de movimiento.

## Panel del planeador: formularios de cotización

Aquí el admin arma lo que el cliente puede cotizar: formulario → categorías → campos → opciones con foto y precio. No hay paquetes cerrados.

### P13 · Lista de formularios

- **Muestra:** cada formulario con nombre, tipos de evento donde se usa, número de categorías y campos, y cuántos eventos lo usan.
- **Acciones:** **+ Nuevo formulario** (vacío o copiando uno existente), abrir, duplicar, archivar.
- **Reglas:** cada tipo de evento usa un solo formulario; asignar un tipo a otro formulario lo quita del anterior.

### P14 · Editor de formulario

**Objetivo:** que el planeador construya su cotizador sin programar.

- **Muestra:**
  - Nombre del formulario y botones de tipos de evento (Boda, XV años, Bautizo, Primera comunión, Empresarial, Renta de mobiliario).
  - Campo de invitados: etiqueta, mínimo, máximo y salto.
  - Una caja por categoría con su imagen y nombre editable, subir y bajar, eliminar.
  - Dentro de cada categoría, sus campos con nombre, tipo (elige una, elige varias, elige cantidad) y la cuadrícula de opciones.
  - Al final de cada categoría: tipo de campo + nombre + **Agregar campo**. Al final del formulario: **Agregar categoría**.
- **Acciones:** editar en línea, reordenar arrastrando, **Probar como cliente** (P16), **Publicar cambios**.
- **Reglas:** los cambios se guardan como borrador y se publican juntos. Las cotizaciones aceptadas no cambian. Una opción ya usada no se borra: se desactiva.

### P15 · Editar opción

- **Muestra (tarjeta o panel lateral):** foto, nombre, descripción corta, precio, costo, forma de cobro (precio fijo, por invitado, por mesa, por pieza, por hora), personas por mesa (solo en campos de tipo de mesa), cantidad máxima (en campos de cantidad), artículo de inventario que consume, activa o inactiva.
- **Acciones:** **Cambiar foto** (desde la computadora o la cámara del celular, con recorte), guardar, duplicar, desactivar.
- **Reglas:** el margen (precio contra costo) se muestra como ayuda. Fotos de hasta 5 MB, se optimizan al subir.

### P16 · Probar como cliente

- **Muestra:** el cotizador exactamente como lo verá el cliente (C2), en tamaño celular o escritorio, con un evento de ejemplo.
- **Acciones:** cambiar invitados, categorías y opciones para revisar precios; volver al editor.

## Panel del planeador: agenda, inventario y rentabilidad

### P17 · Agenda de citas

**Objetivo:** organizar visitas al salón, degustaciones, pruebas y juntas.

- **Muestra:** vista día, semana o lista; cada cita con hora, tipo, cliente, lugar, responsable y estado de WhatsApp (sin confirmar, enviada, recordatorio enviado, confirmada, reagendar).
- **Acciones:** **Agendar cita** (cliente, tipo, fecha, hora, duración, lugar, responsable), mover, cancelar, reenviar confirmación.
- **Reglas:** al agendar, el cliente recibe WhatsApp con botones **Confirmo** / **Reagendar** y un recordatorio 24 h antes. Se avisa si choca con otra cita o evento del responsable.

### P18 · Inventario (solo admin)

**Objetivo:** saber qué mobiliario propio está libre en cada fecha.

- **Muestra:** selector de fecha (con atajos a las fechas con eventos), eventos de esa fecha y tabla por artículo: total, apartado, disponible y barra de uso. Etiqueta "Falta mobiliario" o "Todo cubierto".
- **Acciones:** **Rentar fuera** cuando falta (se suma a los costos del evento), ver la lista de carga y regreso del evento, alta y edición de artículos (nombre, total, costo, foto, en mantenimiento).
- **Reglas:** se aparta al confirmar el evento según las opciones elegidas en la cotización; cuenta días de montaje y regreso.

### P19 · Rentabilidad (solo admin)

- **Muestra:** filtro de periodo; indicadores de ingresos sin IVA, costos, utilidad y margen promedio; tabla por evento con ingreso, costo, utilidad, barra de margen y etiqueta Real o Estimado; utilidad por tipo de evento y por categoría.
- **Acciones:** abrir un evento, exportar a Excel.

## Panel del planeador: configuración (solo admin)

### P20 · Mi marca

- **Muestra:** nombre comercial, logo, ícono, color principal y secundario, tipografía, imagen de portada, datos de contacto y redes. A la derecha, vista previa en vivo del portal del cliente y de un mensaje de WhatsApp.
- **Acciones:** subir imágenes, elegir colores, **Guardar**.
- **Reglas:** si un color no tiene suficiente contraste con el texto, se avisa y se sugiere un tono.

### P21 · Página web

- **Muestra:** dominio (propio o subdominio de Aether) con estado de conexión, textos de inicio, cifras de confianza, reseñas, galería, preguntas frecuentes, y datos para Google y para compartir (título, descripción, imagen).
- **Acciones:** editar, conectar dominio (instrucciones paso a paso), **Ver mi página**, **Publicar**.
- **Reglas:** al publicar se actualiza la página Next.js en segundos.

### P22 · Usuarios

- **Muestra:** miembros del equipo con rol (admin o coordinador) y último acceso.
- **Acciones:** invitar por correo, cambiar rol, desactivar.

### P23 · Tipos de evento y plantillas

- **Muestra:** tipos de evento con su formulario de cotización, módulos que se activan por defecto, checklist base, plan de pagos base (por ejemplo 30 / 35 / 35) y plantilla de contrato.
- **Acciones:** editar cada plantilla, agregar tipo de evento.

### P24 · Precios, pagos y facturación

- **Muestra:** reglas de precio (recargo por día, temporada o zona; descuentos con vigencia; mínimos), IVA incluido o desglosado, vigencia de cotizaciones, métodos de pago aceptados, datos fiscales si factura.
- **Acciones:** agregar, ordenar y activar reglas; probar una regla con un evento de ejemplo.

### P25 · WhatsApp e integraciones

- **Muestra:** número de WhatsApp conectado y su estado, plantillas de mensajes (invitación, recordatorio, confirmación de cita, recordatorio de pago, link de portal) con su estado de aprobación de Meta, mensajes enviados en el mes; pasarela de pagos, correo y facturación.
- **Acciones:** conectar número, editar y enviar plantillas a aprobación, conectar pasarela de pagos.

### P26 · Mi suscripción

- **Muestra:** plan actual, siguiente cobro, límites (eventos, usuarios, mensajes) y facturas de Aether.
- **Acciones:** cambiar de plan, actualizar método de pago.

## Portal del cliente

El cliente entra desde su link de WhatsApp, sin contraseña. Todo lleva la marca del planeador. Arriba, una portada con su nombre, fecha, lugar, días que faltan y barra de pagado. Debajo, pestañas (barra inferior en celular) con **solo los módulos que el planeador activó** (P10).

### C1 · Inicio

- **Muestra:** pendientes con fecha límite (elegir menú, segundo pago, lista de invitados), último aviso, resumen del evento (categorías cotizadas, invitados, lugar, total) y próxima cita.
- **Acciones:** ir al pendiente, confirmar o reagendar una cita, escribir al planeador por WhatsApp.

### C2 · Cotizador

**Objetivo:** que el cliente arme su cotización solo, viendo fotos y precios.

- **Muestra:**
  1. Control de invitados (barra deslizante y campo numérico).
  2. "¿Qué quieres cotizar?": tarjetas de categoría con foto que se marcan o desmarcan (evento completo o solo algunas, por ejemplo solo mobiliario).
  3. Por cada categoría marcada, sus campos: tarjetas con foto, nombre y precio ("$350 por mesa") para elegir una o varias; en campos de cantidad, filas con foto y botones − / +.
  4. Resumen fijo a la derecha (en celular, barra inferior que se expande): líneas agrupadas por categoría con subtotal, recargos, IVA, total, número de mesas y diferencia contra la cotización actual.
- **Acciones:** **Enviar a mi planeadora**; descargar PDF de la cotización actual.
- **Reglas:** el precio se calcula al instante en la app y el servidor lo recalcula al enviar. El cambio queda "en revisión" hasta que el planeador lo aprueba (P5). Si la cotización ya fue aceptada, los cambios generan una nueva versión.

### C3 · Pagos

- **Muestra:** total, pagado y saldo; plan de pagos con estado; recibos.
- **Acciones:** **Pagar en línea** (tarjeta, OXXO, SPEI) o **Subir comprobante** de transferencia.
- **Reglas:** antes de confirmar el evento muestra "Tu plan de pagos aparece cuando confirmes tu evento" y el monto del anticipo.

### C4 · Invitados

- **Muestra:** resumen de confirmaciones y lista con lugares, mesa y estado.
- **Acciones:** agregar invitados (a mano o importando Excel/CSV desde el celular), editar lugares, **Enviar confirmaciones por WhatsApp**, recordar a quienes no han respondido, personalizar el texto de la invitación.
- **Reglas:** número máximo de lugares = invitados de la cotización; se avisa si se pasa. Teléfonos duplicados o inválidos se marcan antes de enviar.

### C5 · Avisos

- **Muestra:** avisos del planeador del más nuevo al más viejo, con fecha; los no leídos resaltados.

### C6 · Documentos

- **Muestra:** contrato, cotizaciones y recibos visibles para el cliente.
- **Acciones:** ver o descargar; **Aceptar contrato** (nombre completo + casilla de aceptación), que registra fecha y hora.

### C7 · Programa del día

- **Muestra:** cronograma hora por hora (llegada, ceremonia, recepción, cena, vals, cierre) y contactos clave del día.
- **Reglas:** lo edita el planeador; el cliente solo lo consulta o deja comentarios.

## Invitados: WhatsApp, invitación y pase QR

El invitado no descarga nada ni crea cuenta: todo pasa en WhatsApp y en una página de la app que abre desde el link.

### I1 · Mensaje de invitación (WhatsApp)

- **Muestra:** plantilla aprobada por Meta con el nombre del invitado, evento, fecha, hora, lugar, lugares reservados y fecha límite, con botones **Sí asistiré**, **No podré asistir** y **Ver invitación**.
- **Si responde Sí** y tiene más de un lugar: el bot pregunta cuántas personas asistirán con botones de 1 a N; luego confirma y envía el pase QR (I3).
- **Si responde No:** mensaje de agradecimiento; queda como "No asistirá".
- **Sin respuesta:** recordatorios automáticos (p. ej. 7 y 2 días antes de la fecha límite); al vencer queda "Sin respuesta".
- **Reglas:** si escribe BAJA no recibe más mensajes. Cada respuesta actualiza al momento P8, C4 y el check-in.

### I2 · Invitación digital

- **Muestra:** portada con foto y colores del evento, nombres de los anfitriones, fecha y cuenta regresiva, lugar con botón a Google Maps, programa, código de vestimenta, mesa de regalos (links) y botones de confirmación.
- **Acciones:** confirmar o declinar (mismo resultado que en WhatsApp), elegir cuántos asisten, agregar al calendario.
- **Reglas:** el link es privado por invitado; nunca muestra la lista de otros invitados ni montos. El cliente elige foto, textos y secciones desde C4.

### I3 · Pase de entrada QR

- **Muestra:** QR grande, nombre de la invitación, número de personas, mesa (si ya está asignada), evento, fecha, hora y lugar.
- **Dónde aparece:** en WhatsApp como imagen tras confirmar y en la invitación digital.
- **Reglas:** un QR por invitación; si cambia el número de personas, el mismo QR se actualiza; si declina después, el QR deja de ser válido.

## Check-in el día del evento

Lo usa el equipo del planeador en la entrada, desde la app en el celular (nativa o web). Funciona sin señal.

### K1 · Elegir evento

- **Muestra:** eventos de hoy y mañana asignados a la persona, con hora y lugar, y el estado de la lista descargada ("Lista lista para usar sin señal" o "Descargar lista").
- **Acciones:** **Descargar lista** (invitados confirmados y sus QR) y **Empezar check-in**.

### K2 · Escáner

- **Muestra:** cámara a pantalla completa con marco de escaneo; arriba, contador "Llegaron 86 de 172 personas"; abajo, botones **Buscar por nombre** y **Lista**. Indicador de señal y de registros pendientes por sincronizar.
- **Acciones:** escanear; encender la linterna; cambiar de cámara.

### K3 · Resultado del escaneo

- **Válido:** pantalla verde con "Bienvenidos", nombre de la invitación, personas y mesa; selector "¿Cuántos entraron?" (por defecto todos) y **Registrar entrada**. Vibración y sonido corto.
- **Ya usado:** pantalla roja "Este pase ya entró a las 5:42 pm" con quién lo registró y botón **Avisar al coordinador**.
- **No válido o de otro evento:** pantalla roja con la razón y **Buscar por nombre**.
- **Entrada parcial:** si entran 3 de 4, el pase queda con 1 lugar pendiente y puede volver a escanearse.

### K4 · Lista y búsqueda

- **Muestra:** invitados confirmados con mesa, personas y hora de entrada; filtros "Por llegar" y "Ya entraron"; búsqueda por nombre.
- **Acciones:** **Registrar a mano** a quien no trae su QR; deshacer un registro equivocado (solo coordinador o admin).

### K5 · Tablero en vivo

- **Muestra:** llegados contra confirmados, por mesa, con hora de la última entrada. Lo puede ver el planeador desde el panel y el banquete desde una tableta.
- **Reglas:** sin señal, los registros se guardan en el celular y se sincronizan al volver la conexión; si dos celulares registran el mismo pase, gana el primero y el segundo ve "Ya usado" al sincronizar.
