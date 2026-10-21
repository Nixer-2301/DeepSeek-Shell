const assert = require('assert');
const fs = require('fs');
const vm = require('vm');

class TextArea {
  constructor() {
    this._value = '';
    this.events = [];
  }
  get value() { return this._value; }
  set value(value) { this._value = String(value); }
    focus() {}
    dispatchEvent(event) { this.events.push(event.type); return true; }
    getBoundingClientRect() { return {width: 320, height: 80}; }
    closest() { return null; }
}

class Input extends TextArea {}

async function main() {
  const timers = [];
  const drain = async () => {
    for (let i = 0; i < 20; i++) {
      await Promise.resolve();
      await Promise.resolve();
      if (timers.length) timers.sort((a, b) => a.delay - b.delay).shift().fn();
    }
  };
  let busy = false;
  const editor = new TextArea();
  const decoy = new TextArea();
  const send = {
    disabled: false,
    classList: {contains: () => false},
    clicks: 0,
    click() { this.clicks += 1; },
    getBoundingClientRect() { return {width: 44, height: 44}; },
  };
  const stop = {
    textContent: 'stop generating',
    getAttribute: () => '',
    getBoundingClientRect: () => ({width: 44, height: 44}),
  };
  const prompt = 'SKILL PROTOCOL';
  const savedMemories = [];
  const skillId = '12345678-abcd-1234-abcd-123456789abc';
  const context = {
    console,
    Date,
    JSON,
    Math,
    TextEncoder,
    WeakMap,
    Map,
    HTMLTextAreaElement: TextArea,
    HTMLInputElement: Input,
    InputEvent: class { constructor(type) { this.type = type; } },
    Event: class { constructor(type) { this.type = type; } },
    KeyboardEvent: class { constructor(type) { this.type = type; } },
    MutationObserver: class { observe() {} },
    getComputedStyle: () => ({display: 'block', visibility: 'visible'}),
    clearTimeout: () => {},
    setTimeout(fn, delay) { timers.push({fn, delay}); return timers.length; },
    document: {
      readyState: 'loading',
      addEventListener() {},
      querySelectorAll(selector) {
        if (selector.startsWith('textarea')) return [editor, decoy];
        if (selector.startsWith('button[type="submit"]')) return [send];
        if (selector === 'button,[role="button"]') return busy ? [stop] : [];
        return [];
      },
    },
    window: {
      ShellSkills: {
        prompt: () => prompt,
        list: () => JSON.stringify([{id: skillId, name: 'Example', size: 12}]),
        read: (id, likes) => JSON.stringify({ok: true, id, name: 'Example', content: `level-${likes}`, truncated: false}),
      },
      ShellMemory: {
        snapshot: () => JSON.stringify({revision: savedMemories.length, text: '# 记忆\n' + savedMemories.join('\n')}),
        add: value => { savedMemories.push(value); return JSON.stringify({ok: true}); },
      },
      ShellHost: {
        load: async () => ({prompt: 'USER PROMPT', promptEnabled: false}),
        resolvePrompt: async () => ({content: 'RESOLVED'}),
        notice() {},
      },
    },
  };
  context.window.window = context.window;
  editor.parentElement = {querySelectorAll: () => [send], parentElement: null};
  decoy.parentElement = {querySelectorAll: () => [], parentElement: null};
  vm.createContext(context);
  const runtime = fs.readFileSync('offline-src-1.1.0/assets/skill-runtime.js', 'utf8');
  vm.runInContext(runtime, context, {filename: 'skill-runtime.js'});

  const parse = context.window.__shellSkillParse;
  assert.deepStrictEqual(Array.from(parse('[skill:list]'), value => value.type), ['list']);
  assert.strictEqual(parse(`[skill:read:{"id":"${skillId}","likes":2}]`)[0].likes, 2);
  assert.strictEqual(parse(`[skill:read:id=${skillId} likes=1]`)[0].id, skillId);
  assert.strictEqual(parse('ordinary answer').length, 0);
  assert.strictEqual(parse('You can write [skill:list] to inspect skills.').length, 0);
  assert.strictEqual(parse(`Example: [skill:read:{"id":"${skillId}","likes":1}]`).length, 0);

  const loaded = await context.window.ShellHost.load();
  assert.strictEqual(loaded.promptEnabled, true);
  assert.strictEqual(loaded.prompt, 'USER PROMPT');
  const resolved = await context.window.ShellHost.resolvePrompt();
  assert.strictEqual(resolved.content, 'RESOLVED');
  const files = await context.window.__shellSeedFiles();
  assert.strictEqual(files.length, 2);
  assert.strictEqual(files[0].content, prompt);
  assert.strictEqual(files[1].name, '记忆.txt');

  assert.strictEqual(context.window.__shellSkillHandle('[skill:list]', 'response-1'), true);
  await drain();
  assert.ok(editor.value.startsWith('[system]('));
  assert.strictEqual(decoy.value, '');
  assert.ok(editor.value.includes(skillId));
  assert.strictEqual(send.clicks, 1);
  assert.strictEqual(context.window.__shellSkillHandle('[skill:list]', 'response-1'), false);

  assert.strictEqual(context.window.__shellSkillHandle('[skill:list]', 'response-2'), true);
  await drain();
  assert.strictEqual(send.clicks, 2);

  assert.strictEqual(context.window.__shellSkillHandle(`[skill:read:{"id":"${skillId}","likes":2}]`, 'response-3'), true);
  await drain();
  assert.ok(editor.value.includes('level-2'));
  assert.strictEqual(send.clicks, 3);

  busy = true;
  const previousValue = editor.value;
  assert.strictEqual(context.window.__shellSkillHandle(`[skill:read:{"id":"${skillId}","likes":1}]`, 'response-4'), true);
  assert.strictEqual(editor.value, previousValue);
  busy = false;
  await drain();
  assert.ok(editor.value.includes('level-1'));
  assert.strictEqual(send.clicks, 4);
  assert.strictEqual(context.window.__shellSkillHandle('[memory:add:{"value":"喜欢清茶"}]', 'response-5'), true);
  await drain();
  assert.deepStrictEqual(savedMemories, ['喜欢清茶']);
  assert.strictEqual(send.clicks, 4, 'memory add must not send a separate system reply');
  assert.ok((await context.window.__shellMemorySnapshot()).content.includes('喜欢清茶'));
  console.log('skill-runtime: parser, prompt injection, dispatch, and deduplication passed');
}

main().catch(error => {
  console.error(error);
  process.exitCode = 1;
});
