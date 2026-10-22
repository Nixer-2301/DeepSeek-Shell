const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const trace=async(h,data)=>fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'dev4-agent-rounds-379ae8',hypothesisId:h,msg:'agent-round-verification',data})}).catch(()=>{});
const call=(id,name='skill_list')=>({id,type:'function',function:{name,arguments:'{}'}});
const emit=(cb,delta,finish_reason)=>cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta,finish_reason}]})+'\n\n'});
// Browser SVG accepts adjacent arc flags (01); Android VectorDrawable does not.
const icon=fs.readFileSync(require.resolve('../stable-src-1.1.9/res/drawable/shell_prompt_deepseek.xml'),'utf8');
const iconPath=icon.match(/android:pathData="([^"]+)"/)[1];
let arcCount=0;for(const segment of iconPath.matchAll(/[aA]([^a-zA-Z]*)/g)){const values=segment[1].match(/[+-]?(?:\d*\.\d+|\d+\.?\d*)(?:[eE][+-]?\d+)?/g).map(Number);assert.equal(values.length%7,0,'Android arc requires groups of seven separated values');for(let i=0;i<values.length;i+=7){assert([0,1].includes(values[i+3]));assert([0,1].includes(values[i+4]));arcCount++;}}assert(arcCount>5);
async function rounds(){
 const a=environment(),requests=[];let count=0;
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{count++;return '[]';}};
 a.host.stream=(id,messages,cb)=>{requests.push({id,messages:P.copy(messages)});queueMicrotask(()=>{const n=requests.length;emit(cb,n<8?{tool_calls:[{index:0,...call('round-'+n)}]}:{content:'完成全部八轮工具并回答本次问题'},n<8?'tool_calls':'stop');cb({type:'end'});});};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const message={message_id:22,fragments:[]},origin={message_id:21,content:'分步执行到完成',attachment_ids:[]};
 await a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',reasoning:'provider plan context',tools:[call('initial')]},messages:[{role:'user',content:origin.content}],conversation:'api|fixture',save:async()=>{},origin});
 await trace('H1,H2',{phase:message.shell_tools.phase,count,requests:requests.length,error:message.shell_tools.error});
 assert.equal(message.shell_tools.phase,'done');assert.equal(count,8);assert.equal(requests.length,8);
 assert.equal(message.tool_exchange.filter(m=>m.role==='tool').length,8);
 assert(requests.every(r=>r.messages.some(m=>m.reasoning_content==='provider plan context')));
}
async function barrier(){
 const a=environment(),resolved=[],gates=[];let requested=false;
 a.window.ShellSkills={prompt:async()=>'',list:()=>new Promise(resolve=>gates.push(()=>{resolved.push(gates.length);resolve('[]');}))};
 a.host.stream=(id,messages,cb)=>{requested=true;assert.equal(resolved.length,5);queueMicrotask(()=>{emit(cb,{content:'五个均已返回'},'stop');cb({type:'end'});});};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const message={message_id:22,fragments:[]},origin={message_id:21,content:'并行执行五项',attachment_ids:[]};
 const pending=a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',tools:Array.from({length:5},(_,i)=>call('parallel-'+i))},messages:[],conversation:'api|fixture',save:async()=>{},origin});
 await new Promise(r=>setImmediate(r));assert.equal(gates.length,5);
 for(let i=0;i<4;i++)gates[i]();await new Promise(r=>setImmediate(r));assert.equal(requested,false);
 gates[4]();await pending;assert.equal(requested,true);assert.equal(message.shell_tools.phase,'done');
 const decoder=new P.ApiDecoder(()=>{});for(let i=0;i<5;i++)decoder.tool(i,'valid-'+i,'skill_list','{}');
 assert.throws(()=>decoder.tool(5,'sixth','skill_list','{}'),/5/);
 await trace('H3',{fiveLaunched:true,waitedForLast:true,phase:message.shell_tools.phase});
}
async function officialRounds(){
 let sent=0,tools=0;const gates=[];const a=environment(true,{fetch:async(input,init)=>{const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);if(new URL(req.url).pathname!=='/api/v0/chat/completion')return null;sent++;if(sent===2)assert.equal(tools,5,'all five results before website confirmation');const id=sent*2+2,text=sent===1?'<tool_use>\n'+Array.from({length:5},()=> '[skill:list]').join('\n---\n')+'\n</tool_use>':'<tool_use>\n[skill:list]\n</tool_use>';return new Response(P.frame('ready',{request_message_id:id-1,response_message_id:id})+P.frame('delta',{v:{response:{message_id:id,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)}}})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});}});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};a.window.ShellSkills={prompt:async()=>'',list:()=>sent===1?new Promise(resolve=>gates.push(()=>{tools++;resolve('[]');})):(tools++,Promise.resolve('[]'))};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);const task=a.send('官网单轮与五工具',2);for(let i=0;i<60&&gates.length<5;i++)await new Promise(r=>setImmediate(r));assert.equal(gates.length,5);for(let i=0;i<4;i++)gates[i]();await new Promise(r=>setImmediate(r));assert.equal(sent,1);gates[4]();const wire=await task;assert(wire.includes('工具处理未完成'));assert(!wire.includes('<tool_use>'));assert.equal(sent,2);assert.equal(tools,5);assert.equal(Object.values(a.saved.toolTraces)[0].phase,'failed');
}
async function cancellation(){
 const a=environment(),controller=new AbortController();let called=0;let callback;a.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};a.host.stream=(id,msg,cb)=>{called++;callback=cb;};vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);const message={message_id:22,fragments:[]};const task=a.window.ShellToolsAgent.apiTurn({session:'fixture',message,decoder:{text:'',tools:[call('cancel-initial')]},messages:[],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'停止测试',attachment_ids:[]},signal:controller.signal});await new Promise(r=>setImmediate(r));assert.equal(called,1);controller.abort();await task;assert.equal(message.shell_tools.phase,'failed');emit(callback,{tool_calls:[{index:0,...call('late-never')}]},'tool_calls');callback({type:'end'});assert.equal(called,1);
}
async function writing(){
 for(const website of [false,true]){const a=environment(website);a.config.promptEnabled=true;let token='writing-first',every=false;a.host.promptTurnState=async()=>({baseEnabled:true,baseEveryMessage:false,writing:{token,everyMessage:every,files:[{name:'wenbi.md',content:'fixture writing one'},{name:'wenbi-2.md',content:'fixture writing two'}]}});const parent=()=>website?2:a.saved.sessions[a.s.id].current_message_id;await a.send('文笔第一次',website?2:null);assert.equal(a.uploads.filter(x=>x.file_name.startsWith('wenbi')).length,2);await a.send('不重复附件',parent());assert.equal(a.uploads.filter(x=>x.file_name.startsWith('wenbi')).length,2);token='writing-changed';await a.send('选择已变化',parent());assert.equal(a.uploads.filter(x=>x.file_name.startsWith('wenbi')).length,4);every=true;for(let i=0;i<2;i++)await a.send('每轮携带'+i,parent());assert.equal(a.uploads.filter(x=>x.file_name.startsWith('wenbi')).length,8);}
 const a=environment();const plan={writing:{token:'retry-writing',files:[{name:'wenbi.md',content:'one'},{name:'wenbi-2.md',content:'two'}]}};const api=a.window.__shellOneShotPrompt;let turn=await api.begin(plan,'conversation');assert.equal(turn.files.length,2);api.release(turn);turn=await api.begin(plan,'conversation');assert.equal(turn.files.length,2);await api.complete(turn,a.config);turn=await api.begin(plan,'conversation');assert.equal(turn.files.length,0);api.release(turn);
}
async function providerContext(){
 const d=new P.ApiDecoder(()=>{});for(const event of [{type:'response.output_item.added',output_index:0,item:{type:'reasoning',id:'r-fixture',summary:[]}},{type:'response.output_item.done',output_index:0,item:{type:'reasoning',id:'r-fixture',encrypted_content:'opaque-fixture',summary:[]}},{type:'response.completed',response:{output:[]}}])d.feed('data: '+JSON.stringify(event)+'\n\n');d.end();assert.equal(d.providerReasoning.size,1);assert.equal([...d.providerReasoning.values()][0].encrypted_content,'opaque-fixture');
 const a=new P.ApiDecoder(()=>{});for(const event of [{type:'content_block_start',index:0,content_block:{type:'thinking',thinking:''}},{type:'content_block_delta',index:0,delta:{type:'thinking_delta',thinking:'provider-context'}},{type:'content_block_delta',index:0,delta:{type:'signature_delta',signature:'signed-fixture'}},{type:'message_stop'}])a.feed('data: '+JSON.stringify(event)+'\n\n');a.end();assert.equal(a.providerReasoning.get('anthropic:0').thinking,'provider-context');assert.equal(a.providerReasoning.get('anthropic:0').signature,'signed-fixture');
}
rounds().then(barrier).then(officialRounds).then(cancellation).then(writing).then(providerContext).then(()=>console.log('dev4 agent: API/website eight rounds, five-way barrier, cancellation, provider reasoning and independent writing attachments passed')).catch(e=>{console.error(e);process.exitCode=1;});
