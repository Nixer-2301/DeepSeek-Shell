const assert=require('node:assert/strict');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const {environment}=require('./prompt-turn-runtime.test.js');
const encoder=new P.SnapshotEncoder({text:'',reasoning:''},{deferEmptyResponse:true});
let fragments=[];
for(const next of [{text:'',reasoning:'思考'},{text:'',reasoning:'思考继续'},{text:'正文',reasoning:'思考继续'},{text:'正文后续',reasoning:'思考继续'},{text:'替换正文',reasoning:'新的思考'}]){
  for(const patch of encoder.patches(next)){
    if(patch.p==='response/fragments')fragments=patch.o==='SET'?patch.v:fragments.concat(patch.v);
    else{const index=Number(patch.p.split('/')[2]);assert(fragments[index]);fragments[index].content+=patch.v;}
  }
  assert.equal(fragments.filter(f=>f.type==='THINK').map(f=>f.content).join(''),next.reasoning);
  assert.equal(fragments.filter(f=>f.type==='RESPONSE').map(f=>f.content).join(''),next.text);
  if(!next.text)assert(!fragments.some(f=>f.type==='RESPONSE'),'empty response prematurely completes native thought title');
}
async function main(){
 const a=environment();a.result='hold';
 const pending=a.send('reasoning fixture');
 for(let i=0;i<20&&!a.pending;i++)await new Promise(r=>setImmediate(r));assert(a.pending);
 const event=delta=>'data: '+JSON.stringify({choices:[{delta}]})+'\n\n';
 a.pending.emit({type:'data',text:event({reasoning_content:'先思考'})});
 a.pending.emit({type:'data',text:event({reasoning_content:'然后继续'})});
 a.pending.emit({type:'data',text:event({content:'原始正文'})});
 a.pending.emit({type:'data',text:'data: {"choices":[{"delta":{},"finish_reason":"stop"}]}\n\n'});
 a.pending.emit({type:'end'});
 const wire=await pending;
 assert(wire.includes('response/thinking_enabled'));
 assert(wire.includes('elapsed_secs'));
 const answer=Object.values(a.saved.sessions)[0].messages.at(-1);
 assert.equal(answer.thinking_enabled,true);assert.equal(answer.fragments[0].content,'先思考然后继续');
 assert.equal(answer.fragments[1].content,'原始正文');assert.equal(answer.status,'FINISHED');
 const history=await(await a.window.fetch('http://localhost/api/v0/chat/history_messages?chat_session_id='+a.s.id)).json();
 assert(history.data.biz_data.chat_messages.at(-1).thinking_enabled);
 console.log('reasoning projection: deferred RESPONSE, linear deltas, implicit reasoning flag, elapsed time, history and immutable answer passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
