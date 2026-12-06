const assert = require('assert');
const fs = require('fs');
const path = require('path');
const vm = require('vm');
const P = require('../stable-src-1.1.9/assets/protocol.js');

async function main() {
  const sessions = new P.Sessions();
  const session = sessions.create('api');
  const run = sessions.begin(session.id, 'api', 'hello', null, '', []);
  run.answer.fragments = P.fragments('saved answer', 'saved reasoning');
  run.answer.status = 'FINISHED';
  let upstreamCalls = 0;
  const host = {
    load: async () => ({connection: 'api', data: sessions.data}),
    save: async () => {},
    stream: () => { upstreamCalls++; },
    cancel: () => {},
  };
  const location = new URL('http://localhost/api.html');
  const window = {ShellProtocol: P, ShellHost: host, ShellNative: {},
    fetch: async () => { throw Error('unexpected network request'); }};
  window.window = window; window.self = window;
  const document = {readyState: 'loading', addEventListener() {}};
  const context = {window, self: window, navigator: {sendBeacon: () => false}, document, location, URL, Response, ReadableStream,
    TextEncoder, AbortController, EventTarget, Event, setTimeout, clearTimeout,
    setInterval, clearInterval, performance, crypto: require('crypto').webcrypto,
    MutationObserver: class { observe() {} }, requestAnimationFrame: callback => callback()};
  vm.createContext(context);
  vm.runInContext(fs.readFileSync(path.join(__dirname, '../stable-src-1.1.9/assets/adapter.js'), 'utf8'), context);
  const response = await window.fetch('/api/v0/chat/resume_stream?chat_session_id=' +
    encodeURIComponent(session.id) + '&response_message_id=' + run.assistantId);
  const body = await response.text();
  assert.match(body, /saved answer/);
  assert.match(body, /event: finish/);
  assert.match(body, /event: close/);
  const missing = await window.fetch('/api/v0/chat/resume_stream?chat_session_id=' +
    encodeURIComponent(session.id) + '&response_message_id=missing');
  await assert.rejects(missing.text(), /从对话列表重新打开这段对话.*核对聊天记录/);
  assert.strictEqual(upstreamCalls, 0, 'resuming saved output must not call the model again');
  console.log('api-resume: saved answer recovered without duplicate upstream request');
}

main().catch(error => { console.error(error); process.exitCode = 1; });
