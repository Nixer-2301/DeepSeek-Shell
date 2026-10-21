/* Preserve API-mode resource isolation, including images, iframes and beacons. */
(() => {
  'use strict';
  function loopbackOrigin(value) {
    try {
      if (typeof value !== 'string') return null;
      const url = new URL(value.startsWith('blob:') ? value.slice(5) : value);
      return url.protocol === 'http:' && url.hostname === '127.0.0.1' && !url.username && !url.password ? url.origin : null;
    } catch { return null; }
  }
  browser.webRequest.onBeforeRequest.addListener(details => {
    const sources = [details.documentUrl, details.originUrl, details.initiator, ...(details.frameAncestors || []).map(frame => frame.url)];
    const local = sources.map(loopbackOrigin).find(Boolean);
    if (!local) return {}; // Official-mode website keeps its normal network behavior.
    try {
      const target = new URL(details.url);
      return target.origin === local && !target.username && !target.password ? {} : {cancel: true};
    } catch { return {cancel: true}; }
  }, {urls: ['http://*/*', 'https://*/*']}, ['blocking']);
})();
