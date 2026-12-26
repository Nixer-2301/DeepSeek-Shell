const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const read=file=>fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets',file),'utf8');
const html=read('api.html');
assert(html.indexOf('prepareApiLoad')>=0&&html.indexOf('prepareApiLoad')<html.indexOf('src="/protocol.js"'));
async function run(finishBeforeAdapter){
  const loads=[],window={location:{origin:'https://appassets.androidplatform.net'}};
  window.top=window;
  const native=window.ShellNative={postMessage:raw=>loads.push(JSON.parse(raw))};
  const context=vm.createContext({window,ShellNative:native,crypto:require('node:crypto').webcrypto,setTimeout,clearTimeout});
  vm.runInContext(read('bridge.js'),context);
  let ready;
  context.document={readyState:'loading',addEventListener:(key,fn)=>{if(key==='DOMContentLoaded')ready=fn;}};
  const host=window.ShellHost;
  window.top={};host.prepareApiLoad();assert.equal(loads.length,0);
  window.top=window;
  host.prepareApiLoad();host.prepareApiLoad();
  assert.deepEqual(loads.map(r=>r.action),['load']);
  const reply=i=>native.onmessage({data:JSON.stringify({id:loads[i].id,type:'end',data:{counter:i},chatFeatures:{}})});
  if(finishBeforeAdapter){reply(0);await new Promise(r=>setImmediate(r));}
  const first=host.load();
  if(!finishBeforeAdapter)reply(0);
  assert.equal((await first).data.counter,0);
  ready();await host.loadAppearance();
  assert.equal(loads.length,1);
  const next=host.load();
  assert.equal(loads.length,2);
  reply(1);assert.equal((await next).data.counter,1);
}
(async()=>{await run(true);await run(false);console.log('API boot: shared only during initial page load');})()
  .catch(error=>{console.error(error);process.exitCode=1;});
