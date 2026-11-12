const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const source=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8');
const tick=()=>new Promise(resolve=>setImmediate(resolve));
const call=(name,args={},id='fixture-call')=>({id,type:'function',function:{name,arguments:JSON.stringify(args)}});
const reply=(callback,text)=>{callback({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content:text},finish_reason:'stop'}]})+'\n\n'});callback({type:'end'});};
const observed=[];
function install(a,session='fixture'){
 const nodes=new Map(),timers=new Map(),nativeErrors=[];let now=100000,sequence=0;
 a.host.toolRunError=async text=>{nativeErrors.push(text);};
 a.context.Date=class extends Date {static now(){return now;}};
 a.context.setTimeout=(fn,delay=0)=>{const id=++sequence;timers.set(id,{fn,at:now+delay});return id;};
 a.context.clearTimeout=id=>timers.delete(id);
 const document=a.context.document;
 document.getElementById=id=>nodes.get(id)||null;document.querySelectorAll=()=>[];
 document.createElement=tag=>({tagName:tag,style:{},attributes:{},textContent:'',setAttribute(key,value){this.attributes[key]=String(value);},getAttribute(key){return this.attributes[key];},append(){},remove(){nodes.delete(this.id);}});
 a.window.ShellSkills={prompt:async()=>'',list:async()=>'[]',read:async()=>JSON.stringify({ok:false,error:'fixture 工具权限不足'})};
 vm.runInContext(source,a.context);
 document.body={append(node){nodes.set(node.id,node);}};
 const agent=a.window.ShellToolsAgent;agent.setView(session,[]);
 return Object.assign(a,{agent,nativeErrors,status:()=>nodes.get('shell-tool-status')?.textContent||'',async advance(ms=80){now+=ms;await tick();for(let n=0;n<30;n++){const due=[...timers].filter(([,t])=>t.at<=now);if(!due.length)break;for(const [id,t]of due){timers.delete(id);t.fn();}await tick();}},session});
}
async function trace(name,text){observed.push({name,status:text});await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'dev145-tool-error-visibility-eb4333',hypothesisId:name,msg:'tool-error-status',data:{text}})}).catch(()=>{});}
async function apiFailure(){
 const a=install(environment());let callback,requests=0;
 a.host.stream=(id,messages,cb)=>{requests++;callback=cb;};
 const message={message_id:22,fragments:[]},origin={message_id:21,content:'读取技能',attachment_ids:[]};
 const request={session:'fixture',message,decoder:{text:'',tools:[call('skill_read',{id:'fixture'})]},messages:[],conversation:'api|fixture',save:async()=>{},origin};
 const pending=a.agent.apiTurn(request);await tick();await a.advance();const during=a.status();await trace('H1-api-tool-failed',during);
 reply(callback,'工具未完成，请检查权限。');await pending;await a.advance();const after=a.status();await trace('H1-api-answer-completed',after);
 assert(during.includes('fixture 工具权限不足'),'API failure must be visible before the final model reply');
 assert(after.includes('fixture 工具权限不足'),'final answer must not immediately erase the error status');
 assert.deepEqual(a.nativeErrors,['fixture 工具权限不足'],'send accepted new error to existing native run only once');
 await a.advance(7000);assert.equal(a.status(),'','completed error status must expire');
 a.agent.setView('fixture',[message]);a.agent.register(message.shell_tools);await a.advance();assert.equal(a.status(),'','history/register must not replay expired errors');
 assert.equal(a.nativeErrors.length,1,'replayed history cannot emit a native error');
 assert.equal(requests,1);
 const b=install(environment());b.host.stream=(id,m,cb)=>queueMicrotask(()=>reply(cb,'已说明'));
 const m={message_id:32,fragments:[]};await b.agent.apiTurn({...request,message:m});await b.advance();assert(b.status().includes('权限不足'));
 b.agent.setView('different',[]);await b.advance();assert.equal(b.status(),'','errors belong only to the original visible session');b.agent.setView('fixture',[m]);await b.advance();assert.equal(b.status(),'','returning to history must not reopen a prior error');
}
async function terminalFailure(){
 const a=install(environment());a.host.stream=(id,m,cb)=>queueMicrotask(()=>cb({type:'error',message:'fixture HTTP 503'}));
 const message={message_id:22,fragments:[]};await a.agent.apiTurn({session:'fixture',message,decoder:{text:'',tools:[call('skill_list')]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'列出技能',attachment_ids:[]}});await a.advance();await trace('H2-api-final-failed',a.status());
 assert(a.status().includes('fixture HTTP 503'),'failed final stream must show its reason directly');
}
async function webFailure(name){
 const a=install(environment());a.host.webSearch=async()=>{throw Error('fixture search HTTP 429');};a.host.webFetch=async()=>{throw Error('fixture fetch HTTP 503');};a.host.stream=(id,m,cb)=>queueMicrotask(()=>reply(cb,'已解释工具失败'));
 const message={message_id:22,fragments:[]};await a.agent.webTurn({session:'fixture',message,decoder:{text:'',reasoning:'',tools:[call(name,name==='search'?{query:'q'}:{url:'https://example.com'})]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'检索资料',attachment_ids:[]},onSnapshot(){}});await a.advance();await trace('H3-web-'+name+'-failed',a.status());
 assert(a.status().includes('fixture '+name+' HTTP'),'search/fetch errors must be visible outside their details panel');
}
async function websiteFailure(finalFails=false){
 let sent=0;const a=install(environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);if(new URL(req.url).pathname!=='/api/v0/chat/completion')return null;
  sent++;if(finalFails&&sent===2)return new Response('fixture offline',{status:503});const id=sent*2+2,text=sent===1?'<tool_use>\n{"tool":"calculate","arguments":{"expression":"1+1"}}\n</tool_use>':'<final_answer>已说明失败。</final_answer>';
  return new Response(P.frame('ready',{request_message_id:id-1,response_message_id:id})+P.frame('delta',{v:{response:{message_id:id,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)}}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }}));a.config.data={schema:1,records:{},prompts:{},preinjections:{}};a.host.localTool=async()=>{throw Error('fixture 工具权限不足');};
 await a.send('计算 1+1',2);await a.advance();await trace('H4-website-'+(finalFails?'final':'tool')+'-failed',a.status());
 assert.equal(sent,2);assert(a.status().includes(finalFails?'工具确认请求未成功':'fixture 工具权限不足'),'website failure must show directly');
}
async function cancellation(){
 for(const cancelled of [true,false]){
  const a=install(environment()),controller=new AbortController();let cb;
  a.window.ShellSkills.read=async()=>JSON.stringify(cancelled?{ok:true,content:'fixture'}:{ok:false,error:'用户未同意，本次工具未执行'});
  a.host.stream=(id,m,callback)=>{cb=callback;if(!cancelled)queueMicrotask(()=>reply(callback,'操作已取消'));};
  const pending=a.agent.apiTurn({session:'fixture',message:{message_id:22,fragments:[]},decoder:{text:'',tools:[call('skill_read',{id:'fixture'})]},messages:[],conversation:'api|fixture',signal:controller.signal,save:async()=>{},origin:{message_id:21,content:'取消测试',attachment_ids:[]}});
  await tick();if(cancelled){assert(cb);controller.abort();}await pending;await a.advance();assert.equal(a.status(),'','user cancellation/decline must not be labelled a tool error');assert.equal(a.nativeErrors.length,0,'cancellation is not a native error');
 }
}
async function parallelFailures(){
 const a=install(environment());let callback;a.host.stream=(id,m,cb)=>{callback=cb;};
 a.window.ShellSkills.read=async()=>JSON.stringify({ok:false,error:'<b>fixture denied</b>'});
 const request={session:'fixture',message:{message_id:22,fragments:[]},decoder:{text:'',tools:[call('skill_read',{id:'first'},'one'),call('skill_read',{id:'second'},'two')]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'并行读取',attachment_ids:[]}};
 const pending=a.agent.apiTurn(request);await tick();await a.advance();assert.equal(a.status(),'工具调用失败：<b>fixture denied</b>','same parallel error is shown once and rendered as literal text');assert.deepEqual(a.nativeErrors,['<b>fixture denied</b>'],'parallel errors are deduplicated at native bridge too');
 await a.advance(2000);reply(callback,'已说明');await pending;await a.advance(4600);assert.equal(a.status(),'','completion does not restart the same error timeout');
 const stopped=install(environment()),controller=new AbortController();let started=false;
 stopped.host.webSearch=async(q,o,signal)=>{started=true;return new Promise((resolve,reject)=>signal.addEventListener('abort',()=>reject(new DOMException('Stopped','AbortError')),{once:true}));};
 const web=stopped.agent.webTurn({session:'fixture',message:{message_id:22,fragments:[]},decoder:{text:'',tools:[call('search',{query:'q'})]},messages:[],conversation:'api|fixture',signal:controller.signal,save:async()=>{},origin:{message_id:21,content:'停止检索',attachment_ids:[]},onSnapshot(){}});await tick();assert(started);controller.abort();await web;await stopped.advance();assert.equal(stopped.status(),'','aborted search is not a warning');
}
async function main(){const failures=[];for(const test of [apiFailure,terminalFailure,()=>webFailure('search'),()=>webFailure('fetch'),()=>websiteFailure(false),()=>websiteFailure(true),cancellation,parallelFailures])try{await test();}catch(error){failures.push(error);}
 console.log(JSON.stringify(observed));for(const error of failures)console.error(error.stack);assert.equal(failures.length,0,'all foreground tool error status cases must pass');console.log('tool error status: API/website/search/fetch/terminal errors, expiry, history, session isolation and cancellation passed');}
main().catch(error=>{console.error(error);process.exitCode=1;});
