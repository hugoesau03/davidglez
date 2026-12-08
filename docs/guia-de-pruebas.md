# Guía para probar Aether Eventos

Marca cada casilla al probarla. Si algo falla, anota el número del paso (por ejemplo "4.3") y qué viste.

Va en orden de un evento real: el prospecto llega, se cotiza, se confirma, se cobra, se invita y se hace el check-in.

**Antes de empezar**

- Servidor corriendo (puerto 8080), app en http://localhost:5000 y página web en http://localhost:3000.
- Ten a la mano el celular, o en Chrome usa la vista de celular (F12 → ícono de teléfono, ancho 390 px).
- Lo de WhatsApp **no llega de verdad**: no hay credenciales de Meta, así que los mensajes quedan en cola. Revisa que se encolen, no que lleguen.

---

## 1. Página web (http://localhost:3000)

- [x] 1.1 Abre la página: se ven el logo, los colores y las fotos del planeador.
- [ x] 1.2 Recorre todas las secciones: portada, sobre nosotros, celebraciones, video, galería, servicios, forma de trabajar, portal, reseñas, preguntas frecuentes y contacto.
- [x ] 1.3 Entra a un servicio: se abre su página con fotos y precio "desde".
- [ x] 1.4 En el calendario del registro, las fechas ocupadas salen tachadas y no se pueden elegir.
- [x ] 1.5 Elige una fecha libre, llena el formulario con datos inventados y envía: debe aparecer el mensaje de gracias.
- [ x] 1.6 Envía el formulario vacío o con un teléfono mal escrito: debe marcar el error junto al campo.
- [x ] 1.7 Usa "Mi evento": escribe un teléfono y revisa qué responde.
- [ x] 1.8 Repite 1.1 a 1.5 con la vista de celular.

## 2. Entrar al panel (http://localhost:5000/login)

- [ ] 2.1 Presiona "Entrar como demo (solo desarrollo)": llegas al Inicio del panel.
- [ ] 2.2 En el Inicio aparece el prospecto que registraste en 1.5.
- [ ] 2.3 Revisa los indicadores: eventos activos, por cobrar, utilidad estimada y prospectos.

## 3. Marca y ajustes (Configuración)

- [ ] 3.1 En **Mi marca**, cambia el color principal: la vista previa cambia al momento.
- [ ] 3.2 Guarda y recorre el panel: el color nuevo se ve en toda la app.
- [ ] 3.3 Cambia la tipografía y el logo (pega un link de imagen) y guarda.
- [ ] 3.4 En **Ajustes**, cambia un texto de la página web y guarda. Recarga http://localhost:3000: debe verse el cambio.
- [ ] 3.5 Agrega una pregunta frecuente y una reseña, y revisa que salgan en la web.
- [ ] 3.6 Cambia "IVA incluido / desglosado" y anota cuál dejaste (lo verás en 6.4).
- [ ] 3.7 Regresa la marca a como estaba.

## 4. Eventos

- [ ] 4.1 En **Eventos**, busca por nombre y filtra por etapa y tipo.
- [ ] 4.2 Cambia entre lista, kanban y calendario.
- [ ] 4.3 Crea un evento a mano ("Nuevo evento") con un cliente nuevo.
- [ ] 4.4 Abre el expediente y edita lugar, invitados y comentarios en **Datos**.
- [ ] 4.5 Pasa un evento a **Perdido**: debe pedirte el motivo. Luego reábrelo.
- [ ] 4.6 Revisa **Historial**: aparecen los cambios de 4.4 y 4.5 con tu nombre y la hora.

## 5. Formularios de cotización y reglas de precio

