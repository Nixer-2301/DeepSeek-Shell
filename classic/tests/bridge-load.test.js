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
  if(r.action==='save')reply({});
 }};
 const window={ShellNative:native};
 vm.runInNewContext(source,{window,ShellNative:native,crypto:require('node:crypto').webcrypto,Uint8Array,setTimeout:(f,ms)=>{const id=++seq;timers.set(id,{f,ms});return id;},clearTimeout:id=>timers.delete(id),Map,Promise,Error,JSON});
 const pending=window.ShellHost.load();assert.equal(window.ShellHost.load(),pending);await new Promise(r=>setImmediate(r));
 if(drop){assert.equal(requests.length,1);const retry=[...timers].find(([,v])=>v.ms===4000);assert(retry);timers.delete(retry[0]);retry[1].f();}
 const config=await pending;assert.equal(config.data.toolTraces.saved.phase,'done');
 assert.equal(config.memoryEnabled,false);assert.equal(config.quotaTakeover,true);assert.equal(config.newChatTakeover,false);
 assert.deepEqual(requests.map(r=>r.action),drop?['load','load','chat-features']:['load','chat-features']);
 const snapshot={schema:1,records:{x:{value:'quoted \" and }'}}};
 const write=window.ShellHost.prepareSave(snapshot);snapshot.records.x.value='later';await write();
 assert.equal(requests.at(-1).action,'save');assert.equal(requests.at(-1).data.records.x.value,'quoted \" and }');
 if(!drop){await window.ShellHost.load();assert.equal(requests.filter(x=>x.action==='load').length,2);}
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

