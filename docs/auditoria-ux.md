# Auditoría UX/UI · registro de cambios

Registro vivo de la auditoría de diseño: qué se cambió, por qué y qué mejora
produce. Prioridad: primero lo que más afecta a quien usa la app, luego lo
cosmético. Cada ronda se verifica con pruebas de widgets y capturas a 390 px.

## Sistema de diseño (`packages/ui`)

| Cambio | Por qué | Mejora |
| --- | --- | --- |
| `legibleSobre()` y `contraste()`: el acento dorado como texto o ícono se oscurece hasta 4.5:1 sobre las tarjetas | El dorado #C9A13B sobre blanco da 2.4:1 y no pasa WCAG AA | Links, íconos y etiquetas doradas se leen; funciona igual con los colores de cualquier planeador |
| Texto sobre botones según luminancia (umbral 0.3) | El blanco sobre dorado (modo oscuro) daba ~2.3:1 | Botones legibles en ambos temas |
| Tamaños de letra en los estilos del tema (`Typography.englishLike2021`) | La barra superior y los títulos derivados salían en 14 px | El nombre del planeador y los títulos tienen su jerarquía |
| `materialTapTargetSize.padded` y densidad estándar | En web/escritorio Flutter compacta los controles por debajo de 44 px | Áreas táctiles de 48 px en todas las plataformas |
| Modales: 16 px a los lados, título `titleLarge`, acciones con aire | Con 40 px los campos se cortaban ("Motivo …", "M…") y el título partía en dos líneas | Los ~60 modales de la app ganan ancho útil en celular |
| Nuevos componentes: `TituloSeccion`, `EstadoVacio`, `EstadoError`, `confirmarAccion()` | Cada pantalla resolvía títulos, vacíos, errores y confirmaciones a su manera | Un solo patrón, espaciado de 8 pt, títulos anunciados como encabezado para lectores de pantalla |

## Errores, vacíos y confirmaciones (toda la app)

- **Borrados sin confirmar → confirmación destructiva (rojo).** Pagos, invitados
  (panel y portal), citas, costos, pendientes, avisos, momentos del programa,
  campos del formulario y quitar acceso a un usuario se ejecutaban con un toque
  y sin deshacer. Ahora preguntan qué se borra y qué consecuencia tiene
  (Nielsen 5: prevención de errores).
- **Errores de carga.** 18 pantallas mostraban un solo texto-botón
  "No pudimos cargar … Reintentar". Ahora `EstadoError`: qué pasó, cómo
  resolverlo y un botón real. En check-in explica que la primera descarga
  necesita señal (Nielsen 9).
- **Vacíos que guían.** Eventos y Clientes: dicen qué falta y qué hacer
  (registrar un evento, compartir el link, buscar por teléfono o correo).
  Se eliminaron dos widgets duplicados (`_Mensaje`, `_Aviso`).

## Portal del cliente (C1–C5)

| Cambio | Por qué | Mejora |
| --- | --- | --- |
| Máximo 5 pestañas; el programa del día pasa a Inicio | Con 6, a 390 px se cortaba "Cotizació/n" y "Programa" | Barra legible; el programa queda junto a lo demás del evento |
| La portada solo en Inicio; en las demás pestañas su título | La portada ocupaba ~170 px repetidos en cada pestaña | El contenido de cada pestaña se ve sin desplazar; el cliente sabe dónde está |
| Cotización: una sola acción principal (Aceptar), desglose subtotal/IVA/total, Ajustar como secundaria, Rechazar en rojo | Había dos botones negros compitiendo y no se veía de dónde salía el total | Jerarquía clara; el cliente entiende lo que acepta |
| Aceptar y rechazar piden confirmación con el total | Son compromisos que no se deshacen desde el portal | Evita aceptar o rechazar por error |
| Pagos: "Te falta pagar" en grande, barra y próximo pago con fecha | El dato que el cliente busca estaba en letra pequeña | Lo importante primero |
| Cita: estado dicho para el cliente ("¿Puedes asistir?") en vez de "WhatsApp: enviada" | Era jerga interna del panel | Lenguaje del usuario (Nielsen 2) |
| "Nuevo" con texto en avisos, no solo color o ícono | Depender del color no es accesible | Se entiende sin ver colores |
| Salir del portal pide confirmación y explica que se necesita el link | El cliente no tiene contraseña: si sale sin el link, pierde el acceso | Evita que se quede fuera |
| Total del resumen lleva a Cotización; "Ver todos" en el último aviso | Atajos a lo que el cliente quiere ver después | Un paso menos |
| Mensajes de error con la causa probable ("Revisa tu conexión…") | "No pudimos enviar tu respuesta." no decía qué hacer | Recuperación más fácil |

