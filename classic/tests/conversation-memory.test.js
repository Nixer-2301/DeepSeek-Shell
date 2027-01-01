const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const {environment}=require('./prompt-turn-runtime.test.js'),P=require('../stable-src-1.1.9/assets/protocol.js');
const runtime=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8');
function fixture({auto=false,bad=false,commitError=false}={}){
 const a=environment(),requests=[],operations=[],profiles=new Map();let revision=1,summary='',compactions=0;
 const profile={auto,revision:0,summary:'',mode:'api'};
 a.window.ShellSkills={prompt:async()=> 'commands',list:async()=>'[]'};
 a.window.ShellMemory={snapshot:async()=>JSON.stringify({text:'GLOBAL MUST NOT LEAK',revision:99}),workspace:async text=>{
  const r=JSON.parse(text);operations.push(r);profiles.set(r.conversation,r.title||'story');
  if(r.operation==='register')return JSON.stringify({ok:true,profile,revision:0});
  if(r.operation==='compact'){compactions++;if(commitError)return JSON.stringify({ok:false,error:'changed while extracting'});summary=r.summary;profile.summary=summary;profile.signature=r.signature;profile.revision++;revision++;return JSON.stringify({ok:true,summary,items:[{text:'作品中甲负责乙',scope:'conversation'}]});}
  return JSON.stringify({ok:true,revision,profile,store_revision:0,text:'LOCAL '+r.conversation+'\n'+summary,relations:[{from:'甲',predicate:'负责',to:'乙'}]});
 },search:async()=>{throw Error('unexpected automatic search');}};
 a.host.stream=(id,messages,cb)=>{requests.push({id,messages:P.copy(messages)});queueMicrotask(()=>{let content='完成本次回答';if(id.startsWith('seed-'))content='初始化完成';if(id.startsWith('compact-'))content=bad?'not-json':JSON.stringify({summary:'作品摘要：甲负责乙',facts:[{value:'作品中甲负责乙',entities:[{name:'甲'},{name:'乙'}],relations:[{from:'甲',predicate:'负责',to:'乙'}]}]});cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content},finish_reason:'stop'}]})+'\n\n'});cb({type:'end'});});};
 vm.runInContext(runtime,a.context);
 const node=()=>({style:{},dataset:{},setAttribute(){},append(){},remove(){}});a.context.document.createElement=node;a.context.document.querySelectorAll=()=>[];
 // contextNote uses this lazy node; leave body absent so real DOM observers do not start.
 const oldGet=a.context.document.getElementById;a.context.document.getElementById=id=>id==='shell-context-notice'?node():oldGet(id);
 a.host.seedFiles=conversation=>a.window.__shellSeedFiles(conversation);
 return Object.assign(a,{requests,operations,profile,profiles,changed(){revision++;},get compactions(){return compactions;}});
}
async function main(){
 const fresh=fixture();
 fresh.host.seedFiles=(...args)=>fresh.window.__shellSeedFiles(...args);
 let releaseSearch;
 fresh.host.searchCapabilities=()=>new Promise(resolve=>{releaseSearch=resolve;});
 let timer;
 try{
  await Promise.race([fresh.send('first turn',null),new Promise((_,reject)=>{
   timer=setTimeout(()=>reject(Error('ordinary send waited for search capability')),1500);
  })]);
 }finally{clearTimeout(timer);releaseSearch?.({available:false});}
 assert.equal(typeof releaseSearch,'function');
 assert.deepEqual(fresh.operations.map(r=>r.operation),['register','snapshot']);
 assert(fresh.requests[0].messages.some(m=>m.content.includes('LOCAL api|'+fresh.s.id)));
 fresh.operations.length=0;
 await fresh.window.fetch('/api/v0/chat/history_messages?chat_session_id='+fresh.s.id);
 await new Promise(r=>setImmediate(r));
 assert.deepEqual(fresh.operations.map(r=>r.operation),['register'],'opening history must not build a discarded memory attachment');

 const disabled=fixture();disabled.config.memoryEnabled=false;disabled.host.memoryEnabled=false;disabled.config.promptEnabled=true;
 await disabled.send('记忆关闭的普通消息');
 assert.equal(disabled.operations.length,0);
 assert.equal(disabled.requests.length,1);
 assert(!disabled.requests[0].messages.some(m=>m.content.includes('当前对话的记忆资料')));
 assert.equal(disabled.window.__shellCompactStatus().state,'short');
 assert.equal(disabled.window.__shellArmContextCompact(),false);
 const browsing=environment(true),opened=[];
 browsing.window.ShellConversationMemory={register:async()=>opened.push('register')};
 browsing.window.__shellMemorySnapshot=async()=>{opened.push('snapshot');return {revision:0,content:'fixture'};};
 await new Promise(r=>setImmediate(r));
 for(const url of ['/api/v0/users/current','/api/v0/chat/history_messages?chat_session_id=fixture']){
  await (await browsing.window.fetch(url)).text();
 }
 await new Promise(r=>setImmediate(r));
 assert.deepEqual(opened,['register'],'official history should only register its workspace');
 const officialDisabled=environment(true);
 officialDisabled.config.promptEnabled=true;officialDisabled.config.memoryEnabled=false;
 officialDisabled.window.ShellConversationMemory={register:()=>assert.fail('disabled website memory')};
 officialDisabled.window.__shellMemorySnapshot=()=>assert.fail('disabled website memory');
 await officialDisabled.send('官网关闭记忆后发送预设');
 assert.deepEqual(officialDisabled.uploads.map(file=>file.file_name),P.seedFilenames.slice(0,2));
 const a=fixture();a.config.promptEnabled=true;await a.send('写作开始');
 const memory=()=>a.requests.at(-1).messages.find(x=>x.role==='system'&&x.content.includes('当前对话的记忆资料'));
 assert(memory().content.includes('LOCAL api|'+a.s.id));assert(!JSON.stringify(a.requests).includes('GLOBAL MUST NOT LEAK'));
 await a.send('继续',a.saved.sessions[a.s.id].current_message_id);assert(memory().content.includes('LOCAL api|'+a.s.id));
 a.changed();await a.send('修改后继续',a.saved.sessions[a.s.id].current_message_id);assert(memory());assert.equal(a.uploads.length,0);
 assert(!a.requests.some(x=>x.id.startsWith('compact-')),'no consent means no organizer model call');
 const tool=P.ToolProtocol.parse('<tool_use>\n{"tool":"memory_summary","arguments":{}}\n</tool_use>');assert.equal(tool.calls[0].function.name,'memory_summary');const r=a.window.ShellToolsAgent.record(a.s.id,999,'',tool.calls);await a.window.ShellToolsAgent.execute(r,'api|'+a.s.id,null,async()=>{});assert.equal(r.results[0].ok,true);assert.equal(r.results[0].result.relations[0].from,'甲');
 for(const options of [{auto:true},{auto:true,bad:true},{auto:true,commitError:true}]){
  const b=fixture(options);const count=options.bad||options.commitError?14:32;
  // Keep the middle below one chunk and the last 20 below the fallback threshold.
  for(let i=0;i<count;i++)await b.send('第'+i+'节 '+('设定'.repeat(i<2?46000:800)),b.saved.sessions[b.s.id].current_message_id);
  assert(!b.requests.some(x=>x.id.startsWith('compact-')));
  assert(b.window.__shellArmContextCompact());
  await b.send('本次提问',b.saved.sessions[b.s.id].current_message_id);
  assert(b.requests.some(x=>x.id.startsWith('compact-')),'consented long conversation invokes organizer');const record=b.saved.contextCompactions[b.s.id];
  if(options.bad||options.commitError){assert(!record,'failed parse/commit never advances compaction boundary');assert(b.requests.filter(x=>x.id.startsWith('api-')).at(-1).messages.some(x=>x.content.includes('第0节')),'old source survives organizer failure');}
  else {
   assert.equal(record.start,5);assert.equal(record.covered,45);
   const input=b.requests.find(x=>x.id.startsWith('compact-')).messages[1].content;
   assert.equal(JSON.parse(input).length,40);assert(!input.includes('第2节 '));assert(!input.includes('第23节 '));
   assert(input.includes('第3节 ')&&input.includes('第22节 '));
   const wire=b.requests.at(-1).messages;
   assert(wire.some(m=>m.content.includes('第2节 '))&&wire.some(m=>m.content.includes('第23节 ')));
   assert(!wire.some(m=>m.content.includes('第3节 ')));
   assert(record&&record.workspaceManaged);assert.equal(record.summary,'作品摘要：甲负责乙');const results=b.saved.sessions[b.s.id].messages.flatMap(x=>x.shell_tools?.results||[]);assert(results.some(x=>x.name==='memory_organize'&&x.ok));const messages=b.requests.filter(x=>x.id.startsWith('api-')).at(-1).messages;assert(messages.some(x=>x.role==='system'&&x.content.includes('Earlier conversation summary')&&x.content.includes(record.summary)));
   // The current turn uses the pre-commit memory attachment and the new summary.
   // Only the next snapshot can reflect the separately committed workspace.
   assert(messages.some(x=>x.role==='system'&&x.content.includes('当前对话的记忆资料')));
   await b.send('继续下一轮',b.saved.sessions[b.s.id].current_message_id);
   const next=b.requests.at(-1).messages;
   assert(next.some(x=>x.role==='system'&&x.content.includes('当前对话的记忆资料')&&x.content.includes(record.summary)));
   assert.equal(b.operations.filter(x=>x.operation==='compact').length,1);
  }
 }
 const popup=fixture(),dom=popup.context.document,nodes=new Map(),get=dom.getElementById;
 const notice=get('shell-context-notice');
 dom.getElementById=id=>id==='shell-context-notice'?notice:nodes.get(id)||get(id);
 dom.createElement=()=>({style:{},dataset:{},setAttribute(){},append(...children){this.children=children;},remove(){nodes.delete(this.id);}});
 dom.body={append(el){nodes.set(el.id,el);}};
 popup.host.stream=(id,messages,cb)=>queueMicrotask(()=>cb({type:'error',message:'context_length_exceeded'}));
 await popup.send('overflow');
 const offer=nodes.get('shell-compact-offer');
 assert(offer);assert.equal(offer.children[0].textContent,'压缩');
 assert.equal(offer.children[0].style.background,'#788296');
 offer.children[0].onclick();
 assert.equal(notice.dataset.kind,'warning');assert.equal(notice.textContent,'当前上下文不足20万，不能进行压缩');
 offer.children[1].onclick();assert(!nodes.has('shell-compact-offer'));
 assert.equal(popup.compactions,0);
 const huge=fixture();
 for(let i=0;i<5;i++)await huge.send('large'+i+(i>=3?'文'.repeat(105000):''),huge.saved.sessions[huge.s.id].current_message_id);
 assert.equal(huge.requests.filter(x=>x.id.startsWith('compact-')).length,0);
 huge.window.__shellArmContextCompact();
 await huge.send('active question',huge.saved.sessions[huge.s.id].current_message_id);
 assert(huge.requests.filter(x=>x.id.startsWith('compact-')).length>1);
 const compacted=huge.saved.contextCompactions[huge.s.id];
 assert.equal(compacted.start,5);assert.equal(compacted.covered,10);
 assert(huge.requests.at(-1).messages.some(m=>m.content==='active question'));
 assert(huge.requests.at(-1).messages.some(m=>m.content==='large2'));
 assert(!huge.requests.at(-1).messages.some(m=>m.content.startsWith('large3')));
 const cancelled=fixture();for(let i=0;i<14;i++)await cancelled.send('旧原文 '+('正文'.repeat(8000)),cancelled.saved.sessions[cancelled.s.id].current_message_id);cancelled.profile.auto=true;cancelled.window.__shellArmContextCompact();
 const previousStream=cancelled.host.stream;let organizing=false;cancelled.host.stream=(id,messages,callback)=>{if(id.startsWith('compact-')){organizing=true;return;}previousStream(id,messages,callback);};
 const pending=cancelled.send('触发整理',cancelled.saved.sessions[cancelled.s.id].current_message_id);for(let i=0;!organizing&&i<100;i++)await new Promise(resolve=>setImmediate(resolve));assert(organizing);await cancelled.window.fetch(new Request('http://localhost/api/v0/chat/stop_stream',{method:'POST',body:JSON.stringify({chat_session_id:cancelled.s.id})}));await assert.rejects(pending);assert.equal(cancelled.compactions,0);assert(!cancelled.saved.contextCompactions[cancelled.s.id]);
 const official=environment(true);let officialRevision=1,officialContent='官网作品设定';const ids=[];
 official.window.ShellSkills={prompt:async()=> 'commands',list:async()=>'[]'};
 official.window.ShellMemory={snapshot:async()=>{throw Error('global snapshot must not be used');},workspace:async text=>{const r=JSON.parse(text);ids.push(r.conversation);assert(r.conversation.endsWith('|fixture'));if(r.operation==='register'){assert.equal(r.mode,'official');return JSON.stringify({ok:true,profile:{auto:false}});}return JSON.stringify({ok:true,text:officialContent,revision:officialRevision,profile:{auto:false},relations:[]});}};
 vm.runInContext(runtime,official.context);await official.send('官网继续写',2);assert.equal(official.uploads.filter(x=>x.file_name==='记忆.txt').length,1);await official.send('官网再继续',4);assert.equal(official.uploads.filter(x=>x.file_name==='记忆.txt').length,1);officialRevision++;officialContent='删除旧设定后的新快照';await official.send('更新后继续',4);assert.equal(official.uploads.filter(x=>x.file_name==='记忆.txt').length,2);assert(official.uploads.at(-1).content.includes('新快照'));assert(ids.length>0);
 console.log('conversation memory: first/change-only scoped attachment, no global leak or unsolicited recall, summary tool, consented structured compaction, current-turn snapshot and failure-preserved original passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
