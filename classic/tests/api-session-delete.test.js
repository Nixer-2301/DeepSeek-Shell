const assert=require('node:assert/strict');
const {environment}=require('./prompt-turn-runtime.test.js');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const request=(a,path,body,method='POST')=>a.window.fetch('http://localhost/api/v0/chat_session/'+path,{method,...(body===undefined?{}:{body:JSON.stringify(body)})});
async function create(a){return (await(await request(a,'create',{})).json()).data.biz_data.chat_session.id;}
async function main(){
 const a=environment();await a.send('synthetic saved session');
 const second=await create(a);
 await request(a,'delete',{chat_session_ids:[a.s.id,second,second]});
 assert.deepEqual(Object.keys(a.saved.sessions),[]);
 const third=await create(a);await request(a,'delete',{chat_session_id:third});assert(!a.saved.sessions[third]);
 const fourth=await create(a);await request(a,'delete?chat_session_id='+fourth,undefined,'DELETE');assert(!a.saved.sessions[fourth]);
 const b=environment();await b.send('keep this fixture');
 for(const ids of [[],null,'invalid',[null],[''],[b.s.id,'not-found']]) {
  await assert.rejects(request(b,'delete',{chat_session_ids:ids}),/请选择|会话不属于/);
  assert(b.saved.sessions[b.s.id],'invalid batches must not partly delete');
 }
 b.saved.sessions[b.s.id].connection='official';
 const c=environment(false,{load:async()=>({connection:'api',data:P.copy(b.saved)})});
 await assert.rejects(request(c,'delete',{chat_session_ids:[b.s.id]}),/会话不属于/);
 const live=environment();live.result='hold';const response=live.send('running fixture');
 while(!live.pending)await new Promise(r=>setImmediate(r));
 const idle=await create(live);
 await assert.rejects(request(live,'delete',{chat_session_ids:[idle,live.s.id]}),/请先停止生成/);
 assert(live.saved.sessions[idle]);assert(live.saved.sessions[live.s.id]);
 await assert.rejects(request(live,'delete_all',{}),/请先停止生成/);
 live.pending.finish();await response;
 await request(live,'delete_all',{});assert.deepEqual(Object.keys(live.saved.sessions),[]);
 await request(live,'delete_all',{});
 const failed=environment();await failed.send('preserve fixture on disk failure');failed.host.save=async()=>{throw Error('fixture disk failure');};
 await assert.rejects(request(failed,'delete',{chat_session_ids:[failed.s.id]}),/未确认聊天是否已保存.*悬浮球.*核对聊天记录/);
 const recovered=await(await request(failed,'get?chat_session_id='+failed.s.id,undefined,'GET')).json();
 assert.equal(recovered.data.biz_data.chat_session.id,failed.s.id);
 await assert.rejects(request(failed,'delete',{chat_session_ids:[failed.s.id]}),/本机暂时无法保存.*悬浮球.*核对聊天记录/);
 console.log('API deletion: renderer array, batch, legacy/query, invalid/foreign atomicity, active-run guards and delete-all passed');
}
main().catch(error=>{console.error(error);process.exitCode=1;});
