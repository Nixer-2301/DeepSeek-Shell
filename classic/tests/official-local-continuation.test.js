const assert=require('node:assert/strict');
const {environment}=require('./prompt-turn-runtime.test');
const P=require('../stable-src-1.1.9/assets/protocol');

class Node extends EventTarget {
  constructor(tag){super();this.tag=tag;this.style={};this.children=[];this.open=false;this.value='';this.textContent='';}
  append(...nodes){for(const n of nodes){n.parent=this;this.children.push(n);}}
  setAttribute(){}
  replaceChildren(){this.children=[];}
  remove(){if(this.parent)this.parent.children=this.parent.children.filter(n=>n!==this);}
  showModal(){this.open=true;}
  close(){this.open=false;this.dispatchEvent(new Event('close'));}
  find(text){if((this.textContent||this.placeholder)===text)return this;for(const n of this.children){const f=n.find(text);if(f)return f;}}
}
const tick=()=>new Promise(resolve=>setTimeout(resolve,35));
const json=(body,status=200)=>new Response(JSON.stringify(body),{status,headers:{'Content-Type':'application/json'}});
const sse=(...frames)=>new Response(frames.join(''),{headers:{'Content-Type':'text/event-stream'}});
const offerLabel='用当前配置的 API 继续聊天', restoreLabel='额度恢复后带回官网';
const quotaNotice='服务器繁忙，使用额度已达上限，将于明天 01:00 恢复';
const homeNotice='服务器繁忙，使用额度已达上限，将于 2026 年 11 月 21 日 01:00 恢\n复';
(async()=>{
  const history=[
    {message_id:1,parent_id:null,role:'USER',status:'FINISHED',fragments:[P.fragment('REQUEST','source question'),{type:'FILE',files:[]}]},
    {message_id:2,parent_id:1,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments('source answer','private reasoning')}
  ];
  let officialRequests=0;
  let releaseQuota;
  const quotaResponse=new Promise(resolve=>{releaseQuota=resolve;});
  const returned=[];
  const a=environment(true,{fetch:async(input,init)=>{
    const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);
    const path=new URL(req.url).pathname;
    if(path==='/api/v0/chat/history_messages')return json(P.envelope({chat_session:{id:'fixture',current_message_id:history.at(-1).message_id},chat_messages:history}));
    if(path!=='/api/v0/chat/completion')return null;
    if(++officialRequests===1)return json({message:'too many concurrent connections'},429);
    if(officialRequests===2)return json({},402);
    if(officialRequests===3)return quotaResponse;
    if(officialRequests===4)return sse(P.frame('delta',{v:{response:{status:'FINISHED',fragments:[P.fragment('TEMPLATE_RESPONSE',quotaNotice)]}}}),P.frame('close',{}));
    const body=await req.json();returned.push(body);
    const id=history.at(-1).message_id+1;
    history.push({message_id:id,parent_id:body.parent_message_id,role:'USER',status:'FINISHED',ref_file_ids:body.ref_file_ids,fragments:[P.fragment('REQUEST',body.prompt)]});
    if(returned.length===1)history.push({message_id:id+1,parent_id:id,role:'ASSISTANT',status:'FINISHED',fragments:[P.fragment('PARTIAL_FILE_READ','阅读限制'),P.fragment('RESPONSE','不完整')]});
    else history.push({message_id:id+1,parent_id:id,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments('恢复确认')});
    return new Response(P.frame('close',{}),{headers:{'Content-Type':'text/event-stream'}});
  }});
  a.context.document.body=new Node('body');
  a.context.document.documentElement={hasAttribute:()=>false};
  a.context.document.createElement=tag=>new Node(tag);
  a.context.matchMedia=()=>({matches:false});
  a.context.setTimeout=(fn,ms)=>{const timer=setTimeout(fn,ms);timer.unref();return timer;};
  let authorized;
  const statusEvents=[];
  a.host.officialAccountObservation=event=>statusEvents.push(event);
  a.host.continuationConsent=async messages=>{authorized=JSON.parse(JSON.stringify(messages));return 'official-cont-test';};
  await a.window.fetch(new Request('https://chat.deepseek.com/api/v0/users/current',{headers:{authorization:'fixture-only'}}));
  await a.send('too fast',2);await tick();
  assert(!a.context.document.body.find(offerLabel));
  await a.send('not an explicit quota',2);await tick();
  assert(!a.context.document.body.find(offerLabel));
  assert.deepEqual(statusEvents,[]);
  assert.equal(a.window.__shellOfficialBusy(),false);
  const attach=async(name,text)=>{
    const form=new FormData();form.append('file',new a.context.File([text],name,{type:'text/plain'}));
    const response=await a.window.fetch('https://chat.deepseek.com/api/v0/file/upload_file',{method:'POST',body:form});
    return (await response.json()).data.biz_data.id;
  };
  const historicalFile=await attach('history.txt','context attachment');
  history[0].fragments[1].files=[{id:historicalFile}];
  const pendingFile=await attach('draft.txt','pending attachment');
  const pending=a.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/completion',{method:'POST',headers:{authorization:'fixture-only'},body:JSON.stringify({chat_session_id:'fixture',parent_message_id:2,prompt:'local question',ref_file_ids:[pendingFile]})})).then(response=>response.text());
  await tick();assert.equal(a.window.__shellOfficialBusy(),true);
  history.push({message_id:3,parent_id:2,role:'USER',status:'FINISHED',ref_file_ids:[pendingFile],fragments:[P.fragment('REQUEST','local question')]});
  releaseQuota(sse(P.frame('delta',{v:{response:{status:'FINISHED',fragments:[P.fragment('TEMPLATE_RESPONSE',quotaNotice)]}}}),P.frame('close',{})));
  await pending;await tick();
  const offer=a.context.document.body.find(offerLabel);
  assert(offer);
  assert.deepEqual(statusEvents,['quota']);
  assert.equal(a.window.__shellOfficialBusy(),false);
  offer.onclick();await tick();
  assert.equal(a.context.document.body.find('输入消息').value,'local question');
  assert.equal(a.calls.length,0);
  await a.context.document.body.find('发送至 API').onclick();
  assert.deepEqual(authorized,[
    {role:'user',content:'source question'},{role:'assistant',content:'source answer'},
    {role:'user',content:'[附件 history.txt]\ncontext attachment'},
    {role:'user',content:'[附件 draft.txt]\npending attachment'},
    {role:'user',content:'local question'}
  ]);
  assert.equal(a.calls.length,1);
  assert.equal(a.saved.continuations['fixture-account|fixture'].messages[1].content,'fixture answer');
  await a.context.document.body.find(restoreLabel).onclick();await tick();
  assert(a.context.document.body.find('确认发送本段'));
  assert.equal(officialRequests,3,'opening the preview must never send');
  assert(!JSON.stringify(a.saved.continuations).includes('private reasoning'));
  await a.context.document.body.find('确认发送本段').onclick();
  const blocked=a.saved.continuations['fixture-account|fixture'];
  assert.equal(blocked.offset,0);
  assert.equal(blocked.delivery.attempted,false);
  assert.equal(returned.length,0);
  assert(a.context.document.body.find('官网额度仍未恢复。本段已保留，请等额度恢复后再发送。'));
  await a.context.document.body.find(restoreLabel).onclick();
  await a.context.document.body.find('确认发送本段').onclick();
  assert.equal(a.saved.continuations['fixture-account|fixture'].offset,0);
  assert.equal(a.saved.continuations['fixture-account|fixture'].limit,30000);
  assert.equal(returned.length,1);
  await a.context.document.body.find(restoreLabel).onclick();
  await a.context.document.body.find('确认发送本段').onclick();
  assert(a.saved.continuations['fixture-account|fixture'].offset>0);
  assert.equal(returned.length,2);
  assert.equal(returned[0].chat_session_id,'fixture');
  const uploaded=a.uploads.at(-1).content;
  assert(uploaded.includes('local question')&&uploaded.includes('fixture answer'));
  assert(!uploaded.includes('source question')&&!uploaded.includes('source answer'));
  assert(!uploaded.includes('context attachment')&&uploaded.includes('pending attachment'));
  const remembered=a.saved.continuations['fixture-account|fixture'];
  assert.equal(remembered.messages.length,2);
  assert.deepEqual(Array.from(remembered.messages[0].files,f=>f.name),['draft.txt']);
  const b=environment(true,{fetch:async input=>{
    const url=new URL(input instanceof Request?input.url:input,'https://chat.deepseek.com');
    if(url.pathname==='/api/v0/chat/completion')return json({error:{code:'quota_exceeded'}},429);
  }});
  b.context.document.body=new Node('body');
  b.context.document.createElement=tag=>new Node(tag);
  b.context.setTimeout=a.context.setTimeout;
  b.host.continuationConsent=()=>assert.fail('Displaying the button must never send');
  await b.send('quota JSON',2);await tick();
  assert(b.context.document.body.find(offerLabel));
  const reloaded=environment(true,{fetch:async input=>{
    const url=new URL(input instanceof Request?input.url:input,'https://chat.deepseek.com');
    if(url.pathname==='/api/v0/chat/history_messages')return json(P.envelope({chat_session:{id:'fixture',current_message_id:4},chat_messages:[
      ...history.slice(0,3),{message_id:4,parent_id:3,role:'ASSISTANT',status:'FINISHED',fragments:[P.fragment('TEMPLATE_RESPONSE',quotaNotice)]}
    ]}));
  }});
  reloaded.context.document.body=new Node('body');
  reloaded.context.document.createElement=tag=>new Node(tag);
  reloaded.context.setTimeout=a.context.setTimeout;
  reloaded.host.continuationConsent=()=>assert.fail('Reload must not send');
  await reloaded.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}}));
  await tick();
  assert(reloaded.context.document.body.find(offerLabel),'saved template notice restores the button without a new send');

  const key='fixture-account|fixture',at=Date.parse('2026-11-20T17:00:00Z');
  let now=at-1000,created=0,probeSent=0,probeMarker;
  const probeTimers=[];
  const c=environment(true,{fetch:async(input,init)=>{
    const req=input instanceof Request?input:new Request(new URL(input,'https://chat.deepseek.com'),init);
    const path=new URL(req.url).pathname;
    if(path==='/api/v0/chat_session/create'){created++;return json(P.envelope({chat_session:{id:'probe-only'}}));}
    if(path==='/api/v0/file/upload_file'){
      const form=await req.formData(),file=form.get('file');
      assert.equal(file.name,'Shell-额度探活.txt');probeMarker=await file.text();
      return json(P.envelope({id:'test-file'}));
    }
    if(path==='/api/v0/file/fetch_files')return json(P.envelope({files:[{id:'test-file',status:'SUCCESS'}]}));
    if(path==='/api/v0/chat/completion'){
      const body=await req.json();
      assert.equal(body.chat_session_id,'probe-only');
      assert.deepEqual(body.ref_file_ids,['test-file']);
      assert(!JSON.stringify(body).includes('unpublished text'));
      probeSent++;
      return sse(P.frame('delta',{v:{response:{status:'FINISHED',fragments:P.fragments(probeMarker)}}}),P.frame('close',{}));
    }
  }});
  c.config.data.continuations={[key]:{base:[],messages:[{role:'user',content:'unpublished text'},{role:'assistant',content:'API answer'}],offset:0}};
  c.config.data.continuationQuota={[key]:{at}};
  c.context.Date=class extends Date{static now(){return now;}};
  c.context.document.body=new Node('body');
  c.context.document.documentElement={hasAttribute:()=>false};
  c.context.document.createElement=tag=>new Node(tag);
  c.context.matchMedia=()=>({matches:false});
  c.context.setTimeout=(fn,ms)=>{
    if(ms===1000||ms===5000){probeTimers.push(fn);return 0;}
    return a.context.setTimeout(fn,ms);
  };
  c.host.continuationConsent=()=>assert.fail('No API or disclosure from the probe');
  await c.window.fetch(new Request('https://chat.deepseek.com/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}}));
  await tick();
  await c.context.document.body.find('查看 API 续聊').onclick();
  await c.context.document.body.find('开启自动探活（会新建测试对话）').onclick();
  assert.equal(created,0,'opt-in does not probe before recovery time');
  now=at+1000;
  c.context.document.hidden=true;
  probeTimers.shift()();
  assert.equal(created,0,'hidden page must not send');
  c.context.document.hidden=false;
  probeTimers.shift()();
  await tick();
  assert.equal(created,1);assert.equal(probeSent,1);
  assert(c.saved.quotaProbeByAccount['fixture-account'].verified);
  assert(c.context.document.body.find('继续用 API'));
  await c.context.document.body.find('回到官网').onclick();
  assert(c.context.document.body.find('确认发送本段'));
  assert.equal(probeSent,1,'asking to return only opens a preview');
  assert.equal(c.saved.continuations[key].offset,0);
  probeTimers.shift()();
  await tick();
  assert.equal(created,1,'at most one probe per account and reset window');

  assert.equal(P.quotaResetAt(quotaNotice,at-7200000),at);
  assert.equal(P.quotaResetAt('quota_exhausted',at-1000),at);
  assert.equal(P.quotaResetAt('服务器繁忙，使用额度已达上限，将于11月21日 02:30恢复',at-7200000),at+5400000);

  const home=environment(true);
  home.context.location.pathname='/';
  home.context.Date=class extends Date{static now(){return at-7200000;}};
  home.context.document.body=new Node('body');
  home.context.document.documentElement={hasAttribute:()=>false};
  home.context.document.createElement=tag=>new Node(tag);
  home.context.matchMedia=()=>({matches:false});
  home.context.setTimeout=a.context.setTimeout;
  let onMutation;
  home.context.MutationObserver=class {constructor(callback){onMutation=callback;}observe(){}disconnect(){}};
  const banner=new Node('div');
  banner.textContent=homeNotice;
  banner.getClientRects=()=>[{}];
  let inMessage=true;
  banner.closest=()=>inMessage?banner:null;
  const textNode={nodeValue:'额度已达上限，',parentElement:{getClientRects:()=>[{}],closest:()=>inMessage?banner:null,textContent:'额度已达上限，',parentElement:banner}};
  home.context.document.createTreeWalker=()=>{let first=true;return {nextNode(){if(!first)return null;first=false;return textNode;}};};
  let homeGrant;
  home.host.continuationConsent=async messages=>{homeGrant=P.copy(messages);return 'official-cont-home';};
  await home.window.fetch(new Request('https://chat.deepseek.com/api/v0/users/current',{headers:{authorization:'fixture-only'}}));
  await new Promise(resolve=>setTimeout(resolve,120));
  assert(!home.context.document.body.find(offerLabel),'a quotation in a message is not an official banner');
  inMessage=false;
  onMutation([{type:'characterData',target:textNode}]);
  await new Promise(resolve=>setTimeout(resolve,120));
  const homeOffer=home.context.document.body.find(offerLabel);
  assert(homeOffer,'a visible quota card on the home page works without a completion request or session ID');
  await homeOffer.onclick();
  assert.equal(home.saved.continuationQuota['fixture-account|'].at,at);
  home.context.document.body.find('输入消息').value='standalone API question';
  await home.context.document.body.find('发送至 API').onclick();
  assert.deepEqual(homeGrant,[{role:'user',content:'standalone API question'}]);
  assert.equal(home.calls.length,1,'only the configured API is called on the home path');
  assert(!home.context.document.body.find(restoreLabel),'no return target is invented on the home page');

  const existing=environment(true,{fetch:async input=>{
    const url=new URL(input instanceof Request?input.url:input,'https://chat.deepseek.com');
    if(url.pathname==='/api/v0/chat/history_messages')return json(P.envelope({chat_session:{id:'fixture',current_message_id:2},chat_messages:history.slice(0,2)}));
  }});
  Object.assign(existing.context.document,{body:new Node('body'),documentElement:{hasAttribute:()=>false},createElement:tag=>new Node(tag),createTreeWalker:home.context.document.createTreeWalker});
  existing.context.Date=home.context.Date;
  existing.context.matchMedia=home.context.matchMedia;
  existing.context.setTimeout=a.context.setTimeout;
  let existingGrant;
  existing.host.continuationConsent=async messages=>{existingGrant=P.copy(messages);return 'official-cont-existing';};
  await existing.window.fetch(new Request('https://chat.deepseek.com/api/v0/users/current',{headers:{authorization:'fixture-only'}}));
  await new Promise(resolve=>setTimeout(resolve,120));
  await existing.context.document.body.find(offerLabel).onclick();
  existing.context.document.body.find('输入消息').value='follow-up';
  await existing.context.document.body.find('发送至 API').onclick();
  assert.deepEqual(existingGrant,[{role:'user',content:'source question'},{role:'assistant',content:'source answer'},{role:'user',content:'follow-up'}]);
  assert(existing.context.document.body.find(restoreLabel));
  assert.equal(P.quotaResetAt('服务器繁忙，使用额度已达上限，将于 2026 年 11 月 21 日 02:30 恢\n复',at-7200000,false),at+5400000);
  console.log('official local continuation: home and existing banners, quota template, consent, recovery probe and verified delta-only return passed');
})().catch(error=>{console.error(error);process.exitCode=1;});
