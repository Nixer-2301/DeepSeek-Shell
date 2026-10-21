/* Runs only in the built-in extension's isolated, top-level context. */
(() => {
  'use strict';
  if (window !== window.top) return;
  const origin = location.origin;
  const port = browser.runtime.connectNative('shell');
  let connected = true;
  window.addEventListener('message', event => {
    if (!connected || event.source !== window || event.origin !== origin) return;
    const value = event.data;
    if (value?.channel !== 'shell-page-v1' || !['request', 'control-result'].includes(value.type)) return;
    if (value.type === 'request' && (typeof value.payload !== 'string' || value.payload.length > 16000000)) return;
    port.postMessage({type: value.type, payload: value.payload, id: value.id});
  });
  port.onMessage.addListener(value => window.postMessage({channel: 'shell-native-v1', ...value}, origin));
  port.onDisconnect.addListener(() => { connected = false; window.postMessage({channel: 'shell-native-v1', type: 'disconnected'}, origin); });
  window.addEventListener('pagehide', () => { connected = false; port.disconnect(); }, {once: true});
  // A restored bfcache document retains JS state but its native port is gone.
  // Reload to establish a fresh, document-bound channel before accepting input.
  window.addEventListener('pageshow', event => { if (event.persisted) location.reload(); });
})();