- [ ] 5.1 En **Formularios**, abre uno y agrega una categoría.
- [ ] 5.2 Dentro de ella, agrega un campo de cada tipo: opción única, múltiple y cantidad.
- [ ] 5.3 Agrega opciones con foto, precio, costo y forma de cobro (fijo, por invitado, por mesa, por pieza, por hora).
- [ ] 5.4 En un campo de mesa, pon la capacidad (personas por mesa).
- [ ] 5.5 Presiona **"Probar como cliente"**: elige opciones y revisa que el total cambie en vivo.
- [ ] 5.6 Revisa una cuenta a mano. Ejemplo: 100 invitados con mesas de 10 da 10 mesas, y una opción "por mesa" de $500 suma $5,000.
- [ ] 5.7 Una opción con precio $0 **no** debe aparecer como línea.
- [ ] 5.8 En **Reglas de precio**, crea "sábado +10 %" y prueba con un evento en sábado: debe salir el recargo.
- [ ] 5.9 Crea un descuento con fechas de vigencia y revisa que solo aplique dentro de ellas.

## 6. Cotización del evento

- [ ] 6.1 En el expediente → **Cotizaciones**, crea una cotización y envíala.
- [ ] 6.2 El evento pasa solo de Prospecto a **Cotizado**.
- [ ] 6.3 Descarga el **PDF**: lleva la marca del planeador, las líneas por categoría y el total.
- [ ] 6.4 El IVA sale incluido o desglosado según lo que dejaste en 3.6.
- [ ] 6.5 **Precio congelado:** cambia el precio de una opción en el formulario. La cotización enviada **no** debe cambiar.
- [ ] 6.6 Haz una segunda versión y usa "comparar versiones".

## 7. Portal del cliente

- [ ] 7.1 En el expediente → **Link del portal**, genera el link y cópialo.
- [ ] 7.2 Ábrelo en una ventana de incógnito (o en el celular): entra sin contraseña y con la marca del planeador.
- [ ] 7.3 En **Módulos del portal**, apaga uno (por ejemplo Pagos) y recarga el portal: debe desaparecer.
- [ ] 7.4 Escribe un **Aviso** en el panel: sale en el portal y se marca como leído al abrirlo.
- [ ] 7.5 Los **Pendientes** del checklist se ven en el portal.
- [ ] 7.6 En el portal, abre el **cotizador**, cambia opciones y envía el cambio.
- [ ] 7.7 En el panel aparece el aviso "cambios por aprobar". Apruébalo: se crea una versión nueva. Repite y esta vez recházalo.
- [ ] 7.8 En el portal, **acepta** la cotización.
- [ ] 7.9 Revisa que el portal **nunca** muestre costos ni márgenes.
- [ ] 7.10 Genera un link nuevo: el anterior debe dejar de funcionar.
- [ ] 7.11 Atajo: en /login, "Cliente demo (solo desarrollo)" abre directo un portal de prueba.

## 8. Confirmar y cobrar

- [ ] 8.1 Pasa el evento a **Confirmado**.
- [ ] 8.2 En la página web, esa fecha **sigue libre**: confirmar un evento ya no cierra el día.
- [ ] 8.3 En **Pagos**, se generó el plan de pagos repartiendo el total.
- [ ] 8.4 Registra un pago: baja lo pendiente y sube "por cobrar" en el Inicio.
- [ ] 8.5 Descarga el **recibo en PDF**.
- [ ] 8.6 Manda un recordatorio de pago: debe quedar en cola.
- [ ] 8.7 En el portal del cliente, el pago aparece registrado.

## 9. Inventario (solo admin)

- [ ] 9.1 Crea un artículo (por ejemplo 50 sillas) y ligalo a una opción del formulario.
- [ ] 9.2 Al confirmar un evento que use esa opción, el inventario se reserva solo.
- [ ] 9.3 Revisa la disponibilidad por fecha y la lista de carga del evento.
- [ ] 9.4 Pide más de lo que hay: debe avisarte el faltante. Márcalo como renta externa: se suma a los costos del evento.
- [ ] 9.5 Pon piezas en mantenimiento: baja lo disponible.

## 10. Costos y rentabilidad (solo admin)

- [ ] 10.1 En el expediente → **Costos**, registra un gasto real.
- [ ] 10.2 En **Rentabilidad**, el evento muestra ingreso sin IVA, costos y margen.
- [ ] 10.3 Un evento sin costos registrados muestra el estimado con el costo de cada opción.

## 11. Agenda

