const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');

const source = fs.readFileSync('stable-src-1.1.9/assets/gecko-extension/page.js', 'utf8');
const origin = 'https://chat.deepseek.com';

async function probe({token, response, pageOrigin = origin, alerts = []}) {
  const sent = [], requests = [];
  let listener;
  const window = {
    postMessage: (data, target) => sent.push({data, target}),
    addEventListener: (event, fn) => { if (event === 'message') listener = fn; },
  };
  window.top = window;
  vm.runInNewContext(source, {
    window, location: {origin: pageOrigin}, AbortController, setTimeout, clearTimeout,
    localStorage: {getItem: key => key === 'userToken' ? token ?? null : null},
    document: {querySelectorAll: () => alerts.map(innerText => ({innerText, getClientRects: () => [1]}))},
    fetch: async (url, options) => {
      requests.push({url, options});
      if (response instanceof Error) throw response;
      return response;
    },
  });
  await listener({source: window, origin: pageOrigin, data: {
    channel: 'shell-native-v1', type: 'control', id: 'probe', command: 'onboarding-login-status',
  }});
  if (sent.length) {
    assert.equal(sent[0].target, origin);
    assert.equal(sent[0].data.id, 'probe');
    assert.equal(sent[0].data.type, 'control-result');
  }
  return {result: sent.length ? JSON.parse(sent[0].data.payload) : null, requests};
}

const account = user => ({ok: true, status: 200, json: async () => ({
  code: 0, data: {biz_code: 0, biz_data: {user}},
})});

(async () => {
  const token = '{"value":"test-token"}';
  const absent = await probe({});
  assert.equal(absent.result.state, 'waiting');
  assert.equal(absent.requests.length, 0);
  const apiPage = await probe({token, pageOrigin: 'http://127.0.0.1:1234'});
  assert.equal(apiPage.result, null);
  assert.equal(apiPage.requests.length, 0);
  const ready = await probe({token, response: account({id: 'a', display_name: 'User'})});
  assert.equal(ready.result.authenticated, true);
  assert.equal(ready.result.muted, false);
  assert.equal(ready.result.username, 'User');
  assert.equal(ready.requests.length, 1);
  assert.equal(ready.requests[0].url, '/api/v0/users/current');
  assert.equal(ready.requests[0].options.method, 'GET');
  assert.equal(ready.requests[0].options.credentials, 'same-origin');
  assert.equal(ready.requests[0].options.redirect, 'error');
  assert(!JSON.stringify(ready.result).includes('test-token'));
  const muted = await probe({token, response: account({id: 'a', chat: {can_send_message: false}})});
  assert.equal(muted.result.muted, true);
  const mutedNotice = await probe({token, response: account({id: 'a'}), alerts: ['当前账号无法发言']});
  assert.equal(mutedNotice.result.notice, '当前账号无法发言');
  const unidentified = await probe({token, response: account({display_name: 'User'})});
  assert.equal(unidentified.result.authenticated, false);
  const rejected = await probe({token, response: {ok: false, status: 401}});
  assert.equal(rejected.result.state, 'waiting');
  const offline = await probe({token, response: new Error('offline')});
  assert.equal(offline.result.state, 'unavailable');
  console.log('Gecko onboarding login probe: 8 cases passed');
})().catch(error => { console.error(error); process.exitCode = 1; });
