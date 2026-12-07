const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const {webcrypto: crypto} = require('node:crypto');
const bridge = fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/bridge.js'), 'utf8');
const official = 'https://chat.deepseek.com';

function boot(origin) {
  let receive, options;
  const messages = [];
  const ShellNative = {postMessage: raw => messages.push(JSON.parse(raw))};
  class PerformanceObserver {
    constructor(callback) {
      receive = entries => callback({getEntries: () => entries});
    }
    observe(value) { options = {...value}; }
  }
  const window = {location: new URL(origin + '/a/chat'), ShellNative};
  vm.runInNewContext(bridge, {window, ShellNative, PerformanceObserver, crypto});
  return {receive, options, messages};
}

const page = boot(official);
assert.deepEqual(page.options, {type: 'resource', buffered: true});
assert.equal(boot('http://127.0.0.1:8080').receive, undefined);
const entry = (path, attrs = {}) => ({
  name: official + path, initiatorType: 'fetch', requestStart: 30, responseStart: 150.6,
  transferSize: 500, workerStart: 0, responseStatus: 200, ...attrs
});
page.receive([
  entry('/api/v0/chat/history_messages?chat_session_id=private-example'),
  entry('/api/v0/users/settings', {initiatorType: 'xmlhttprequest', responseStart: 95, responseStatus: undefined}),
  entry('/api/v0/users/settings', {transferSize: 0}),
  entry('/api/v0/users/settings', {workerStart: 1}),
  entry('/api/v0/users/settings', {responseStatus: 429}),
  entry('/api/v0/users/settings', {responseStart: 0}),
  entry('/api/v0/users/settings', {requestStart: 0}),
  entry('/api/v0/users/settings', {initiatorType: 'img'}),
  entry('/api/v0/users/settings', {name: 'https://example.test/api/v0/users/settings'}),
  entry('/api/v0/chat/completion'),
  entry('/api/v0/chat/resume_stream?unused=example'),
  entry('/api/v0/chat_session/create', {fetchStart: 15, responseStart: 48}),
  entry('/assets/main.js')
]);
assert.equal(page.messages.length, 1);
const {id, ...payload} = page.messages[0];
assert.ok(id);
assert.deepEqual(payload, {action: 'official-latency-observation', samples: [121, 65, 33]});
page.receive(Array.from({length: 40}, (_, i) => entry('/api/v0/users/current', {responseStart: 31 + i})));
assert.deepEqual(page.messages[1].samples, Array.from({length: 30}, (_, i) => i + 11));
console.log('bridge-official-latency: buffered timing, origin and cache filtering, numeric-only payload, and sample cap passed');
