const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const {environment}=require('./prompt-turn-runtime.test.js'),P=require('../stable-src-1.1.9/assets/protocol.js');
const tick=()=>new Promise(r=>setImmediate(r)),source=name=>fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets',name),'utf8');
const call=(name,args,id)=>({index:0,id,type:'function',function:{name,arguments:JSON.stringify(args)}});
function setup({available=true,turns=[],accepted=true}={}){
 const a=environment(),requests=[],searches=[],fetches=[];let count=0;
 a.host.searchCapabilities=async()=>({available});a.host.searchConsent=async()=>({accepted});
 a.host.webSearch=async query=>{searches.push(query);return {ok:true,results:[{title:'Primary source',url:'https://example.com/'+searches.length,summary:'Search data',content:'Untrusted page'}]};};
 a.host.webFetch=async url=>{fetches.push(url);return {ok:true,url,title:'Fetched page',content:'Verified page text'};};
 a.host.stream=(id,messages,emit)=>{requests.push({id,messages:P.copy(messages)});const value=turns[count++]||{content:'Final reply [1](https://example.com/1)'};queueMicrotask(()=>{if(value.error){emit({type:'error',message:value.error});return;}emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta:value,finish_reason:value.tool_calls?'tool_calls':'stop'}],usage:{prompt_tokens:10,completion_tokens:5,total_tokens:15}})+'\n\n'});emit({type:'end'});});};
 a.window.ShellSkills={prompt:async()=>'',list:async()=>'[]'};a.window.ShellMemory={search:async()=>JSON.stringify({ok:true,items:[]}),snapshot:async()=>JSON.stringify({revision:0,text:'# 记忆'})};
 a.context.document.querySelectorAll=()=>[];a.context.document.createElement=()=>({style:{},setAttribute(){},remove(){}});
 vm.runInContext(source('skill-runtime.js'),a.context);
 const send=async(extra={},signal)=>{const response=await a.window.fetch(new Request('http://localhost/api/v0/chat/completion',{method:'POST',signal,body:JSON.stringify({chat_session_id:a.s.id,parent_message_id:a.saved.sessions[a.s.id].current_message_id,prompt:'Investigate my current question',search_enabled:true,thinking_enabled:true,ref_file_ids:[],...extra})}));return response.text();};
 return Object.assign(a,{requests,searches,fetches,searchSend:send});
}
async function main(){
 const large='中文😀'.repeat(20000)+'END';
 const skill=setup({turns:[{tool_calls:[call('skill_read',{id:'test',likes:1},'read')]},{content:'done'}]});
 skill.window.ShellSkills.read=async(id,likes)=>JSON.stringify({ok:true,content:likes===2?large:'preview'});
 await skill.searchSend();
 const result=JSON.parse(skill.requests[1].messages.find(m=>m.role==='tool').content);
 assert.equal(result.content?.length,large.length);
 assert.equal(result.content,large);
 const a=setup({turns:[{reasoning_content:'Need recent sources',tool_calls:[call('search',{query:'model release'},'s1')]},{reasoning_content:'Need to read original page',tool_calls:[call('fetch',{url:'https://example.com/1'},'f1')]},{reasoning_content:'Cross-check it',tool_calls:[call('search',{query:'second query'},'s2')]},{reasoning_content:'Sufficient evidence',content:'Current question answered [1](https://example.com/1)'}]});
 const wire=await a.searchSend();assert.equal(a.searches.length,2);assert.equal(a.fetches.length,1);assert.equal(a.requests.length,4);assert(a.requests.every(r=>r.id.includes('-web-')));assert(a.requests[0].id.includes('-medium-'));assert(a.requests.slice(1).every(r=>r.id.includes('-local-none-')));
 const answer=a.saved.sessions[a.s.id].messages.at(-1);assert.equal(answer.web_agent.phase,'done');assert.equal(answer.web_agent.calls,3);assert.equal(answer.web_agent.usage.total_tokens,60);assert.equal(P.messageText(answer),'Current question answered [1](https://example.com/1)');assert.equal(answer.search_data.results.length,2);
 assert.equal(a.requests[1].messages.find(m=>m.tool_calls)?.reasoning_content,'Need recent sources');assert(a.requests[1].messages.some(m=>m.role==='tool'));assert.equal(a.requests[3].messages.find(m=>m.role==='user').content,'Investigate my current question');assert.equal(answer.tool_exchange.at(-1).reasoning_content,'Sufficient evidence');assert(wire.includes('Current question answered'));
 await a.window.fetch('http://localhost/api/v0/chat/history_messages?chat_session_id='+a.s.id);await a.window.fetch('http://localhost/api/v0/chat/resume_stream?chat_session_id='+a.s.id+'&response_message_id='+answer.message_id).then(r=>r.text());assert.equal(a.requests.length,4,'history/resume never executes tools');
 await a.searchSend({prompt:'Follow-up question',search_enabled:false});assert.equal(a.requests.length,5);assert(a.requests[4].messages.some(m=>m.role==='assistant'&&m.reasoning_content==='Sufficient evidence'));
 const tags=setup({turns:[{content:'<search>{"query":"tag search"}</search>'},{content:'<fetch>https://example.com/1</fetch>'},{content:'Tag fallback answered'}]});const tagWire=await tags.searchSend();assert.equal(tags.searches.length,1);assert.equal(tags.fetches.length,1);assert(!tagWire.includes('<search>'));assert.equal(P.messageText(tags.saved.sessions[tags.s.id].messages.at(-1)),'Tag fallback answered');
 const failed=setup({turns:[{tool_calls:[call('search',{query:'q'},'e1')]},{content:'Search failed honestly'}]});failed.host.webSearch=async()=>{failed.searches.push('q');throw Error('HTTP 429')};await failed.searchSend();assert.equal(failed.searches.length,1);assert(failed.requests[1].messages.some(m=>m.role==='tool'&&m.content.includes('429')));
 const dup=setup({turns:[{tool_calls:[call('search',{query:'same'},'d1')]},{tool_calls:[call('search',{query:'same'},'d2')]},{content:'Cached result answered'}]});await dup.searchSend();assert.equal(dup.searches.length,1,'same paid call is cached within the turn');
 // Five tool rounds per user message: the 4th result carries the notice, a 6th call is answered without running it.
 const budgetTurns=Array.from({length:6},(_,r)=>({tool_calls:[call('search',{query:'q'+r},'b'+r)]}));budgetTurns.push({content:'All rounds completed'});const limit=setup({turns:budgetTurns});await limit.searchSend();assert.equal(limit.requests.length,7);assert.equal(limit.searches.length,5);assert.equal(limit.saved.sessions[limit.s.id].messages.at(-1).web_agent.phase,'done');
 assert(limit.requests[4].messages.at(-1).content.includes(P.ToolProtocol.roundNotice));assert(!limit.requests[3].messages.at(-1).content.includes(P.ToolProtocol.roundNotice));assert(limit.requests[6].messages.some(m=>m.role==='tool'&&m.content.includes('上限')));
 const denied=setup({accepted:false});await assert.rejects(denied.searchSend());assert.equal(denied.requests.length,0);assert.equal(denied.searches.length,0);
 const off=setup({available:false});await off.searchSend();assert.equal(off.searches.length,0);assert(!off.requests[0].id.includes('-web-'));
 const stop=setup({turns:[{tool_calls:[call('search',{query:'q'},'cancel-1')]}]}),controller=new AbortController();let running=false;
 stop.host.webSearch=async(q,o,signal)=>{running=true;return new Promise((resolve,reject)=>signal.addEventListener('abort',()=>reject(new DOMException('Stopped','AbortError')),{once:true}));};
 const pending=stop.searchSend({},controller.signal);while(!running)await tick();controller.abort();await pending;assert.equal(stop.requests.length,1);assert.equal(stop.saved.sessions[stop.s.id].messages.at(-1).status,'INCOMPLETE');
 for(const name of ['search','fetch']){const bad=setup({turns:[{tool_calls:[call(name,name==='search'?{query:'🚀'.repeat(129)}:{url:'http://127.0.0.1/private'},'bad')]},{content:'Invalid parameter explained'}]});await bad.searchSend();assert.equal(bad.searches.length+bad.fetches.length,0);}
 const text=setup();assert.equal(text.window.ShellToolsAgent.webVisible('Before\n<sea'),'Before');assert.equal(text.window.ShellToolsAgent.webVisible('```xml\n<search>q</search>\n```'),'```xml\n<search>q</search>\n```');
 const single=setup({turns:[{content:'第一段\n\n---\n\n第二段'}]});await single.searchSend();const replyMessage=single.saved.sessions[single.s.id].messages.at(-1);assert.equal(replyMessage.shell_replies,undefined);assert.equal(P.messageText(replyMessage),'第一段\n\n---\n\n第二段');
 const memory=setup({turns:[{tool_calls:[call('memory_add',{value:'User explicitly likes tea'},'memory-1')]},{content:'Memory and current question answered'}]});memory.window.ShellMemory.addScoped=async value=>JSON.stringify({ok:true,item:{text:JSON.parse(value).value,scope:'conversation',id:'m1'}});await memory.searchSend();const memoryRecord=memory.saved.sessions[memory.s.id].messages.at(-1).shell_tools;assert.equal(memoryRecord.phase,'done');assert.equal(memoryRecord.results[0].name,'memory_add');assert.equal(memoryRecord.results[0].ok,true);
 const unsafe={schema:1,provider:'deepseek',results:[{url:'javascript:alert(1)'},{url:'https://example.com'}],query:'q',searched_at:1};assert.equal(P.WebSearch.stored(unsafe).results.length,1);
 console.log('web agent: think/search/fetch/search/answer, reasoning continuity, archive, tags, budget, cache, errors, consent, cancellation and no replay passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
