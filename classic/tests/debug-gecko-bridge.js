// #region debug
const fs = require('fs');
const vm = require('vm');
const path = require('path');
const assert = require('assert');
const sessionId = 'dev3-seed-files-missing-ca166b';
const log = async (msg, data, hypothesisId, runId) => {
  await fetch('http://localhost:8787/log', {
    method: 'POST',
    body: JSON.stringify({sessionId, msg, data: {...data, runId}, hypothesisId, loc: 'tests/debug-gecko-bridge.js'}),
  });
};
// #endregion

async function main() {
  const root = path.join(__dirname, '..', 'offline-src-1.1.0', 'assets');
  const sent = [];
  const window = {
    ShellNative: {
      onmessage: null,
      postMessage(raw) {
        const request = JSON.parse(raw);
        sent.push(request);
        const values = {
          'skill-prompt': '命令说明',
          'skill-list': '[]',
          'memory-snapshot': '{"revision":3,"text":"# 记忆\\n已保存内容"}',
          'memory-add': '{"ok":true}',
        };
        queueMicrotask(() => this.onmessage?.({data: JSON.stringify({
          id: request.id, type: 'end', result: values[request.action] || '{}',
        })}));
      },
    },
    addEventListener() {},
  };
  window.window = window;
  const context = {
    window, ShellNative: window.ShellNative, crypto: require('crypto').webcrypto,
    document: {readyState: 'loading', addEventListener() {}},
    setTimeout, clearTimeout, TextEncoder, console,
  };
  vm.createContext(context);
  vm.runInContext(fs.readFileSync(path.join(root, 'bridge.js'), 'utf8'), context);
  await log('after bridge', {host: !!window.ShellHost, skills: !!window.ShellSkills, memory: !!window.ShellMemory}, 'H2', process.env.DEBUG_RUN || 'pre-fix');
  vm.runInContext(fs.readFileSync(path.join(root, 'skill-runtime.js'), 'utf8'), context);
  await log('after skill runtime', {runtime: !!window.__shellSkillRuntime, seedFiles: !!window.__shellSeedFiles}, 'H2,H3', process.env.DEBUG_RUN || 'pre-fix');
  if (process.env.DEBUG_RUN === 'post-fix') {
    assert.ok(window.ShellSkills && window.ShellMemory);
    assert.ok(window.__shellSeedFiles);
    const files = await window.__shellSeedFiles();
    await log('seed files', {names: files.map(file => file.name), revision: files[1].revision,
      commandsPresent: files[0].content === '命令说明', memoryPresent: files[1].content.includes('已保存内容')}, 'H2,H3', 'post-fix');
    assert.deepStrictEqual(Array.from(files, file => file.name), ['Shell-命令说明.txt', '记忆.txt']);
    assert.strictEqual(files[1].revision, 3);
    const P = require('../offline-src-1.1.0/assets/protocol.js');
    let sentNames=[];
    const preinjection=new P.Preinjection({},async()=>{});
    await preinjection.prepare('probe',{chat_session_id:'probe',parent_message_id:null,prompt:'用户消息',ref_file_ids:[]},{
      resolve:async()=>({content:'提示词'}),
      upload:async()=>({id:'prompt',file_name:P.seedFilenames[0]}),
      requiredFiles:P.seedFilenames.slice(1),
      extraFiles:()=>window.__shellSeedFiles(),
      uploadExtra:async extra=>({id:extra.name,file_name:extra.name}),
      seed:async(file,template,signal,headers,onReady,all)=>{sentNames=all.map(item=>item.file_name);await onReady({requestId:1,parent:2});return {requestId:1,parent:2};},
    });
    await log('three-file seed', {names:sentNames,count:sentNames.length}, 'H1,H3', 'post-fix');
    assert.deepStrictEqual(sentNames,Array.from(P.seedFilenames));
  }
}
main().catch(error => { console.error(error); process.exitCode = 1; });
