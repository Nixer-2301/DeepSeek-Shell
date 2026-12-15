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
async function main(){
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