## Registro de prospectos (A4)

| Cambio | Por qué | Mejora |
| --- | --- | --- |
| De 8 campos visibles a 5, agrupados en "Tus datos" y "Tu evento"; invitados, lugar y comentarios plegados | Es la puerta de entrada desde anuncios y WhatsApp: cada campo de más baja la conversión | El botón queda en la primera pantalla del celular |
| Autocompletado (nombre, teléfono, correo) y "siguiente" en el teclado | Se escribía todo a mano | Menos escritura |
| Fecha con etiqueta dentro del campo y anunciada como botón | Se veía como una caja vacía con la etiqueta flotando | Se entiende que hay que tocarla |
| Invitados solo acepta números | Se podían escribir letras | Dato válido desde el inicio |
| Validación al escribir después del primer intento, "Enviando…" con indicador | No había forma de saber si estaba enviando | Feedback inmediato |
| Error de envío con causa y aviso de que los datos se conservan; error de carga con Reintentar | "No pudimos enviar tu registro." no decía qué hacer | Recuperación sin miedo a perder lo escrito |

## Cotizador del cliente (C2)

| Cambio | Por qué | Mejora |
| --- | --- | --- |
| Invitados en grande entre los botones, con el rango permitido | Es lo que más mueve el precio y era el texto más chico de la tarjeta | Se ve y se ajusta de un vistazo |
| Foto de cada opción cuando la tiene (sin hueco cuando no) | La especificación pide opciones con foto y no se mostraban | El cliente elige viendo |
| Cantidad legible en los campos de cantidad | Salía en letra diminuta | Legibilidad |
| Barra del total: borde fino, IVA solo si aplica, diferencia contra la cotización en su propia línea | Sombra pesada y "IVA: $0.00" sin sentido | Menos ruido, lo importante resalta |
| "Ver detalle" con área de 44 px; Reintentar como botón | El botón medía 32 px de alto | Cumple el área táctil mínima |

## Expediente del evento (P6)

| Cambio | Por qué | Mejora |
| --- | --- | --- |
| Nuevo `EncabezadoTarjeta`: título y acción principal arriba, secundarias debajo | En Invitados el título se aplastaba letra por letra ("In/v/i/ta/d/o/s") por 4 botones en la misma fila | Legible a 390 px; escala si una sección suma acciones |
| Cotización: "Ajustar" con texto en lugar de un ícono suelto antes del título | El ícono sin etiqueta no decía qué hacía | Acción descubrible |
| "Mover a {etapa}" pide confirmación; al confirmar avisa que se aparta el inventario | Un toque cambiaba la etapa y reservaba inventario sin aviso | Previene cambios accidentales con efectos |
| "Marcar como Perdido" en rojo, con ejemplo y aviso de que se puede reabrir | Acción destructiva con estilo de acción normal | Señal visual correcta y menos miedo a usarla |
| Datos en dos columnas; "Sin definir" en gris | 7 filas de etiqueta + valor ocupaban media pantalla | La mitad de alto; lo que falta se distingue |
| Accesos rápidos (chips) a cada sección | 12 tarjetas, ~2,000 px de desplazamiento | Se llega a Invitados o Pagos en un toque |
| Alineado arriba | Con poco contenido quedaba centrado con un hueco arriba | Consistente con el resto de pantallas |

## Revisión en navegador real (390 px y escritorio)

Errores que las pruebas de widgets y las capturas no mostraban:

| Hallazgo | Corrección |
| --- | --- |
| Calendario y selector de hora en inglés, también en el registro de clientes | Idioma es-MX en toda la app (`flutter_localizations`) y horas en 24 h |
| Los títulos no salían en negrita: Google Fonts solo descargaba el grosor normal | El tema pide cada grosor; `conPeso()` para estilos sueltos |
| Portal, registro e invitación sin la fuente de la marca | La fuente viaja en el tema (`FuenteMarca`) |
| Pagos decía "cuando confirmes tu evento" con el evento ya confirmado | Mensaje según la etapa |
| Invitados vacío ofrecía enviar y recordar, con un resumen en ceros | Estado vacío con una sola acción |
| Check-in sin forma de regresar | Flecha de regreso en sus dos pantallas |
| "Prospecto" casi invisible (usaba el color de borde) | Color de texto secundario |
| Link dorado del login y "Cerrar sesión" sin contraste; demo cortado | Dorado según el fondo; el texto se reduce antes de cortarse |
| Agenda "Calendari/o" y Configuración "Config…" cortados | Segmentos a todo el ancho; accesos movidos al cuerpo |
| Vacíos de Agenda, Inventario, Rentabilidad, Formularios y Check-in eran texto suelto | `EstadoVacio` |
| Campana desactivada en Inicio | Eliminada: un control sin función confunde |
| Nueva cita angosta, sin fecha y sin decir por qué no se podía agendar | Todo el ancho, fecha del día en pantalla y aviso de lo que falta |

