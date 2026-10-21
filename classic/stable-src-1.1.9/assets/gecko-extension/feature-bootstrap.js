/* Privileged background channel only. No page message can install code. Native
 * supplies a server-signed, build-hash-pinned bundle before navigation begins. */
(() => {
  'use strict';
  let registered, currentId, chain = Promise.resolve(), delay = 100;
  async function clear() { const previous = registered; registered = null; currentId = null; if (previous) await previous.unregister(); }
  function connect() {
    let port;
    try { port = browser.runtime.connectNative('shell_bootstrap'); } catch { setTimeout(connect, Math.min(delay *= 2, 5000)); return; }
    port.onMessage.addListener(value => {
      chain = chain.then(async () => {
        if (value.type === 'clear') { if (value.id === currentId) await clear(); return; }
        // Bundled chat presentation adds ~550KB. Keep a bounded native-only
        // channel; page messages still cannot install scripts or change origin.
        if (value.type !== 'install' || typeof value.id !== 'string' || typeof value.code !== 'string' || value.code.length > 1048576) return;
        if (value.origin !== 'https://chat.deepseek.com' && !/^http:\/\/127\.0\.0\.1:[1-9]\d{0,4}$/.test(value.origin)) return;
        await clear();
        registered = await browser.contentScripts.register({
          matches: [value.origin === 'https://chat.deepseek.com' ? value.origin + '/*' : 'http://127.0.0.1/*'],
          js: [{code: `if (window === window.top && location.origin === ${JSON.stringify(value.origin)}) {\n${value.code}\n}`}],
          world: 'MAIN', runAt: 'document_start', allFrames: false,
        });
        currentId = value.id; delay = 100; port.postMessage({id: value.id, ready: true});
      }).catch(() => { try { port.postMessage({id: value.id, failed: true}); } catch {} });
    });
    port.onDisconnect.addListener(() => { chain = chain.then(clear).catch(() => {}); setTimeout(connect, Math.min(delay *= 2, 5000)); });
  }
  connect();
})();
