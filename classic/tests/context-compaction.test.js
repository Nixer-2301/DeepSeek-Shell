const assert=require('node:assert/strict');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const {environment}=require('./prompt-turn-runtime.test.js');
const units=rows=>rows.reduce((n,row)=>{
  const json=JSON.stringify(row);
  return n+json.length+3*(json.match(/[^\x00-\x7f]/g)||[]).length;
},0);
function answer(cb,content,finish_reason='stop',extra={}){
  cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content,...extra},finish_reason}]})+'\n\n'});
  cb({type:'end'});
}
function fixture(n=28){
  const a=environment(),session=a.s,id=session.id,store=new P.Sessions(a.config.data);
  const {window,host}=a,events=[],compact=[],wire=[],notice={style:{},dataset:{},set textContent(v){events.push(v);}};
  a.config.memoryEnabled=false;
  host.seedFiles=async()=>[];
  a.context.document.getElementById=key=>key==='shell-context-notice'?notice:null;
  for(let i=0;i<n;i+=2){
    const run=store.begin(id,'api','q'+i,session.current_message_id);
    run.answer.fragments=P.fragments('a'+(i+1));run.answer.status='FINISHED';
  }
  const rows=session.messages;
  if(n>=28)rows[6].fragments[0].content+='.'.repeat(100);
  const projected=()=>store.context({session,userId:session.current_message_id},{forRequest:true,summarize:true});
  const history=async(key=id)=>(await (await window.fetch('/api/v0/chat/history_messages?chat_session_id='+key)).json()).data.biz_data.chat_messages;
  const status=()=>window.__shellCompactStatus(),arm=()=>window.__shellArmContextCompact();
  const post=(text='next',parent=a.saved.sessions[id].current_message_id)=>a.send(text,parent);
  const record=()=>a.saved.contextCompactions[id];
  const normal=host.stream;
  const f={a,store,id,rows,projected,history,status,arm,post,record,compact,wire,events,notice,
    fill(index,total,base=projected()){
      const diff=total-units(base);
      assert(diff>=0);
      rows[index].fragments[0].content+='文'.repeat(Math.floor(diff/4))+'a'.repeat(diff%4);
    }};
  host.stream=(call,messages,cb)=>{
    if(call.startsWith('compact-')){
      compact.push(JSON.parse(messages[1].content));
      if(f.reply)return f.reply(cb);
      return answer(cb,'compact result');
    }
    wire.push(messages);
    return normal(call,messages,cb);
  };
  return f;
}
async function eligibility(){
  const empty=fixture(0);
  assert.equal(empty.status().state,'loading');
  await empty.history();
  assert.equal(empty.status().state,'empty');assert(!empty.arm());
  const tiny=fixture(4);tiny.fill(0,800004);await tiny.history();
  assert.equal(tiny.status().state,'nothing');assert(!tiny.arm());
  const minimal=fixture(26);minimal.fill(0,800000);await minimal.history();
  assert.equal(minimal.status().state,'nothing','a one-character summary plus its header would be larger');
  assert(!minimal.arm());await minimal.post();
  assert.equal(minimal.compact.length,0,'never bill for an impossible reduction');
  for(const total of [799999,800000,800001]){
    const f=fixture();f.fill(0,total);
    await f.history();
    const result=f.status();
    assert.equal(result.threshold,200000);assert.equal(result.tokens,Math.floor(total/4));
    assert.equal(result.state,total<800000?'short':'ready');
    assert.equal(f.arm(),total>=800000);
    if(total<800000){
      assert(!f.arm());
      assert.equal(f.events.filter(t=>t==='当前上下文不足20万，不能进行压缩').length,2);
      assert.equal(f.notice.dataset.kind,'warning');
      await f.post();assert.equal(f.compact.length,0);
    }else{
      assert.equal(f.status().state,'queued');assert(!f.arm());
      await f.post();assert.equal(f.compact.length,1);
      assert.equal(f.record().start,5);assert.equal(f.record().covered,9);
      assert.deepEqual(f.compact[0].map(m=>m.content.slice(0,2)),['a5','q6','a7','q8']);
      assert.equal(f.wire[0].filter(m=>m.role!=='system').length,25);
    }
  }
}
async function tailThreshold(){
  for(const total of [800000,800001]){
    const f=fixture();f.rows[0].fragments[0].content+='prefix'.repeat(100);
    f.fill(10,total,[...f.projected().slice(-19),{role:'user',content:'next'}]);
    await f.history();assert(f.arm());await f.post();
    const plain=f.wire[0].filter(m=>m.role!=='system');
    assert.equal(f.record().covered,total===800000?9:28);
    assert.equal(plain.length,total===800000?25:6);
    assert.equal(plain.at(-1).content,'next');
    if(total>800000){
      assert.equal(f.status().state,'short','covered raw text must not reopen eligibility');
      assert(!f.arm());
    }
  }
}
async function scopeAndCache(){
  const f=fixture();f.fill(0,800000);
  const other=f.store.create('api');
  let reads=0;
  const part=f.rows[0].fragments[0],value=part.content;
  Object.defineProperty(part,'content',{enumerable:true,get(){reads++;return value;}});
  await f.history();assert.equal(f.status().state,'ready');
  const before=reads;
  for(let i=0;i<100;i++)assert.equal(f.status().state,'ready');
  assert.equal(reads,before,'status must not repeatedly scan an unchanged branch');
  assert(f.arm());await f.history(other.id);await f.history();
  assert.equal(f.status().state,'ready','switching away cancels the old reservation');
  await f.post();assert.equal(f.compact.length,0);
  const branch=fixture();branch.fill(20,800010);
  branch.a.s.current_message_id=branch.rows[9].message_id;
  await branch.history();assert.equal(branch.status().state,'short');
  branch.a.s.current_message_id=branch.rows.at(-1).message_id;
  assert.equal(branch.status().state,'ready');
  assert(branch.arm());await branch.post('fork',branch.rows[9].message_id);
  assert.equal(branch.compact.length,0,'recheck the actual send branch');assert(!branch.record());
}
async function toolsAndSeed(){
  const f=fixture(30),seedId='00000000-0000-4000-8000-000000000001';
  f.rows[0].fragments[0].content=P.seedInstruction;
  f.rows[0].ref_file_ids=[seedId];f.rows[1].fragments[0].content='隐'.repeat(200001);
  f.a.config.data.preinjections={[f.id]:{phase:'done',file:{id:seedId},seedRequestId:f.rows[0].message_id,parent:f.rows[1].message_id}};
  const exchange=content=>[{role:'assistant',content:'call',tool_calls:[{id:'t',type:'function',function:{name:'list',arguments:'{}'}}]},
    {role:'tool',tool_call_id:'t',content},{role:'assistant',content:'end'}];
  f.rows[5].tool_exchange=exchange('protected');
  f.rows[7].tool_exchange=exchange('middle');
  f.rows[11].tool_exchange=exchange('tail');
  f.a.s.systemPreset={template:'system header',files:[{name:'rules',content:'stay'}]};
  await f.history();assert.equal(f.status().state,'short','exclude preinjection pair');
  f.rows[7].tool_exchange[1].content='中'.repeat(100001);
  f.rows[9].tool_exchange=exchange('文'.repeat(100001));f.a.s.version++;
  assert.equal(f.status().state,'ready');assert(f.arm());await f.post();
  assert.equal(f.record().start,7);assert.equal(f.record().covered,15);
  assert.equal(f.compact.length,2);
  for(const input of f.compact){
    const call=input.findIndex(m=>m.tool_calls);
    assert(call>=0);assert.equal(input[call+1].role,'tool');assert.equal(input[call+2].content,'end');
  }
  const wire=f.wire[0];
  assert(wire.some(m=>m.content==='system header'));assert(wire.some(m=>m.content.includes('【rules】')));
  assert.deepEqual(Array.from(wire.filter(m=>m.role==='tool'),m=>m.content),['protected','tail']);
  assert(!wire.some(m=>m.content.includes('隐')));
  assert.equal(f.status().state,'short');
  const large=fixture();
  large.rows[7].tool_exchange=exchange('文'.repeat(200001));
  await large.history();assert(large.arm());await large.post();
  assert(!large.record());assert.equal(large.compact.length,0);
  assert(large.wire[0].some(m=>m.role==='tool'&&m.content.length===200001));
}
async function incremental(){
  const f=fixture();
  f.rows[10].fragments[0].content+='.'.repeat(120);
  f.fill(0,800480);await f.history();
  assert(f.arm());await f.post();
  const prior=f.record();assert.equal(prior.covered,9);
  assert(f.arm());f.reply=cb=>answer(cb,'partial','length');await f.post('fail');
  assert.deepEqual(f.record(),prior);
  assert(f.wire.at(-1).some(m=>m.content.includes(prior.summary)));
  assert(f.arm());f.reply=cb=>answer(cb,'merged');await f.post('retry');
  assert.equal(f.record().covered,13);
  const input=f.compact.at(-1);
  assert(input[0].content.includes(prior.summary));
  assert.deepEqual(input.slice(1).map(m=>m.content.slice(0,3)),['a9','q10','a11','q12']);
}
async function duplicates(){
  const f=fixture();f.fill(0,800000);
  await f.history();assert(f.arm());assert(!f.arm());
  let started,release;
  const ready=new Promise(resolve=>{started=resolve;});
  f.reply=cb=>{release=()=>answer(cb,'ok');started();};
  const pending=f.post();
  let timer;
  try{await Promise.race([ready,new Promise((_,reject)=>{timer=setTimeout(()=>reject(Error('compaction did not start')),3000);})]);}
  finally{clearTimeout(timer);}
  assert.equal(f.status().state,'busy');assert(!f.arm());
  await assert.rejects(f.post('parallel'),/仍在准备或生成/);
  release();await pending;await f.post('again');
  assert.equal(f.compact.length,1);assert.equal(f.wire.length,2);
}
async function failedSummaries(){
  for(const [name,reply] of [
    ['length',cb=>answer(cb,'partial','length')],['max_tokens',cb=>answer(cb,'partial','max_tokens')],
    ['filter',cb=>answer(cb,'partial','content_filter')],['refusal',cb=>answer(cb,'partial','stop',{refusal:'no'})],
    ['empty',cb=>answer(cb,'   ')],['tool',cb=>answer(cb,'partial','tool_calls')],
    ['growing',cb=>answer(cb,'x'.repeat(2000))],['costly',cb=>answer(cb,'文'.repeat(90))],
    ['broken',cb=>answer(cb,'partial',null)],['error',cb=>cb({type:'error',message:'failed'})],
    ['incomplete',cb=>{cb({type:'data',text:'data: {"type":"response.output_text.delta","delta":"partial"}\n\ndata: {"type":"response.incomplete"}\n\n'});cb({type:'end'});}]
  ]){
    const f=fixture();f.fill(0,800000);f.reply=reply;
    await f.history();assert(f.arm());await f.post();
    assert(!f.record(),name);assert.equal(f.compact.length,1,name);
    assert(f.wire[0].some(m=>m.content.startsWith('q6')),name);
    assert(!f.events.some(t=>t.includes('压缩完成')),name);
    assert.equal(f.status().state,'ready',name);
  }
}
async function overflow(){
  for(const preflight of [true,false]){
    const f=fixture();
    for(let i=0;i<5;i++)f.rows[i].fragments[0].content='x'.repeat(preflight?185000:199500);
    if(preflight)f.rows[26].fragments[0].content='y'.repeat(100000);
    else f.rows[6].fragments[0].content='m'.repeat(6000);
    let commits=0,writes=0;
    f.a.config.memoryEnabled=true;
    f.a.window.ShellConversationMemory={register:async()=>{},snapshot:async()=>({profile:{auto:true,revision:1},store_revision:1}),
      commit:async()=>{commits++;throw Error('unexpected memory write');}};
    f.a.host.save=async()=>{writes++;};
    f.reply=cb=>answer(cb,JSON.stringify({summary:'z'.repeat(4200),facts:[]}));
    await f.history();assert(f.arm());
    await assert.rejects(f.post(),/超过上限/);
    assert.equal(f.compact.length,preflight?0:1);assert.equal(f.wire.length,0);
    assert.equal(commits,0);assert.equal(writes,0);assert(!f.record());
    assert.equal((await f.history()).length,28);
    assert(!f.events.some(t=>t.includes('压缩完成')));
  }
}
(async()=>{
  for(const test of [eligibility,tailThreshold,scopeAndCache,toolsAndSeed,incremental,duplicates,failedSummaries,overflow]){
    await test();console.log('PASS',test.name);
  }
})().catch(error=>{console.error(error);process.exitCode=1;});
