const assert=require('assert'),fs=require('fs'),vm=require('vm'),path=require('path');
const P=require('../stable-src-1.1.9/assets/protocol.js');
async function run(mode,data,shouldSave){
 const writes=[],notices=[];
 const location={origin:mode==='official'?'https://chat.deepseek.com':'https://appassets.androidplatform.net',hostname:mode==='official'?'chat.deepseek.com':'appassets.androidplatform.net'};
 const host={load:async()=>({data}),save:async d=>{writes.push(d);},notice:m=>notices.push(m)};
 const window={ShellProtocol:P,ShellHost:host,ShellNative:{},fetch:async()=>{throw Error('Network forbidden in fixture');},XMLHttpRequest:class{},addEventListener(){}};
 window.window=window;
 const context={window,location,document:{readyState:'loading',addEventListener(){},getElementById(){return null;}},console,TextEncoder,TextDecoder,URL,Headers,Response,Request,AbortController,EventTarget,Event,ProgressEvent:Event,
  setTimeout(){return 1;},clearTimeout(){},setInterval(){return 1;},clearInterval(){},MutationObserver:class{observe(){}}};
 context.self=window;
 context.navigator={userAgent:'Shell local regression'};
 context.crypto=require('crypto').webcrypto;
 context.XMLHttpRequest=window.XMLHttpRequest;
 context.fetch=window.fetch;
 context.Blob=Blob;
 context.performance=performance;
 let source=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/',mode==='official'?'official.js':'adapter.js'),'utf8');
 // Test-only closure probe; no instrumentation is written into product assets.
 source=source.replace(/\}\)\(\);\s*$/,mode==='official'?'window.__probe={ready,save:persist};})();':'window.__probe={ready,save};})();');
 vm.createContext(context);vm.runInContext(source,context);assert.ok(window.__probe);
 await window.__probe.ready;
 if(shouldSave){await window.__probe.save();assert.strictEqual(writes.length,1);assert.strictEqual(writes[0].schema,1);assert.strictEqual(notices.length,0);}
 else{await assert.rejects(window.__probe.save(),/保护状态/);assert.strictEqual(writes.length,0);}
}
async function main(){
 for(const mode of ['api','official']){
  for(const value of [null,{}, {schema:1}, {schema:1,sessions:{}}, {schema:1,records:{}}])await run(mode,value,true);
  for(const value of [{schema:99},{unknown:'preserve this'},{schema:1,sessions:[]},'bad'])await run(mode,value,false);
 }
 await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'shell-v141-entry-login-migration-fd277d',msg:'post-fix-real-renderer-empty-data',hypothesisId:'H3',data:{runId:'post-fix',api:true,official:true,emptyStoresWritable:true,nonemptyUnknownStoresProtected:true}})}).catch(()=>{});
 console.log('real renderer initialization: empty API/official stores writable, unknown data protected');
}
main().catch(error=>{console.error(error);process.exitCode=1;});
