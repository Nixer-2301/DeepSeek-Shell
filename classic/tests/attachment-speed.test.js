const assert=require('node:assert/strict');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const wait=ms=>new Promise(r=>setTimeout(r,ms));
function official(){
 const stats={inflight:0,max:0,uploads:0};
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init),path=new URL(req.url).pathname;
  if(path==='/api/v0/chat_session/create')return new Response(JSON.stringify(P.envelope({chat_session:{id:'fixture'}})),{headers:{'Content-Type':'application/json'}});
  if(path!=='/api/v0/file/upload_file')return null;
  stats.uploads++;stats.inflight++;stats.max=Math.max(stats.max,stats.inflight);await wait(40);stats.inflight--;return null;
 }});
 a.config.data={schema:1,records:{},prompts:{},preinjections:{}};a.config.promptEnabled=true;
 return Object.assign(a,{stats});
}
async function parallelSeed(){
 const a=official();await a.send('首轮并行上传');
 const requests=a.calls.filter(c=>c.call==='official');
 assert.equal(requests.length,1,'first turn and setup files share one completion request');
 const seed=requests[0];assert.equal(seed.body.prompt,'首轮并行上传');
 assert.deepEqual(seed.body.ref_file_ids.map(id=>a.files.get(id).file_name),P.seedFilenames,'setup files keep their fixed order');
 assert.equal(a.stats.uploads,3);assert(a.stats.max>=3,'template, commands and memory upload concurrently (max in flight '+a.stats.max+')');
}
async function prewarmed(){
 const a=official();
 await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat_session/create',{method:'POST',headers:{authorization:'fixture-only'},body:'{}'}));
 for(let i=0;i<100&&a.stats.uploads<3;i++)await wait(10);
 assert.equal(a.stats.uploads,3,'new session warms template, commands and memory while idle');
 await wait(80);const before=a.stats.uploads,started=Date.now();
 await a.send('预传后首轮');
 assert.equal(a.stats.uploads,before,'send reuses each warmed upload instead of uploading again');
 const seed=a.calls.find(c=>c.call==='official'&&c.body.prompt==='预传后首轮');
 assert.equal(a.calls.filter(c=>c.call==='official').length,1,'prewarmed first turn uses one completion request');
 assert.deepEqual(seed.body.ref_file_ids.map(id=>a.files.get(id).file_name),P.seedFilenames);
 assert(Date.now()-started<40,'no upload delay remains on the send path');
 // A warmed file is consumed once: the next new conversation uploads (or warms) fresh copies.
 const ids=new Set(seed.body.ref_file_ids);await wait(80);
 const b=a.calls.filter(c=>c.call==='official').flatMap(c=>c.body.ref_file_ids||[]);assert.equal(b.filter(id=>ids.has(id)).length,3);
}
async function retryKeepsSuccessfulParallelUploads(){
 const journal={},attempts={a:0,b:0,c:0},pre=new P.Preinjection(journal,async()=>{}),extras=['a','b','c'].map(name=>({name:name+'.txt',content:name}));
 const deps={resolve:async()=>({content:'template'}),extraFiles:async()=>extras,upload:async()=>({id:'template'}),uploadExtra:async extra=>{
  attempts[extra.content]++;await wait(extra.content==='a'?2:8);
  if(extra.content==='a'&&attempts.a===1)throw Error('fixture upload failure');
  return {id:extra.content};
 },authorize:async()=>{},prepareSeed:async()=>{},seed:async()=>({parent:123})};
 const original={prompt:'retry fixture',ref_file_ids:[]};
 await assert.rejects(pre.prepare('fixture',original,deps),/fixture upload failure/);
 assert.deepEqual(Array.from(journal.fixture.files,file=>file?.id),['template',undefined,'b','c']);
 await pre.prepare('fixture',original,deps);
 assert.deepEqual(Array.from(journal.fixture.files,file=>file?.id),['template','a','b','c']);
 assert.deepEqual(attempts,{a:2,b:1,c:1},'successful concurrent uploads are checkpointed and not repeated after another upload fails');
}
(async()=>{await parallelSeed();await prewarmed();await retryKeepsSuccessfulParallelUploads();console.log('attachment speed: parallel upload ordering, idle prewarm reuse, and per-file retry recovery passed');})().catch(e=>{console.error(e);process.exitCode=1;});
