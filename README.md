# App Medidas de vidrio (pedidos a fábrica)

App web para que los operarios tomen las medidas de los huecos en obra, apliquen el descuento de cada perfil y preparen el pedido de vidrio para la fábrica.

## Qué hace

- Pedidos por cliente u obra, con operario y fecha.
- Cada medida lleva: ubicación, tipo de vidrio, perfil, ancho y alto del hueco, cantidad y fotos.
- Calcula la medida de corte restando el descuento del perfil al ancho y al alto:

  | Perfil | Descuento (ancho y alto) |
  |---|---|
  | Junquillo desmontable 1,5 cm | 15 mm |
  | Junquillo desmontable 2 cm | 20 mm |
  | Junquillo desmontable 3 cm | 18 mm |
  | Perfil U fijo 1,5 cm | 17 mm |
  | Perfil U fijo 2 cm | 22 mm |
  | Marco para espejo | 3 mm |
  | Medida sin descuento | 0 mm |

- Totales de piezas y m², texto del pedido para copiar (WhatsApp o correo) y PDF A4 con página de fotos.
- Descuentos y tipos de vidrio editables desde la propia app.

## Archivos

- `index.html`: la app completa (HTML, CSS y JavaScript en un solo archivo).
- `manifest.json` e `icons/`: para instalarla en el móvil con su propio icono.
- `sw.js`: guarda la app en el móvil para que funcione sin cobertura.
- `vendor/jspdf.umd.min.js`: librería jsPDF 2.5.1 (licencia MIT, en `vendor/jspdf-LICENSE`) para crear el PDF sin conexión.

## Cómo funciona

**Como app independiente** (https://cristalleriesprincipal.github.io/app-medidas-de-vidrio-pedidos-a-fabrica/):
- Cada móvil entra una sola vez con la **cuenta de la empresa** (creada en Supabase). No hace falta cuenta de Claude.
- Se puede medir antes de entrar y sin cobertura: pedidos, ajustes y fotos se guardan primero en el móvil (localStorage e IndexedDB) y se envían a la oficina en cuanto hay conexión.
- La app sincroniza al guardar, al recuperar la cobertura, al volver a abrirla y cada 30 segundos.
- En el despacho se abre la misma dirección: se ven los pedidos de todos los operarios, con filtros por operario y por estado (pendiente/enviado).
- Los descuentos y tipos de vidrio se guardan en la nube y llegan a todos los móviles.
- **Enviar por WhatsApp** manda el texto del pedido, y **Enviar PDF** abre el menú de compartir del móvil con el PDF y las fotos.

**Dentro de Claude** (artefacto): usa los servicios de Claude para compartir pedidos entre el equipo, guardar fotos y descargar el PDF.

## Base de datos (Supabase)

- Proyecto: `cemftffrqtoouwpfyink`. La dirección y la clave pública (`sb_publishable_...`) están en `index.html` (constante `SUPA`). Esa clave está pensada para ir en la app; los datos los protegen los permisos.
- `supabase/setup.sql` crea las tablas `pedidos` y `ajustes`, la carpeta privada `fotos` y los permisos: solo usuarios con sesión iniciada pueden leer o escribir, y nadie borra filas (un pedido borrado se marca con `borrado`).
- En Supabase hay que tener **desactivado el registro de usuarios nuevos** (Authentication → Sign In / Providers → Allow new users to sign up), para que solo entre la cuenta de la empresa.
- Nunca pongas en este repositorio la clave `service_role` / `sb_secret_...` ni contraseñas.

## Instalar en el móvil

1. Abre la dirección de la app en el navegador del móvil.
2. iPhone/iPad (Safari): botón de compartir → **Añadir a pantalla de inicio**.
   Android (Chrome): menú ⋮ → **Instalar app** o **Añadir a pantalla de inicio**.
3. Abre la app desde el icono una vez con cobertura; después ya funciona sin ella.

## Publicar cambios

Tras cambiar `index.html`, sube `VERSION` en `sw.js` (por ejemplo `v1` → `v2`) para que los móviles reciban la nueva versión antes.
