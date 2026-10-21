const assert=require('assert'),fs=require('fs'),vm=require('vm');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const sid=process.env.DEBUG_SESSION_ID||'shell-v141-entry-login-migration-fd277d';
async function trace(data){await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:sid,msg:'empty-store-runtime',hypothesisId:'H3',data})}).catch(()=>{});}
async function main(){
  let emptyAccepted=false; try{const s=new P.Sessions({});s.recover();emptyAccepted=true;}catch{}
  await trace({runId:process.env.BEFORE_FIX?'before':'post-fix',emptyObjectAccepted:emptyAccepted});
  if(process.env.BEFORE_FIX){assert.strictEqual(emptyAccepted,false);return;}
  assert.ok(emptyAccepted,'empty object is not a damaged archive');
  for(const data of [undefined,null,{}, {schema:1}, {schema:1,counter:17}, {schema:1,counter:0,sessions:{}}, {schema:1,records:{}}]){
    const sessions=new P.Sessions(data);sessions.recover();assert.deepStrictEqual(sessions.data.sessions,{});
    const created=sessions.create('api');assert.ok(created.id);
  }
  for(const data of [{unknown:'do not discard'},{schema:9},{schema:1,records:{x:{text:'retain'}}},{schema:1,sessions:[]},'bad'])
    assert.throws(()=>new P.Sessions(data),'nonempty/unknown data must stay protected');
  const original={schema:1,counter:7,sessions:{keep:{id:'keep',messages:[],connection:'api'}}};
  assert.strictEqual(new P.Sessions(original).data,original);
  console.log('empty store: blank placeholders accepted, unknown/nonempty records protected');
}
main().catch(error=>{console.error(error);process.exitCode=1;});
