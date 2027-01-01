// API preflight must not publish a half-created turn into another tab's save.
const assert=require('node:assert/strict');
const {paged}=require('./long-history.test.js');
const {environment}=require('./prompt-turn-runtime.test.js');
const request=(a,path,data)=>a.window.fetch(new Request('http://localhost/api/v0/'+path,{method:'POST',body:JSON.stringify(data)}));
const rename=(a,id,title)=>request(a,'chat_session/update_title',{chat_session_id:id,title,pinned:true});
const history=async(a,id)=>(await (await a.window.fetch('/api/v0/chat/history_messages?chat_session_id='+id)).json()).data.biz_data;
const deferred=()=>{let resolve;const pending=new Promise(r=>{resolve=r;});return {pending,resolve};};
function holdCatalog(a) {
  const entered=deferred(),catalog=deferred();
  a.window.ShellToolsAgent={setView(){},apiTurn:async()=>{}};
  a.host.localToolCatalog=()=>{entered.resolve();return catalog.pending;};
  return {started:entered.pending,release:catalog.resolve};
}
async function overlapping(kind,success){
  const {a,id,pages,writes}=paged(2,10,1),other='shell-other-1';
  const before=(await history(a,id)).chat_messages;
  const gate=holdCatalog(a);
  const args={chat_session_id:id,parent_message_id:2,prompt:'tentative turn',ref_file_ids:[],message_id:kind==='edit_message'?1:2,child_message_id:2};
  const result=request(a,'chat/'+kind,args).then(r=>r.text());
  await gate.started;
  // Both an unrelated rename and in-session metadata update can be persisted
  // while the original tab waits for local tools, attachment or prompt setup.
  await rename(a,other,'other saved');
  await rename(a,id,'mine saved');
  const preflightPage=JSON.parse(pages.get(id)[0]);
  const preflightHistory=await history(a,id);
  gate.release({ok:success});
  if(success)assert.match(await result,/fixture answer/);
  else await assert.rejects(result,/本地工具状态/);
  assert.equal(preflightPage.length,2,'uncommitted turn leaked to native storage');
  assert.equal(preflightPage.at(-1).status,'FINISHED','preflight changed the previous answer');
  assert.deepEqual(preflightHistory.chat_messages,before);
  assert.equal(a.calls.length,success?1:0);
  assert.equal(a.window.__shellAdapter.status().persistenceError,false);
  const now=await history(a,id);
  assert.equal(now.chat_session.title,'mine saved');
  assert.equal(now.chat_session.pinned,true);
  const expected=success?(kind==='continue'?2:kind==='regenerate'?3:4):2;
  assert.equal(now.chat_messages.length,expected);
  assert.equal(JSON.parse(pages.get(id)[0]).length,expected);
  assert(writes.slice(0,2).every(w=>w.changes.every(c=>c.meta.id!==id||!c.pages.length)));
  await rename(a,id,'more saves');
  await rename(a,other,'still writable');
  assert.equal(a.window.__shellAdapter.status().persistenceError,false);
}
async function legacyFailure(){
  const a=environment(),id=a.s.id;
  await a.send('first');
  const gate=holdCatalog(a);
  const pending=a.send('not sent',a.s.current_message_id);
  await gate.started;
  await rename(a,id,'keep it');
  const disk=a.saved.sessions[id];
  gate.release({ok:false});await assert.rejects(pending);
  assert.equal(disk.messages.length,2);
  assert.equal(disk.title,'keep it');
  assert.equal((await history(a,id)).chat_session.title,'keep it');
  assert.equal(a.calls.length,1);
}
async function overlapTwoSends(){
  const {a,id,pages}=paged(2,10,1),other='shell-other-1';
  const gate=holdCatalog(a);
  const pending=a.send('pending',2);
  await gate.started;
  a.host.localToolCatalog=async()=>({ok:true,tools:[]});
  await (await request(a,'chat/completion',{chat_session_id:other,parent_message_id:200,prompt:'other',ref_file_ids:[]})).text();
  assert.equal(JSON.parse(pages.get(id)[0]).length,2);
  gate.release({ok:true,tools:[]});await pending;
  const rows=[id,other].flatMap(key=>JSON.parse(pages.get(key).at(-1)).slice(-2));
  assert.equal(new Set(rows.map(m=>m.message_id)).size,4);
  assert(rows.every(m=>m.status==='FINISHED'));
}
async function oversizedAfterSummary(){
  const {a,id,pages,writes}=paged(28,2,0),rows=JSON.parse(pages.get(id)[0]);
  for(let i=0;i<5;i++)rows[i].fragments[0].content='x'.repeat(185000);
  rows[26].fragments[0].content='y'.repeat(100000);
  const original=JSON.stringify(rows);
  pages.set(id,[original]);
  const notices=[],el={style:{},dataset:{},set textContent(v){notices.push(v);}};
  a.context.document.getElementById=k=>k==='shell-context-notice'?el:null;
  await history(a,id);
  // If even the protected rows won't fit, rejecting before any API call is fine too.
  if(a.window.__shellArmContextCompact())await assert.rejects(a.send('pending',28),/上限|超出|过长/);
  assert.equal(writes.length,0,'summary could not be used; do not commit the unsent user question');
  assert.equal(pages.get(id)[0],original);
  assert.equal((await history(a,id)).chat_messages.length,28);
  assert(!a.calls.some(c=>c.call.startsWith('api-')));
  assert(!notices.some(text=>text.includes('压缩完成')));
}
async function switchDuringPreflight(){
  const {a,id,history,pages,post}=paged(30,500,1),other='shell-other-1';
  for(const key of [id,other]){
    const rows=JSON.parse(pages.get(key)[0]);
    rows[8].fragments[0].content='文'.repeat(200000);
    pages.get(key)[0]=JSON.stringify(rows);
  }
  await history();
  assert(a.window.__shellArmContextCompact());
  const gate=holdCatalog(a);
  const result=a.send('preflight',30);
  await gate.started;
  await history(other);
  assert(a.window.__shellArmContextCompact());
  gate.release({ok:true,tools:[]});
  await result;
  assert.equal(a.window.__shellCompactStatus().state,'queued','old preflight must not clear a different reservation');
  assert.equal(a.calls.filter(c=>c.call.startsWith('compact-')).length,0,'do not start a cancelled reservation after switching away');
  await post('delete',{chat_session_ids:[other]});
  assert.equal(a.window.__shellCompactStatus().state,'empty');
}
async function main(){
  await switchDuringPreflight();
  for(const op of ['completion','regenerate','edit_message','continue']){
    await overlapping(op,false);await overlapping(op,true);
  }
  await legacyFailure();await overlapTwoSends();await oversizedAfterSummary();
  console.log('preflight: isolated paged/legacy writes, title changes, overlapping sends, rollback and summary overflow passed');
}
main().catch(error=>{console.error(error);process.exitCode=1;});
