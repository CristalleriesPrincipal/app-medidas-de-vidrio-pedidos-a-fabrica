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

## Dos formas de funcionar (mismo archivo)

**Como app independiente** (publicada en una web propia, por ejemplo GitHub Pages):
- No hace falta cuenta de Claude ni de nada.
- Pedidos, ajustes y fotos se guardan en el propio móvil (localStorage e IndexedDB).
- Funciona sin cobertura una vez abierta la primera vez.
- **Enviar por WhatsApp** manda el texto del pedido, y **Enviar PDF** abre el menú de compartir del móvil con el PDF y las fotos.
- Cada móvil tiene sus propios pedidos: no se ven entre operarios ni en la oficina.

**Dentro de Claude** (artefacto): usa los servicios de Claude para compartir pedidos entre el equipo, guardar fotos y descargar el PDF.

## Instalar en el móvil

1. Abre la dirección de la app en el navegador del móvil.
2. iPhone/iPad (Safari): botón de compartir → **Añadir a pantalla de inicio**.
   Android (Chrome): menú ⋮ → **Instalar app** o **Añadir a pantalla de inicio**.
3. Abre la app desde el icono una vez con cobertura; después ya funciona sin ella.

## Publicar cambios

Tras cambiar `index.html`, sube `VERSION` en `sw.js` (por ejemplo `v1` → `v2`) para que los móviles reciban la nueva versión antes.
