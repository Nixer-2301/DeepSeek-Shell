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
(async()=>{
  const history=[
    {message_id:1,parent_id:null,role:'USER',status:'FINISHED',fragments:[P.fragment('REQUEST','source question')]},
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
    if(officialRequests===2)return quotaResponse;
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
  assert(!a.context.document.body.find('API 续聊'));
  assert.deepEqual(statusEvents,[]);
  assert.equal(a.window.__shellOfficialBusy(),false);
  const pending=a.send('local question',2);
  await tick();assert.equal(a.window.__shellOfficialBusy(),true);
  releaseQuota(json({error:{code:'quota_exceeded'}},429));
  await pending;await tick();
  const offer=a.context.document.body.find('API 续聊');
  assert(offer);
  assert.deepEqual(statusEvents,['quota']);
  assert.equal(a.window.__shellOfficialBusy(),false);
  offer.onclick();await tick();
  assert.equal(a.context.document.body.find('输入消息').value,'local question');
  assert.equal(a.calls.length,0);
  await a.context.document.body.find('发送至 API').onclick();
  assert.deepEqual(authorized,[
    {role:'user',content:'source question'},{role:'assistant',content:'source answer'},{role:'user',content:'local question'}
  ]);
  assert.equal(a.calls.length,1);
  assert.equal(a.saved.continuations['fixture-account|fixture'].messages[1].content,'fixture answer');
  await a.context.document.body.find('带回官网').onclick();await tick();
  assert(a.context.document.body.find('确认发送本段'));
  assert.equal(officialRequests,2,'opening the preview must never send');
  assert(!JSON.stringify(a.saved.continuations).includes('private reasoning'));
  await a.context.document.body.find('确认发送本段').onclick();
  assert.equal(a.saved.continuations['fixture-account|fixture'].offset,0);
  assert.equal(a.saved.continuations['fixture-account|fixture'].limit,30000);
  assert.equal(returned.length,1);
  await a.context.document.body.find('带回官网').onclick();
  await a.context.document.body.find('确认发送本段').onclick();
  assert(a.saved.continuations['fixture-account|fixture'].offset>0);
  assert.equal(returned.length,2);
  assert.equal(returned[0].chat_session_id,'fixture');
  const uploaded=a.uploads.at(-1).content;
  assert(uploaded.includes('local question')&&uploaded.includes('fixture answer'));
  assert(!uploaded.includes('source question')&&!uploaded.includes('source answer'));
  console.log('official local continuation: quota detection, consent, save, delta-only return and verified downsize passed');
})().catch(error=>{console.error(error);process.exitCode=1;});
