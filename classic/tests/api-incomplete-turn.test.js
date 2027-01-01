const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const {environment}=require('./prompt-turn-runtime.test.js');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const runtime=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8');
const data=row=>'data: '+(typeof row==='string'?row:JSON.stringify(row))+'\n\n';
const chat=(content,finish_reason='stop',tools=[])=>({choices:[{delta:{content,tool_calls:tools},finish_reason}]});
const call=(name='skill_list',args={})=>({id:'id-'+name,index:0,type:'function',function:{name,arguments:JSON.stringify(args)}});
const doc=(...messages)=>JSON.stringify({messages,tools:[]});
const incomplete=[
 [chat('partial','length'),'[DONE]'],
 [{type:'response.output_text.delta',delta:'partial'},{type:'response.incomplete'}],
 [{type:'content_block_delta',delta:{type:'text_delta',text:'partial'}},{type:'message_delta',delta:{stop_reason:'max_tokens'}},{type:'message_stop'}]
];
function decoderChecks(){
 for(const reason of ['incomplete','aborted','cancelled','failed','error']){
  const d=new P.ApiDecoder(()=>{});
  assert.throws(()=>{d.feed('event: response.'+reason+'\n\n'+data('[DONE]'));d.end();});
  assert.equal(d.incomplete,true);
 }
 for(const rows of [...incomplete,[],[chat('','content_filter')],[chat('','error')],[chat('','abort')],
  [{type:'response.completed',response:{status:'incomplete'}}],[{type:'response.cancelled'}],[{type:'response.failed'}],
  [{type:'message_delta',delta:{stop_reason:'pause_turn'}},{type:'message_stop'}],
  [{type:'message_stop',stop_reason:'model_context_window_exceeded'}],[{type:'error',error:{}}],['invalid']]){
  const d=new P.ApiDecoder(()=>{});
  assert.equal(d.incomplete,false);
  assert.throws(()=>{for(const row of rows)d.feed(data(row));d.end();});
  assert.equal(d.incomplete,true,JSON.stringify(rows));
 }
 for(const rows of [[chat('ok',null),'[DONE]'],[chat('','tool_calls')],[{type:'response.completed'}],
  [{type:'message_stop'}],[{type:'message_delta',delta:{stop_reason:'tool_use'}},{type:'message_stop'}]]){
  const d=new P.ApiDecoder(()=>{});for(const row of rows)d.feed(data(row));d.end();
  assert.equal(d.incomplete,false);
 }
}
function fixture(structured,...turns){
 const a=environment(),requests=[],effects=[];
 a.host.featureState=async()=>({structuredReplies:structured,memoryEnabled:true});
 a.host.searchCapabilities=async()=>({available:true});
 a.host.searchConsent=async()=>({accepted:true});
 a.host.webSearch=async()=>{effects.push('search');return {ok:true,results:[{title:'Result',url:'https://example.org/',content:'sample'}]};};
 a.host.webFetch=async()=>assert.fail('unexpected fetch');
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{effects.push('list');return '[]';}};
 a.window.ShellMemory={snapshot:async()=>'{}',addScoped:async()=>{effects.push('write');return '{"ok":true}';}};
 a.context.document.querySelectorAll=()=>[];
 a.context.document.createElement=()=>({style:{},setAttribute(){},remove(){}});
 vm.runInContext(runtime,a.context);
 a.host.stream=(id,messages,emit)=>{
  requests.push({id,messages:P.copy(messages)});
  const turn=turns.shift();
  queueMicrotask(()=>{
   if(typeof turn==='function')return turn(emit);
   if(!turn)return emit({type:'error',message:'unexpected request'});
   for(const row of [turn].flat())emit({type:'data',text:data(row)});
   emit({type:'end'});
  });
 };
 const post=async(op,body={})=>(await a.window.fetch('/api/v0/chat/'+op,{method:'POST',body:JSON.stringify({chat_session_id:a.s.id,...body})})).text();
 const history=async()=>(await (await a.window.fetch('/api/v0/chat/history_messages?chat_session_id='+a.s.id)).json()).data.biz_data.chat_messages.at(-1);
 return Object.assign(a,{post,history,requests,effects,last:()=>a.saved.sessions[a.s.id].messages.at(-1)});
}
async function cuts(){
 for(const rows of incomplete){
  const a=fixture(false,rows,chat('complete'));a.armQuality();
  const wire=await a.send('first');assert.match(wire,/INCOMPLETE/);
  assert.equal(P.messageText(await a.history()),'partial');assert.equal(a.qualityCompleted,0);
  await a.send('retry',a.last().message_id);assert.equal(a.qualityCompleted,1);
 }
 const write=call('memory_add',{value:'fixture'});
 for(const structured of [false,true]){
  for(const rows of [[chat('', 'length',[write]),'[DONE]'],
   [{type:'response.output_item.added',item:{id:'item',type:'function_call',name:'memory_add',arguments:write.function.arguments}},{type:'response.incomplete'}],
   [{type:'content_block_start',index:0,content_block:{type:'tool_use',id:'t',name:'memory_add',input:{value:'fixture'}}},...incomplete[2].slice(1)],
   [chat('<tool_use>[memory:add:{"value":"fixture"}]</tool_use>','length')]]){
   const a=fixture(structured,rows);a.armQuality();await a.send('test');
   assert.deepEqual(a.effects,[]);assert.equal(a.requests.length,1);
   assert.notEqual(a.last().status,'FINISHED');assert.equal(a.qualityCompleted,0);
  }
  for(const web of [false,true]){
   const a=fixture(structured,chat('','tool_calls',[call()]),chat('','length',[write]));
   a.armQuality();await a.post('completion',{prompt:'test',search_enabled:web});
   assert.deepEqual(a.effects,['list']);assert.equal(a.requests.length,2);
   assert.notEqual(a.last().status,'FINISHED');assert.equal(a.qualityCompleted,0);
  }
 }
}
async function resume(structured,web,partial){
 let ready;const started=new Promise(r=>{ready=r;});
 const hold=emit=>{if(partial)emit({type:'data',text:data(chat(structured?'{"messages":["A':'A',null))});ready();};
 const a=fixture(structured,chat('','tool_calls',[call()]),hold,chat(structured?doc('B','C'):'B'),chat(structured?doc('next'):'next'));
 const first=a.post('completion',{prompt:'test',search_enabled:web});
 await Promise.race([started,first.then(()=>assert.fail('tool follow-up never started'))]);
 await a.post('stop_stream');await first;
 const old=await a.history();assert.equal(old.status,'INCOMPLETE');
 const wire=await a.post('continue',{message_id:old.message_id});
 const result=await a.history(),expected=(partial?'A':'')+(structured?'B\n\nC':'B');
 assert.equal(result.status,'FINISHED');assert.equal(P.messageText(result),expected);
 assert.match(wire,/FINISHED/);assert.equal(result.message_id,old.message_id);
 assert.match(a.requests[2].id,/-confirm-/);
 assert(a.requests[2].messages.some(m=>m.role==='tool'),'continue must receive the existing observations');
 assert.deepEqual(a.effects,['list']);assert.equal(a.last().shell_tools.results.length,1);
 assert.equal(a.last().tool_exchange.at(-1).content,expected);
 const replay=await a.post('resume_stream',{response_message_id:result.message_id});
 assert.match(replay,/FINISHED/);assert.match(replay,/B/);
 await a.send('next',result.message_id);
 assert.equal(a.requests.at(-1).messages.filter(m=>m.role==='assistant').at(-1).content,expected);
 assert.deepEqual(a.effects,['list']);
}
async function noReplay(structured){
 const hold=emit=>{
  emit({type:'data',text:data(chat(structured?'{"messages":["kept':'kept',null))});
  emit({type:'cancel'});
 };
 const a=fixture(structured,chat('','tool_calls',[call()]),hold,chat('','tool_calls',[call('memory_add',{value:'blocked'})]));
 await a.send('test');
 await a.post('continue',{message_id:a.last().message_id});
 assert.deepEqual(a.effects,['list']);
 assert.equal(P.messageText(await a.history()),'kept');
 assert.notEqual(a.last().status,'FINISHED');
}
(async()=>{
 decoderChecks();await cuts();await noReplay(false);await noReplay(true);
 for(const structured of [false,true])for(const web of [false,true])for(const partial of [false,true])await resume(structured,web,partial);
 console.log('API incomplete turns: terminal states, side effects, tickets and tool continuation passed');
})().catch(e=>{console.error(e);process.exitCode=1;});
