const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const source=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/bridge.js'),'utf8');
function fixture(){
 let sequence=0;const timers=new Map(),requests=[];const native={postMessage:json=>requests.push(JSON.parse(json))},window={ShellNative:native};
 vm.runInNewContext(source,{window,ShellNative:native,crypto:require('node:crypto').webcrypto,Uint8Array,DOMException,setTimeout:(f,ms)=>{const id=++sequence;timers.set(id,{f,ms});return id;},clearTimeout:id=>timers.delete(id),Map,Promise,Error,JSON});
 const reply=(r,type='end',value={ok:true,results:[]})=>native.onmessage({data:JSON.stringify({id:r.id,type,result:JSON.stringify(value),message:'fixture failure'})});
 return {host:window.ShellHost,requests,timers,reply};
}
async function main(){
 const a=fixture(),p=a.host.webSearch('query','original');const r=a.requests[0];assert.equal(r.action,'web-search');assert.equal(r.query,'query');assert(!Object.hasOwn(r,'key'));a.reply(r);assert.deepEqual(JSON.parse(JSON.stringify(await p)),{ok:true,results:[]});assert.equal(a.timers.size,0);
 const b=fixture(),controller=new AbortController(),pending=b.host.webSearch('q',undefined,controller.signal);controller.abort();await assert.rejects(pending,e=>e.name==='AbortError');assert.equal(b.requests.length,2);assert.equal(b.requests[1].action,'web-search-cancel');assert.equal(b.requests[1].call,b.requests[0].id);b.reply(b.requests[0]);assert.equal(b.timers.size,0);
 const c=fixture(),pre=new AbortController();pre.abort();await assert.rejects(c.host.webSearch('q',undefined,pre.signal),e=>e.name==='AbortError');assert.equal(c.requests.length,0);
 const d=fixture(),timeout=d.host.webSearch('q');const timer=[...d.timers.values()].find(t=>t.ms===35000);timer.f();await assert.rejects(timeout,/超时/);assert.equal(d.requests.at(-1).action,'web-search-cancel');assert.equal(d.timers.size,0);
 const e=fixture(),failure=e.host.webSearch('q');e.reply(e.requests[0],'error');await assert.rejects(failure,/fixture failure/);assert.equal(e.requests.length,1,'no automatic retries');
 const f=fixture(),consent=f.host.searchConsent();assert([...f.timers.values()].some(t=>t.ms===120000));f.reply(f.requests[0],'end',{accepted:false});assert.equal((await consent).accepted,false);
 const g=fixture(),fetching=g.host.webFetch('https://example.com/article');assert.equal(g.requests[0].action,'web-fetch');assert.equal(g.requests[0].url,'https://example.com/article');assert(!Object.hasOwn(g.requests[0],'key'));g.reply(g.requests[0],'end',{ok:true,content:'page'});assert.equal((await fetching).content,'page');assert.equal(g.timers.size,0);
 console.log('bridge web search: request/reply, abort, pre-abort, timeout, stale reply, failure, consent timer and no retries passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
