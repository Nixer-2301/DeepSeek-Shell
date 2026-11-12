const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const runtime=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8');
const id='7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b21',content='# 完整 Skill\n\n'+('正文与特殊字符 <>& 中文\n'.repeat(600))+'\nEND';
const step='需要参阅写作文笔。',command='<tool_step>'+step+'</tool_step>\n<tool_use>\n[skill:read:'+JSON.stringify({id,likes:2})+']\n</tool_use>';
const trace=async(runId,data)=>fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'official-skill-attachment-fb282a',hypothesisId:'H1,H2,H3',msg:'official-skill-attachment',data:{runId,...data}})}).catch(()=>{});
async function fixture(xhr=false){
 let reads=0,sent=0,available=true,failUpload=false,failSend=false;const requests=[],history=[];
 const a=environment(true,{fetch:async(input,init)=>{
  const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init),url=new URL(req.url);
  if(url.pathname==='/api/v0/file/upload_file'&&failUpload)return new Response('fixture upload failed',{status:503});
  if(url.pathname==='/api/v0/chat/history_messages')return new Response(JSON.stringify(P.envelope({chat_session:{id:'fixture',current_message_id:history.at(-1)?.message_id||2},chat_messages:history})),{headers:{'Content-Type':'application/json'}});
  if(url.pathname!=='/api/v0/chat/completion')return null;
  const body=await req.json();requests.push(body);const n=++sent,messageId=2+n*2;
  if(n>1&&failSend)return new Response('fixture send failed',{status:503});
  const text=n===1?command:'已收到完整 Skill 附件。';
  history.push({message_id:messageId-1,role:'USER',parent_id:body.parent_message_id,ref_file_ids:body.ref_file_ids,fragments:P.fragments(body.prompt)},{message_id:messageId,role:'ASSISTANT',parent_id:messageId-1,status:'FINISHED',fragments:P.fragments(text)});
  return new Response(P.frame('ready',{request_message_id:messageId-1,response_message_id:messageId})+P.frame('delta',{v:{response:{message_id:messageId,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)}}})+P.frame('finish',{})+P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
 }});
 a.window.ShellSkills={prompt:async()=>'fixture skill instructions',list:async()=>JSON.stringify(available?[{id,name:'写作文笔'}]:[]),read:async(skillId,likes)=>{reads++;assert.equal(skillId,id);assert.equal(likes,2);return JSON.stringify(available?{ok:true,id,name:'写作文笔',content,truncated:false}:{ok:false,error:'SKILL 已删除'});}};
 vm.runInContext(runtime,a.context);
 const send=async text=>{
  if(!xhr)return a.send(text,2);
  return new Promise((resolve,reject)=>{const x=new a.window.XMLHttpRequest();x.open('POST','/api/v0/chat/completion');x.setRequestHeader('authorization','fixture-only');x.onload=()=>resolve(x.responseText);x.onerror=()=>reject(Error('XHR fixture failed'));x.send(JSON.stringify({chat_session_id:'fixture',parent_message_id:2,prompt:text,ref_file_ids:[]}));});
 };
 const wire=await send('请使用写作文笔');
 return {...a,wire,requests,get reads(){return reads;},get sent(){return sent;},set available(v){available=v;},set failUpload(v){failUpload=v;},set failSend(v){failSend=v;}};
}
function composer(a,xhr=false,authorization='fixture-only'){
 let value='',clicked=0;const tasks=[];
 class TextArea{
  constructor(){this.isConnected=true;this.disabled=false;this.parentElement={querySelectorAll:()=>[button],parentElement:null};}
  get value(){return value;}set value(text){value=text;}
  getBoundingClientRect(){return {width:300,height:50};}closest(){return null;}querySelectorAll(){return [];}dispatchEvent(){return true;}
 }
 const editor=new TextArea(),button={isConnected:true,disabled:false,classList:{contains:()=>false},getAttribute:()=>null,getBoundingClientRect:()=>({width:30,height:30}),click(){clicked++;const text=editor.value;editor.value='';const body=JSON.stringify({chat_session_id:'fixture',parent_message_id:4,prompt:text,ref_file_ids:[]});tasks.push(xhr?new Promise((resolve,reject)=>{const x=new a.window.XMLHttpRequest();x.open('POST','/api/v0/chat/completion');x.setRequestHeader('authorization',authorization);x.onload=()=>resolve(x.responseText);x.onerror=()=>reject(Error('XHR send failed'));x.send(body);}):a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/completion',{method:'POST',headers:{authorization},body})).then(response=>response.text()));tasks.at(-1).catch(()=>{});}};
 a.context.HTMLTextAreaElement=TextArea;a.context.document.querySelectorAll=selector=>selector==='textarea'?[editor]:[];
 return {editor,tasks,get clicked(){return clicked;}};
}
async function main(){
 const a=await fixture(),r=Object.values(a.config.data.toolTraces)[0];
 const files=await a.window.__shellSeedFiles('fixture-account|fixture'),seed=files.find(f=>f.name==='Shell-命令说明.txt').content;
 await trace(process.argv.includes('--baseline')?'baseline':'post-fix',{reads:a.reads,completionRequests:a.sent,phase:r.phase,stepVisible:a.wire.includes(step),catalogHasId:seed.includes(id)});
 if(process.argv.includes('--baseline'))return;
 assert.equal(a.reads,0,'must not read the skill before a click');
 assert.equal(a.sent,1,'must not request a hidden continuation before a click');
 assert.equal(r.phase,'awaiting-skill');assert(a.wire.includes(step));assert(!a.wire.includes('<tool_use>'));assert(!a.wire.includes('INCOMPLETE'));assert(!a.wire.includes('event: toast'));
 assert(seed.includes(id)&&seed.includes('写作文笔'),'seed must carry current skill IDs and names');
 for(let n=0;n<2;n++){
  const response=await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}})),history=await response.text();
  assert(history.includes(step));assert(!history.includes('<tool_use>'));assert.equal(a.reads,0);assert.equal(a.sent,1);
 }
 const hostFiles=await a.host.seedFiles('fixture-account|fixture');assert(hostFiles.find(f=>f.name==='Shell-命令说明.txt').content.includes(id),'native seed path needs the same catalog');
 const ui=composer(a);
 ui.editor.value='保留草稿';await assert.rejects(a.window.__shellSendSkillAttachment(r.key,id),/草稿/);assert.equal(ui.editor.value,'保留草稿');assert.equal(a.reads,0);
 ui.editor.value='';await Promise.all([a.window.__shellSendSkillAttachment(r.key,id),a.window.__shellSendSkillAttachment(r.key,id)]);await Promise.all(ui.tasks);
 assert.equal(ui.clicked,1);assert.equal(a.reads,1);assert.equal(a.sent,2);
 const file=a.uploads.find(file=>file.file_name==='写作文笔.md');assert(file);assert.equal(file.content,content,'must upload the whole unmodified skill, including its tail');
 assert.equal(a.requests[1].prompt,'请参阅附件内容');assert.deepEqual(a.requests[1].ref_file_ids,[file.id]);
 assert.equal(Object.values(a.config.data.toolTraces)[0].skillRequests[0].sent,true);await a.window.__shellSendSkillAttachment(r.key,id);assert.equal(ui.clicked,1);
 for(const xhr of [false,true]){
  const b=await fixture(xhr),record=Object.values(b.config.data.toolTraces)[0],target=composer(b,xhr);
  b.failUpload=true;await assert.rejects(b.window.__shellSendSkillAttachment(record.key,id),/未成功/);assert.equal(target.clicked,0);assert.equal(record.skillRequests[0].sent,false);
  b.failUpload=false;await b.window.__shellSendSkillAttachment(record.key,id);await Promise.all(target.tasks);assert.equal(target.clicked,1);assert.equal(Object.values(b.config.data.toolTraces)[0].skillRequests[0].sent,true);
 }
 const deleted=await fixture(),deletedRecord=Object.values(deleted.config.data.toolTraces)[0],deletedUi=composer(deleted);deleted.available=false;
 await assert.rejects(deleted.window.__shellSendSkillAttachment(deletedRecord.key,id),/已删除/);assert.equal(deleted.reads,0);assert.equal(deletedUi.clicked,0);
 const moved=await fixture(),movedRecord=Object.values(moved.config.data.toolTraces)[0];composer(moved);moved.context.location.pathname='/a/chat/s/other';
 await assert.rejects(moved.window.__shellSendSkillAttachment(movedRecord.key,id),/原|回到/);assert.equal(moved.reads,0);
 const failure=await fixture(),failureRecord=Object.values(failure.config.data.toolTraces)[0],failureUi=composer(failure);failure.failSend=true;
 await assert.rejects(failure.window.__shellSendSkillAttachment(failureRecord.key,id),/发送未成功/);await Promise.allSettled(failureUi.tasks);assert.equal(failureRecord.skillRequests[0].sent,false);
 failure.failSend=false;await failure.window.__shellSendSkillAttachment(failureRecord.key,id);await Promise.allSettled(failureUi.tasks);assert.equal(Object.values(failure.config.data.toolTraces)[0].skillRequests[0].sent,true);assert.equal(failure.reads,1,'retry reuses the complete uploaded attachment');
 for(const xhr of [false,true]){
  const switched=await fixture(xhr),record=Object.values(switched.config.data.toolTraces)[0],target=composer(switched,xhr,'changed-credential');
  await assert.rejects(switched.window.__shellSendSkillAttachment(record.key,id),/已停止|账号/);await Promise.allSettled(target.tasks);
  assert.equal(switched.sent,1,'an account change during preparation must not send the phrase without its Skill');
 }
 await trace('post-fix',{readsBeforeClick:0,completionRequestsBeforeClick:1,fullAttachment:true,exactMessage:true,doubleClickSends:ui.clicked,fetchAndXhr:true,draftRetained:true,deletedRejected:true,navigationRejected:true,uploadAndSendRetry:true});
 console.log('official Skill attachment: explicit user action, full-content upload and single send passed');
}
if(require.main===module)main().catch(error=>{console.error(error);process.exitCode=1;});
module.exports={fixture,id,content,step,command};
