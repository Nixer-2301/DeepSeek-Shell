const assert = require('assert');
const fs = require('fs');
const vm = require('vm');

class TextArea {
  constructor() { this._value = ''; }
  get value() { return this._value; }
  set value(value) { this._value = String(value); }
  focus() {}
  dispatchEvent() { return true; }
  getBoundingClientRect() { return {width: 320, height: 80}; }
  closest() { return null; }
}
class Input extends TextArea {}

async function main() {
  let clock = 0, nextTimer = 0;
  const timers = [];
  const logs = [];
  const editor = new TextArea();
  const send = {disabled: false, classList: {contains: () => false}, clicks: 0, click() { this.clicks++; },
    getBoundingClientRect() { return {width: 44, height: 44}; }};
  editor.parentElement = {querySelectorAll: () => [send], parentElement: null};
  let nodes = [{innerText: '[skill:list]'}], observe = () => {};
  const trace = (msg, data, hypothesisId) => {
    const entry = {sessionId: 'shell-ime-skill-command-485e36', msg, data, hypothesisId};
    logs.push(fetch('http://localhost:8787/log', {method: 'POST', body: JSON.stringify(entry)}).catch(() => {}));
  };
  const context = {
    console, JSON, Math, WeakMap, Map,
    Date: class extends Date { static now() { return clock; } },
    HTMLTextAreaElement: TextArea, HTMLInputElement: Input,
    InputEvent: class { constructor(type) { this.type = type; } },
    Event: class { constructor(type) { this.type = type; } },
    KeyboardEvent: class { constructor(type) { this.type = type; } },
    MutationObserver: class { constructor(callback) { observe = callback; } observe() {} },
    getComputedStyle: () => ({display: 'block', visibility: 'visible'}),
    setTimeout(fn, delay) { const id = ++nextTimer; timers.push({id, at: clock + delay, fn}); return id; },
    clearTimeout(id) { const index = timers.findIndex(timer => timer.id === id); if (index >= 0) timers.splice(index, 1); },
    debugLog: trace,
    document: {
      readyState: 'complete', body: {},
      querySelectorAll(selector) {
        if (selector.startsWith('.ds-assistant')) return nodes;
        if (selector.startsWith('textarea')) return [editor];
        if (selector.startsWith('button[type="submit"]')) return [send];
        if (selector === 'button,[role="button"]') return [];
        return [];
      },
    },
    window: {ShellSkills: {prompt: () => 'protocol', list: () => '[]', read: () => '{}'},
      ShellHost: {load: async () => ({}), resolvePrompt: async () => ({}), notice() {}}},
  };
  context.window.window = context.window;
  if (process.env.FORCE_OFFICIAL_MODE === '1') context.window.__shellOfficial = true;
  if (process.env.FORCE_API_MODE === '1') context.window.__shellAdapter = true;
  trace('mode', {official: !!context.window.__shellOfficial, api: !!context.window.__shellAdapter}, 'H1');
  let runtime = fs.readFileSync('offline-src-1.1.0/assets/skill-runtime.js', 'utf8');
  runtime = runtime.replace('function claim(text,calls,responseKey=', "function claim(text,calls,responseKey=");
  runtime = runtime.replace('if(!responseKey)return !directRecent.has(fingerprint);',
    "if(!responseKey){debugLog('claim-dom',{time:now,fingerprint,seen:directRecent.has(fingerprint)},'H1,H2');return !directRecent.has(fingerprint);}");
  runtime = runtime.replace('function execute(node,text,calls){',
    "function execute(node,text,calls){debugLog('execute',{time:Date.now(),text},'H1,H3');");
  runtime = runtime.replace('function handle(text,key=', "function handle(text,key=");
  vm.createContext(context);
  vm.runInContext(runtime, context, {filename: 'skill-runtime.js'});
  async function advance(to) {
    for (;;) {
      timers.sort((a, b) => a.at - b.at);
      if (!timers.length || timers[0].at > to) break;
      const timer = timers.shift();
      clock = timer.at;
      timer.fn();
      await Promise.resolve();
      await Promise.resolve();
    }
    clock = to;
  }
  await advance(2300);
  trace('first-scan', {clicks: send.clicks}, 'H1');
  assert.strictEqual(send.clicks, 1, 'initial assistant message should dispatch once');
  nodes = [{innerText: '[skill:list]'}];
  await advance(33000);
  observe();
  await advance(36000);
  await Promise.all(logs);
  const expected = process.env.EXPECT_DUPLICATE === '1' ? 2 : 1;
  assert.strictEqual(send.clicks, expected, 'scroll remount must not resend a handled instruction');
  console.log(JSON.stringify({sent: send.clicks, expected, phase: process.env.EXPECT_DUPLICATE === '1' ? 'before' : 'after'}));
}
main().catch(error => { console.error(error); process.exitCode = 1; });
