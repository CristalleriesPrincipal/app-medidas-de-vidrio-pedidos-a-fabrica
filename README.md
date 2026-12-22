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
  | Perfil U fijo 1,5 cm | 17 mm |
  | Perfil U fijo 2 cm | 22 mm |

- Totales de piezas y m², texto del pedido para copiar (WhatsApp o correo) y PDF A4 con página de fotos.
- Descuentos y tipos de vidrio editables desde la propia app.

## Archivos

- `index.html`: la app completa (HTML, CSS y JavaScript en un solo archivo).

## Estado actual

Esta versión está publicada como artefacto de Claude y usa sus servicios para compartir pedidos, guardar fotos y descargar el PDF (`claude.use("db")`, `"assets"` y `"downloads"`). Abierta fuera de Claude, guarda los pedidos solo en el navegador del dispositivo, y los botones de fotos y PDF no aparecen.

Siguiente paso previsto: versión independiente de Claude (instalable en el móvil, funciona sin cobertura y comparte el PDF por WhatsApp) publicada en GitHub Pages.
