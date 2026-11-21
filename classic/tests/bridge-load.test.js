const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const source=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/bridge.js'),'utf8');
async function fixture(drop){
 let seq=0;const timers=new Map(),requests=[];
 const native={postMessage:json=>{
  const r=JSON.parse(json);requests.push(r);
  const reply=data=>queueMicrotask(()=>native.onmessage({data:JSON.stringify({id:r.id,type:'end',...data})}));
  if(r.action==='load'&&(!drop||requests.filter(x=>x.action==='load').length===2))
   reply({data:{schema:1,records:{},toolTraces:{saved:{phase:'done'}}}});
  if(r.action==='chat-features')reply({result:'{}'});
 }};
 const window={ShellNative:native};
 vm.runInNewContext(source,{window,ShellNative:native,crypto:require('node:crypto').webcrypto,Uint8Array,setTimeout:(f,ms)=>{const id=++seq;timers.set(id,{f,ms});return id;},clearTimeout:id=>timers.delete(id),Map,Promise,Error,JSON});
 const pending=window.ShellHost.load();await new Promise(r=>setImmediate(r));
 if(drop){assert.equal(requests.length,1);const retry=[...timers].find(([,v])=>v.ms===4000);assert(retry);timers.delete(retry[0]);retry[1].f();}
 const config=await pending;assert.equal(config.data.toolTraces.saved.phase,'done');
 assert.equal(config.memoryEnabled,false);assert.equal(config.quotaTakeover,true);assert.equal(config.newChatTakeover,false);
 assert.deepEqual(requests.map(r=>r.action),drop?['load','load','chat-features']:['load','chat-features']);
}
function startupFixture(href, token, shown=false){
 const redirected=[], session=new Map(shown?[['shell-official-login-shown','1']]:[]);
 const native={postMessage:()=>assert.fail('Startup must not send a request')};
 const window={ShellNative:native,location:{href,replace:path=>redirected.push(path)},
   localStorage:{getItem:key=>key==='userToken'?token:null},
   sessionStorage:{getItem:key=>session.get(key),setItem:(key,value)=>session.set(key,value)}};
 const context={window,ShellNative:native,crypto:require('node:crypto').webcrypto,Uint8Array};
 vm.runInNewContext(source,context);
 if(redirected.length)assert.equal(session.get('shell-official-login-shown'),'1');
 return redirected;
}
assert.deepEqual(startupFixture('https://chat.deepseek.com/',null),['/sign_in']);
assert.deepEqual(startupFixture('https://chat.deepseek.com/','{"value":"test-token"}'),[]);
assert.deepEqual(startupFixture('https://chat.deepseek.com/',null,true),[]);
assert.deepEqual(startupFixture('https://chat.deepseek.com/sign_in',null),[]);
assert.deepEqual(startupFixture('https://chat.deepseek.com/a/chat/s/existing',null),[]);
assert.deepEqual(startupFixture('https://appassets.androidplatform.net/',null),[]);
fixture(false).then(()=>fixture(true)).then(()=>console.log('bridge load: official login routing, normal reads and lost-first-reply recovery passed')).catch(e=>{console.error(e);process.exitCode=1;});
