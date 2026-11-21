const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
async function main(xhr=false){
 const backend=[{message_id:1,parent_id:null,role:'USER',status:'FINISHED',fragments:P.fragments('上一轮只问天气')},{message_id:2,parent_id:1,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments('上一轮天气问题已回答')}],requests=[],memories=[];let count=0;
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init),url=new URL(req.url);
  if(url.pathname==='/api/v0/chat/history_messages')return new Response(JSON.stringify(P.envelope({chat_session:{id:'fixture',current_message_id:backend.at(-1)?.message_id||null},chat_messages:backend,cache_control:'REPLACE'})),{headers:{'Content-Type':'application/json'}});
  if(url.pathname==='/api/v0/chat/resume_stream'){
   const first=backend.find(m=>m.message_id===4);
   return new Response(P.frame('ready',{request_message_id:3,response_message_id:4})+P.frame('delta',{v:{response:first}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
  }
  if(url.pathname!=='/api/v0/chat/completion')return null;
  const body=await req.json();requests.push(body);count++;const requestId=count*2+1,responseId=requestId+1;
  if(count===2)assert.equal(req.headers.get('content-type'),'application/json','hidden confirmation must send JSON content type');
  const text=count===1?'可见正文\n<tool_use>\n[memory:add:{"value":"官方工具测试事实","scope":"conversation"}]\n---\n[skill:list]\n</tool_use>':count===2?'<tool_step>再次核对技能。</tool_step><tool_use>[skill:list]</tool_use>':count===3?'<final_answer>工具已完成，这是对原问题的最终回答。</final_answer>':'普通用户后续回复';
  backend.push({message_id:requestId,parent_id:body.parent_message_id,role:'USER',status:'FINISHED',fragments:P.fragments(body.prompt)}, {message_id:responseId,parent_id:requestId,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)});
  const fragments=count===1?[P.fragment('RESPONSE',text.slice(0,text.indexOf('[memory'))),P.fragment('RESPONSE',text.slice(text.indexOf('[memory')))]:P.fragments(text);
  return new Response(P.frame('ready',{request_message_id:requestId,response_message_id:responseId})+P.frame('delta',{v:{response:{message_id:responseId,parent_id:requestId,role:'ASSISTANT',status:'WIP',fragments}}})+P.frame('delta',{p:'response/status',o:'SET',v:'FINISHED'})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};
 const progress=[];
 a.host.toolRunStart=()=>({update:phase=>{progress.push(phase);return new Promise(()=>{});},finish:()=>{progress.push('finish');return new Promise(()=>{});}});
 a.window.ShellSkills={prompt:async()=> 'fixture instructions',list:async()=> '[]',read:async()=>JSON.stringify({ok:true,content:'fixture'})};
 a.window.ShellMemory={snapshot:async()=>JSON.stringify({revision:0,text:'# 记忆'}),addScoped:async value=>{const item=JSON.parse(value);memories.push(item);return JSON.stringify({ok:true,item:{...item,text:item.value,id:'memory-1'}});},search:async()=>JSON.stringify({ok:true,items:[]})};
 vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const wire=await (xhr?new Promise((resolve,reject)=>{const x=new a.window.XMLHttpRequest();x.open('POST','/api/v0/chat/completion');x.setRequestHeader('authorization','fixture-only');x.onload=()=>resolve(x.responseText);x.onerror=()=>reject(Error('XHR final answer failed'));x.send(JSON.stringify({chat_session_id:'fixture',parent_message_id:2,prompt:'请并行调用工具',ref_file_ids:[]}));}):a.send('请并行调用工具',2));assert(!wire.includes('<tool_use>'));assert(wire.includes('可见正文'));
 const projected=new P.OfficialReducer();let terminals=0;new P.SseReader(e=>{const value=JSON.parse(e.data);if(e.event==='close')terminals++;if(Object.hasOwn(value,'v')){assert(!(value.p==='response'&&value.o==='SET'),'mobile renderer rejects root SET');projected.apply(value);}}).feed(wire);assert.equal(P.messageText(projected.root.response),'工具已完成，这是对原问题的最终回答。');assert.equal(projected.root.response.message_id,4);assert.equal(projected.root.response.status,'FINISHED');assert.equal(terminals,1);assert(!wire.includes('[memory:add:'));
 let trace;
 for(let i=0;i<50;i++){await new Promise(r=>setImmediate(r));trace=Object.values(a.saved?.toolTraces||{})[0];if(trace?.phase==='done')break;}
 assert(trace);assert.equal(trace.phase,'done');assert.equal(memories.length,1);assert.equal(trace.results.length,3);assert.equal(requests.length,3);assert(requests[1].prompt.includes('完整回答用户'));assert.equal(requests[1].parent_message_id,4);
 assert.deepEqual(progress,['executing','thinking','executing','thinking','finish']);
 const resumeUrl='https://chat.deepseek.com/api/v0/chat/resume_stream?chat_session_id=fixture&response_message_id=4';
 const resumed=await (xhr?new Promise((resolve,reject)=>{const x=new a.window.XMLHttpRequest();x.open('GET',resumeUrl);x.setRequestHeader('authorization','fixture-only');x.onload=()=>resolve(x.responseText);x.onerror=()=>reject(Error('XHR resume failed'));x.send();}):a.window.fetch(new Request(resumeUrl,{headers:{authorization:'fixture-only'}})).then(r=>r.text()));
 const restored=new P.OfficialReducer();new P.SseReader(e=>{const v=JSON.parse(e.data);if(Object.hasOwn(v,'v'))restored.apply(v);}).feed(resumed);
 assert.equal(P.messageText(restored.root.response),trace.final);assert.equal(restored.root.response.message_id,4);assert.equal(restored.root.response.status,'FINISHED');assert(!resumed.includes('[memory:add:'));
 const continuation=JSON.parse(requests[1].prompt.split('\n\n[Shell工具结果续接数据]\n')[1]);
 assert.equal(continuation.kind,'tool_result_continuation');assert.equal(continuation.target_user_message.message_id,3);assert.equal(continuation.target_user_message.content,'请并行调用工具');assert.equal(continuation.tool_results.length,2);
 const read=async()=>{const r=await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}}));return (await r.json()).data.biz_data;};
 const history=await read();assert.deepEqual(history.chat_messages.map(m=>m.message_id),[1,2,3,4]);assert.equal(history.chat_session.current_message_id,4);assert.equal(P.messageText(history.chat_messages.at(-1)),trace.final);
 await a.send('实际下一条用户消息',4);assert.equal(requests[3].parent_message_id,8);assert.equal(requests[3].prompt,'实际下一条用户消息');
 const after=await read();assert.equal(after.chat_messages.at(-2).parent_id,4);await read();assert.equal(memories.length,1);assert.equal(requests.length,4);
 console.log('official agent '+(xhr?'XHR':'fetch')+': two rounds, nonblocking progress, final answer on live stream, resume and history, one terminal and no replay passed');
}
async function incomplete(){
 let writes=0;
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);
  if(new URL(req.url).pathname!=='/api/v0/chat/completion')return null;
  return new Response(P.frame('ready',{request_message_id:3,response_message_id:4})+P.frame('delta',{v:{response:{message_id:4,role:'ASSISTANT',status:'INCOMPLETE',fragments:P.fragments('<tool_use>\n[memory:add:{"value":"未完成消息"}]\n</tool_use>')}}})+P.frame('finish',{})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};
 a.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};a.window.ShellMemory={addScoped:async()=>{writes++;return '{"ok":true}';}};
 vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 await a.send('incomplete QA');await new Promise(r=>setImmediate(r));assert.equal(writes,0);assert.equal(Object.keys(a.saved?.toolTraces||{}).length,0);
 console.log('official agent: incomplete generation never dispatches memory writes');
}
async function unreadableArchive(){
 const a=environment(true,{load:async()=>{throw Error('fixture unavailable');},fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);
  if(new URL(req.url).pathname!=='/api/v0/chat/history_messages')return null;
  return new Response(JSON.stringify(P.envelope({chat_session:{id:'fixture'},chat_messages:[{message_id:99,role:'ASSISTANT',fragments:P.fragments('hidden-receipt-must-not-leak')}]})),{headers:{'Content-Type':'application/json'}});
 }});
 const r=await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}}));const text=await r.text();assert(!text.includes('hidden-receipt-must-not-leak'));assert.equal(JSON.parse(text).data.biz_code,500);
 console.log('official agent: unreadable archive fails closed without exposing hidden receipts');
}
async function finalFailure(){
 let requests=0,tools=0;
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);
  if(new URL(req.url).pathname!=='/api/v0/chat/completion')return null;
  if(++requests===2)return new Response('fixture offline',{status:503});
  return new Response(P.frame('ready',{request_message_id:3,response_message_id:4})+P.frame('delta',{v:{response:{message_id:4,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments('<tool_use>\n[skill:list]\n</tool_use>')}}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{if(requests)tools++;return '[]';}};
 vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const wire=await a.send('failure fixture');assert(!wire.includes('<tool_use>'));assert(wire.includes('工具处理未完成'));assert(wire.includes('INCOMPLETE'));
 const record=Object.values(a.saved.toolTraces)[0];assert.equal(record.phase,'failed');assert(!record.final);assert.equal(requests,2);assert.equal(tools,1);
 console.log('official agent: failed final answer leaves explicit incomplete reply, hides protocol and never retries tools');
}
async function singleOfficialReply(){
 const backend=[{message_id:1,parent_id:null,role:'USER',status:'FINISHED',fragments:P.fragments('旧问题')},{message_id:2,parent_id:1,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments('旧回答')}],raw='<reply>你好。</reply><reply>再见。</reply>';
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init),url=new URL(req.url);
  if(url.pathname==='/api/v0/chat/history_messages')return new Response(JSON.stringify(P.envelope({chat_session:{id:'fixture',current_message_id:backend.at(-1)?.message_id||null},chat_messages:backend})),{headers:{'Content-Type':'application/json'}});
  if(url.pathname!=='/api/v0/chat/completion')return null;
  const body=await req.json(),requestId=3,responseId=4;
  backend.push({message_id:requestId,parent_id:body.parent_message_id,role:'USER',status:'FINISHED',fragments:P.fragments(body.prompt)},{message_id:responseId,parent_id:requestId,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(raw)});
  return new Response(P.frame('ready',{request_message_id:requestId,response_message_id:responseId})+P.frame('delta',{v:{response:{message_id:responseId,parent_id:requestId,role:'ASSISTANT',status:'WIP',fragments:P.fragments(raw)}}})+P.frame('delta',{p:'response/status',o:'SET',v:'FINISHED'})+P.frame('finish',{})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};a.window.ShellSkills={prompt:async()=>'',list:async()=>'[]'};
 vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const wire=await a.send('轻松聊两句',2),projected=new P.OfficialReducer();new P.SseReader(e=>{const value=JSON.parse(e.data);if(Object.hasOwn(value,'v'))projected.apply(value);}).feed(wire);
 assert.equal(P.messageText(projected.root.response),raw);assert.equal(projected.root.response.status,'FINISHED');
 const history=await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}}));const messages=(await history.json()).data.biz_data.chat_messages;
 assert.equal(P.messageText(messages.at(-1)),raw);assert.equal(messages.at(-1).shell_replies,undefined);
 console.log('official reply projection: legacy reply tags remain one unchanged response live and after history reload');
}
async function unavailableRuntime(){
 let requests=0,tools=0;const raw='<tool_step>先核对设备状态。</tool_step>\n<tool_use>\n[skill:list]\n</tool_use>';
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init),url=new URL(req.url);
  if(url.pathname!=='/api/v0/chat/completion')return null;
  requests++;
  return new Response(P.frame('ready',{request_message_id:3,response_message_id:4})+P.frame('delta',{v:{response:{message_id:4,parent_id:3,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(raw)}}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};a.window.ShellSkills={prompt:async()=>'',list:async()=>{tools++;return '[]';}};
 const wire=await a.send('缺少工具运行时回归');assert.equal(requests,1);assert.equal(tools,0);assert(!wire.includes('<tool_'));assert(!wire.includes('[skill:list]'));assert(wire.includes('工具通道未就绪'));
 const projected=new P.OfficialReducer();new P.SseReader(e=>{const v=JSON.parse(e.data);if(Object.hasOwn(v,'v'))projected.apply(v);}).feed(wire);assert.equal(P.messageText(projected.root.response),'工具指令未执行：本机工具通道未就绪，指令已隐藏。');assert.equal(projected.root.response.status,'INCOMPLETE');
 console.log('official agent: missing runtime hides protocol, does not execute and returns explicit incomplete status');
}
main().then(()=>main(true)).then(incomplete).then(unreadableArchive).then(finalFailure).then(singleOfficialReply).then(unavailableRuntime).catch(error=>{console.error(error);process.exitCode=1;});
