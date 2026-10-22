const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const T=P.ToolProtocol,source=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8');
const tag=name=>'<tool_use>\n'+JSON.stringify({tool:name,arguments:{}},null,2)+'\n</tool_use>';
const initial='<tool_step>先查看技能，再逐步完成本次请求。</tool_step>\n'+tag('skill_list');
const final='<final_answer>已经完成当前请求。</final_answer>';
const emit=(cb,delta)=>cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta,finish_reason:delta.tool_calls?'tool_calls':'stop'}]})+'\n\n'});
function install(a){a.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};vm.runInContext(source,a.context);return a;}
function projected(wire){const reducer=new P.OfficialReducer();new P.SseReader(e=>{const v=JSON.parse(e.data);if(Object.hasOwn(v,'v'))reducer.apply(v);}).feed(wire);return reducer.root.response;}
async function log(name,data){if(!process.env.SHELL_PROTOCOL_TRACE)return;await fetch('http://localhost:8791/log',{method:'POST',body:JSON.stringify({sessionId:'dev145-tool-protocol-8c583e',hypothesisId:name,msg:'protocol-verification',data:{runId:'post-fix',...data}})});}
async function parser(){
 const two=tag('skill_list')+'\n'+tag('memory_summary');
 assert.equal(T.parse(two).calls.length,2);assert.equal(T.parse(initial).calls.length,1);assert.equal(T.parse(initial).steps.length,1);assert.equal(T.visible(initial),'');
 assert.equal(T.parse('<tool_use>\n[{"tool":"skill_list"},{"tool":"memory_summary"}]\n</tool_use>').calls.length,2);
 const embedded='<tool_use>\n'+JSON.stringify({tool:'ask_user',arguments:{question:'文本含 </tool_use> 和 <final_answer>，反斜线 \\ 与引号 "'}})+'\n</tool_use>';
 assert.equal(T.parse(embedded).calls.length,1);assert(!T.parse(embedded).hasFinal);
 for(const raw of [Array.from({length:6},()=>tag('skill_list')).join('\n'),tag('skill_list')+final,final+tag('skill_list'),tag('skill_list')+'\n'+tag('not_a_tool'),'<tool_use>{"tool":"skill_list","arguments":[]}</tool_use>','<tool_use></tool_use>']){const parsed=T.parse(raw);assert(parsed.error,raw);assert.equal(parsed.calls.length,0);}
 for(const raw of ['```xml\n'+two+'\n```','`<tool_use>`','> <tool_use>'])assert(!T.parse(raw).hasProtocol,raw);
 for(const name of ['tool_use','tool_step','final_answer'])for(let n=2;n<name.length+2;n++){const raw='开头\n'+('<'+name+'>').slice(0,n);assert(T.parse(raw).pending,raw);assert.equal(T.visible(raw),'开头');}
 assert.equal(T.visible(final),'已经完成当前请求。');assert(T.parse('<final_answer>未闭合').pending);assert(T.parse('<final_answer>示例：\n```xml\n'+tag('skill_list')+'\n```\n</final_answer>').hasFinal);
 const origin={message_id:3,content:'继续本次任务',attachment_ids:[]};assert(T.continuation(origin).includes('仍需操作时'));assert(T.continuation(origin,[],{finalOnly:true}).includes('不得再次调用工具'));assert(T.continuation(origin,[],{repair:true}).includes('刚才只收到了步骤说明'));
 await log('H1-parser',{multiline:true,multipleBlocks:2,ambiguousRejected:true,streamingTagsHidden:true});
}
async function unavailable(){
 const raw='<tool_step>先核对设备状态。</tool_step>\n<tool_use>\n'+JSON.stringify({tool:'skill_list',arguments:{}})+'\n</tool_use>';
 const a=environment();
 let calls=0;a.host.stream=(id,messages,cb)=>{calls++;queueMicrotask(()=>{emit(cb,{content:raw});cb({type:'end'});});};
 const wire=await a.send('请求调用工具');
 assert.equal(calls,1,'missing tool runtime must not start a confirmation request');
 assert(!wire.includes('<tool_'));assert(wire.includes('本机工具通道未就绪'));
 const live=projected(wire);assert.equal(live.status,'INCOMPLETE');assert.equal(P.messageText(live),'工具指令未执行：本机工具通道未就绪，指令已隐藏。');
 const history=await a.window.fetch(new Request('http://localhost/api/v0/chat/history_messages?chat_session_id='+a.s.id)).then(r=>r.text());assert(!history.includes('<tool_'));assert(history.includes('本机工具通道未就绪'));
 await log('H5-unavailable-api',{protocolHidden:true,commandsNotExecuted:true});
}
async function api(){
 const a=install(environment()),requests=[];let tools=0,turn=0;a.window.ShellSkills.list=async()=>{tools++;return '[]';};
 const replies=[initial,tag('skill_list')+'\n'+tag('skill_list'),'<tool_step>工具已经返回，正在整理答案。</tool_step>',final];
 a.host.stream=(id,messages,cb)=>{requests.push({id,messages:P.copy(messages)});queueMicrotask(()=>{emit(cb,{content:replies[turn++]||'下一次正常回复'});cb({type:'end'});});};
 const wire=await a.send('完成多轮任务');const answer=a.saved.sessions[a.s.id].messages.at(-1);
 assert.equal(tools,3);assert.equal(requests.length,4);assert.equal(P.messageText(projected(wire)),'已经完成当前请求。');assert(!wire.includes('<tool_use>'));assert(!wire.includes('<tool_step>'));assert(!wire.includes('<final_answer>'));
 assert.equal(answer.shell_tools.phase,'done');assert.equal(answer.shell_tools.steps.length,2);assert.equal(answer.shell_tools.calls.length,3);assert.equal(answer.tool_exchange.filter(m=>m.role==='tool').length,3);
 assert(requests.slice(1).every(r=>r.messages.at(-1).content.includes('final_answer')));await a.send('下一次用户问题',answer.message_id);assert.equal(tools,3);assert.equal(requests.at(-1).messages.at(-1).content,'下一次用户问题');
 await log('H2-api',{requests:4,tools,steps:2,final:P.messageText(answer),noProtocolLeak:true});
}
async function nativeMixed(){
 const a=install(environment());let tools=0,requests=0;a.window.ShellSkills.list=async()=>{tools++;return '[]';};
 a.host.stream=(id,messages,cb)=>{requests++;queueMicrotask(()=>{emit(cb,requests===1?{content:'<tool_step>接下来继续查看技能。</tool_step>',tool_calls:[{index:0,id:'native-next',type:'function',function:{name:'skill_list',arguments:'{}'}}]}:{content:final});cb({type:'end'});});};
 const message={message_id:22,fragments:[]};await a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:initial,tools:[]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'当前任务',attachment_ids:[]}});
 assert.equal(tools,2);assert.equal(requests,2);assert.equal(message.shell_tools.phase,'done');assert.equal(message.shell_tools.steps.length,2);assert.equal(P.messageText(message),'已经完成当前请求。');
}
async function website(xhr=false){
 let requests=0,tools=0;const backend=[],bodies=[];
 const replies=[initial,tag('skill_list')+'\n'+tag('skill_list'),'<tool_step>整理已经返回的结果。</tool_step>',final];
 const a=install(environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init),url=new URL(req.url);
  if(url.pathname==='/api/v0/chat/history_messages')return new Response(JSON.stringify(P.envelope({chat_session:{id:'fixture',current_message_id:backend.at(-1).message_id},chat_messages:backend})),{headers:{'Content-Type':'application/json'}});
  if(url.pathname!=='/api/v0/chat/completion')return null;
  const body=await req.json();bodies.push(body);const index=requests++,text=replies[index],user=index*2+3,id=user+1;
  backend.push({message_id:user,parent_id:body.parent_message_id,role:'USER',status:'FINISHED',fragments:P.fragments(body.prompt)},{message_id:id,parent_id:user,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)});
  return new Response(P.frame('ready',{request_message_id:user,response_message_id:id})+P.frame('delta',{v:{response:{message_id:id,parent_id:user,role:'ASSISTANT',status:'WIP',fragments:P.fragments(text.slice(0,4))}}})+P.frame('delta',{p:'response/fragments/0/content',o:'APPEND',v:text.slice(4)})+P.frame('delta',{p:'response/status',o:'SET',v:'FINISHED'})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }}));a.config.data={schema:1,records:{},prompts:{},preinjections:{}};a.window.ShellSkills.list=async()=>{tools++;return '[]';};
 const wire=await (xhr?new Promise((resolve,reject)=>{const x=new a.window.XMLHttpRequest();x.open('POST','/api/v0/chat/completion');x.setRequestHeader('authorization','fixture-only');x.onload=()=>resolve(x.responseText);x.onerror=()=>reject(Error('XHR failed'));x.send(JSON.stringify({chat_session_id:'fixture',parent_message_id:2,prompt:'完成多轮任务',ref_file_ids:[]}));}):a.send('完成多轮任务',2));
 const record=Object.values(a.saved.toolTraces)[0];assert.equal(requests,4);assert.equal(tools,3);assert.equal(record.phase,'done');assert.equal(record.steps.length,2);assert.equal(record.head,10);assert.deepEqual(bodies.map(b=>b.parent_message_id),[2,4,6,8]);assert.equal(P.messageText(projected(wire)),'已经完成当前请求。');assert(!/<(?:tool_use|tool_step|final_answer)>/.test(wire));
 const history=await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}})).then(r=>r.json());assert.deepEqual(history.data.biz_data.chat_messages.map(m=>m.message_id),[3,4]);assert.equal(P.messageText(history.data.biz_data.chat_messages.at(-1)),'已经完成当前请求。');assert.equal(tools,3);
 await log('H3-website',{transport:xhr?'xhr':'fetch',requests,tools,steps:record.steps.length,final:record.final,historyNoReplay:true});
}
async function failures(){
 for(const raw of [tag('skill_list')+final,tag('skill_list')+'\n'+tag('not_a_tool'),'<tool_use>{"tool":"skill_list"}</tool_use>\n<tool_use>',Array.from({length:6},()=>tag('skill_list')).join('\n')]){
  const a=install(environment());let tools=0;a.window.ShellSkills.list=async()=>{tools++;return '[]';};const m={message_id:22,fragments:[]};await a.window.ShellToolsAgent.apiTurn({session:'fixture',message:m,decoder:{text:raw,tools:[]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'测试',attachment_ids:[]}});assert.equal(tools,0);assert.equal(m.shell_tools.phase,'failed');assert(!P.messageText(m).includes('<tool_use>'));
 }
 const a=install(environment());let requested=0;a.host.stream=(id,m,cb)=>{requested++;queueMicrotask(()=>{emit(cb,{content:'<tool_step>只有步骤。</tool_step>'});cb({type:'end'});});};const message={message_id:22,fragments:[]};await a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'<tool_step>开始步骤。</tool_step>',tools:[]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'测试',attachment_ids:[]}});assert.equal(requested,1);assert.equal(message.shell_tools.phase,'failed');assert(message.shell_tools.error.includes('连续只返回步骤'));
 await log('H4-errors',{atomicRejection:true,stepOnlyRepairBounded:true});
}
parser().then(unavailable).then(api).then(nativeMixed).then(()=>website()).then(()=>website(true)).then(failures).then(()=>console.log('agent protocol v2: multiline/multiple blocks, unavailable-runtime redaction, steps, native/tag rounds, final projection, fetch/XHR history, atomic rejection and bounded step repair passed')).catch(error=>{console.error(error);process.exitCode=1;});
