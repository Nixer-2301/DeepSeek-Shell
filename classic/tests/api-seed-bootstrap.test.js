const assert = require('assert');
const fs = require('fs');
const path = require('path');
const vm = require('vm');

const sessionId = 'shell-api-seed-not-ready-596032';
const runId = process.env.DEBUG_RUN || 'pre-fix';
async function trace(msg, data, hypothesisId) {
  await fetch('http://localhost:8787/log', {
    method: 'POST',
    body: JSON.stringify({sessionId, msg, data: {...data, runId}, hypothesisId,
      loc: 'tests/api-seed-bootstrap.test.js'}),
  }).catch(() => {});
}

async function main() {
  const asset = name => fs.readFileSync(path.join(__dirname, '..', 'stable-src-1.1.9', 'assets', name), 'utf8');
  const messages = [];
  const native = {
    onmessage: null,
    postMessage(raw) {
      const request = JSON.parse(raw);
      messages.push(request.action);
      const result = {
        'chat-features': JSON.stringify({memoryEnabled:true,structuredReplies:true}),
        'skill-prompt': '客户端命令说明',
        'memory-snapshot': JSON.stringify({revision: 7, text: '# 记忆\n本机数据'}),
      }[request.action];
      queueMicrotask(() => this.onmessage({data: JSON.stringify({
        id: request.id, type: 'end', result: result ?? '{}',
      })}));
    },
  };
  const window = {ShellNative: native};
  window.window = window;
  const context = {window, ShellNative: native, crypto: require('crypto').webcrypto,
    setTimeout, clearTimeout, document: {readyState: 'loading', addEventListener() {}},
    TextEncoder, console};
  vm.createContext(context);
  vm.runInContext(asset('bridge.js'), context);
  await trace('bridge-ready', {host: !!window.ShellHost, skills: !!window.ShellSkills,
    memory: !!window.ShellMemory, seedGlobal: typeof window.__shellSeedFiles,
    seedHost: typeof window.ShellHost?.seedFiles}, 'H1,H2');
  assert.ok(window.ShellHost && window.ShellSkills && window.ShellMemory);
  assert.strictEqual(typeof window.__shellSeedFiles, 'undefined');
  assert.strictEqual(typeof window.ShellHost.seedFiles, 'function',
    'API first-turn files need a bridge-level source before skill-runtime.js initializes');
  const flags=await window.ShellHost.featureState();
  assert.equal(flags.structuredReplies,true);
  const files = await window.ShellHost.seedFiles();
  await trace('bridge-seed-files', {names: files.map(file => file.name),
    revision: files[1].revision, actions: messages}, 'H2,H3');
  assert.deepStrictEqual(Array.from(files, file => file.name),
    ['Shell-命令说明.txt', '记忆.txt']);
  assert.strictEqual(files[0].content, '客户端命令说明');
  assert.strictEqual(files[1].revision, 7);
}
main().catch(error => { console.error(error); process.exitCode = 1; });
