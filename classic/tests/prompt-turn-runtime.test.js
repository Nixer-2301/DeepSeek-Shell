const assert=require('assert'),fs=require('fs'),path=require('path'),vm=require('vm');
const {File}=require('buffer'),crypto=require('crypto').webcrypto;
const P=require('../stable-src-1.1.9/assets/protocol.js');
const asset=name=>fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets',name),'utf8');
async function trace(h,msg,data){await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'shell-prompts-transient-stream-567612',hypothesisId:h,msg,data:{runId:'post-fix',...data}})}).catch(()=>{});}
const tick=()=>new Promise(r=>setImmediate(r));
function storage(){const map=new Map();return {getItem:k=>map.get(k)||null,setItem:(k,v)=>map.set(k,String(v)),removeItem:k=>map.delete(k)};}
function environment(official=false,options={}){
 const sessions=new P.Sessions(),s=sessions.create('api');
 const config={connection:'api',memoryEnabled:true,promptEnabled:false,promptEveryMessage:false,fastPreinjection:false,data:official?{schema:1,records:{},prompts:{},preinjections:{}}:sessions.data};
 const files=new Map(),calls=[],uploads=[],notices=[];let nextResult='end',pendingStream=null,quality=null,qualityCompleted=0;
 const host={load:options.load||(async()=>config),save:async data=>{config.data=P.copy(data);},authorize:async()=>{},notice:text=>notices.push(text),cancel(){},
  personaState:async()=>({enabled:false}),resolvePrompt:async()=>({content:'fixture custom\n【人设背景】\nfixture persona',source:'market',personaId:'ABCDE2'}),
  seedFiles:async()=>[{name:'Shell-命令说明.txt',content:'fixture commands'},{name:'记忆.txt',content:'fixture memories',revision:0}],
  importAttachment:async file=>{const item={id:crypto.randomUUID(),file_name:file.name,status:'SUCCESS',content:await file.text()};files.set(item.id,item);uploads.push(item);return item;},
  attachmentInfo:async ids=>ids.map(id=>files.get(id)),
  promptTurnState:async()=>({baseEnabled:quality?false:config.promptEnabled,baseEveryMessage:quality?false:config.promptEveryMessage,quality}),
  promptTurnComplete:async token=>{assert.equal(token,quality.token);quality=null;qualityCompleted++;config.promptEnabled=false;config.promptEveryMessage=false;return {settings:{promptEnabled:false,promptEveryMessage:false,promptId:'',promptSource:'none'}};},
  stream:(call,messages,emit)=>{
   calls.push({call,messages:P.copy(messages)});
   const finish=()=>{if(nextResult!=='end'){emit({type:nextResult,message:'fixture interrupted'});return;}emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content:call.startsWith('seed-')?'seed acknowledged':'fixture answer'},finish_reason:null}]})+'\n\n'});emit({type:'data',text:'data: [DONE]\n\n'});emit({type:'end'});};
   if(nextResult==='hold')pendingStream={emit,finish:()=>{nextResult='end';finish();}};else queueMicrotask(finish);
  }};
 const location=new URL(official?'https://chat.deepseek.com/a/chat/s/fixture':'http://localhost/api.html');
 let requestCount=0,officialId=3;const officialHistory=[];
 const rawFetch=async(input,init)=>{
  if(options.fetch){const response=await options.fetch(input,init);if(response)return response;}
  const req=input instanceof Request?input:new Request(new URL(input,location),init),url=new URL(req.url);requestCount++;
  const json=value=>new Response(JSON.stringify(P.envelope(value)),{headers:{'Content-Type':'application/json'}});
  if(url.pathname==='/api/v0/users/current')return json({user:{id:'fixture-account'}});
  if(url.pathname==='/api/v0/chat/create_pow_challenge')return json({challenge:{expire_at:Date.now()+60000,expire_after:60}});
  if(url.pathname==='/api/v0/file/upload_file'){const form=await req.formData();return json(await host.importAttachment(form.get('file')));}
  if(url.pathname==='/api/v0/file/fetch_files')return json({files:[files.get(url.searchParams.get('file_ids'))]});
  if(url.pathname==='/api/v0/chat/history_messages')return json({chat_messages:officialHistory,chat_session:{id:'fixture',current_message_id:officialId-1}});
  if(url.pathname==='/api/v0/chat/completion'){
    const body=await req.json();calls.push({call:'official',body});
    const id=officialId;officialId+=2;
    const answer={message_id:id+1,parent_id:id,role:'ASSISTANT',status:nextResult==='end'?'FINISHED':'INCOMPLETE',fragments:P.fragments('fixture answer')};
    officialHistory.push({message_id:id,parent_id:body.parent_message_id,role:'USER',ref_file_ids:body.ref_file_ids,fragments:[{type:'REQUEST',content:body.prompt}]},answer);
    const text=P.frame('ready',{request_message_id:id,response_message_id:id+1})+P.frame('delta',{v:{response:answer}})+(nextResult==='end'?P.frame('finish',{})+P.frame('close',{}):'');
    return new Response(text,{headers:{'Content-Type':'text/event-stream'}});
  }
  throw Error('unexpected fixture path '+url.pathname);
 };
 class ProgressEvent extends Event {constructor(type,data){super(type);Object.assign(this,data);}}
 class NativeXHR extends EventTarget {
  constructor(){super();this.upload=new EventTarget();this.headers=new Headers();this.readyState=0;this.responseText='';this.responseType='';}
  open(method,url){this.method=method;this.url=url;this.responseURL='';this.readyState=1;}
  setRequestHeader(k,v){this.headers.set(k,v);}
  getResponseHeader(k){return k.toLowerCase()==='content-type'?'text/event-stream':null;}
  async send(body){try{const url=new URL(this.url,location).href,r=await rawFetch(url,{method:this.method,headers:this.headers,body});this.responseURL=r.url||url;this.status=r.status;this.responseText=await r.text();this.response=this.responseText;this.readyState=3;this.dispatchEvent(new Event('progress'));this.readyState=4;for(const t of ['readystatechange','load','loadend'])this.dispatchEvent(new Event(t));}catch{this.dispatchEvent(new Event('error'));}}
  abort(){this.dispatchEvent(new Event('abort'));}
 }
 const window={ShellProtocol:P,ShellHost:host,ShellNative:{},fetch:rawFetch,XMLHttpRequest:NativeXHR,addEventListener(){},localStorage:storage(),sessionStorage:storage(),__shellSeedFiles:host.seedFiles};window.window=window;window.self=window;
 const document={readyState:'loading',addEventListener(){},getElementById(){return null;}};
 const context={window,self:window,document,location,navigator:{sendBeacon:()=>false},localStorage:window.localStorage,sessionStorage:window.sessionStorage,URL,Request,Response,Headers,File,FormData,Blob,ReadableStream,TransformStream,TextEncoder,TextDecoder,AbortController,DOMException,EventTarget,Event,ProgressEvent,crypto,setTimeout,clearTimeout,setInterval,clearInterval,performance,MutationObserver:class{observe(){}},requestAnimationFrame:fn=>fn(),btoa:s=>Buffer.from(s).toString('base64')};
 vm.createContext(context);vm.runInContext(asset('oneshot-prompt.js'),context);vm.runInContext(asset(official?'official.js':'adapter.js'),context);
 if(official)window.rspackChunk_deepseek_chat[0][2](()=>({gx:async()=>({challengeResponse:{answer:1}}),Bx:()=>['x-fixture','1']}));
 const send=async(text,parent=null)=>{const response=await window.fetch(new Request(location.origin+'/api/v0/chat/completion',{method:'POST',headers:{authorization:'fixture-only'},body:JSON.stringify({chat_session_id:official?'fixture':s.id,parent_message_id:parent,prompt:text,ref_file_ids:[]})}));return response.text();};
 return {context,host,window,s,config,files,calls,uploads,send,notices,get saved(){return config.data;},set result(v){nextResult=v;},get pending(){return pendingStream;},get qualityCompleted(){return qualityCompleted;},armQuality(){config.promptEnabled=true;quality={token:crypto.randomUUID(),name:'Shell-持久化质量-本次.txt',content:asset('builtin_prompt_quality.txt')};}};
}
async function main(){
 // Built-in prompts and both personas stay above the original user message.
 const a=environment();a.config.promptEnabled=true;a.host.personaState=async()=>({enabled:true});
 const turnState=a.host.promptTurnState;
 a.host.promptTurnState=async()=>({...await turnState(),assistantPersona:{token:'a',file:{name:'AI.txt',content:'fixture AI persona'}},userPersona:{token:'u',file:{name:'user.txt',content:'fixture user persona'}}});
 assert.equal(a.window.__shellArmOneShot,undefined);await a.send('fixture first');
 assert.equal(a.calls.length,1);assert.equal(a.uploads.length,0);
 const system=a.calls[0].messages.filter(m=>m.role==='system').map(m=>m.content).join('\n');
 for(const text of ['fixture custom','fixture persona','fixture AI persona','fixture user persona','fixture commands'])assert(system.includes(text));
 assert.equal(a.calls[0].messages.at(-1).content,'fixture first');
 const parent=a.saved.sessions[a.s.id].current_message_id,file=await a.host.importAttachment(new File(['user-owned attachment'],'user.txt'));
 const second=new Request('http://localhost/api/v0/chat/completion',{method:'POST',body:JSON.stringify({chat_session_id:a.s.id,parent_message_id:parent,prompt:'fixture second',ref_file_ids:[file.id]})});
 await (await a.window.fetch(second)).text();
 assert.equal(a.uploads.length,1);
 assert.deepEqual(a.calls[1].messages.at(-1).shell_attachments,[file.id]);
 assert(a.calls[1].messages.some(m=>m.role==='system'&&m.content==='fixture user persona'));
 // Both failure modes keep reservation; regeneration/replay do not acquire it.
 for(const result of ['error','cancel']){const b=environment();b.armQuality();b.result=result;await b.send('fixture failed');assert.equal(b.qualityCompleted,0);b.result='end';await b.send('fixture retry',b.saved.sessions[b.s.id].current_message_id);assert.equal(b.qualityCompleted,1);}
 // Quality once is consumed by a completed answer, then cleared.
 const q=environment();await q.send('old');q.armQuality();await q.send('quality once',q.saved.sessions[q.s.id].current_message_id);
 const once=m=>m.role==='system'&&m.content.includes('仅适用于本轮用户提问');
 assert.equal(q.qualityCompleted,1);assert.equal(q.config.promptEnabled,false);assert(q.calls.at(-1).messages.some(once));
 await q.send('after once',q.saved.sessions[q.s.id].current_message_id);assert(!q.calls.at(-1).messages.some(once));
 // Continuous prompts are system messages on every round, with no auto-restore.
 q.config.promptEnabled=true;q.config.promptEveryMessage=true;
 for(let i=0;i<2;i++)await q.send('quality each '+i,q.saved.sessions[q.s.id].current_message_id);
 assert(q.calls.slice(-2).every(call=>call.messages.some(m=>m.role==='system'&&m.content.includes('fixture custom'))));
 assert.equal(q.uploads.length,0);assert(q.config.promptEnabled);assert.equal(q.qualityCompleted,1);
 // Official fetch and XHR take the same transactional attachment path.
 for(const xhr of [false,true]){
  const o=environment(true);o.armQuality();
  if(xhr)await new Promise((resolve,reject)=>{const x=new o.window.XMLHttpRequest();x.open('POST','/api/v0/chat/completion');x.setRequestHeader('authorization','fixture-only');x.onload=resolve;x.onerror=()=>reject(Error('XHR fixture failed'));x.send(JSON.stringify({chat_session_id:'fixture',parent_message_id:2,prompt:'official user',ref_file_ids:[]}));});
  else await o.send('official user',2);
  await tick();const sent=o.calls.find(c=>c.call==='official').body;assert.equal(sent.prompt,'official user');assert.equal(sent.ref_file_ids.length,1);assert.equal(o.qualityCompleted,1);
 }
 const fail=environment(true);fail.armQuality();fail.result='cancel';await fail.send('interrupted',2);assert.equal(fail.qualityCompleted,0);
 await trace('H2,H3','official-fetch-xhr',{attachments:2,userBodyUnchanged:true,bothTransports:true,interruptionRetains:true});
 console.log('prompt-turn-runtime: current stable assets, first-turn files, one-shot/continuous quality, fetch/XHR, failure/cancel, immutable user text passed');
}
if(require.main===module)main().catch(e=>{console.error(e);process.exitCode=1;});
module.exports={environment};
