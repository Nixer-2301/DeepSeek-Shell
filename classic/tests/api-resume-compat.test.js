const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const source=process.env.BASELINE_APK?require('child_process').execFileSync('tar',['-xOf',process.env.BASELINE_APK,'assets/adapter.js'],{encoding:'utf8',maxBuffer:4e6}):fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/adapter.js'),'utf8');
const runId=process.env.BASELINE_APK?'before':'post-fix';
async function log(msg,data){await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'shell-prompts-transient-stream-567612',hypothesisId:'H4',msg,data:{runId,...data}})}).catch(()=>{});}
function setup(){
 const sessions=new P.Sessions(),s=sessions.create('api'),one=sessions.begin(s.id,'api','first',null,'',[]);
 one.answer.fragments=P.fragments('first saved');one.answer.status='FINISHED';
 const two=sessions.begin(s.id,'api','second',one.assistantId,'',[]);two.answer.fragments=P.fragments('second saved');two.answer.status='FINISHED';
 let upstreamCalls=0,cancelCalls=0,live;
 const config={connection:'api',data:sessions.data};
 const host={load:async()=>config,save:async data=>{config.data=P.copy(data);},stream:(call,messages,emit)=>{upstreamCalls++;live={emit};},cancel(){cancelCalls++;},notice(){}};
 const location=new URL('http://localhost/api.html'),window={ShellProtocol:P,ShellHost:host,ShellNative:{},fetch:async()=>{throw Error('unexpected external');}};
 window.window=window;window.self=window;
 const document={readyState:'loading',addEventListener(){},getElementById(){return null;}};
 class ProgressEvent extends Event{constructor(type,data){super(type);Object.assign(this,data);}}
 const context={window,self:window,navigator:{sendBeacon:()=>false},document,location,URL,Request,Response,Headers,ReadableStream,TextEncoder,AbortController,DOMException,EventTarget,Event,ProgressEvent,setTimeout,clearTimeout,setInterval,clearInterval,performance,crypto:require('crypto').webcrypto,MutationObserver:class{observe(){}},requestAnimationFrame:f=>f()};
 vm.createContext(context);vm.runInContext(source,context);
 return {window,s,one,two,config,get calls(){return upstreamCalls;},get cancels(){return cancelCalls;},get live(){return live;}};
}
const tick=()=>new Promise(r=>setImmediate(r));
async function main(){
 const a=setup(),base='http://localhost/api/v0/chat/resume_stream';
 const cases=[
  ['GET-response-id',()=>a.window.fetch(base+'?chat_session_id='+a.s.id+'&response_message_id='+a.one.assistantId)],
  ['GET-message-id',()=>a.window.fetch(base+'?chat_session_id='+a.s.id+'&message_id='+a.one.assistantId)],
  ['POST-Request-body',()=>a.window.fetch(new Request(base,{method:'POST',body:JSON.stringify({chat_session_id:a.s.id,response_message_id:a.one.assistantId})}))],
  ['trailing-slash',()=>a.window.fetch(base+'/?chat_session_id='+a.s.id+'&response_message_id='+a.one.assistantId)],
 ];
 let failed=0;
 for(const [name,send]of cases){let ok=false;try{const text=await(await send()).text();ok=text.includes('first saved')&&!text.includes('second saved');}catch{}await log('resume-contract',{case:name,ok,upstreamCalls:a.calls});if(!ok)failed++;}
 if(process.env.BASELINE_APK){assert(failed>=2);console.log('Baseline resume: '+failed+' incompatible request shapes reproduced; zero duplicate calls.');return;}
 assert.equal(failed,0);assert.equal(a.calls,0);
 // Detached resume consumer must not stop the live model generation.
 const response=await a.window.fetch('http://localhost/api/v0/chat/completion',{method:'POST',body:JSON.stringify({chat_session_id:a.s.id,parent_message_id:a.two.assistantId,prompt:'live',ref_file_ids:[]})});
 const mainText=response.text();for(let i=0;i<10&&!a.live;i++)await tick();assert(a.live);
 const answer=a.config.data.sessions[a.s.id].current_message_id,abort=new AbortController();
 const reconnect=await a.window.fetch(new Request(base,{method:'POST',body:JSON.stringify({chat_session_id:a.s.id,message_id:answer}),signal:abort.signal}));
 const resumed=reconnect.text();await tick();abort.abort();await resumed;assert.equal(a.cancels,0);
 const second=await a.window.fetch(base+'?chat_session_id='+a.s.id+'&response_message_id='+answer);const replay=second.text();await tick();
 a.live.emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content:'live recovered'}}]})+'\n\n'});a.live.emit({type:'end'});
 assert((await mainText).includes('live recovered'));assert((await replay).includes('live recovered'));assert.equal(a.calls,1);
 // The same finished response is replayed by XHR as well, without a model call.
 const xhrText=await new Promise((resolve,reject)=>{const xhr=new a.window.XMLHttpRequest();xhr.open('POST',base);xhr.onload=()=>resolve(xhr.responseText);xhr.onerror=()=>reject(Error('XHR failed'));xhr.send(JSON.stringify({chat_session_id:a.s.id,response_message_id:answer}));});
 assert(xhrText.includes('live recovered'));assert.equal(a.calls,1);
 await log('resume-live-reconnect',{fetchAndXHR:true,cancelResumeKeepsGeneration:true,modelCalls:a.calls,replayedWithoutResend:true});
 console.log('resume compatibility: GET aliases / POST Request / slash / live reconnect / canceled listener / XHR passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