function saveFixture(){
 const requests=[],timers=new Map();let sequence=0;
 const native={connected:true,ondisconnect:null,postMessage:json=>requests.push(JSON.parse(json))};
 const window={ShellNative:native};
 vm.runInNewContext(source,{window,ShellNative:native,crypto:require('node:crypto').webcrypto,Uint8Array,
  setTimeout:(f,ms)=>{timers.set(++sequence,{f,ms});return sequence;},clearTimeout:id=>timers.delete(id)});
 function tick(ms){
  const [id,timer]=[...timers].find(([,v])=>v.ms===ms)||[];
  assert.ok(timer,'missing timeout: '+ms);timers.delete(id);timer.f();
 }
 const reply=(request,value={})=>native.onmessage({data:JSON.stringify({id:request.id,type:'result',...value})});
 return {host:window.ShellHost,native,requests,timers,tick,reply};
}
async function bundledStartup(){
 const {host,requests,reply}=saveFixture();
 const first=host.load();
 reply(requests[0],{data:{schema:1},bubbleColors:{dark:{}},backgroundEnabled:true,
   chatFeatures:{memoryEnabled:true,quotaTakeover:false,healthToolsPaused:true}});
 await new Promise(r=>setImmediate(r));
 assert.equal(requests.length,1);
 const config=await first;
 assert.equal(config.memoryEnabled,true);assert.equal(config.healthToolsPaused,true);assert.equal(config.quotaTakeover,false);
 const appearance=await host.loadAppearance();
 assert.equal(appearance.backgroundEnabled,true);assert.equal('data' in appearance,false);
 assert.equal(requests.length,1);
 const live=host.featureState();
 assert.equal(requests.at(-1).action,'chat-features');
 reply(requests.at(-1),{result:'{"memoryEnabled":false}'});
 assert.equal((await live).memoryEnabled,false);
}
async function lostHistoryReply(){
 const {paged}=require('./long-history.test.js');
 const {a,writes,history}=paged(130,5,0),save=a.host.saveHistory;
 const {host,native,requests,timers,tick,reply}=saveFixture();
 let receipt;
 native.postMessage=async json=>{
  const r=JSON.parse(json);requests.push(r);
  if(r.action==='save'){
   const committed=await save(r.historyPatch);
   if(writes.length<=2){ // Drop both the before-send and the completed-turn replies.
    receipt={saveReceipt:r.id,...committed};tick(15000);
   }else reply(r,committed);
  }else if(r.action==='load'&&r.saveReceipt===receipt.saveReceipt)reply(r,receipt);
 };
 a.host.saveHistory=host.saveHistory;
 await a.send('first turn',130);
 assert.equal(a.window.__shellAdapter.status().persistenceError,false,'a committed save must not lock the next turn');
 await a.send('next turn',(await history()).at(-1).message_id);
 assert.equal(a.calls.length,2);assert.equal((await history()).length,134);
 assert.deepEqual(writes.map(p=>p.base),['0','1','2','3']);
 assert.deepEqual(requests.map(r=>r.action),['save','load','save','load','save','save']);
 assert.equal(timers.size,0);
}
async function unconfirmedHistoryWrite(){
 const {a,history}=require('./long-history.test.js').paged(130,5,0);
 const {host,native,requests,timers,tick,reply}=saveFixture();
 a.host.saveHistory=host.saveHistory;
 native.postMessage=json=>{
  const r=JSON.parse(json);requests.push(r);
  if(r.action==='save')queueMicrotask(()=>tick(15000));
  else reply(r,{});
 };
 await assert.rejects(a.send('blocked turn',130),/未确认聊天是否已保存/);
 assert.equal(a.window.__shellAdapter.status().persistenceError,true);
 assert.equal(a.calls.length,0);assert.equal((await history()).length,130);
 assert.deepEqual(requests.map(r=>r.action),['save','load']);assert.equal(timers.size,0);
}
async function officialSaveNotice(){
 for(const confirmed of [true,false]){
  const app=require('./prompt-turn-runtime.test.js').environment(true);
  const {host,native,requests,timers,tick,reply}=saveFixture();
  app.host.prepareSave=host.prepareSave;app.config.promptEnabled=true;
  native.postMessage=json=>{
   const r=JSON.parse(json);requests.push(r);
   if(requests.length===1)queueMicrotask(()=>tick(15000));
   else if(r.action==='load')reply(r,confirmed?{saveReceipt:requests[0].id}:{});
   else reply(r);
  };
  const turn=app.send('official turn');
  if(confirmed)await turn;else await assert.rejects(turn,/未确认聊天是否已保存/);
  assert.deepEqual(requests.slice(0,2).map(r=>r.action),['save','load']);
  assert.equal(app.calls.length,confirmed?1:0);
  assert.equal(app.notices.filter(s=>s.includes('未确认聊天是否已保存')).length,confirmed?0:1);
  assert.equal(timers.size,0);
 }
}
async function bridgeTimeout(){
 const {host,requests,timers,tick}=saveFixture();
 const saved=assert.rejects(host.save({}),/未确认聊天是否已保存.*悬浮球.*核对聊天记录/);
 const authorized=assert.rejects(host.authorize(),/App 响应超时/);
 tick(15000);tick(15000);tick(30000);
 await Promise.all([saved,authorized]);
 assert.deepEqual(requests.map(r=>r.action),['save','authorize','load'],'only a read-only check may follow a timeout');
 assert.equal(timers.size,0);
}
async function saveRecovery(){
 for(const outcome of ['confirmed','late','wrong','legacy','error','disconnect','postError']){
  const {host,native,requests,timers,tick,reply}=saveFixture();
  const snapshot={records:{value:'original'}},write=host.prepareSave(snapshot);snapshot.records.value='changed';
  const saving=write();assert.equal(requests[0].data.records.value,'original');
  if(outcome==='postError')native.postMessage=()=>{throw Error('port closed');};
  tick(15000);
  const [save,probe]=requests;
  if(outcome!=='postError'){
   assert.notEqual(probe.id,save.id);
   assert.deepEqual(probe,{id:probe.id,action:'load',saveReceipt:save.id});
  }
  if(outcome==='confirmed'||outcome==='late'){
   if(outcome==='late')reply(save);else reply(probe,{saveReceipt:save.id});
   assert.equal((await saving).id,save.id);
   reply(save,{type:'error'});reply(probe,{type:'error'});
  }else{
   if(outcome==='wrong')reply(probe,{saveReceipt:'other'});
   if(outcome==='legacy')reply(probe,{data:{schema:1}});
   if(outcome==='error')reply(save,{type:'error',message:'write failed'});
   if(outcome==='disconnect')native.ondisconnect(Error('disconnected'));
   await assert.rejects(saving,outcome==='disconnect'?/disconnected/:outcome==='error'?/write failed/:/未确认聊天是否已保存/);
  }
  assert.equal(requests.filter(r=>r.action==='save').length,1);
  assert.equal(timers.size,0,outcome);
 }
}

