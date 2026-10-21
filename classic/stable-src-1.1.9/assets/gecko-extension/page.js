/* Page-world transport. No native API keys or account credentials are injected. */
(() => {
  'use strict';
  if (window !== window.top || window.ShellNative) return;
  const origin = location.origin, send = window.postMessage.bind(window);
  let connected = true;
  const native = {onmessage: null, postMessage(payload) {
    if (!connected) throw Error('本机通道已断开，请重新打开页面');
    if (typeof payload !== 'string' || payload.length > 16000000) throw Error('本机请求过大');
    send({channel: 'shell-page-v1', type: 'request', payload}, origin);
  }};
  Object.defineProperty(window, 'ShellNative', {value: native, configurable: false, writable: false});
  window.addEventListener('message', event => {
    if (event.source !== window || event.origin !== origin || event.data?.channel !== 'shell-native-v1') return;
    const value = event.data;
    if (value.type === 'reply') { native.onmessage?.({data: value.payload}); return; }
    if (value.type === 'disconnected') { connected = false; return; }
    if (value.type !== 'control' || typeof value.id !== 'string') return;
    let result = null;
    // Fixed operations only: the native UI never exposes a page-code execution API.
    if (value.command === 'busy') result = Boolean(window.__shellAdapter?.status().active || window.__shellOfficialBusy?.());
    else if (value.command === 'appearance') window.__shellAppearance?.(value.value);
    else if (value.command === 'beauty-open') window.__shellOpenBeauty?.();
    else if (value.command === 'one-shot-arm') result = Boolean(window.__shellArmOneShot?.());
    else if (value.command === 'context-compress-arm') result = Boolean(window.__shellArmContextCompact?.());
    else if (value.command === 'status') {
      const rect = node => { if (!node) return null; const r = node.getBoundingClientRect(); return [r.x, r.y, r.width, r.height]; };
      const file = document.querySelector('input[type=file]'), previous = file?.previousElementSibling;
      result = {bridge: Boolean(window.ShellHost), official: Boolean(window.__shellOfficial), adapter: window.__shellAdapter?.status() || null, ready: document.readyState,
        rendered: [...document.querySelectorAll('#root textarea,#root input,#root button,#root [role=button]')].some(node => { const r = node.getBoundingClientRect(); return r.width > 0 && r.height > 0 && getComputedStyle(node).visibility !== 'hidden'; }),
        viewportWidth: innerWidth, composer: rect(document.querySelector('textarea')),
        send: rect(document.querySelector('[role=button].ds-button--primary.ds-button--circle:not(.ds-button--disabled)')),
        attach: rect(previous?.matches('[role=button]') ? previous : previous?.querySelector('[role=button]') || previous)};
    }
    else return;
    send({channel: 'shell-page-v1', type: 'control-result', id: value.id, payload: JSON.stringify(result)}, origin);
  });
})();
