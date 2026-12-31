const assert=require('node:assert/strict');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const {environment}=require('./prompt-turn-runtime.test.js');
const size=128;
function rows(n,len=22){return Array.from({length:n},(_,i)=>({message_id:i+1,parent_id:i||null,role:i%2?'ASSISTANT':'USER',status:'FINISHED',ref_file_ids:[],fragments:[{type:i%2?'RESPONSE':'REQUEST',content:'z'.repeat(len)+i}],inserted_at:i,updated_at:i}));}
function paged(n,len,other=90){
  const a=environment(),id=a.s.id,store=a.config.data,entries={},pages=new Map(),writes=[],reads=[];
  a.context.document.getElementById=key=>key==='shell-context-notice'?{style:{},dataset:{}}:null;
  a.config.memoryEnabled=false;store.counter=n+1;
  for(let i=0;i<=other;i++){
    const key=i?'shell-other-'+i:id,session=i?{...a.s,id:key}:a.s;
    session.current_message_id=i?200:n;delete session.messages;store.sessions[key]=session;
    const data=rows(i?200:n,i?345:len),chunks=[];
    for(let j=0;j<data.length;j+=size)chunks.push(JSON.stringify(data.slice(j,j+size)));
    pages.set(key,chunks);entries[key]={count:data.length,stamp:'initial'};
  }
  let revision='0';a.config.historyIndex={revision,size,entries};
  a.host.save=async()=>assert.fail('full archive write');
  a.host.readHistory=async r=>{reads.push(r);return pages.get(r.session).slice(r.start,r.start+32);};
  a.host.saveHistory=async patch=>{
    assert.equal(patch.base,revision);writes.push(JSON.parse(JSON.stringify(patch)));
    const stamps={};revision=String(Number(revision)+1);
    for(const id of patch.removed)pages.delete(id);
    for(const c of patch.changes){const key=c.meta.id;stamps[key]=revision;if(!pages.has(key))pages.set(key,[]);
      for(const p of c.pages)pages.get(key)[p.index]=JSON.stringify(p.rows);
    }
    return {revision,stamps};
  };
  const history=async key=>(await (await a.window.fetch('/api/v0/chat/history_messages?chat_session_id='+(key||id))).json()).data.biz_data.chat_messages;
  const post=async(path,data)=>a.window.fetch(new Request('http://localhost/api/v0/chat_session/'+path,{method:'POST',body:JSON.stringify(data)}));
  return {a,id,reads,writes,pages,history,post};
}
async function largeArchive(){
  const {a,id,history,reads,pages}=paged(130,30,1);
  const page=JSON.parse(pages.get(id)[0]),m=page[1];
  m.fragments=P.fragments('visible','thinking');
  m.api_reasoning_content='private reasoning';
  m.shell_tools={phase:'done',final:'visible',calls:[],results:[]};
  m.web_agent={schema:1,steps:[]};
  m.tool_exchange=[{role:'assistant',content:'',tool_calls:[{id:'t'}]},
    {role:'tool',content:'x'.repeat(6_100_000)},{role:'assistant',content:'visible'}];
  pages.get(id)[0]=JSON.stringify(page);
  let bound;
  a.window.ShellToolsAgent={setView:(key,rows)=>{bound=rows;},displayText:record=>record.final};
  const shown=await history();
  assert.equal(shown.length,130);
  assert.equal(P.messageText(shown[1]),'visible');
  assert.equal(shown[1].fragments[0].content,'thinking');
  assert.equal(shown[1].thinking_enabled,true);
  for(const field of ['shell_tools','tool_exchange','web_agent','api_reasoning_content'])assert(!Object.hasOwn(shown[1],field));
  assert.equal(bound[1].tool_exchange[1].content.length,6_100_000);
  assert.equal(bound[1].api_reasoning_content,'private reasoning');
  assert.equal(bound[1].shell_tools.final,'visible');
  assert(JSON.stringify(shown).length<50000);
  await history('shell-other-1');
  assert.equal(a.s.messages.length,0,'release an oversized inactive session even with just two tabs');
  assert.equal((await history()).length,130);
  assert.equal(reads.filter(r=>r.session===id).length,2);
  assert.equal(bound[1].tool_exchange[1].content.length,6_100_000);
}
async function concurrentHistory(){
  const {a,id,history,pages}=paged(4,10,4);
  const batch=JSON.parse(pages.get(id)[0]);batch[0].ref_file_ids=['sample'];pages.get(id)[0]=JSON.stringify(batch);
  let release,ready;
  const pending=new Promise(resolve=>{ready=resolve;});
  a.host.attachmentInfo=()=>new Promise(resolve=>{release=resolve;ready();});
  const opening=history();await pending;
  for(let i=1;i<=4;i++)await history('shell-other-'+i);
  release([{id:'sample',file_name:'fixture.txt'}]);
  const result=await opening;
  assert.equal(result.length,4,'a tab waiting for file metadata must remain pinned');
  assert.equal(result[0].fragments[0].files[0].file_name,'fixture.txt');
}
function boundedBranch(){
  const messages=rows(11,5),s=new P.Sessions();
  messages[3].tool_exchange=[{role:'assistant',content:'call',tool_calls:[{id:'t'}]},
    {role:'tool',content:'x'.repeat(1_000_000)},{role:'assistant',content:'answer'}];
  messages[5].tool_exchange=[{role:'assistant',content:'call',tool_calls:[{id:'s'}]},
    {role:'tool',content:'observed'},{role:'user',content:'observation',shell_tool_images:['image']},
    {role:'assistant',content:'answer'}];
  messages[8].parent_id=6; // Do not cross the sibling pair.
  const run={session:{messages},userId:11,continuing:true,prefixText:'continue me'};
  const full=s.context(run);
  const limited=s.context(run,{forRequest:true});
  assert.deepEqual(P.recentContext(limited,true),P.recentContext(full,true));
  assert.deepEqual(s.context(run,{forRequest:true,summarize:true}),full);
  assert(!limited.some(m=>m.content===messages[7].fragments[0].content));
  Object.defineProperty(messages[0],'fragments',{get(){throw Error('expanded a discarded ancestor');}});
  assert.deepEqual(P.recentContext(s.context(run,{forRequest:true}),true),P.recentContext(full,true));
  messages[0].parent_id=2;
  assert.throws(()=>s.context(run,{forRequest:true}),/循环/);
  const chain=[{role:'user',content:'first long question'},...messages[5].tool_exchange.slice(2),{role:'user',content:'next'}];
  assert.deepEqual(P.recentContext(chain,false,32),chain.slice(-1),'never begin with a tool observation');
}
async function idleWarmup(){
  const list=async a=>(await(await a.window.fetch('/api/v0/chat_session/fetch_page')).json()).data.biz_data.chat_sessions;
  for(const result of ['success','tooLarge','failed']){
    const {a,id,history,reads,writes,pages}=paged(4,10,0);
    const idle=[];a.window.requestIdleCallback=callback=>idle.push(callback);
    const read=a.host.readHistory;
    a.host.readHistory=async q=>{
      const batch=await read(q);
      if(q.preview&&result==='failed')throw Error('preview failed');
      if(q.preview&&result==='tooLarge')return [];
      return batch;
    };
    assert.equal((await list(a)).length,1);
    await list(a);
    assert.equal(idle.length,1);assert.equal(reads.length,0);
    await idle.shift()();
    assert.equal(reads.length,1);assert.equal(reads[0].preview,true);assert.equal(reads[0].session,id);
    assert.equal(a.s.messages.length,0);assert.equal(writes.length,0);
    assert.equal((await history()).length,4);
    assert.equal(reads.length,result==='success'?1:2);
    assert.equal(a.s.messages[0].message_id,JSON.parse(pages.get(id)[0])[0].message_id);
  }
  const big=paged(100,12,0);
  big.a.window.requestIdleCallback=()=>assert.fail('background read of a long chat');
  await list(big.a);
  const removed=paged(2,12,0);
  let idle;removed.a.window.requestIdleCallback=callback=>{idle=callback;};
  await list(removed.a);
  await removed.post('delete',{chat_session_ids:[removed.id]});
  await idle();assert.equal(removed.reads.length,0);
}
function xhr(a,path,data){
  return new Promise((resolve,reject)=>{
    const req=new a.window.XMLHttpRequest();
    req.open(data?'POST':'GET','/api/v0/'+path);
    req.onload=()=>resolve(req);
    req.onerror=()=>reject(Error('local failure was reported as a network error'));
    req.send(data?JSON.stringify(data):undefined);
  });
}
async function draftBeforeWrite(){
  const {a,post,writes}=paged(2,12,0);
  const save=a.host.saveHistory;
  let release,started;
  const pending=new Promise(resolve=>{started=resolve;});
  const gate=new Promise(resolve=>{release=resolve;});
  a.host.saveHistory=async patch=>{started(patch);await gate;return save(patch);};
  const create=async()=> (await (await post('create',{})).json()).data.biz_data.chat_session.id;
  const draft=create();
  await new Promise(r=>setImmediate(r));
  let timer;
  const id=await Promise.race([draft,new Promise((_,reject)=>{timer=setTimeout(()=>reject(Error('blank chat waited for disk')),1000);})]).finally(()=>clearTimeout(timer));
  assert.equal(writes.length,0);
  const turn=xhr(a,'chat/completion',{chat_session_id:id,prompt:'first',ref_file_ids:[]});
  const patch=await pending;
  assert.equal(patch.changes.length,1);assert.equal(patch.changes[0].meta.id,id);
  assert.equal(patch.changes[0].pages[0].rows.length,2);
  const spare=await create();assert.notEqual(spare,id);
  assert.equal(a.calls.length,0,'first real turn must wait for its commit');
  release();const reply=await turn;
  assert.match(reply.responseText,/fixture answer/);
  assert.equal(a.calls.length,1);
  assert.equal(writes.length,2);
  assert(writes.every(p=>p.changes.every(c=>c.meta.id===id)),'do not save spare sessions');
  const failed=paged(2,12,0);
  failed.a.host.saveHistory=async()=>{throw Error('private fixture detail');};
  const blocked=await xhr(failed.a,'chat/completion',{chat_session_id:failed.id,prompt:'blocked',parent_message_id:2,ref_file_ids:[]});
  assert.match(blocked.responseText,/event: hint/);
  assert.match(blocked.responseText,/未发送.*保存/);
  assert.doesNotMatch(blocked.responseText,/private fixture|网络|event: ready/);
  assert.equal(failed.a.calls.length,0);
  assert.equal(failed.a.window.__shellAdapter.status().active,0);
}
async function attachmentOutage(){
  for(const failure of ['reject','missing','pending']){
    const {a,id,pages,history,writes}=paged(2,12,0);
    const rows=JSON.parse(pages.get(id)[0]),file='11111111-1111-1111-1111-111111111111';
    rows[0].ref_file_ids=[file];
    rows[0].attachment_info=[{id:file,file_name:'old.txt',file_size:42,signed_path:'fixture-path',content:'fixture-private'}];
    const original=JSON.stringify(rows);pages.get(id)[0]=original;
    a.host.attachmentInfo=async()=>{
      if(failure==='reject')throw Error('App 响应超时');
      if(failure==='pending')return new Promise(()=>{});
      return [null];
    };
    let timer;
    const result=await Promise.race([history(),new Promise((_,reject)=>{timer=setTimeout(()=>reject(Error('attachment blocked text')),1500);})]).finally(()=>clearTimeout(timer));
    assert.equal(result.length,2);assert.equal(P.messageText(result[0]),P.messageText(rows[0]));
    const placeholder=result[0].fragments[0].files[0];
    assert.equal(placeholder.file_name,'old.txt');assert.equal(placeholder.status,'FAILED');
    assert.doesNotMatch(JSON.stringify(result),/fixture-private|fixture-path/);
    assert.equal(pages.get(id)[0],original);assert.equal(writes.length,0);assert.equal(a.notices.length,0);
    a.host.attachmentInfo=async()=>[null];
    const blocked=await xhr(a,'chat/completion',{chat_session_id:id,prompt:'attached',parent_message_id:2,ref_file_ids:[file]});
    assert.match(blocked.responseText,/附件引用不完整/);assert.equal(a.calls.length,0);assert.equal(writes.length,0);
  }
}
async function attachmentBatches(){
  const {a,id}=paged(2,12,0),sizes=[];
  const ids=Array.from({length:101},(_,i)=>i.toString(16).padStart(36,'0'));
  a.host.attachmentInfo=async keys=>{
    sizes.push(keys.length);
    return keys.map(key=>({id:key,file_name:'fixture.txt',status:'SUCCESS'}));
  };
  const sent=await xhr(a,'chat/completion',{chat_session_id:id,prompt:'many files',parent_message_id:2,ref_file_ids:ids});
  assert.match(sent.responseText,/fixture answer/);
  assert.deepEqual(sizes,[100,1]);
  assert.deepEqual(a.calls[0].messages.at(-1).shell_attachments,ids);
}
async function pendingPreview(){
  const {a,history,reads}=paged(2,12,0);
  let idle,release;
  a.window.requestIdleCallback=fn=>{idle=fn;};
  const read=a.host.readHistory;
  a.host.readHistory=q=>q.preview?new Promise(resolve=>{release=resolve;}):read(q);
  await a.window.fetch('/api/v0/chat_session/fetch_page');
  const warming=idle();await new Promise(r=>setImmediate(r));
  const opened=history();await new Promise(r=>setImmediate(r));
  assert.equal(reads.length,1,'a foreground read must not wait for preview');
  release(['[]']);await warming;
  assert.equal((await opened).length,2);assert.equal(reads.length,1);
  const bad=paged(2,12,0);bad.a.host.readHistory=async()=>['[]'];
  const reply=await xhr(bad.a,'chat/history_messages?chat_session_id='+bad.id);
  assert.equal(reply.status,409);assert.match(reply.responseText,/本机聊天记录/);
  assert.equal(bad.writes.length,0);
}
async function main(){
  for(const [memory,n,expected] of [[8,20,true],[2,20,false],[8,3000,false]]){
    const {a,history,reads,post,id}=paged(n,500,1),phases=[];
    a.window.navigator={deviceMemory:memory};
    a.window.__shellFlow=(event,data)=>{if(event==='api_history_stage')phases.push(data.phase);};
    const original=await history();
    await history('shell-other-1');
    assert.deepEqual(await history(),original);
    assert.equal(reads.length,2);
    assert.equal(phases.includes('history_hit'),expected);
    await post('update_title',{chat_session_id:id,title:'renamed'});
    phases.length=0;
    await history();
    assert.ok(phases.includes('history_build'));
  }
  await draftBeforeWrite();await attachmentOutage();await attachmentBatches();await pendingPreview();
  await idleWarmup();
  boundedBranch();await largeArchive();await concurrentHistory();
  const n=12000,{a,id,reads,writes,pages,history,post}=paged(n,100);
  const list=(await(await a.window.fetch('/api/v0/chat_session/fetch_page')).json()).data.biz_data.chat_sessions;
  assert.equal(list.length,91);assert.equal(reads.length,0);
  await post('update_title',{chat_session_id:'shell-other-1',title:'renamed'});
  assert.equal(reads.length,0);assert.equal(writes[0].changes[0].count,200);assert.equal(writes[0].changes[0].pages.length,0);
  const [first,duplicate]=await Promise.all([history(),history()]);assert.equal(first.length,n);assert.equal(duplicate.length,n);
  assert.equal(reads.length,3);assert.ok(reads.every(r=>r.session===id));
  await a.send('synthetic turn',n);assert.equal(a.calls.length,1);
  const sent=a.calls[0].messages;assert.equal(sent.at(-1).content,'synthetic turn');
  assert.equal(sent.find(m=>m.role!=='system').role,'user');assert.ok(sent.length<n);
  assert.equal(writes.length,3);
  for(const patch of writes.slice(1)){
    assert.equal(patch.changes.length,1);assert.equal(patch.changes[0].meta.id,id);
    assert.equal(patch.changes[0].pages.length,1);assert.equal(patch.changes[0].pages[0].index,93);
    assert.ok(JSON.stringify(patch).length<80000);
  }
  assert.equal(writes[1].changes[0].pages[0].rows.at(-1).status,'WIP');
  assert.equal(writes[2].changes[0].pages[0].rows.at(-1).status,'FINISHED');
  for(let i=1;i<=4;i++)await history('shell-other-'+i);
  assert.equal((await history()).length,n+2);assert.equal(JSON.parse(pages.get(id)[0])[0].fragments[0].content,first[0].fragments[0].content);
  await post('delete',{chat_session_ids:['shell-other-3']});assert.equal(pages.has('shell-other-3'),false);
  const fail=paged(130,5,0);fail.a.host.saveHistory=async()=>{throw Error('write failed');};
  try{await fail.a.send('must not send',130);}catch{}
  assert.equal(fail.a.calls.length,0);assert.equal((await fail.history()).length,130);
  const rejected=paged(130,5,1);rejected.a.host.saveHistory=async()=>{throw Error('write failed');};
  await assert.rejects(rejected.post('delete',{chat_session_ids:['shell-other-1']}));
  assert.equal((await rejected.history('shell-other-1')).length,200,'failed deletion must restore unopened history');
  const fresh=new P.Sessions({schema:1,counter:130,sessions:{}});
  assert.match(fresh.create('api').id,/^shell-131-/);
  const bad=paged(130,5,0);bad.a.host.readHistory=async()=>['[]'];
  await assert.rejects(bad.history());assert.equal(bad.writes.length,0);
  const chain=[{role:'system',content:'policy'},{role:'user',content:'x'.repeat(50)},{role:'assistant',tool_calls:[{id:'a'}]},{role:'tool',content:'a'},{role:'user',content:'now'}];
  assert.deepEqual(P.recentContext(chain,false,18),[chain[0],chain[4]]);
  assert.throws(()=>P.recentContext(chain,false,9));
  assert.throws(()=>new P.Sessions().context({session:{messages:[{...rows(1)[0],parent_id:1}]},userId:1}),/循环/);
  console.log('paged history, revision ordering, rollback and whole turns passed');
}
module.exports={paged};if(require.main===module)main().catch(e=>{console.error(e);process.exitCode=1;});