async function historyReadRecovery(){
 const history={session:'fixture',start:2,stamp:'version'};
 for(const outcome of ['late','retry','missing','disconnect']){
  const {host,native,requests,timers,tick,reply}=saveFixture();
  const read=host.readHistory(history);
  tick(4000);
  assert.deepEqual(requests.map(r=>r.action),['load','load']);
  for(const r of requests)assert.deepEqual(r.history,history);
  assert.notEqual(requests[0].id,requests[1].id);
  if(outcome==='disconnect'){
   native.ondisconnect(Error('disconnected'));await assert.rejects(read,/disconnected/);
  }else if(outcome==='missing'){
   tick(26000);await assert.rejects(read,/读取本机聊天记录超时/);
  }else{
   const first=outcome==='late'?0:1;
   reply(requests[first],{pages:['expected']});
   reply(requests[1-first],{pages:['discard']});
   assert.deepEqual(Array.from(await read),['expected']);
  }
  assert.equal(timers.size,0);
 }
 const {host,requests,tick,timers}=saveFixture();
 const preview=host.readHistory({...history,start:0,preview:true});
 tick(4000);await assert.rejects(preview,/超时/);
 assert.equal(requests.length,1);assert.equal(timers.size,0);
 assert.throws(()=>host.stream('fixture',[{content:'z'.repeat(16_000_000)}],()=>{}),/请求过大/);
 assert.equal(requests.length,1);
}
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
 host.stream('fixture',[],event=>{stream.push(event.message||event.type);if(event.type==='error')host.cancel('fixture');});
 const flush=()=>new Promise(resolve=>setImmediate(resolve));
 const reply=(id,type)=>window.postMessage({channel:'shell-native-v1',type:'reply',payload:JSON.stringify({id,type})},origin);
 await flush();
 assert.deepEqual(requests.map(r=>r.action),['load','save','web-search','stream']);
 reply(requests[3].id,'data');
 await flush();
 disconnect();
 await flush();
 const message='聊天页面与 App 的连接已断开。先复制当前内容，再点悬浮球里的「刷新页面」。菜单打不开或刷新无效时，从手机最近任务划掉 DeepSeek Shell，再点图标打开。';
 assert.deepEqual(failures,{load:message,save:message,search:message});
 assert.deepEqual(stream,['data',message]);
 assert.equal(timers.size,0,'disconnect clears request and load retry timers');
 reply(requests[1].id,'end');
 reply(requests[3].id,'end');
 disconnect();
 await assert.rejects(host.authorize(),{message});
 await assert.rejects(host.load(),{message});
 assert.equal(host.notice('fixture','warning'),false);
 assert.deepEqual(stream,['data',message],'late replies cannot settle old requests again');
 assert.deepEqual(failures,{load:message,save:message,search:message});
 assert.equal(timers.size,0);
 assert.equal(requests.length,4,'disconnect does not resend requests');
}

async function main(){
 await fixture(false);await fixture(true);await bundledStartup();
 await lostHistoryReply();await unconfirmedHistoryWrite();await officialSaveNotice();
 await bridgeTimeout();await saveRecovery();await historyReadRecovery();await geckoDisconnect();
 console.log('bridge load: login routing, API/official save verification, timeouts and Gecko disconnect passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
