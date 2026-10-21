const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const {environment}=require('./prompt-turn-runtime.test.js');
const tick=()=>new Promise(r=>setImmediate(r));
async function main(){
 const a=environment(true);a.config.data={schema:1,records:{},prompts:{},preinjections:{}};let content='Native tool commands v1: calculate enabled',enabled=true;
 a.window.ShellSkills={prompt:async()=>content};a.host.localToolCatalog=async()=>({ok:true,tools:[{name:'calculate',enabled}]});
 await a.send('保持这条原文',2);for(let i=0;i<10;i++)await tick();assert.equal(a.calls.at(-1).body.prompt,'保持这条原文');assert.equal(a.uploads.length,1);assert.equal(a.uploads[0].file_name,'Shell-本地工具说明.txt');assert.equal(a.uploads[0].content,content);assert(Object.keys(a.saved.commandRevisions).length);
 await a.send('下一条',4);assert.equal(a.uploads.length,1,'unchanged commands must not be uploaded again');
 content='Native tool commands v2: calculate and get_time_info enabled';await a.send('工具开关改变后',4);for(let i=0;i<10;i++)await tick();assert.equal(a.uploads.length,2);assert.equal(a.calls.at(-1).body.prompt,'工具开关改变后');
 enabled=false;await a.send('全部关闭后',4);assert.equal(a.uploads.length,2,'disabled local tools must not add attachment traffic');
 const api=environment();api.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};api.host.localToolCatalog=async()=>({ok:true,tools:[{name:'calculate',enabled:true},{name:'sms_send',enabled:false}]});vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),api.context);await api.send('当前开启的是哪些工具');const state=api.calls.at(-1).messages.find(m=>m.role==='system'&&m.content.startsWith('本次请求重新读取'));assert(state);assert(state.content.includes('calculate'));assert(!state.content.includes('sms_send'));
 console.log('local tool state: official existing-chat command attachment, hash dedup, changed state refresh, disabled no-upload, immutable user message and fresh API permissions passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
