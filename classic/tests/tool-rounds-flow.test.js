const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const runtime=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8');
const T=P.ToolProtocol,NOTICE='工具调用单轮最多5次，你还有一次机会，使用后请停止或下一轮继续';
const tick=()=>new Promise(r=>setImmediate(r)),wait=ms=>new Promise(r=>setTimeout(r,ms));
const call=(id,name='skill_list',args={})=>({id,type:'function',function:{name,arguments:JSON.stringify(args)}});
const emit=(cb,delta,finish_reason)=>cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta,finish_reason}]})+'\n\n'});
const instruction=request=>request.messages.at(-1).content;
const protocolOf=text=>JSON.parse(text.split('\n\n[Shell工具结果续接数据]\n')[1]);
function parser(){
 const tagged=T.parse('<tool_step>先列技能</tool_step>\n<tool_call>\n{"name":"skill_list","arguments":"{}"}\n</tool_call>');
 assert.equal(tagged.error,'');assert.equal(tagged.calls.length,1);assert.equal(tagged.calls[0].function.name,'skill_list');assert(tagged.hasTool&&tagged.hasProtocol);assert.equal(tagged.visible,'');
 assert(T.parse('<tool_ca').pending,'a streaming <tool_call> prefix stays hidden');
 assert.equal(T.parse('<final_answer>完成</final_answer>').final,'完成');
 assert(T.parse('<tool_call>[skill:list]</tool_use>').pending,'closing tag must match the opening alias');
 const fourth=T.continuation({message_id:1,content:'q'},[],{round:4});assert(fourth.includes(NOTICE));assert.equal(protocolOf(fourth).notice,NOTICE);assert.equal(protocolOf(fourth).response_protocol.final_only,false);
 const fifth=T.continuation({message_id:1,content:'q'},[],{round:5});assert(!fifth.includes(NOTICE));assert.equal(protocolOf(fifth).response_protocol.final_only,true);
 assert(!T.continuation({message_id:1,content:'q'},[],{round:3}).includes(NOTICE));
 assert.equal(T.halts([{ok:false,error:'找不到文件'}]),false,'an ordinary lookup failure lets the model decide the next step');
 assert.equal(T.halts([{ok:false,error:'用户未同意，本次工具未执行'}]),true);
 assert.equal(T.halts([{ok:false,error:'超时；操作未确认完成，可能已有部分效果，不会自动重试'}]),true);
}
// stop: request index (1-based) at which the model first answers instead of calling tools; Infinity = never.
async function apiRounds(stop){
 const a=environment(),requests=[];let count=0;
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{count++;return '[]';}};
 a.host.stream=(id,messages,cb)=>{requests.push({id,messages:P.copy(messages)});queueMicrotask(()=>{const n=requests.length;emit(cb,n<stop?{tool_calls:[{index:0,...call('round-'+n)}]}:{content:'已根据工具结果完成回答'},n<stop?'tool_calls':'stop');cb({type:'end'});});};
 vm.runInContext(runtime,a.context);
 const message={message_id:22,fragments:[]},origin={message_id:21,content:'连续调用工具',attachment_ids:[]};
 await a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',reasoning:'',tools:[call('initial')]},messages:[{role:'user',content:origin.content}],conversation:'api|fixture',save:async()=>{},origin});
 return {message,requests,count};
}
async function apiCap(){
 const done=await apiRounds(5);
 assert.equal(done.message.shell_tools.phase,'done');assert.equal(done.count,5);assert.equal(done.requests.length,5);
 assert(instruction(done.requests[3]).includes(NOTICE),'the 4th tool result carries the remaining-round notice');
 assert(!done.requests.slice(0,3).some(r=>instruction(r).includes(NOTICE)));
 assert.equal(protocolOf(instruction(done.requests[4])).response_protocol.final_only,true,'after the 5th round only a final answer is allowed');
 const retried=await apiRounds(6);
 assert.equal(retried.message.shell_tools.phase,'done');assert.equal(retried.count,5,'calls past the limit are never executed');assert.equal(retried.requests.length,6);
 const blocked=retried.message.tool_exchange.filter(m=>m.role==='tool').map(m=>JSON.parse(m.content)).at(-1);assert.equal(blocked.ok,false);assert.match(blocked.error,/上限/);
 const stubborn=await apiRounds(Infinity);
 assert.equal(stubborn.message.shell_tools.phase,'failed');assert.equal(stubborn.count,5);assert.equal(stubborn.requests.length,6);
}
async function apiFailureContinues(){
 for(const [error,halts] of [['fixture 找不到技能',false],['用户未同意，本次工具未执行',true]]){
  const a=environment(),requests=[];let reads=0,lists=0;
  a.window.ShellSkills={prompt:async()=>'',list:async()=>{lists++;return '[]';},read:async()=>{reads++;return JSON.stringify({ok:false,error});}};
  a.host.stream=(id,messages,cb)=>{requests.push(P.copy(messages));queueMicrotask(()=>{const n=requests.length;emit(cb,n===1?{tool_calls:[{index:0,...call('after-failure')}]}:{content:'已说明'},n===1?'tool_calls':'stop');cb({type:'end'});});};
  vm.runInContext(runtime,a.context);
  const message={message_id:22,fragments:[]};
  await a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',tools:[call('first','skill_read',{id:'missing'})]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'读取技能',attachment_ids:[]}});
  assert.equal(reads,1);
  if(halts){assert.equal(message.shell_tools.phase,'failed');assert.equal(lists,0,'a declined operation still ends the tool phase');}
  else{assert.equal(message.shell_tools.phase,'done');assert.equal(lists,1,'after an ordinary failure the model may call another tool');}
 }
}
function officialFixture(texts,extra={}){
 const requests=[];
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);if(new URL(req.url).pathname!=='/api/v0/chat/completion')return null;
  const body=await req.json();requests.push(body);const n=requests.length,id=n*2+2,text=texts[Math.min(n,texts.length)-1];
  return new Response(P.frame('ready',{request_message_id:id-1,response_message_id:id})+P.frame('delta',{v:{response:{message_id:id,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)}}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};
 Object.assign(a,{requests});return a;
}
async function officialMultiRound(){
 const b=officialFixture(['<tool_use>\n[skill:list]\n</tool_use>','<tool_call>\n{"tool":"memory_search","arguments":{"query":"fixture"}}\n</tool_call>','<final_answer>两轮工具都已完成，这是最终回答。</final_answer>']);
 let searches=0;b.window.ShellSkills={prompt:async()=>'',list:async()=>'[]'};b.window.ShellMemory={snapshot:async()=>JSON.stringify({revision:0,text:'# 记忆'}),search:async()=>{searches++;return JSON.stringify({ok:true,items:[]});}};
 vm.runInContext(runtime,b.context);
 const final=await b.send('分两轮完成',2),trace=Object.values(b.saved.toolTraces)[0];
 assert.equal(b.requests.length,3);assert.equal(searches,1,'<tool_call> in a later round is executed');assert.equal(trace.phase,'done',trace.error);
 assert(final.includes('两轮工具都已完成'));assert(!final.includes('<tool_call>'));
 assert.equal(b.requests[1].thinking_enabled,false);assert(!b.requests[2].prompt.includes(NOTICE));
}
async function officialCap(){
 const memory='<tool_use>\n{"tool":"memory_search","arguments":{"query":"fixture"}}\n</tool_use>';
 const a=officialFixture([memory,memory,memory,memory,memory,'<tool_use>\n[skill:read:{"id":"fixture","likes":2}]\n</tool_use>','<final_answer>已按上限停止工具调用。</final_answer>']);let lists=0;
 a.window.ShellSkills={prompt:async()=>'',list:async()=>'[]'};a.window.ShellMemory={snapshot:async()=>JSON.stringify({revision:0,text:'# 记忆'}),search:async()=>{lists++;return JSON.stringify({ok:true,items:[]});}};
 vm.runInContext(runtime,a.context);
 await a.send('一直调用',2);const record=Object.values(a.saved.toolTraces)[0];
 assert.equal(lists,5,'the sixth Skill request is not read after the round cap');assert.equal(a.requests.length,7,'1 visible + 5 tool continuations + 1 forced final');assert.equal(record.phase,'done');
 assert.equal(record.skillRequests,undefined,'the capped Skill request does not create a send button');
 assert(a.requests[4].prompt.includes(NOTICE),'4th continuation carries the notice');assert.equal(protocolOf(a.requests[5].prompt).response_protocol.final_only,true);
}
async function officialKeepalive(){
 const a=officialFixture(['<tool_use>\n[skill:list]\n</tool_use>','<final_answer>完成</final_answer>']);let release;
 a.window.ShellSkills={prompt:async()=>'',list:()=>new Promise(resolve=>{release=()=>resolve('[]');})};
 vm.runInContext(runtime,a.context);a.context.setInterval=(fn)=>setInterval(fn,5);
 const pending=a.send('慢工具',2);for(let i=0;i<100&&!release;i++)await tick();assert(release,'tool started');await wait(40);release();
 const wire=await pending;assert(wire.includes(': shell-keepalive'),'renderer receives keepalive comments while tools run');assert(wire.includes('完成'));
}
async function apiTransportAbort(){
 for(const hidden of [true,false]){
 const a=environment();let release,streams=0;a.context.document.hidden=hidden;
 a.window.ShellSkills={prompt:async()=>'',list:()=>new Promise(resolve=>{release=()=>resolve('[]');})};
 a.host.stream=(id,messages,cb)=>{streams++;queueMicrotask(()=>{if(streams===1)emit(cb,{tool_calls:[{index:0,...call('bg-1')}]},'tool_calls');else emit(cb,{content:'后台工具完成后的回答'},'stop');cb({type:'end'});});};
 vm.runInContext(runtime,a.context);
 const x=new a.window.XMLHttpRequest();x.open('POST','/api/v0/chat/completion');x.send(JSON.stringify({chat_session_id:a.s.id,parent_message_id:null,prompt:'后台执行',ref_file_ids:[]}));
 for(let i=0;i<200&&!release;i++)await tick();assert(release,'tool started');
 x.abort();await wait(hidden?1700:20);release();
 let answer;for(let i=0;i<200;i++){await tick();answer=a.saved.sessions[a.s.id].messages.find(m=>m.role==='ASSISTANT');if(answer?.shell_tools?.phase==='done'||answer?.shell_tools?.phase==='failed')break;}
 assert.equal(answer.shell_tools.phase,'done',(hidden?'a backgrounded page':'a quick reattach window')+' must not cancel running tools');assert.equal(streams,2);
 }
}
(async()=>{parser();await apiCap();await apiFailureContinues();await officialMultiRound();await officialCap();await officialKeepalive();await apiTransportAbort();
 console.log('tool rounds: <tool_call> alias, 4th-round notice, 5-round cap, non-halting lookup failures, official multi-round, keepalive and transport-abort survival passed');})().catch(e=>{console.error(e);process.exitCode=1;});
