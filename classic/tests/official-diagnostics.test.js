const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const runtime=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/official.js'),'utf8');

async function run(finalTag){
 const diagnostics=[],history=[],requests=[];let nextId=3;
 const a=environment(true,{fetch:async(input,init)=>{
  const request=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init),url=new URL(request.url);
  if(url.pathname==='/api/v0/chat/history_messages')return new Response(JSON.stringify(P.envelope({chat_session:{id:'fixture',current_message_id:history.at(-1)?.message_id||null},chat_messages:history})),{headers:{'Content-Type':'application/json'}});
  if(url.pathname==='/api/v0/chat/create_pow_challenge')return new Response(JSON.stringify(P.envelope({challenge:{expire_at:Date.now()+60000,expire_after:60}})),{headers:{'Content-Type':'application/json'}});
  if(url.pathname!=='/api/v0/chat/completion')return null;
  const body=await request.json();requests.push(body);const requestId=nextId,responseId=nextId+1;nextId+=2;
  const text=requests.length===1?'<tool_step>列出技能。</tool_step>\n<tool_use>\n[skill:list]\n</tool_use>':finalTag+'本次任务已完成，正文不得进入诊断日志。'+finalTag.replace('<','</');
  const answer={message_id:responseId,parent_id:requestId,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)};
  history.push({message_id:requestId,parent_id:body.parent_message_id,role:'USER',status:'FINISHED',fragments:P.fragments(body.prompt)},answer);
  return new Response(P.frame('ready',{request_message_id:requestId,response_message_id:responseId})+P.frame('delta',{v:{response:answer}})+P.frame('finish',{})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.host.toolDiagnostic=(event,data)=>{diagnostics.push({event,data});return Promise.resolve();};
 a.window.ShellSkills={prompt:async()=>'',list:async()=>'[{"id":"fixture","name":"private skill title"}]'};
 vm.runInContext(runtime,a.context);
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const wire=await a.send('private original user message',2),trace=Object.values(a.saved?.toolTraces||{})[0];
 if(!trace)throw Error('fixture tool trace missing; events='+diagnostics.map(item=>item.event).join(',')+'; requestCount='+requests.length+'; status='+String(a.config.data?.toolTraces?.['fixture-account|fixture|4']?.phase||'none'));
 const historyResponse=await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}}));
 return {a,wire,trace,diagnostics,requests,history:await historyResponse.json()};
}

(async()=>{
 const canonical=await run('<final_answer>'),canonicalEvents=canonical.diagnostics.map(item=>item.event);
 assert.equal(canonical.trace.phase,'done');assert(canonical.wire.includes('本次任务已完成'));
 assert(canonicalEvents.includes('continuation_ready'));assert(canonicalEvents.includes('continuation_stream_complete'));
 const classified=canonical.diagnostics.find(item=>item.event==='continuation_answer_classified');
 assert.equal(classified.data.hasFinal,true);assert.deepEqual(Array.from(classified.data.tagNames),['final_answer']);
 assert(canonical.diagnostics.some(item=>item.event==='history_tool_projection'&&item.data.hasFinal===true));
 const spaced=await run('<final answer>'),spacedEvent=spaced.diagnostics.find(item=>item.event==='continuation_answer_classified');
 assert.equal(spacedEvent.data.hasFinal,true);assert.deepEqual(Array.from(spacedEvent.data.tagNames),['final answer']);
 assert.equal(spaced.trace.phase,'done');assert(spaced.wire.includes('本次任务已完成'));
 const serialized=JSON.stringify([...canonical.diagnostics,...spaced.diagnostics]);
 for(const privateText of ['private original user message','private skill title','本次任务已完成','private API key'])assert(!serialized.includes(privateText),`diagnostics must omit ${privateText}`);
 assert.equal(spaced.requests.length,2);assert.equal(canonical.requests.length,2);
 console.log('official diagnostics: tool continuation phases, final-tag aliases and content redaction passed');
})().catch(error=>{console.error(error);process.exitCode=1;});
