const assert=require('node:assert/strict');
const fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const {environment}=require('./prompt-turn-runtime.test');
const P=require('../stable-src-1.1.9/assets/protocol');
class Node extends EventTarget {
  constructor(tag){super();this.tag=tag;this.style={};this.children=[];this.textContent='';this.attrs=new Set();this.isConnected=true;}
  append(...nodes){for(const n of nodes){n.parent=this;this.children.push(n);}}
  setAttribute(name,value){this.attrs.add(name);this.values||={};this.values[name]=value;}
  getAttribute(name){return this.attrs.has(name)?this.values[name]:null;}
  toggleAttribute(name,on){if(on)this.setAttribute(name,'');else this.removeAttribute(name);}
  before(node){this.parent?.append(node);}
  replaceChildren(...nodes){this.children=[];this.append(...nodes);}
  removeAttribute(name){this.attrs.delete(name);}
  remove(){this.isConnected=false;if(this.parent)this.parent.children=this.parent.children.filter(n=>n!==this);}
  find(text){if(this.textContent===text)return this;for(const node of this.children){const match=node.find(text);if(match)return match;}}
}
const tick=ms=>new Promise(resolve=>setTimeout(resolve,ms));
async function waitFor(check,message){
  const until=Date.now()+2000;
  while(!check()&&Date.now()<until)await tick(25);
  assert(check(),message);
}
const json=(body,status=200)=>new Response(JSON.stringify(body),{status,headers:{'Content-Type':'application/json'}});
const sse=(...frames)=>new Response(frames.join(''),{headers:{'Content-Type':'text/event-stream'}});
const offerLabel='用当前配置的 API 继续聊天';
const quotaNotice='服务器繁忙，使用额度已达上限，将于明天 01:00 恢复';
const key='fixture-account|fixture',at=Date.parse('2026-11-20T17:00:00Z');
const headers={authorization:'fixture-only'};
const api='https://chat.deepseek.com/api/v0/';
const historyRequest=()=>new Request(api+'chat/history_messages?chat_session_id=fixture',{headers});
const post=(session,parent,prompt,files=[])=>new Request(api+'chat/completion',{method:'POST',headers,body:JSON.stringify({chat_session_id:session,parent_message_id:parent,prompt,ref_file_ids:files})});
const user=(id,parent,content,files=[])=>({message_id:id,parent_id:parent,role:'USER',status:'FINISHED',ref_file_ids:files,fragments:[P.fragment('REQUEST',content)]});
const assistant=(id,parent,fragments)=>({message_id:id,parent_id:parent,role:'ASSISTANT',status:'FINISHED',fragments});
function ui(env){
  const {context}=env;const timers=[],body=new Node('body');
  Object.assign(context.document,{body,documentElement:new Node('html'),querySelectorAll:()=>[],createTextNode:text=>Object.assign(new Node('#text'),{textContent:text}),
    createElement:tag=>{assert.notEqual(tag,'dialog');assert.notEqual(tag,'textarea');return new Node(tag);}});
  context.setTimeout=(fn,ms)=>{
    if(ms===1000||ms===5000){timers.push(fn);return 0;}
    const timer=setTimeout(fn,ms);timer.unref();return timer;
  };
  return {body,timers};
}
(async()=>{
  let now=at-7200000,websiteCalls=0,apiContext,written,returnCalls=0,deleteOK=false;
  const disk={'another-account|fixture':{messages:[{role:'user',content:'another account'}]}};
  const writeArchive=async data=>{
    for(const [key,value]of Object.entries(data.conversations))disk[key]=P.copy(value);
    for(const key of data.removed)delete disk[key];
    written=P.copy(data);
  };
  const history=[user(1,null,'source question',['known','image']),assistant(2,1,P.fragments('source answer','private reasoning'))];
  const fixture=()=>environment(true,{fetch:async(input,init)=>{
    const request=input instanceof Request?input:new Request(new URL(input,api),init);
    if(/\/chat_session\/delete(?:_all)?$/.test(new URL(request.url).pathname))
      return json(deleteOK?P.envelope({}):{code:0,data:{biz_code:400}});
    if(new URL(request.url).pathname.endsWith('/history_messages'))
      return json(P.envelope({chat_session:{id:'fixture',current_message_id:history.at(-1).message_id},chat_messages:history}));
    if(!new URL(request.url).pathname.endsWith('/completion'))return null;
    const body=await request.json();websiteCalls++;
    if(websiteCalls===1)return json({message:'too many concurrent connections'},429);
    if(websiteCalls===2)return sse(P.frame('delta',{v:{response:{status:'FINISHED',fragments:[P.fragment('TEMPLATE_RESPONSE',quotaNotice)]}}}),P.frame('close',{}));
    if(body.prompt==='back on website'){
      assert.equal(body.parent_message_id,history.at(-1).message_id);
      return sse(P.frame('close',{}));
    }
    returnCalls++;
    if(returnCalls===1)return json({error:{code:'quota_exhausted'}},429);
    const id=history.at(-1).message_id+1;
    history.push(user(id,body.parent_message_id,body.prompt,body.ref_file_ids),
      assistant(id+1,id,returnCalls===2?[P.fragment('PARTIAL_FILE_READ','阅读限制')]:P.fragments('恢复确认')));
    return sse(P.frame('close',{}));
  }});
  const a=fixture(),{body,timers}=ui(a);
  a.context.Date=class extends Date{static now(){return now;}};
  a.config.data.continuationFiles={'fixture-account':{known:{name:'history.txt',text:'context attachment'}}};
  a.host.continuationCheck=async session=>{assert.equal(session,key);return 'approval';};
  a.host.continuationConsent=async(messages,session,approval)=>{
    assert.equal(session,key);assert.equal(approval,'approval');apiContext=P.copy(messages);return 'official-cont-test';
  };
  a.host.continuationArchive=writeArchive;
  await a.window.fetch(new Request(api+'users/current',{headers}));
  await a.send('ordinary 429',2);await tick(40);
  assert(!body.find(offerLabel));
  await a.send('quota',2);await tick(40);
  assert(body.find(offerLabel));
  const quotaCard=Object.assign(new Node('div'),{textContent:quotaNotice,getClientRects:()=>[{}],closest:()=>null});
  const footer=Object.assign(new Node('span'),{textContent:'内容由 AI 生成，请注意甄别',childElementCount:0,closest:()=>null});
  a.context.document.querySelectorAll=()=>[footer];
  a.context.document.createTreeWalker=()=>{let first=true;return {nextNode(){if(!first)return null;first=false;return {nodeValue:quotaNotice,parentElement:quotaCard};}};};
  await body.find(offerLabel).onclick();
  assert(!body.find(offerLabel));assert.equal(websiteCalls,2);assert.equal(a.calls.length,0);
  assert(!a.notices.includes('API已接管当次对话'));
  assert.deepEqual(footer.children.map(n=>[n.tag,n.textContent]),[['#text',' · 已被 API 接管']]);
  await waitFor(()=>quotaCard.attrs.has('data-shell-quota-hidden'),'the quota card fades out after takeover');
  const send=async request=>(await a.window.fetch(request)).text();
  const wire=await send(post('fixture',2,'original composer',['image-new']));
  assert(wire.includes('fixture answer'));assert(wire.includes('event: ready'));assert.equal(websiteCalls,2);
  assert(apiContext.some(m=>m.role==='system'&&m.content.includes('fixture commands')));
  assert.deepEqual(apiContext.filter(m=>m.role!=='system'),[
    {role:'user',content:'source question\n\n[附件 history.txt]\ncontext attachment\n\n[附件 image]\n[当前 API 无法读取此附件：image]'},
    {role:'assistant',content:'source answer'},
    {role:'user',content:'original composer\n\n[附件 image-new]\n[当前 API 无法读取此附件：image-new]'}
  ]);
  assert.equal(written.conversations[key].messages.length,2);
  assert(!JSON.stringify(written).includes('approval'));
  const rows=a.saved.continuations[key].rows;
  const reload=fixture();ui(reload);
  reload.host.continuationArchiveRead=async account=>{
    assert.equal(account,'fixture-account');return P.copy(disk);
  };
  reload.host.continuationArchive=writeArchive;
  reload.host.continuationConsent=()=>assert.fail('History must not call the API');
  const projected=(await (await reload.window.fetch(historyRequest())).json()).data.biz_data;
  assert.equal(projected.chat_session.current_message_id,rows[1].message_id);
  assert.equal(P.messageText(projected.chat_messages.at(-1)),'fixture answer');
  assert(!JSON.stringify(written).includes('approval'),'a fresh installation does not restore API authorization');
  const legacy=fixture();ui(legacy);
  legacy.host.continuationArchiveRead=async()=>({[key]:{messages:P.copy(disk[key].messages)}});
  const legacyHistory=(await (await legacy.window.fetch(historyRequest())).json()).data.biz_data;
  await waitFor(()=>legacy.saved.continuations?.[key]?.rows?.length===2,'older transcript-only backups are recovered');
  assert.equal(P.messageText(legacy.saved.continuations[key].rows.at(-1)),'fixture answer');
  assert.equal(P.messageText(legacyHistory.chat_messages.at(-1)),'fixture answer');

  const deletion=new Request(api+'chat_session/delete',{method:'POST',headers,body:JSON.stringify({chat_session_ids:['fixture']})});
  await reload.window.fetch(deletion.clone());
  assert(disk[key],'an unsuccessful deletion leaves the durable record intact');
  deleteOK=true;
  const deleter=new reload.window.XMLHttpRequest();
  deleter.open('POST',deletion.url);deleter.setRequestHeader('authorization',headers.authorization);
  await new Promise((resolve,reject)=>{deleter.onload=resolve;deleter.onerror=reject;deleter.send(JSON.stringify({chat_session_ids:['fixture']}));});
  await waitFor(()=>!disk[key],'a successful XHR deletion removes the document entry');
  assert(disk['another-account|fixture'],'deletion is scoped to the logged-in account');
  const historyAfterDeletion=(await (await reload.window.fetch(historyRequest())).json()).data.biz_data;
  assert.equal(P.messageText(historyAfterDeletion.chat_messages.at(-1)),'source answer');
  const xhr=new a.window.XMLHttpRequest();
  xhr.open('POST',api+'chat/completion');xhr.setRequestHeader('authorization',headers.authorization);
  const next=new Promise((resolve,reject)=>{xhr.onload=()=>resolve(xhr.responseText);xhr.onerror=()=>reject(new Error('XHR failed'));});
  xhr.send(JSON.stringify({chat_session_id:'fixture',parent_message_id:rows[1].message_id,prompt:'second turn',ref_file_ids:[]}));
  assert((await next).includes('fixture answer'));
  assert.equal(apiContext.at(-2).content,'fixture answer');
  assert.equal(apiContext.at(-1).content,'second turn');
  assert.equal(websiteCalls,2);
  const settings=a.window.__shellOfficialTakeoverSettings;
  assert.equal(settings({}).canReturn,false);now=at+1000;timers.shift()();
  assert.equal(settings({}).canReturn,true);
  assert(!body.find('回到官网账号'));assert.equal(websiteCalls,2,'the timer does not send');
  assert.equal(settings({action:'restore',key}),true);
  await waitFor(()=>a.notices.some(text=>/额度仍未恢复/.test(text)),'settings can attempt to return');
  assert.equal(a.saved.continuations[key].inline,true);
  assert.equal(a.saved.continuations[key].offset,0);
  assert(a.notices.some(text=>/额度仍未恢复/.test(text)));
  assert.equal(settings({action:'restore',key}),true);
  await waitFor(()=>a.saved.continuations[key].inline===false,'settings can return to the website');
  assert.equal(returnCalls,3,'the reading limit gets a smaller retry');
  assert.equal(a.saved.continuations[key].inline,false);
  assert.equal(footer.children.length,0);
  assert.equal(a.saved.continuations[key].limit,30000);
  const uploaded=a.uploads.at(-1).content;
  assert(uploaded.includes('original composer')&&uploaded.includes('second turn')&&uploaded.includes('fixture answer'));
  assert(!uploaded.includes('source question')&&!uploaded.includes('context attachment'));
  const after=(await (await a.window.fetch(historyRequest())).json()).data.biz_data;
  assert.equal(after.chat_messages.length,6);
  assert.equal(after.chat_session.current_message_id,after.chat_messages.at(-1).message_id);
  await send(post('fixture',after.chat_session.current_message_id,'back on website'));
  assert.equal(websiteCalls,6);
  assert.equal(a.calls.length,2);

  const startedId='just-started',startedKey='fixture-account|'+startedId;
  let accepted=false,startedContext;
  const started=environment(true,{fetch:async(input,init)=>{
    const request=input instanceof Request?input:new Request(new URL(input,api),init);
    const pathname=new URL(request.url).pathname;
    if(pathname.endsWith('/chat_session/create'))return json(P.envelope({chat_session:{id:startedId}}));
    if(pathname.endsWith('/history_messages'))return json(P.envelope({
      chat_session:{id:startedId,current_message_id:accepted?2:null},
      chat_messages:accepted?[user(1,null,'initial website question'),assistant(2,1,P.fragments('initial website answer'))]:[]
    }));
    if(!pathname.endsWith('/chat/completion'))return null;
    assert(!accepted,'the takeover turn must not reach the website backend');accepted=true;
    return sse(P.frame('ready',{request_message_id:1,response_message_id:2}),
      P.frame('delta',{v:{response:assistant(2,1,P.fragments('initial website answer'))}}),P.frame('close',{}));
  }});
  ui(started);
  started.host.continuationConsent=async messages=>{startedContext=P.copy(messages);return 'fixture-current';};
  await started.window.fetch(new Request(api+'chat_session/create',{method:'POST',headers,body:'{}'}));
  started.context.location.pathname='/a/chat/s/'+startedId;
  assert((await (await started.window.fetch(post(startedId,null,'initial website question'))).text()).includes('initial website answer'));
  assert(started.window.__shellOfficialTakeoverSettings({action:'activate',key:startedKey,approval:'fixture-approval'}));
  await waitFor(()=>started.saved.continuations?.[startedKey]?.inline,'the current conversation enters takeover');
  await (await started.window.fetch(post(startedId,null,'first follow-up through API'))).text();
  assert.deepEqual(startedContext.filter(row=>row.role!=='system').map(row=>row.content),
    ['initial website question','initial website answer','first follow-up through API']);

  const home=environment(true);home.context.location.pathname='/';
  home.context.Date=class extends Date{static now(){return at-7200000;}};
  const {body:homeBody}=ui(home);
  let inMessage=true;
  const banner={textContent:'服务器繁忙，使用度已达上限，将于 2026 年 11 月 21 日 01:00 恢\n复',getClientRects:()=>[{}]};
  const textNode={nodeValue:'额度已达上限',parentElement:{getClientRects:()=>[{}],closest:()=>inMessage?banner:null,textContent:'额度已达上限',parentElement:banner}};
  let mutate;
  home.context.MutationObserver=class {constructor(callback){mutate=callback;}observe(){}};
  home.context.document.createTreeWalker=()=>{let first=true;return {nextNode(){if(!first)return null;first=false;return textNode;}};};
  home.host.continuationConsent=()=>assert.fail('Showing a banner never sends to the API');
  await home.window.fetch(new Request(api+'users/current',{headers}));await tick(120);
  assert(!homeBody.find(offerLabel));
  inMessage=false;mutate([{type:'characterData',target:textNode}]);
  await waitFor(()=>home.saved.continuationQuota?.['fixture-account|'],'quota timestamp is persisted from the visible banner');
  assert(homeBody.find(offerLabel));assert.equal(home.saved.continuationQuota['fixture-account|'].at,at);
  let generated=0,homeScope,approvalClicks=0,requestCount=0,activeApproval;
  const fresh=environment(true,{fetch:async(input,init)=>{
    const req=input instanceof Request?input:new Request(new URL(input,api),init);
    const path=new URL(req.url).pathname;
    if(path.endsWith('/chat_session/create'))return json(P.envelope({chat_session:{id:'new-empty'}}));
    if(path.endsWith('/chat/completion')){generated++;throw Error('API-authorized new chat must skip website completion');}
  }});
  fresh.context.location.pathname='/';fresh.context.Date=home.context.Date;
  fresh.config.data.continuationQuota={[key]:{at}};
  const {body:freshBody}=ui(fresh);
  fresh.config.memoryEnabled=false;
  fresh.window.ShellConversationMemory={register:()=>assert.fail('memory is disabled')};
  fresh.window.__shellMemorySnapshot=()=>assert.fail('memory is disabled');
  fresh.host.continuationCheck=async key=>{
    assert.equal(key,approvalClicks?'fixture-account|new-empty':'fixture-account|');
    return activeApproval='home-approval-'+(++approvalClicks);
  };
  fresh.host.continuationConsent=async(messages,conversation,approval,approvalKey)=>{
    assert.equal(conversation,'fixture-account|new-empty');
    if(approval!==activeApproval)throw Error('当前会话的 API 连接已经改变');
    assert.equal(approvalKey,requestCount++?'fixture-account|new-empty':'fixture-account|');
    homeScope=messages.at(-1).content;return 'official-cont-home';
  };
  await fresh.window.fetch(new Request(api+'users/current',{headers}));
  await waitFor(()=>freshBody.find(offerLabel),'the blank home shows the account takeover button');
  assert(freshBody.find(offerLabel),'a blank home inherits the account quota before creating a chat');
  assert.equal(fresh.calls.length,0);
  await freshBody.find(offerLabel).onclick();
  await fresh.window.fetch(new Request(api+'chat_session/create',{method:'POST',headers,body:'{}'}));
  await tick(120);
  assert(!freshBody.find(offerLabel),'the takeover offer stays removed until the new route arrives');
  assert.equal(approvalClicks,1,'the new route transition never reauthorizes the blank page');
  fresh.context.location.pathname='/a/chat/s/new-empty';
  const first=await (await fresh.window.fetch(post('new-empty',null,'new chat through API'))).text();
  assert(first.includes('fixture answer'));assert.equal(homeScope,'new chat through API');assert.equal(generated,0);
  assert(fresh.saved.continuations['fixture-account|new-empty'].inline);
  const newKey='fixture-account|new-empty',original=fresh.saved.continuations[newKey].rows.at(-1);
  const retryRequest=()=>new Request(api+'chat/regenerate',{method:'POST',headers,
    body:JSON.stringify({chat_session_id:'new-empty',child_message_id:original.message_id})});
  activeApproval='connection changed';
  const stale=await (await fresh.window.fetch(retryRequest())).text();
  assert(stale.includes('当前会话的 API 连接已经改变')&&!stale.includes('event: ready'));
  const freshSettings=fresh.window.__shellOfficialTakeoverSettings;
  assert.equal(freshSettings({}).needsApproval,true);
  assert(!freshBody.find('重新启用 API 接管'));
  const renewal=await fresh.host.continuationCheck(newKey);
  assert.equal(freshSettings({action:'activate',key:newKey,approval:renewal}),true);
  await waitFor(()=>fresh.saved.continuations[newKey].approval===renewal,'settings renew a stale authorization in place');
  const retried=await (await fresh.window.fetch(retryRequest())).text();
  assert(retried.includes('fixture answer'));assert.equal(homeScope,'new chat through API');
  const replay=fresh.saved.continuations[newKey];
  assert.deepEqual(replay.rows.map(row=>row.role),['USER','ASSISTANT','ASSISTANT']);
  assert.equal(replay.rows.at(-1).parent_id,original.parent_id);
  assert.equal(replay.messages.length,2,'retry does not duplicate the API handback transcript');
  assert.equal(generated,0);

  let toolReads=0;const toolCalls=[],authorizations=new Map();
  fresh.window.ShellSkills={prompt:async()=>'fixture commands',list:async()=>JSON.stringify([{id:'sample',name:'Sample'}]),
    read:async id=>{assert.equal(id,'sample');toolReads++;return JSON.stringify({ok:true,content:'本机 Skill 内容'});}};
  fresh.host.memoryEnabled=false;
  fresh.host.continuationConsent=async(messages,conversation,approval,approvalKey)=>{
    assert.equal(conversation,newKey);assert.equal(approval,activeApproval);assert.equal(approvalKey,newKey);
    // Mirrors ContinuationConsent.digest: no reasoning/tool fields on takeover rows.
    assert(messages.every(row=>typeof row.content==='string'&&row.content.trim()));
    for(const row of messages)assert.deepEqual(Object.keys(row).sort(),['content','role']);
    assert.equal(messages.at(-1).role,'user');
    const token='official-cont-'+authorizations.size;authorizations.set(token,JSON.stringify(messages));return token;
  };
  fresh.host.stream=(id,messages,cb)=>{
    assert.equal(JSON.stringify(messages),authorizations.get(id),'every API round uses its exact authorized request');
    assert(!toolCalls.includes(id),'no stream reuses a one-time grant');toolCalls.push(id);
    const content=toolCalls.length===1?'<tool_step>读取已安装的 Skill</tool_step><tool_use>[skill:list]</tool_use>'
      :toolCalls.length===2?'<tool_use>[skill:read:{"id":"sample"}]</tool_use>':'<final_answer>已使用本机 Skill 完成回答。</final_answer>';
    if(toolCalls.length===2)assert(messages.at(-1).content.includes('Sample'));
    if(toolCalls.length===3)assert(messages.at(-1).content.includes('本机 Skill 内容'));
    queueMicrotask(()=>{cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content},finish_reason:'stop'}]})+'\n\n'});cb({type:'end'});});
  };
  vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),fresh.context);
  const toolWire=await (await fresh.window.fetch(post('new-empty',replay.rows.at(-1).message_id,'读取并使用 Skill'))).text();
  assert(toolWire.includes('已使用本机 Skill 完成回答。')&&!toolWire.includes('<tool_use>'));
  assert.equal(toolCalls.length,3);assert.equal(toolReads,1);assert.equal(generated,0);
  assert.equal(fresh.saved.continuations[newKey].rows.at(-1).shell_tools.phase,'done');

  let localCalls=0,round=0;
  fresh.host.localTool=async(name,args)=>{
    assert.equal(name,'calculate');assert.equal(args.expression,'5+7');
    localCalls++;return {ok:true,value:12};
  };
  fresh.host.localToolCatalog=async()=>({ok:true,tools:[
    {name:'calculate',enabled:true,parameters:{required:['expression']}},
    {name:'encode_text',enabled:false},{name:'clipboard_read',enabled:true}
  ]});
  const commands=(await fresh.window.__shellSeedFiles(newKey,false,'api-takeover'))[0].content;
  assert.match(commands,/expression/);assert(!commands.includes('encode_text')&&!commands.includes('clipboard_read'));
  const flow=['<tool_step>需要计算</tool_step>','<tool_use>{"tool":"calculate","arguments":{"expression":"5+7"}}</tool_use>',
    '<tool_step>整理结果</tool_step>','<final_answer>结果是 12。</final_answer>'];
  fresh.host.stream=(id,messages,cb)=>{
    assert.equal(JSON.stringify(messages),authorizations.get(id));
    assert(!toolCalls.includes(id));toolCalls.push(id);
    assert(!JSON.stringify(messages).includes('PRIVATE_THOUGHT'));
    if(round===2)assert(messages.at(-1).content.includes('"value":12'));
    const content=flow[round++];
    queueMicrotask(()=>{cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content,reasoning_content:'PRIVATE_THOUGHT'},finish_reason:'stop'}]})+'\n\n'});cb({type:'end'});});
  };
  const ask=async text=>(await fresh.window.fetch(post('new-empty',fresh.saved.continuations[newKey].rows.at(-1).message_id,text))).text();
  const mathWire=await ask('计算 5+7');
  const math=fresh.saved.continuations[newKey].rows.at(-1);
  assert.equal(math.shell_tools.phase,'done',math.shell_tools.error);
  assert.match(mathWire,/结果是 12/);assert.equal(math.shell_tools.round,1);
  assert.equal(round,4);assert.equal(localCalls,1);assert.equal(authorizations.size,7);
  assert.equal(fresh.saved.continuations[newKey].messages.at(-1).content,'结果是 12。');
  round=0;flow.splice(0,flow.length,'<tool_step>还在处理</tool_step>','<tool_step>仍无结果</tool_step>');
  const failedWire=await ask('另一个问题');
  const stopped=fresh.saved.continuations[newKey];
  assert.equal(round,2);assert.equal(localCalls,1);
  assert.equal(stopped.rows.at(-1).shell_tools.phase,'failed');
  assert.equal(stopped.rows.at(-1).status,'INCOMPLETE');
  assert.match(failedWire,/INCOMPLETE/);
  assert.equal(stopped.messages.at(-1).role,'user','do not hand back a failure placeholder as an answer');

  let websiteUploads=0,clock=0;
  const attachments=environment(true,{fetch:async input=>{
    if(String(input.url||input).endsWith('/upload_file')){
      websiteUploads++;return json(P.envelope({id:'website-upload'}));
    }
  }});
  const {body:attachmentBody}=ui(attachments),events=new Map();
  const box={before:strip=>attachmentBody.append(strip)};
  const editor={value:'阅读文件和图片',parentElement:{parentElement:box}};
  const fileInput={value:'selected',files:[new File(['text'],'note.txt',{type:'text/plain'}),new File(['image fixture'],'photo.png',{type:'image/png'})]};
  Object.assign(attachments.context.document,{
    querySelector:selector=>selector==='input[type=file]'?fileInput:editor,
    addEventListener:(name,fn)=>events.set(name,fn),
    createTreeWalker:()=>({nextNode:()=>null})
  });
  attachments.config.data.continuations={[key]:{inline:true,approval:'file-approval',approvalKey:key,messages:[],
    history:{chat_session:{current_message_id:null},chat_messages:[]}}};
  attachments.context.performance={now:()=>clock};
  attachments.host.continuationConsent=async(messages,conversation,approval)=>{
    assert.equal(conversation,key);assert.equal(approval,'file-approval');
    assert.deepEqual(Array.from(messages.at(-1).shell_attachments),attachments.uploads.map(file=>file.id));
    return 'official-cont-files';
  };
  attachments.host.stream=(id,messages,send)=>{
    assert.equal(id,'official-cont-files');
    const chunk=delta=>send({type:'data',text:'data: '+JSON.stringify({choices:[{delta}]})+'\n\n'});
    chunk({reasoning_content:'thinking one'});
    clock+=3700;chunk({reasoning_content:' and two'});
    clock+=3400;chunk({content:'已处理两个附件。'});send({type:'end'});
  };
  await attachments.window.fetch(new Request(api+'users/current',{headers}));
  await waitFor(()=>events.has('change'),'the attachment picker has a scoped capture listener');
  let suppressed=0;
  events.get('change')({type:'change',target:fileInput,preventDefault(){suppressed++;},stopImmediatePropagation(){suppressed++;}});
  await waitFor(()=>attachments.uploads.length===2&&attachmentBody.find('photo.png ×'),'both attachments are shown as local drafts');
  assert.equal(suppressed,2);
  const form=new FormData();form.append('file',fileInput.files[0]);
  await assert.rejects(attachments.window.fetch(api+'file/upload_file',{method:'POST',headers,body:form}),/聊天框保存在本机/);
  const uploadXhr=new attachments.window.XMLHttpRequest();uploadXhr.open('POST',api+'file/upload_file');
  await new Promise(resolve=>{uploadXhr.onerror=resolve;uploadXhr.send(form);});
  const attachedRequest=post('fixture',null,'阅读文件和图片');
  const withFiles=new Request(attachedRequest,{body:JSON.stringify({...await attachedRequest.clone().json(),thinking_enabled:true})});
  const thoughtWire=await (await attachments.window.fetch(withFiles)).text(),patches=[];
  new P.SseReader(event=>{const delta=JSON.parse(event.data);if(delta.p)patches.push(delta);}).feed(thoughtWire);
  assert.deepEqual(patches[0].v.map(fragment=>fragment.type),['THINK'],'the active reasoning phase contains no response fragment');
  assert(patches.some(delta=>delta.o==='APPEND'&&delta.v===' and two'),'later reasoning continues in the same fragment');
  const firstBody=patches.findIndex(delta=>Array.isArray(delta.v)&&delta.v.some(fragment=>fragment.type==='RESPONSE'));
  const doneReasoning=patches.findIndex(delta=>delta.p.endsWith('/elapsed_secs'));
  assert(firstBody>0&&doneReasoning>firstBody&&patches[doneReasoning].v===7);
  assert.equal(websiteUploads,0);assert(!attachmentBody.find('photo.png ×'));
  assert.equal(attachments.saved.continuations[key].rows[0].ref_file_ids.length,2);

  const sitePaths=[],homeKey='fixture-account|',photoSession='photo-chat',photoKey=homeKey+photoSession;
  const direct=environment(true,{fetch:async input=>{
    const path=new URL(input.url||input).pathname;
    if(path.endsWith('/users/current'))return;
    sitePaths.push(path);
    if(path.endsWith('/chat_session/create'))return json(P.envelope({chat_session:{id:photoSession}}));
    if(path.endsWith('/history_messages'))return json(P.envelope({chat_session:{id:photoSession,current_message_id:null},chat_messages:[]}));
    assert.fail('API generation cannot reach the official backend');
  }});
  direct.context.location.pathname='/';direct.config.memoryEnabled=false;
  direct.config.data.continuationQuota={[key]:{at:Date.now()+3600000}};
  const {body:directBody}=ui(direct),handlers=new Map();
  class Editor extends Node {
    constructor(){super('textarea');this.value='';}
    set value(value){this._value=value;}
    get value(){return this._value;}
  }
  const directEditor=new Editor(),sendButton=new Node('button');
  sendButton.closest=()=>sendButton;
  directEditor.value='请看图并回答';
  const directBox={before:node=>directBody.append(node),contains:node=>node===sendButton,querySelectorAll:()=>[]};
  directEditor.parentElement={parentElement:directBox};
  const picker={value:'selected',files:[new File(['fixture picture'],'cold-start.png',{type:'image/png'})]};
  const preview='data:image/jpeg;base64,AA==';
  const normalElement=direct.context.document.createElement;
  direct.context.HTMLTextAreaElement=Editor;
  direct.context.createImageBitmap=async()=>({width:320,height:160,close(){}});
  Object.assign(direct.context.document,{
    querySelector:selector=>selector==='input[type=file]'?picker:directEditor,
    addEventListener:(name,fn)=>handlers.set(name,fn),
    createTreeWalker:()=>({nextNode:()=>null}),
    createElement:tag=>tag==='canvas'?{getContext:()=>({drawImage(){}}),toDataURL:()=>preview}:normalElement(tag)
  });
  let skillCount=0,apiRounds=0,grants=0,approvalChecks=0;
  direct.window.ShellSkills={prompt:async()=>'',list:async()=>{skillCount++;return '[]';}};
  direct.host.memoryEnabled=false;
  direct.host.continuationCheck=async (conversation,automatic)=>{assert.equal(conversation,homeKey);assert.equal(automatic,undefined);approvalChecks++;return 'direct';};
  direct.host.continuationConsent=async (messages,conversation,approval)=>{
    assert.equal(conversation,photoKey);assert.equal(approval,'direct');
    const photo=direct.uploads[0].id;
    assert(messages.some(row=>row.shell_attachments?.includes(photo)));
    if(grants===1)assert(messages.some(row=>row.role==='system'&&row.content.includes('上次协议格式无效')));
    return 'official-cont-direct-'+(++grants);
  };
  direct.host.stream=(id,messages,cb)=>{
    const rounds=['坏掉的工具内容</tool_use>','<tool_use>{"name":"skill_list","arguments":{}}</tool_use>',
      '<final answer>图片已收到。</final_answer>'];
    const content=rounds[apiRounds++];
    queueMicrotask(()=>{cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content},finish_reason:'stop'}]})+'\n\n'});cb({type:'end'});});
  };
  vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),direct.context);
  await direct.window.fetch(new Request(api+'users/current',{headers}));
  await waitFor(()=>handlers.has('change'),'cold page installs the attachment listener');
  for(const event of ['click','keydown','submit'])assert(!handlers.has(event),'the composer send event belongs to the website');
  await waitFor(()=>directBody.find(offerLabel),'cold page shows the quota takeover button');
  const offer=directBody.find(offerLabel);
  await Promise.all([offer.onclick(),offer.onclick()]);
  assert.equal(approvalChecks,1,'rapidly repeating the takeover action must authorize once');
  const attachEvent={type:'change',target:picker,preventDefault(){},stopImmediatePropagation(){}};
  handlers.get('change')(attachEvent);
  await waitFor(()=>directBody.find('cold-start.png ×')?.children[0]?.src===preview,'the file picker shows an image preview');
  await direct.window.fetch(new Request(api+'chat_session/create',{method:'POST',headers,body:'{}'}));
  direct.context.location.pathname='/a/chat/s/'+photoSession;
  const photoWire=await (await direct.window.fetch(post(photoSession,null,'请看图并回答'))).text();
  assert.match(photoWire,/event: ready/);assert.match(photoWire,/图片已收到/);
  assert.equal(apiRounds,3);assert.equal(skillCount,1);
  assert.equal(direct.saved.continuations[homeKey],undefined);
  assert.equal(direct.saved.continuations[photoKey].rows[0].shellTakeoverOriginalFiles[0].preview,preview);
  assert(!JSON.stringify(direct.saved.continuations[photoKey].messages).includes(preview),'the exported transcript omits thumbnail bytes');
  const firstAnswer=direct.saved.continuations[photoKey].rows.at(-1);
  direct.host.continuationConsent=async(messages,conversation,approval)=>{
    assert.equal(conversation,photoKey);assert.equal(approval,'direct');
    assert.equal(messages.at(-1).content,'请看图并回答');
    assert(messages.at(-1).shell_attachments.includes(direct.uploads[0].id),'regenerate keeps the original attachments');
    return 'official-photo-retry';
  };
  direct.host.stream=(id,messages,cb)=>{
    assert.equal(id,'official-photo-retry');
    const content='<final_answer>重新生成的回答。</final_answer>';
    queueMicrotask(()=>{cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content},finish_reason:'stop'}]})+'\n\n'});cb({type:'end'});});
  };
  const retryPic=new Request(api+'chat/regenerate',{method:'POST',headers,
    body:JSON.stringify({chat_session_id:photoSession,child_message_id:firstAnswer.message_id})});
  assert.match(await (await direct.window.fetch(retryPic)).text(),/重新生成的回答/);
  const regenerated=direct.saved.continuations[photoKey];
  assert.deepEqual(regenerated.rows.map(row=>row.role),['USER','ASSISTANT','ASSISTANT']);
  assert.equal(regenerated.rows.at(-1).parent_id,firstAnswer.parent_id);
  assert.notEqual(regenerated.rows.at(-1).message_id,firstAnswer.message_id);
  assert.deepEqual(regenerated.messages.filter(row=>row.role==='assistant').map(row=>row.content),['重新生成的回答。']);
  const photoHistory=await direct.window.fetch(new Request(api+'chat/history_messages?chat_session_id='+photoSession,{headers})).then(r=>r.json()).then(r=>r.data.biz_data);
  assert.equal(photoHistory.chat_session.current_message_id,regenerated.rows.at(-1).message_id);
  assert.equal(photoHistory.chat_messages.length,3);
  assert.deepEqual(sitePaths,['/api/v0/chat_session/create','/api/v0/chat/history_messages']);

  for(const [memoryEnabled,legacy,withAttachment] of [[false,false,false],[true,false,true],[false,true,true]]){
    let officialGeneration=0,registered=false,snapshots=0;
    const homeKey='fixture-account|',sessionKey=homeKey+'global-new',otherHome='another-account|';
    const auto=environment(true,{fetch:async(input,init)=>{
      const req=input instanceof Request?input:new Request(new URL(input,api),init);
      const path=new URL(req.url).pathname;
      if(path.endsWith('/chat_session/create'))return json(P.envelope({chat_session:{id:'global-new'}}));
      if(path.endsWith('/history_messages'))return json(P.envelope({chat_session:{id:'global-new',current_message_id:null},chat_messages:[]}));
      if(/\/(completion|regenerate|stop_stream)$/.test(path)){officialGeneration++;throw Error('new chat configured for API');}
    }});
    const {body:autoBody}=ui(auto);
    auto.context.queueMicrotask=queueMicrotask;
    const autoEvents=new Map(),editor={value:'automatic first'},box={before:node=>autoBody.append(node)};
    editor.parentElement={parentElement:box};
    const picker={value:'selected',files:[new File(['attachment content'],'first-turn.txt',{type:'text/plain'})]};
    Object.assign(auto.context.document,{
      querySelector:selector=>selector==='input[type=file]'?picker:editor,
      addEventListener:(name,fn)=>autoEvents.set(name,fn),
      createTreeWalker:()=>({nextNode:()=>null})
    });
    auto.context.location.pathname='/';
    auto.config.memoryEnabled=memoryEnabled;
    auto.config.newChatTakeover=true;
    auto.config.quotaTakeover=false;
    if(legacy)auto.config.data.continuations={
      [homeKey]:{inline:true,inlineStart:0,approval:'automatic-approval',approvalKey:homeKey,offset:0,
        messages:[{role:'user',content:'old question'},{role:'assistant',content:'**old answer**'}],
        rows:[user(1000000001,null,'old question'),assistant(1000000002,1000000001,P.fragments('**old answer**'))],
        history:{chat_session:{current_message_id:null},chat_messages:[]}},
      [otherHome]:{inline:true,messages:[]}
    };
    let failMigration=legacy;
    const save=auto.host.save;
    auto.host.save=async data=>{
      if(failMigration&&data.continuations?.[sessionKey]&&!data.continuations?.[homeKey]){
        failMigration=false;throw Error('fixture save failure');
      }
      await save(data);
    };
    auto.host.continuationCheck=async(conversation,automatic)=>{
      assert([homeKey,sessionKey].includes(conversation));assert.equal(automatic,true);return 'automatic-approval';
    };
    let grants=0;
    auto.host.continuationConsent=async (messages,conversation,approval,approvalKey)=>{
      assert.equal(conversation,sessionKey);assert.equal(approval,'automatic-approval');
      assert.equal(approvalKey,grants||!withAttachment?sessionKey:homeKey);
      if(!grants){
        assert.deepEqual(Array.from(messages.at(-1).shell_attachments||[]),withAttachment?[auto.uploads[0].id]:[]);
        assert.deepEqual(Array.from(messages).filter(row=>row.role!=='system').map(row=>row.content),legacy?['old question','**old answer**','automatic first']:['automatic first']);
      }
      assert.equal(messages.some(m=>m.role==='system'&&m.content.includes('enabled snapshot')),memoryEnabled);
      grants++;
      return 'official-cont-automatic';
    };
    auto.window.ShellConversationMemory={register:async key=>{
      assert.equal(memoryEnabled,true);assert.equal(key,'fixture-account|global-new');registered=true;
    }};
    auto.window.__shellSeedFiles=async(key,includeMemory)=>{
      assert.equal(includeMemory,memoryEnabled);
      if(!includeMemory)return [];
      assert(registered,'the real session is registered before the first snapshot');
      snapshots++;return [{name:'记忆.txt',content:'enabled snapshot'}];
    };
    await auto.window.fetch(new Request(api+'users/current',{headers}));
    assert(!autoBody.find(offerLabel));
    assert.equal(auto.calls.length,0);
    await waitFor(()=>autoEvents.has('change'),'home installs the attachment controls');
    assert(!autoEvents.has('click'));
    if(withAttachment){
      autoEvents.get('change')({type:'change',target:picker,preventDefault(){},stopImmediatePropagation(){}});
      await waitFor(()=>autoBody.find('first-turn.txt ×'),'attachment is staged locally before the website creates the chat');
    }
    await auto.window.fetch(new Request(api+'chat_session/create',{method:'POST',headers,body:'{}'}));
    auto.context.location.pathname='/a/chat/s/global-new';
    if(legacy){
      await assert.rejects(auto.window.fetch(post('global-new',null,'automatic first')),/fixture save failure/);
      assert.equal(auto.saved.continuations[homeKey].rows.length,2);
      assert.equal(auto.calls.length,0);
    }
    assert.match(await (await auto.window.fetch(post('global-new',null,'automatic first'))).text(),/fixture answer/);
    assert.equal(officialGeneration,0);
    assert.equal(snapshots,memoryEnabled?1:0);
    assert.equal(auto.saved.continuations[homeKey],undefined);
    if(legacy)assert(auto.saved.continuations[otherHome]);
    const autoHistory=()=>auto.window.fetch(new Request(api+'chat/history_messages?chat_session_id=global-new',{headers})).then(r=>r.json()).then(r=>r.data.biz_data);
    const projected=await autoHistory(),answerId=projected.chat_session.current_message_id;
    assert.deepEqual(projected.chat_messages.map(P.messageText),legacy?['old question','**old answer**','automatic first','fixture answer']:['automatic first','fixture answer']);
    assert.equal(answerId,projected.chat_messages.at(-1).message_id);
    auto.result='hold';
    const second=await auto.window.fetch(post('global-new',answerId,'automatic second'));
    await waitFor(()=>!!auto.pending,'second turn reaches the same API branch');
    const stopBody=JSON.stringify({chat_session_id:'global-new'});
    if(memoryEnabled){
      const stopped=await new Promise((resolve,reject)=>{
        const request=new auto.window.XMLHttpRequest();
        request.open('POST',api+'chat/stop_stream');request.responseType='json';
        request.onload=()=>resolve(request.response);request.onerror=()=>reject(Error('XHR stop failed'));
        request.send(stopBody);
      });
      assert.equal(stopped.data.biz_code,0);
    }else{
      const stopped=await auto.window.fetch(new Request(api+'chat/stop_stream',{method:'POST',headers,body:stopBody}));
      assert.equal((await stopped.json()).data.biz_code,0);
    }
    assert((await second.text()).includes('INCOMPLETE'));
    assert.equal((await autoHistory()).chat_messages.at(-1).status,'INCOMPLETE');
    auto.result='end';
    const lastId=auto.saved.continuations[sessionKey].rows.at(-1).message_id;
    const retry=await auto.window.fetch(new Request(api+'chat/regenerate',{method:'POST',headers,
      body:JSON.stringify({chat_session_id:'global-new',child_message_id:lastId})}));
    assert((await retry.text()).includes('fixture answer'));
    assert.equal(grants,3);assert.equal(officialGeneration,0);
    assert.equal(auto.window.__shellOfficialTakeoverSettings({}).canReturn,true);
  }

  const manual=environment(true);ui(manual);
  manual.context.location.pathname='/';
  await manual.window.fetch(new Request(api+'users/current',{headers}));
  const choice=manual.window.__shellOfficialTakeoverSettings({});
  assert.equal(choice.active,false);
  assert.equal(manual.window.__shellOfficialTakeoverSettings({key:choice.key,action:'activate',approval:'settings-ui'}),true);
  await waitFor(()=>manual.saved.continuations?.[choice.key]?.inline,'settings can take over the currently open new chat');
  assert.equal(manual.window.__shellOfficialTakeoverSettings({key:choice.key,action:'restore'}),true);
  await waitFor(()=>manual.saved.continuations?.[choice.key]?.inline===false,'settings can return without a quota deadline');
  console.log('official continuation: new and existing chats, native transport, local image attachments and previews, reasoning timing, tools, retry, history, and settings return passed');
})().catch(error=>{console.error(error);process.exitCode=1;});
