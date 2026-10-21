const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const source=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/bridge.js'),'utf8');
async function fixture(drop){
 let seq=0;const timers=new Map(),requests=[];
 const native={postMessage:json=>{const r=JSON.parse(json);requests.push(r);if(r.action==='load'&&(!drop||requests.filter(x=>x.action==='load').length===2))queueMicrotask(()=>native.onmessage({data:JSON.stringify({id:r.id,type:'end',data:{schema:1,records:{},toolTraces:{saved:{phase:'done'}}}})}));}};
 const window={ShellNative:native};
 vm.runInNewContext(source,{window,ShellNative:native,crypto:require('node:crypto').webcrypto,Uint8Array,setTimeout:(f,ms)=>{const id=++seq;timers.set(id,{f,ms});return id;},clearTimeout:id=>timers.delete(id),Map,Promise,Error,JSON});
 const pending=window.ShellHost.load();await new Promise(r=>setImmediate(r));
 if(drop){assert.equal(requests.length,1);const retry=[...timers].find(([,v])=>v.ms===4000);assert(retry);timers.delete(retry[0]);retry[1].f();}
 const config=await pending;assert.equal(config.data.toolTraces.saved.phase,'done');assert.equal(requests.length,drop?2:1);
 assert(requests.every(r=>r.action==='load'),'no messages, tool calls or save retries');
}
fixture(false).then(()=>fixture(true)).then(()=>console.log('bridge load: normal single read, lost-first-reply recovery, archive preserved, no write retries passed')).catch(e=>{console.error(e);process.exitCode=1;});
