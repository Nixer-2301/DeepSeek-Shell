const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const trace=async(h,data)=>fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'dev4-agent-rounds-379ae8',hypothesisId:h,msg:'agent-round-verification',data})}).catch(()=>{});
const call=(id,name='skill_list')=>({id,type:'function',function:{name,arguments:'{}'}});
const emit=(cb,delta,finish_reason)=>cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta,finish_reason}]})+'\n\n'});
const emitResponseEvent=(cb,event)=>cb({type:'data',text:'data: '+JSON.stringify(event)+'\n\n'});
const emitResponse=(cb,response)=>emitResponseEvent(cb,{type:'response.completed',response});
// Browser SVG accepts adjacent arc flags (01); Android VectorDrawable does not.
const icon=fs.readFileSync(require.resolve('../stable-src-1.1.9/res/drawable/shell_prompt_deepseek.xml'),'utf8');
const iconPath=icon.match(/android:pathData="([^"]+)"/)[1];
let arcCount=0;for(const segment of iconPath.matchAll(/[aA]([^a-zA-Z]*)/g)){const values=segment[1].match(/[+-]?(?:\d*\.\d+|\d+\.?\d*)(?:[eE][+-]?\d+)?/g).map(Number);assert.equal(values.length%7,0,'Android arc requires groups of seven separated values');for(let i=0;i<values.length;i+=7){assert([0,1].includes(values[i+3]));assert([0,1].includes(values[i+4]));arcCount++;}}assert(arcCount>5);
async function rounds(){
 const a=environment(),requests=[];let count=0;
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{count++;return '[]';}};
 a.host.stream=(id,messages,cb)=>{requests.push({id,messages:P.copy(messages)});queueMicrotask(()=>{const n=requests.length;emit(cb,n<5?{tool_calls:[{index:0,...call('round-'+n)}]}:{content:'完成全部五轮工具并回答本次问题'},n<5?'tool_calls':'stop');cb({type:'end'});});};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const message={message_id:22,fragments:[]},origin={message_id:21,content:'分步执行到完成',attachment_ids:[]};
 await a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',reasoning:'provider plan context',tools:[call('initial')]},messages:[{role:'user',content:origin.content}],conversation:'api|fixture',save:async()=>{},origin});
 await trace('H1,H2',{phase:message.shell_tools.phase,count,requests:requests.length,error:message.shell_tools.error});
 assert.equal(message.shell_tools.phase,'done');assert.equal(count,5);assert.equal(requests.length,5);
 assert.equal(message.tool_exchange.filter(m=>m.role==='tool').length,5);
 assert(requests.every(r=>r.messages.some(m=>m.reasoning_content==='provider plan context')));
}
async function barrier(){
 const a=environment(),resolved=[],gates=[],progress=[];let requested=false,saves=0;
 a.host.toolRunStart=()=>({update:phase=>{progress.push(phase);return new Promise(()=>{});},finish:()=>{progress.push('finish');return new Promise(()=>{});}});
 a.window.ShellSkills={prompt:async()=>'',list:()=>new Promise(resolve=>gates.push(()=>{resolved.push(gates.length);resolve('[]');}))};
 a.host.stream=(id,messages,cb)=>{requested=true;assert.equal(resolved.length,5);queueMicrotask(()=>{emit(cb,{content:'五个均已返回'},'stop');cb({type:'end'});});};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const message={message_id:22,fragments:[]},origin={message_id:21,content:'并行执行五项',attachment_ids:[]};
 const pending=a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',tools:Array.from({length:5},(_,i)=>call('parallel-'+i))},messages:[],conversation:'api|fixture',save:async()=>{saves++;},origin});
 await new Promise(r=>setImmediate(r));assert.equal(gates.length,5);assert.equal(saves,1);
 for(let i=0;i<4;i++)gates[i]();await new Promise(r=>setImmediate(r));assert.equal(requested,false);assert.equal(saves,1);
 gates[4]();await pending;assert.equal(requested,true);assert.equal(message.shell_tools.phase,'done');assert.equal(saves,3);
 assert.deepEqual(progress,['executing','thinking','finish']);
 const decoder=new P.ApiDecoder(()=>{});for(let i=0;i<5;i++)decoder.tool(i,'valid-'+i,'skill_list','{}');
 assert.throws(()=>decoder.tool(5,'sixth','skill_list','{}'),/5/);
 await trace('H3',{fiveLaunched:true,waitedForLast:true,phase:message.shell_tools.phase});
}
async function officialRounds(){
 let sent=0,tools=0;const gates=[];const a=environment(true,{fetch:async(input,init)=>{const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);if(new URL(req.url).pathname!=='/api/v0/chat/completion')return null;sent++;if(sent===2)assert.equal(tools,5,'all five results before website confirmation');const id=sent*2+2,text=sent===1?'<tool_use>\n'+Array.from({length:5},()=> '[skill:list]').join('\n---\n')+'\n</tool_use>':'<final_answer>五项工具均已完成</final_answer>';return new Response(P.frame('ready',{request_message_id:id-1,response_message_id:id})+P.frame('delta',{v:{response:{message_id:id,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)}}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});}});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};a.window.ShellSkills={prompt:async()=>'',list:()=>sent===1?new Promise(resolve=>gates.push(()=>{tools++;resolve('[]');})):Promise.resolve('[]')};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);const task=a.send('官网并行五工具',2);for(let i=0;i<60&&gates.length<5;i++)await new Promise(r=>setImmediate(r));assert.equal(gates.length,5);for(let i=0;i<4;i++)gates[i]();await new Promise(r=>setImmediate(r));assert.equal(sent,1);gates[4]();const wire=await task;assert(wire.includes('五项工具均已完成'));assert(!wire.includes('<tool_use>'));assert.equal(sent,2);assert.equal(tools,5);assert.equal(Object.values(a.saved.toolTraces)[0].phase,'done');
}
async function officialDependentRounds(){
 const requests=[],events=[];let a;
 a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);if(new URL(req.url).pathname!=='/api/v0/chat/completion')return null;
  const body=await req.json();requests.push(body);const n=requests.length,id=n*2+2;
  if(n===2){assert(!events.includes('read'));assert(body.prompt.includes('fixture-skill'));assert.equal(body.parent_message_id,4);}
  const text=n===1?'<tool_use>\n[skill:list]\n</tool_use>':n===2?'<tool_use>\n[skill:read:{"id":"fixture-skill"}]\n</tool_use>':'<final_answer>已读取并核对指定技能。</final_answer>';
  return new Response(P.frame('ready',{request_message_id:id-1,response_message_id:id})+P.frame('delta',{v:{response:{message_id:id,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)}}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{events.push('list');return '[{"id":"fixture-skill"}]';},read:async id=>{assert.equal(id,'fixture-skill');events.push('read');return '{"ok":true,"content":"fixture skill content"}';}};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const wire=await a.send('列出技能，再读取 fixture-skill',2);
 const record=Object.values(a.saved.toolTraces)[0];assert.equal(record.phase,'awaiting-skill',record.error);assert.equal(requests.length,2);assert(!record.final);assert(!events.includes('read'));assert.equal(record.skillRequests[0].id,'fixture-skill');assert(!wire.includes('<tool_use>'));assert.deepEqual(Array.from(record.hiddenIds),[5,6]);
}
async function cancellation(){
 const a=environment(),controller=new AbortController();let called=0;let callback;a.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};a.host.stream=(id,msg,cb)=>{called++;callback=cb;};vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);const message={message_id:22,fragments:[]};const task=a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',tools:[call('cancel-initial')]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'停止测试',attachment_ids:[]},signal:controller.signal});await new Promise(r=>setImmediate(r));assert.equal(called,1);controller.abort();await task;assert.equal(message.shell_tools.phase,'failed');emit(callback,{tool_calls:[{index:0,...call('late-never')}]},'tool_calls');callback({type:'end'});assert.equal(called,1);
}
async function providerContext(){
 const d=new P.ApiDecoder(()=>{});for(const event of [{type:'response.output_item.added',output_index:0,item:{type:'reasoning',id:'r-fixture',summary:[]}},{type:'response.output_item.done',output_index:0,item:{type:'reasoning',id:'r-fixture',encrypted_content:'opaque-fixture',summary:[]}},{type:'response.completed',response:{output:[]}}])d.feed('data: '+JSON.stringify(event)+'\n\n');d.end();assert.equal(d.providerReasoning.size,1);assert.equal([...d.providerReasoning.values()][0].encrypted_content,'opaque-fixture');
 const a=new P.ApiDecoder(()=>{});for(const event of [{type:'content_block_start',index:0,content_block:{type:'thinking',thinking:''}},{type:'content_block_delta',index:0,delta:{type:'thinking_delta',thinking:'provider-context'}},{type:'content_block_delta',index:0,delta:{type:'signature_delta',signature:'signed-fixture'}},{type:'message_stop'}])a.feed('data: '+JSON.stringify(event)+'\n\n');a.end();assert.equal(a.providerReasoning.get('anthropic:0').thinking,'provider-context');assert.equal(a.providerReasoning.get('anthropic:0').signature,'signed-fixture');
}
async function responsesCompletedText(){
 const a=environment(),requests=[];let tools=0;
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{tools++;return '[]';}};
 const decoder=new P.ApiDecoder(()=>{});
 const feed=event=>decoder.feed(event.text);
 emitResponseEvent(feed,{type:'response.output_item.added',output_index:0,item:{type:'function_call',id:'fc-first',call_id:'call-first',name:'skill_list',arguments:''}});
 emitResponseEvent(feed,{type:'response.function_call_arguments.delta',item_id:'fc-first',delta:'{}'});
 emitResponseEvent(feed,{type:'response.function_call_arguments.done',item_id:'fc-first',arguments:'{}'});
 emitResponse(feed,{output:[{type:'function_call',id:'fc-first',call_id:'call-first',name:'skill_list',arguments:'{}'}]});decoder.end();
 assert.equal(decoder.tools.length,1);assert.equal(decoder.tools[0].function.arguments,'{}');
 a.host.stream=(id,messages,cb)=>{requests.push({id,messages:P.copy(messages)});queueMicrotask(()=>{
  if(requests.length===1){
   emitResponseEvent(cb,{type:'response.output_item.added',output_index:0,item:{type:'function_call',id:'fc-second',call_id:'call-second',name:'skill_list',arguments:''}});
   emitResponseEvent(cb,{type:'response.function_call_arguments.delta',item_id:'fc-second',delta:'{}'});
   emitResponseEvent(cb,{type:'response.function_call_arguments.done',item_id:'fc-second',arguments:'{}'});
   emitResponse(cb,{output:[{type:'function_call',id:'fc-second',call_id:'call-second',name:'skill_list',arguments:'{}'}]});
  }else{
   emitResponseEvent(cb,{type:'response.output_text.delta',delta:'两轮工具结果已核对，任务完成。'});
   emitResponse(cb,{output_text:'',output:[{type:'message',role:'assistant',content:[{type:'output_text',text:'两轮工具结果已核对，任务完成。'}]}]});
  }
  cb({type:'end'});
 });};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const message={message_id:25,fragments:[]},origin={message_id:24,content:'连续调用两个工具后回答',attachment_ids:[]};
 await a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder,messages:[{role:'user',content:origin.content}],conversation:'api|fixture',save:async()=>{},origin});
 assert.equal(message.shell_tools.phase,'done');assert.equal(tools,2);assert.equal(requests.length,2);
 assert.equal(P.messageText(message),'两轮工具结果已核对，任务完成。');
 const exchange=message.tool_exchange;assert.equal(exchange.filter(m=>m.role==='tool').length,2);
 assert.deepEqual(exchange.filter(m=>m.role==='tool').map(m=>m.tool_call_id),['call-first','call-second']);
 assert(exchange[0].tool_calls?.some(call=>call.id==='call-first'));
 assert(exchange.some(m=>m.tool_calls?.some(call=>call.id==='call-second')));
}
rounds().then(barrier).then(officialRounds).then(officialDependentRounds).then(cancellation).then(providerContext).then(responsesCompletedText).then(()=>console.log('dev4 agent: API/website dependent rounds, five-way barriers, cancellation, provider reasoning and Responses completion text passed')).catch(e=>{console.error(e);process.exitCode=1;});