## Página web pública (`web/`)

| Cambio | Por qué | Mejora |
| --- | --- | --- |
| Estética de la app: portada negra con cintas, tarjetas con borde dorado, botones y campos en píldora, Plus Jakarta Sans | Era morada y genérica, sin relación con la app | Una sola identidad de la web al portal |
| `lib/colores.ts`: colores de marca con contraste calculado; el acento usa el primer color del planeador que se distinga sobre negro | Un color cualquiera podía quedar ilegible o la marca no verse | Marca blanca que se lee con cualquier color; sin colores, negro y dorado |
| "Mi evento" y "Cotiza" fijos en la barra, también en celular | En celular no había navegación | La acción principal siempre a la vista |
| Invitados, lugar y comentarios plegados, con indicador + / × | Muchos campos de golpe | Formulario corto, igual que en la app |
| Categorías como enlace al registro; teléfono y correo como enlaces | Tarjetas sin acción; datos que había que copiar | Un paso menos |
| Contacto se oculta si no hay datos | Sección vacía | Sin ruido |
| `app/error.tsx` con Reintentar | Si el servidor fallaba salía una página genérica | El prospecto sabe qué hacer |

### Página completa (W1–W6)

- **W1:** portada con tipos de evento, Cotiza y Revisar mi fecha, cifras, cómo
  funciona, sobre nosotros y reseñas.
- **W2:** cada categoría tiene página propia (`/servicios/[slug]`) con opciones,
  foto y precio de referencia; "Cotizar" la deja marcada en el registro.
- **W3:** calendario mensual solo con fechas (`registro.fechasOcupadas`), con el
  límite de eventos por día que define el planeador.
- **W4:** categorías, aviso de fecha en vivo, error junto a cada campo sin perder
  lo escrito y `utm_source` guardado en el cliente.
- **W5:** galería filtrable por tipo, preguntas y contacto con copiar y Maps.
- **SEO:** metadatos por página, Open Graph, sitemap con categorías, robots y
  datos estructurados con el texto escapado.

Todo se edita en Ajustes del panel. Lo que el planeador no llene no se muestra:
no hay reseñas ni fotos inventadas.

Pendiente: captcha Turnstile y analítica (necesitan cuentas), revalidar al
guardar en el panel (hoy tarda hasta 60 s) y subir fotos a R2 (hoy se pegan
links; `unoptimized` hasta tener ese dominio).

### Imágenes, animaciones y cursiva

- **Títulos en cursiva (Petit Formal Script), por decisión del negocio;** textos,
  formularios, botones y precios siguen en Plus Jakarta Sans para que se lean.
- **`EspacioImagen`:** lugar fijo para foto en portada, sobre nosotros, banda
  intermedia, categorías, opciones y galería. Sin foto se ve un panel de marca;
  al cargarla en el panel la reemplaza sin cambiar el diseño.
- **Dónde se cargan:** Ajustes (portada, sobre nosotros, banda, galería) y el
  editor de formularios (categorías y opciones), con links http o https.
- **Animaciones:** entrada de la portada, cintas que se dibujan, foto de portada
  que se acerca, aparición al hacer scroll, cifras que cuentan y hover. Solo
  transform y opacidad. Con "reducir movimiento" se apagan, y sin JavaScript
  todo el contenido queda visible.

Para probar el registro completo en desarrollo, la app debe correr en el puerto
de `APP_URL`: `flutter run -d chrome --web-port 5000`.

## Panel

- Pestaña "Más" eliminada; en celular, Inicio trae accesos a las demás
  secciones (pedido del planeador).
- Tablero: colores fijos sustituidos por los del tema.

## Aviso de privacidad (LFPDPPP)

Decisión: una línea antes de enviar el registro, con link configurable por
planeador en Ajustes → Privacidad (solo http o https). Aplica al registro de la
app y al de la página web. Sin link configurado no se promete un aviso: solo se
dice con quién se comparten los datos. El texto legal lo aporta cada planeador.

## Pendiente de revisar

- Invitación digital y check-in a 390 px.
- Formularios largos en modales (cita, opción del formulario): evaluar
  pantalla completa en celular.
- Modo oscuro de cada pantalla (el tema ya pasa AA; falta verlo pantalla por
  pantalla).
- Código: cada sección del expediente define su propio `_intentar`; unificar.

- Página web: enfocada en el negocio (sin 'Cómo funciona'; orden Nosotros, Eventos, Servicios) y animaciones nuevas (título por palabras, revelado de fotos, parallax, barra de avance), todas con respeto a reducir movimiento.
