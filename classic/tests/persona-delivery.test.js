const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const sessionId=process.env.MARKET_DEBUG_SESSION||'shell-persona-refactor-e3a77c';
async function trace(msg,data){await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId,msg,hypothesisId:'H1,H3',data:{...data,runId:'post-fix'}})}).catch(()=>{});}
async function main(){
  const resolved={content:'Fixture persona background',source:'market',personaId:'TVVKYX',revision:'a'.repeat(64)};
  const policy={managedOnly:true,allowLocalPresets:true};
  assert.equal(P.seedAllowed({template:resolved.content,...resolved},policy),true);
  assert.equal(P.seedAllowed({template:resolved.content,...resolved},{serverOnly:true,allowLocalPresets:true}),false);
  assert.equal(P.seedAllowed({template:resolved.content,...resolved,personaId:'../bad'},policy),false);
  assert.equal(P.seedAllowed({template:resolved.content,...resolved,revision:'bad'},policy),false);
  const journal={},uploads=[],seed=new P.Preinjection(journal,async()=>{});
  const original={chat_session_id:'conversation',prompt:'User original text',parent_message_id:null,ref_file_ids:[]};
  const result=await seed.prepare('conversation',original,{
    ...policy,resolve:async()=>resolved,
    upload:async text=>{uploads.push(P.seedFilename);return {id:'prompt-file'};},
    requiredFiles:P.seedFilenames.slice(1),
    extraFiles:async()=>[{name:'Shell-命令说明.txt',content:'Commands'},{name:'记忆.txt',content:'Memory',revision:1}],
    uploadExtra:async file=>{uploads.push(file.name);return {id:file.name};},
    seed:async()=>({requestId:1,parent:2}),
  });
  assert.deepEqual(uploads,P.seedFilenames);
  assert.equal(result.request.prompt,original.prompt);
  assert.equal(result.record.personaId,'TVVKYX');
  assert.equal(P.seedAllowed(result.record,policy),true,'persisted market journal must remain recoverable');
  const native={onmessage:null,postMessage(raw){const req=JSON.parse(raw);queueMicrotask(()=>native.onmessage({data:JSON.stringify({id:req.id,type:'end',result:JSON.stringify({enabled:true,id:'TVVKYX'})})}));}};
  const window={ShellNative:native};
  vm.runInNewContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/bridge.js'),'utf8'),{window,ShellNative:native,crypto:require('node:crypto').webcrypto,setTimeout,clearTimeout});
  assert.equal((await window.ShellHost.personaState()).enabled,true);
  await apiMessage();
  await trace('Market seed accepted and three attachments retained',{accepted:true,files:uploads,userTextUnchanged:true,journalValid:true});
  console.log('persona: validated market provenance, three-file seed, original message and native state bridge passed');
}
async function apiMessage(){
  const sessions=new P.Sessions(),chat=sessions.create('api');
  const prior=sessions.begin(chat.id,'api','Previous user',null,'',[]);
  prior.answer.status='FINISHED';prior.answer.fragments=P.fragments('Previous answer','');
  let sent,saved,attachment;
  const host={
    load:async()=>({connection:'api',data:sessions.data,promptEnabled:false,promptSource:'none',promptEveryMessage:true,managedPromptsOnly:true,allowLocalPresets:true}),
    promptTurnState:async()=>({baseEnabled:false,baseEveryMessage:false,assistantPersona:{token:'persona-v1',file:{name:'shell-AI人设.md',content:'Persona background'}}}),save:async value=>{saved=value;},
    importAttachment:async file=>{attachment={id:'11111111-1111-4111-8111-111111111111',file_name:file.name,status:'SUCCESS',content:await file.text()};return attachment;},
    attachmentInfo:async()=>[attachment],
    stream:(id,messages,emit)=>{sent=messages;queueMicrotask(()=>{emit({type:'data',text:'data: {"choices":[{"delta":{"content":"Answer"},"finish_reason":"stop"}]}\n\n'});emit({type:'end'});});},cancel(){},notice(){},
  };
  const location=new URL('http://localhost/api.html');
  const window={ShellProtocol:P,ShellHost:host,ShellNative:{},fetch:async()=>{throw Error('unexpected network');}};
  window.window=window;window.self=window;
  const storage=new Map(),localStorage={getItem:key=>storage.get(key)||null,setItem:(key,value)=>storage.set(key,String(value)),removeItem:key=>storage.delete(key)};
  const context={window,self:window,localStorage,navigator:{sendBeacon:()=>false},document:{readyState:'loading',addEventListener(){}},location,URL,Response,File:require('node:buffer').File,ReadableStream,TextEncoder,AbortController,EventTarget,Event,setTimeout,clearTimeout,setInterval,clearInterval,performance,crypto:require('node:crypto').webcrypto};
  vm.runInNewContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/oneshot-prompt.js'),'utf8'),context);
  vm.runInNewContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/adapter.js'),'utf8'),context);
  const response=await window.fetch('/api/v0/chat/completion',{method:'POST',body:JSON.stringify({chat_session_id:chat.id,parent_message_id:prior.assistantId,prompt:'Keep user text',ref_file_ids:[]})});
  await response.text();
  assert.equal(attachment.content,'Persona background');assert.equal(attachment.file_name,'shell-AI人设.md');
  assert.equal(sent.some(m=>m.role==='system'&&m.content==='Persona background'),false);
  assert.deepEqual(Array.from(sent.at(-1).shell_attachments),[attachment.id]);
  assert.equal(sent.at(-1).role,'user');assert.equal(sent.at(-1).content,'Keep user text');
  const user=saved.sessions[chat.id].messages.filter(m=>m.role==='USER').at(-1);
  assert.equal(user.fragments[0].content,'Keep user text','API persona must not become visible user text');
}
main().catch(error=>{console.error(error);process.exitCode=1;});
