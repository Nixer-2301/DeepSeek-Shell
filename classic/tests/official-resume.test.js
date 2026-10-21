const assert=require('assert'),fs=require('fs'),path=require('path'),vm=require('vm');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const baseline=process.env.BASELINE_APK;
const source=baseline?require('child_process').execFileSync('tar',['-xOf',baseline,'assets/official.js'],{encoding:'utf8',maxBuffer:4e6}):fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/official.js'),'utf8');
async function main(){
 let resumeRequests=0,attachments=0;
 const location=new URL('https://chat.deepseek.com/a/chat/s/fixture');
 const host={load:async()=>({data:null,promptEnabled:false}),save:async()=>{},authorize:async()=>{},notice(){},personaState:async()=>({enabled:false}),importAttachment:()=>{attachments++;}};
 const raw=async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,location),init),url=new URL(req.url);
  if(url.pathname==='/api/v0/users/current')return new Response(JSON.stringify(P.envelope({user:{id:'fixture-scope'}})),{headers:{'Content-Type':'application/json'}});
  assert.equal(url.pathname,'/api/v0/chat/resume_stream');resumeRequests++;
  if(req.method==='POST')assert.equal((await req.json()).chat_session_id,'fixture');
  return new Response(P.frame('ready',{response_message_id:4,request_message_id:3})+P.frame('delta',{v:{response:{role:'ASSISTANT',status:'FINISHED',fragments:P.fragments('recovered')}}})+P.frame('finish',{}),{headers:{'Content-Type':'text/event-stream'}});
 };
 const window={ShellProtocol:P,ShellHost:host,fetch:raw,XMLHttpRequest:class{},addEventListener(){}};
 const context={window,location,document:{getElementById(){return null;}},URL,Headers,Request,Response,ReadableStream,TransformStream,TextEncoder,TextDecoder,AbortController,EventTarget,Event,setTimeout,clearTimeout};
 vm.runInNewContext(source,context);
 let getOK=false;
 try{getOK=(await(await window.fetch(new Request(location.origin+'/api/v0/chat/resume_stream?chat_session_id=fixture&response_message_id=4',{headers:{authorization:'fixture'}}))).text()).includes('recovered');}catch(error){assert(baseline,error);}
 await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'shell-prompts-transient-stream-567612',hypothesisId:'H4',msg:'official-resume-GET',data:{runId:baseline?'before':'post-fix',ok:getOK,requests:resumeRequests}})}).catch(()=>{});
 assert.equal(getOK,!baseline);
 const post=await window.fetch(new Request(location.origin+'/api/v0/chat/resume_stream',{method:'POST',headers:{authorization:'fixture'},body:JSON.stringify({chat_session_id:'fixture',response_message_id:4})}));assert((await post.text()).includes('recovered'));assert.equal(attachments,0);
 console.log(baseline?'Before: official GET resume rejected locally before network.':'Official resume: GET and POST preserved, no attachments or duplicate generation.');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
