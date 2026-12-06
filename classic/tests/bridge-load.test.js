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

async function geckoDisconnect(){
 const origin='http://127.0.0.1:1234',listeners=[],requests=[],timers=new Map();
 let sequence=0,disconnect;
 const location={origin,href:origin+'/'};
 const window={location,addEventListener:(type,fn)=>{if(type==='message')listeners.push(fn);},postMessage:(data,target)=>{
  assert.equal(target,origin);
  queueMicrotask(()=>{for(const listener of listeners)listener({source:window,origin,data});});
 }};
 window.top=window;
 const port={postMessage:message=>requests.push(JSON.parse(message.payload)),onMessage:{addListener(){}},onDisconnect:{addListener:fn=>{disconnect=fn;}}};
 const context=vm.createContext({window,location,browser:{runtime:{connectNative:()=>port}},crypto:require('node:crypto').webcrypto,
  setTimeout:(f,ms)=>{timers.set(++sequence,{f,ms});return sequence;},clearTimeout:id=>timers.delete(id)});
 for(const file of ['isolated.js','page.js'])vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/gecko-extension',file),'utf8'),context);
 context.ShellNative=window.ShellNative;
 vm.runInContext(source,context);
 const host=window.ShellHost,failures={},stream=[];
 for(const [action,promise] of [['load',host.load()],['save',host.save({})],['search',host.webSearch('fixture')]]){
  promise.catch(error=>{failures[action]=error.message;});
 }
 host.stream('fixture',[],event=>{stream.push(event.type);if(event.type==='error')host.cancel('fixture');});
 const flush=()=>new Promise(resolve=>setImmediate(resolve));
 const reply=(id,type)=>window.postMessage({channel:'shell-native-v1',type:'reply',payload:JSON.stringify({id,type})},origin);
 await flush();
 assert.deepEqual(requests.map(r=>r.action),['load','save','web-search','stream']);
 reply(requests[3].id,'data');
 await flush();
 disconnect();
 await flush();
 const message='本机通道已断开，请重新打开页面';
 assert.deepEqual(failures,{load:message,save:message,search:message});
 assert.deepEqual(stream,['data','error']);
 assert.equal(timers.size,0,'disconnect clears request and load retry timers');
 reply(requests[1].id,'end');
 reply(requests[3].id,'end');
 disconnect();
 await assert.rejects(host.authorize(),{message});
 await assert.rejects(host.load(),{message});
 assert.equal(host.notice('fixture','warning'),false);
 assert.deepEqual(stream,['data','error'],'late replies cannot settle old requests again');
 assert.deepEqual(failures,{load:message,save:message,search:message});
 assert.equal(timers.size,0);
 assert.equal(requests.length,4,'disconnect does not resend requests');
}

fixture(false).then(()=>fixture(true)).then(geckoDisconnect).then(()=>console.log('bridge load: login routing, lost-first-reply recovery and Gecko disconnect passed')).catch(e=>{console.error(e);process.exitCode=1;});
