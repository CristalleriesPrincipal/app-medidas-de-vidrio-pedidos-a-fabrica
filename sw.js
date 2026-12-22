// Guarda la app en el móvil para que funcione sin cobertura.
// Sube VERSION cada vez que cambie index.html para que los móviles se actualicen antes.
const VERSION = 'v5';
const CACHE = 'medidas-vidrio-' + VERSION;
const SHELL = ['./', 'index.html', 'manifest.json', 'vendor/jspdf.umd.min.js',
  'icons/icon-192.png', 'icons/icon-512.png', 'icons/apple-touch-icon.png'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(SHELL)).then(() => self.skipWaiting()));
});

self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(ks => Promise.all(ks.filter(k => k.startsWith('medidas-vidrio-') && k !== CACHE).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});

self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  const own = url.origin === location.origin;
  const fonts = url.hostname === 'fonts.googleapis.com' || url.hostname === 'fonts.gstatic.com';
  if (!own && !fonts) return;
  // La página: primero la red (para recibir cambios), si no hay cobertura la copia guardada.
  if (req.mode === 'navigate') {
    e.respondWith(fetch(req).then(r => { const c = r.clone(); caches.open(CACHE).then(k => k.put('index.html', c)); return r; })
      .catch(() => caches.match('index.html')));
    return;
  }
  // El resto: la copia guardada al momento y se actualiza por detrás.
  e.respondWith(caches.open(CACHE).then(async k => {
    const hit = await k.match(req);
    const net = fetch(req).then(r => { if (r.ok || r.type === 'opaque') k.put(req, r.clone()); return r; }).catch(() => hit);
    return hit || net;
  }));
});
