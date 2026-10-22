const assert = require('assert');
const fs = require('fs');
const vm = require('vm');

function fixture(initial) {
  const root = {
    textContent: initial,
    replaceChildren(node) { this.textContent = node.textContent; },
  };
  let observer;
  const window = {};
  const document = {
    readyState: 'complete',
    documentElement: {},
    querySelectorAll() { return [root]; },
    createTextNode(text) { return {textContent: text}; },
  };
  const context = {
    window,
    document,
    MutationObserver: class { constructor(callback) { observer = callback; } observe() {} },
    setTimeout(callback) { callback(); return 1; },
    clearTimeout() {},
  };
  vm.createContext(context);
  vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/protocol-guard.js'), 'utf8'), context);
  return {root, refresh: () => observer()};
}

const blocked = fixture('<tool_step>准备执行</tool_step><tool_use>{"tool":"calculate","arguments":{"expression":"1+1"}}</tool_use>');
assert(!blocked.root.textContent.includes('<tool_'));
assert(blocked.root.textContent.includes('工具指令未执行'));

const final = fixture('<final_answer>这是正常回答。</final_answer>');
assert.strictEqual(final.root.textContent, '这是正常回答。');

const streaming = fixture('<tool_step>第一段</tool_step>');
streaming.root.textContent = '<tool_step>第二段</tool_step><tool_use>{</tool_use>';
streaming.refresh();
assert(!streaming.root.textContent.includes('<tool_'));
assert(streaming.root.textContent.includes('工具指令未执行'));

console.log('protocol guard: hides malformed/partial tool protocol, preserves final answer, and rescans streaming updates');
