const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const source=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/bridge.js'),'utf8');
async function fixture(enabled){
  const requests=[],events={},nodes=[],timers=new Map();let timer=0;
  const element=()=>({style:{},append(...children){nodes.push(...children);},scrollTop:0,scrollHeight:100});
  const document={readyState:'complete',documentElement:element(),createElement:element,addEventListener:(name,fn)=>{events[name]=fn;}};
  const native={postMessage(text){const r=JSON.parse(text);requests.push(r);if(r.action==='tool-diagnostics-enabled'||r.action==='tool-diagnostic')queueMicrotask(()=>native.onmessage({data:JSON.stringify({id:r.id,type:'end',result:JSON.stringify({enabled,ok:true})})}));}};
  const window={ShellNative:native,addEventListener:(name,fn)=>{events[name]=fn;}};
  vm.runInNewContext(source,{window,document,ShellNative:native,location:{hostname:'chat.deepseek.com'},crypto:require('node:crypto').webcrypto,Uint8Array,DOMException,performance,setTimeout:(fn,ms)=>{timers.set(++timer,{fn,ms});return timer;},clearTimeout:id=>timers.delete(id)});
  for(let i=0;i<20;i++)await Promise.resolve();
  return {requests,events,nodes,timers,window,native};
}
async function main(){
  const a=await fixture(true);assert(a.nodes.some(n=>n.textContent?.includes('DSS DEBUG')));
  const target={tagName:'TEXTAREA',value:'private user content',closest(){return this;}};
  a.events.pointerdown({target});a.events.focusin({target});a.events.keydown({target,key:'Enter'});
  const call=a.window.ShellHost.stream('fixture',[{role:'user',content:'private prompt with secret key'}],()=>{}),request=a.requests.find(r=>r.action==='stream');
  a.native.onmessage({data:JSON.stringify({id:'dss-native-diagnostic',type:'diagnostic',event:'native_http_response',data:{httpStatus:200,sourceMode:'api'}})});
  a.native.onmessage({data:JSON.stringify({id:request.id,type:'data',text:'private model response'})});
  a.native.onmessage({data:JSON.stringify({id:request.id,type:'end'})});
  await a.window.ShellHost.toolDiagnosticsFlush();
  const log=a.requests.filter(r=>r.action==='tool-diagnostic');
  for(const event of ['input_pointer','input_focus','send_intent','bridge_start','bridge_reply','native_http_response'])assert(log.some(r=>r.event===event),event);
  assert.equal(log.find(r=>r.event==='native_http_response').data.httpStatus,200);
  const flow=log.filter(r=>['input_pointer','input_focus','send_intent'].includes(r.event));assert(flow.every(r=>r.data.flowId===flow[0].data.flowId));
  assert(log.length<20,'diagnostic replies must never recursively log themselves');
  const serialized=JSON.stringify(log);for(const text of ['private user content','private prompt','secret key','private model response'])assert(!serialized.includes(text));
  const b=await fixture(false);b.window.__shellFlow('send_intent');assert(!b.nodes.length);assert.equal(b.requests.filter(r=>r.action==='tool-diagnostic').length,0);
  console.log('model flow diagnostics: visible console, input-to-stream phases, native HTTP, stable flow ID, redaction, no recursion and disabled isolation passed');
}
main().catch(error=>{console.error(error);process.exitCode=1;});