- [ ] 11.1 El calendario se ve siempre, a la izquierda en escritorio y arriba en celular.
- [ ] 11.2 "Nueva cita": elige tipo, busca un cliente (se llena el lugar), fecha, hora y duración.
- [ ] 11.3 Pon la cita el mismo día de un evento: sale el aviso amarillo, pero te deja guardar.
- [ ] 11.4 Pon otra cita a la misma hora: sale el aviso de choque.
- [ ] 11.5 La cita aparece en el calendario y en la lista con su hora, color y etiquetas.
- [ ] 11.6 Toca un día: la lista muestra solo ese día. Toca un día libre: sale "Agendar cita este día".
- [ ] 11.7 Prueba "Mover", "Reenviar confirmación", cambiar el estado y eliminar desde el menú ⋮.
- [ ] 11.8 Prueba los filtros "Sin confirmar" y "Pidieron reagendar".
- [ ] 11.9 En el portal del cliente aparece la cita para confirmar.
- [ ] 11.10 Como admin, toca un día y presiona **Cerrar día** (con o sin nota): el día sale con candado en el calendario.
- [ ] 11.11 En la página web ese día sale ocupado (puede tardar hasta un minuto).
- [ ] 11.12 Vuelve al día y presiona **Abrir día**: en la web vuelve a estar libre.

## 12. Invitados

- [ ] 12.1 En el expediente → **Invitados** (o en el portal → Invitados), agrega invitados a mano.
- [ ] 12.2 Importa un CSV con nombre, teléfono y lugares. Los teléfonos quedan como +52…
- [ ] 12.3 Envía las invitaciones: quedan en cola.
- [ ] 12.4 Abre el link de un invitado (/invitado/…): ve la invitación y confirma cuántos van, de 1 hasta sus lugares.
- [ ] 12.5 Recibe su **pase QR**.
- [ ] 12.6 Otro invitado responde "No podré asistir": su estado cambia en el panel.
- [ ] 12.7 Exporta la lista a Excel.

## 13. Check-in

- [ ] 13.1 En **Check-in**, elige el evento y descarga la lista.
- [ ] 13.2 Escanea el QR de 12.5 con la cámara (puede ser el QR en otra pantalla).
- [ ] 13.3 Entrada parcial: registra menos personas de las confirmadas.
- [ ] 13.4 Vuelve a escanear el mismo QR: debe avisar que ya se usó.
- [ ] 13.5 Busca a un invitado a mano por su nombre.
- [ ] 13.6 **Sin señal:** apaga el wifi (o en F12 → Network → Offline), registra una entrada, vuelve a conectar y revisa que se sincronice.

## 14. Equipo y permisos

- [ ] 14.1 En **Usuarios**, invita a alguien como coordinador, cambia su rol, desactívalo y reactívalo.
- [ ] 14.2 Si puedes entrar como coordinador: solo ve sus eventos asignados, no ve Inventario, Rentabilidad, Usuarios ni Configuración, y los costos salen en 0.

## 15. Registro desde la app

- [ ] 15.1 Abre http://localhost:5000/registro/demo, llena el formulario y envía.
- [ ] 15.2 El prospecto aparece en el panel.

## 16. Pantallas y temas

- [ ] 16.1 Recorre el panel a 390 px (celular), a tableta y en escritorio: nada se corta ni se encima.
- [ ] 16.2 En celular, la barra de abajo tiene Inicio, Eventos, Agenda y Clientes; Formularios, Inventario y Rentabilidad se abren desde Inicio, Configuración (con Usuarios) desde el engrane de arriba, Mi cuenta desde el avatar y el Check-in desde cada evento.
- [ ] 16.3 Cambia Windows a modo oscuro (o en F12 → Rendering → prefers-color-scheme: dark): todo se lee bien.

---

## Lo que todavía no existe (no lo pruebes)

- Documentos del portal, correos, contrato y firma, pagos en línea y CFDI.
- Respuesta de los botones de WhatsApp: el invitado responde por su link web.
- Subir fotos: por ahora se pega el link de la imagen.
- Captcha en el registro, encuesta, reseñas del cliente, proveedores y alta de planeadores por suscripción.
