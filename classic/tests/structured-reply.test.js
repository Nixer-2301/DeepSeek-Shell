const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const {environment}=require('./prompt-turn-runtime.test.js');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const runtime=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8');
const doc=(messages=[],tools=[])=>JSON.stringify({messages,tools});
const tool=(name,args={})=>({name,arguments:JSON.stringify(args)});
const data=(emit,row)=>emit({type:'data',text:'data: '+JSON.stringify(row)+'\n\n'});
const delta=(emit,content,finish_reason=null)=>data(emit,{choices:[{delta:{content},finish_reason}]});
const end=emit=>emit({type:'end'});
function fixture(...turns){
 const a=environment(),requests=[],events=[];
 a.host.featureState=async()=>({structuredReplies:true,memoryEnabled:false});
 a.host.searchCapabilities=async()=>({available:true});
 a.host.searchConsent=async()=>({accepted:true});
 a.host.webSearch=async query=>{events.push(query);return {ok:true,results:[{title:'Source',url:'https://example.com/',content:'Fixture'}]};};
 a.host.webFetch=async()=>{throw Error('unexpected fetch');};
 let reading=0;
 a.window.ShellSkills={prompt:async()=>'',list:async()=>{events.push('list');return '[{"id":"a"},{"id":"b"}]';},
  read:async id=>{events.push('start-'+id);reading++;a.peak=Math.max(a.peak||0,reading);
   await new Promise(r=>setImmediate(r));reading--;events.push('end-'+id);
   return JSON.stringify({ok:true,content:'doc-'+id});
  }};
 a.context.document.querySelectorAll=()=>[];
 a.context.document.createElement=()=>({style:{},setAttribute(){},remove(){}});
 vm.runInContext(runtime,a.context);
 a.host.stream=(id,messages,emit)=>{
   requests.push({id,messages:P.copy(messages)});const text=turns.shift();
   queueMicrotask(()=>{
     if(typeof text==='function')return text(emit);
     if(typeof text!=='string')return emit({type:'error',message:'unexpected extra call'});
     for(let i=0;i<text.length;i+=5)delta(emit,text.slice(i,i+5));
     delta(emit,'','stop');end(emit);
   });
 };
 return Object.assign(a,{events,requests,last:()=>a.saved.sessions[a.s.id].messages.at(-1)});
}
async function main(){
 const a=fixture(doc([],[tool('skill_list')]),doc(['读取两项'],[tool('skill_read',{id:'a'}),tool('skill_read',{id:'b'})]),doc(['这是第一条','这是第二条']));
 const wire=await a.send('读取目录中两个技能');
 assert.equal(a.requests.length,3);
 assert(a.requests.every(q=>q.id.endsWith('-schema')&&q.messages[0].content.includes('JSON')));
 assert.equal(a.peak,2);assert.equal(a.events[0],'list');
 assert.equal(a.requests[2].messages.filter(m=>m.role==='tool').length,3);
 assert.equal(a.last().status,'FINISHED');
 assert.equal(P.messageText(a.last()),'这是第一条\n\n这是第二条');
 assert.equal(a.last().fragments.filter(f=>f.type==='RESPONSE').length,2);
 assert(!wire.includes('"arguments"')&&!wire.includes('skill_read'));
 const history=await (await a.window.fetch('/api/v0/chat/history_messages?chat_session_id='+a.s.id)).json();
 const rows=history.data.biz_data.chat_messages;
 assert.equal(rows.at(-1).fragments.filter(f=>f.type==='RESPONSE').length,2);
 assert.equal(P.messageText(rows.at(-1)),P.messageText(a.last()));

 const repair=fixture(doc([],[tool('skill_list'),{name:'skill_read',arguments:'bad'}]),doc(['已修复']));
 await repair.send('test');assert.deepEqual(repair.events,[]);assert.equal(repair.requests.length,2);
 assert(repair.requests[1].id.endsWith('-repair-prompt'));assert.equal(P.messageText(repair.last()),'已修复');
 const providerFallback=fixture(emit=>emit({type:'error',message:'HTTP 400: response_format unsupported'}),doc(['fallback works']));
 await providerFallback.send('fallback');
 assert.equal(providerFallback.requests.length,2);assert(providerFallback.requests[0].id.endsWith('-schema'));
 assert(providerFallback.requests[1].id.endsWith('-prompt'));assert.equal(P.messageText(providerFallback.last()),'fallback works');

 const mismatch=fixture(emit=>emit({type:'error',message:'HTTP 422'}),'not JSON',doc(['unreachable']));
 await mismatch.send('unsupported');assert.equal(mismatch.requests.length,2);assert.equal(mismatch.last().status,'FAILED');
 const cut=fixture(emit=>{delta(emit,'{"messages":["x');emit({type:'error',message:'HTTP 400'});});
 await cut.send('cut');assert.equal(cut.requests.length,1);
 const preview=[],pending=[],aborted=[];
 const transport=P.replyHost({stream:(id,messages,cb)=>pending.push({id,cb}),cancel:id=>aborted.push(id)},
   new P.ApiDecoder(s=>preview.push(s.text)),{allowTools:true});
 transport.stream('api-1',[],()=>assert.fail('cancel must suppress late events'));
 delta(pending[0].cb,'{"messages":["A\\u4');
 assert.equal(preview.at(-1),'A');
 delta(pending[0].cb,'e2d\\nB"],"tools":[');
 assert.equal(preview.at(-1),'A中\nB');
 delta(pending[0].cb,'','stop');end(pending[0].cb);
 transport.cancel();assert.deepEqual(aborted,['api-1-repair-prompt']);
 delta(pending[1].cb,doc(['late']),'stop');end(pending[1].cb);
 for(const provider of [
   emit=>{data(emit,{type:'response.completed',response:{output_text:doc(['yes'])}});end(emit);},
   emit=>{data(emit,{type:'content_block_delta',delta:{type:'text_delta',text:doc(['yes'])}});data(emit,{type:'message_stop'});end(emit);}
 ]){
   const app=fixture(provider);await app.send('provider');
   assert.equal(P.messageText(app.last()),'yes');
 }
 const invalid=fixture('{"messages":["partial"],"tools":[','oops');
 await invalid.send('x');assert.equal(invalid.requests.length,2);assert.equal(invalid.last().status,'FAILED');assert.deepEqual(invalid.events,[]);
 const mixed=fixture(doc(['<tool_use>[skill:list:{}]</tool_use>','<search>x</search>']));
 await mixed.send('show markup');assert.deepEqual(mixed.events,[]);assert.equal(mixed.requests.length,1);
 assert(P.messageText(mixed.last()).includes('<tool_use>'));
 const native=fixture(emit=>{
   data(emit,{choices:[{delta:{tool_calls:[{index:0,id:'real',function:tool('skill_list')}]},finish_reason:'tool_calls'}]});end(emit);
 },doc(['目录已收到']));
 await native.send('native');assert.deepEqual(native.events,['list']);assert.equal(P.messageText(native.last()),'目录已收到');
 const web=fixture(doc([],[tool('search',{query:'fixture'})]),doc(['web result','second']));
 const response=await web.window.fetch(new Request('http://localhost/api/v0/chat/completion',{method:'POST',body:JSON.stringify({chat_session_id:web.s.id,prompt:'search',parent_message_id:null,search_enabled:true,ref_file_ids:[]})}));
 await response.text();assert.deepEqual(web.events,['fixture']);assert.equal(P.messageText(web.last()),'web result\n\nsecond');
 assert.equal(web.last().web_agent.phase,'done');
 for(const fail of [emit=>{delta(emit,doc([],[tool('skill_list')]),'length');end(emit);},emit=>emit({type:'error',message:'HTTP 429'}),emit=>{delta(emit,'{"messages":');end(emit);}]){
   const failed=fixture(fail);await failed.send('test');assert.equal(failed.requests.length,1);assert.equal(failed.last().status,'FAILED');assert.deepEqual(failed.events,[]);
 }
 const off=fixture('普通回答');
 off.host.featureState=async()=>({structuredReplies:false,memoryEnabled:false});
 await off.send('ordinary');assert(!off.requests[0].id.includes('schema'));assert.equal(P.messageText(off.last()),'普通回答');
 console.log('structured API: multi-part history, dependency/parallel skills, native calls, markup isolation, web, one repair, incomplete/error, switch off passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
