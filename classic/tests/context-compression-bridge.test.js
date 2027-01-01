const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');

const source = fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/gecko-extension/page.js'), 'utf8');

function page(origin) {
  let listener, result, calls = 0;
  const window = {
    postMessage(message, target) {
      assert.equal(target, origin);
      assert.equal(message.type, 'control-result');
      result = JSON.parse(message.payload);
    },
    addEventListener(name, handler) { if (name === 'message') listener = handler; },
    __shellArmContextCompact() { calls++; return true; },
  };
  window.top = window;
  vm.runInNewContext(source, {window, location: {origin}});
  return {
    calls: () => calls,
    async send(command, state = 'ready', tokens = 200000, threshold = 200000) {
      result = undefined;
      window.__shellCompactStatus = () => ({state, tokens, threshold});
      await listener({source: window, origin, data: {
        channel: 'shell-native-v1', type: 'control', id: 'test', command,
        value: {code: 'window.__shellArmContextCompact()'},
      }});
      return result;
    },
  };
}

(async () => {
  const arm = 'context-compress-arm', read = 'context-compress-status';
  const api = page('http://127.0.0.1:40123');
  assert.deepEqual(await api.send(read), {state: 'ready', tokens: 200000, threshold: 200000, armed: false});
  for (const state of ['short', 'empty', 'busy', 'queued', 'nothing', 'loading']) {
    assert.equal((await api.send(arm, state)).armed, false);
  }
  for (const tokens of [199999, 200000.5, '200000', -1]) {
    assert.equal((await api.send(arm, 'ready', tokens)).armed, false);
  }
  assert.equal((await api.send(arm, 'ready', 200000, 0)).armed, false);
  assert.equal(await api.send('context-compress-eval'), undefined);
  assert.equal(api.calls(), 0);
  assert.equal((await api.send(arm)).armed, true);
  assert.equal((await api.send(arm, 'ready', 200001)).armed, true);
  assert.equal(api.calls(), 2);
  for (const origin of ['https://chat.deepseek.com', 'http://127.0.0.1.invalid:8080']) {
    const other = page(origin);
    assert.equal(await other.send(read), null);
    assert.equal(await other.send(arm), null);
    assert.equal(other.calls(), 0);
  }
  console.log('Context compression bridge passed');
})().catch(error => { console.error(error); process.exitCode = 1; });
