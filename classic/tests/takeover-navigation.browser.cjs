const assert=require('node:assert/strict');
const fs=require('node:fs/promises'),path=require('node:path');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
const origin='https://chat.deepseek.com';
const key='test-account|saved';
// Mirrors the website chat page: the composer is the sticky footer of the
// message scroller (.ds-virtual-list), after the message items.
const html=`<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><style>
*{box-sizing:border-box}body{margin:0;font:16px system-ui;background:#fff}
#root{position:fixed;inset:0;display:flex;flex-direction:column}
.the-header{height:56px;flex:none}
.main{flex:1;min-height:0}
.ds-virtual-list{height:100%;overflow-y:auto;overflow-anchor:none}
.column{margin:0 20px}
.official{padding-bottom:16px}
.sticky{position:sticky;bottom:0;margin:auto 16px 0;background:#fff;display:flex;flex-direction:column;align-items:center}
.full{width:100%}
._77cefa5{border:1px solid #ccc;border-radius:24px;overflow:hidden;display:flex;flex-direction:column}
.editor-shell{height:120px;padding:8px}
textarea{width:100%}
</style><div id="root"><header class="the-header">DeepSeek</header><div class="main"><div class="ds-virtual-list" id="list">
<div class="ds-virtual-list-items column"><div class="official" data-virtual-list-item-key="saved:1">${'官网历史 '.repeat(120)}</div>
<div class="official" data-virtual-list-item-key="saved:2"><div class="ds-assistant-message-main-content">官网回答</div>
<div class="ds-flex"><div role="button" class="ds-button db183363" aria-label="官网重新生成">↻</div></div></div></div>
<div style="padding-bottom:24px"></div></div></div></div>`;
const composer='<div class="sticky" id="footer"><div class="full"><div class="_77cefa5" id="card"><div class="_020ab5b editor-shell"><div class="_24fad49"><textarea></textarea></div></div></div></div><div>内容由 AI 生成，请仔细甄别</div></div>';

module.exports.run=async page=>{
  await page.route(origin+'/**',route=>{
    const url=new URL(route.request().url());
    if(url.pathname==='/api/v0/users/current')return route.fulfill({json:{code:0,data:{biz_code:0,biz_data:{user:{id:'test-account'}}}}});
    if(url.pathname.startsWith('/api/'))return route.abort();
    return route.fulfill({contentType:'text/html',body:html});
  });
  await page.goto(origin+'/a/chat/s/saved');
  await page.evaluate(key=>{
    const text='本地历史 '.repeat(60);
    const data={schema:1,records:{},prompts:{},preinjections:{},
      continuationQuota:{[key]:{at:Date.now()-30000}},
      continuations:{[key]:{inline:true,approval:'fixture',approvalKey:key,inlineStart:0,offset:0,
        history:{chat_session:{current_message_id:null},chat_messages:[]},
        messages:[{role:'user',content:'本地问题'},{role:'assistant',content:text}],
        rows:[{message_id:1000000001,parent_id:null,role:'USER',status:'FINISHED',fragments:[{type:'REQUEST',content:'本地问题'}]},
          {message_id:1000000002,parent_id:1000000001,role:'ASSISTANT',status:'FINISHED',fragments:[{type:'RESPONSE',content:text}]}]}}};
    window.fixtureArchive=data;window.fixtureData=data;window.fixtureNotices=[];window.fixtureConsents=[];
    window.ShellHost={load:async()=>({data}),save:async value=>{await new Promise(resolve=>setTimeout(resolve,300));window.fixtureData=value;},
      continuationConsent:async(messages,conversation)=>{fixtureConsents.push({messages,conversation});await new Promise(resolve=>setTimeout(resolve,400));return '';},
      continuationEnd:async()=>{},notice:message=>fixtureNotices.push(message)};
  },key);
  for(const asset of ['protocol.js','official.js'])await page.addScriptTag({content:await fs.readFile(path.join(assets,asset),'utf8')});
  await page.evaluate(()=>fetch('/api/v0/users/current',{headers:{authorization:'fixture'}}));
  const back=page.getByRole('button',{name:'回到官网账号',exact:true});
  await back.waitFor();
  assert.equal(await page.getByRole('region',{name:'API 续聊'}).count(),0);
  await page.evaluate(html=>document.getElementById('list').insertAdjacentHTML('beforeend',html),composer);
  const pane=page.getByRole('region',{name:'API 续聊'});
  await pane.waitFor({timeout:1600});
  assert.match(await pane.innerText(),/本地历史/);

  // P1/P2: the replies are part of the website message flow, never inside the composer card.
  const placement=await pane.evaluate(element=>({
    inList:element.parentElement.id==='list',
    afterItems:element.previousElementSibling?.classList.contains('ds-virtual-list-items')===true,
    inCard:!!element.closest('#card,#footer'),
    column:element.className,
    display:getComputedStyle(element).display,background:getComputedStyle(element).backgroundColor,
    border:getComputedStyle(element).borderTopWidth,shadow:getComputedStyle(element).boxShadow,
    overflow:getComputedStyle(element).overflowY,maxHeight:getComputedStyle(element).maxHeight
  }));
  assert.deepEqual(placement,{inList:true,afterItems:true,inCard:false,column:'column',display:'block',
    background:'rgba(0, 0, 0, 0)',border:'0px',shadow:'none',overflow:'visible',maxHeight:'none'});
  // React may remount the item container behind the pane; the pane moves back after it.
  await page.evaluate(()=>{
    const list=document.getElementById('list'),items=list.querySelector('.ds-virtual-list-items'),pane=list.querySelector('[data-shell-inline-pane]');
    items.remove();pane.after(items.cloneNode(true));
  });
  await page.waitForFunction(()=>document.querySelector('[data-shell-inline-pane]').previousElementSibling?.classList.contains('ds-virtual-list-items'));

  // P4: the API reply carries the website's own icon actions instead of a text "重试" button.
  assert.equal(await pane.locator('[data-shell-inline-actions]').count(),1);
  const regenerate=pane.getByRole('button',{name:'重新生成',exact:true});
  assert.equal(await regenerate.count(),1);
  assert.equal(await pane.getByRole('button',{name:'复制',exact:true}).count(),1);
  assert.equal(await pane.getByRole('button',{name:'重试',exact:true}).count(),0);
  assert.equal(await pane.getByText('重试',{exact:true}).count(),0);
  assert.equal(await regenerate.evaluate(element=>element.matches('.ds-button.ds-button--icon.db183363')&&!!element.querySelector('svg path[d^="M7.92136"]')),true);
  assert.equal(await page.locator('[data-virtual-list-item-key="saved:2"] [data-shell-inline-action]').count(),0,'website messages keep their own actions');

  // P3: the takeover controls float outside the composer layout.
  const action=page.locator('[data-shell-takeover-action]');
  await action.waitFor();
  assert.deepEqual(await action.evaluate(element=>({parent:element.parentElement===document.body,position:getComputedStyle(element).position})),{parent:true,position:'fixed'});

  const list=page.locator('#list'),input=page.locator('textarea'),card=page.locator('#card');
  const regions=[];
  for(const size of [{width:320,height:680},{width:320,height:350},{width:390,height:760}]){
    await page.setViewportSize(size);
    await page.waitForTimeout(180);
    await list.evaluate(element=>{element.scrollTop=element.scrollHeight;});
    await page.waitForTimeout(60);
    const bounds=await pane.boundingBox(),last=await pane.locator('article').last().boundingBox();
    const editor=await card.boundingBox(),offer=await action.boundingBox();
    assert(bounds.x>=0&&bounds.x+bounds.width<=size.width,'no horizontal overflow');
    assert(offer.x>=0&&offer.x+offer.width<=size.width,'the takeover controls fit the width');
    const gap=editor.y-(last.y+last.height);
    assert(gap>=12,'the newest reply keeps a visible gap above the composer: '+gap);
    assert(offer.y>=56,'the takeover controls stay below the header');
    assert(offer.y+offer.height<=editor.y||offer.y>=editor.y+editor.height,'the takeover controls never cover the composer');
    // Scrolling the website chat moves the API replies with it.
    const scrolled=await list.evaluate(element=>({top:element.scrollTop,max:element.scrollHeight-element.clientHeight}));
    assert(scrolled.max>0&&scrolled.top>=scrolled.max-1,'the reader starts at the bottom of one shared scroller');
    await list.evaluate(element=>{element.scrollTop=0;});
    await page.waitForTimeout(30);
    const moved=(await pane.boundingBox()).y-bounds.y;
    assert(Math.abs(moved-scrolled.top)<=2,'the API replies scroll with the website messages');
    regions.push({size,gap,pane:bounds,offer,editor});
  }

  // Re-rendering never pulls a reader who scrolled up back to the bottom.
  await list.evaluate(element=>{element.scrollTop=0;});
  await page.evaluate(()=>document.getElementById('list').append(Object.assign(document.createElement('span'),{textContent:'服务器'})));
  await page.waitForTimeout(300);
  assert.equal(await list.evaluate(element=>element.scrollTop),0);
  await list.evaluate(element=>{element.scrollTop=element.scrollHeight;});

  // Regenerate retries the newest API reply through the takeover retry branch, with a pending state.
  const editorTop=(await input.boundingBox()).y;
  await regenerate.click();
  await page.waitForFunction(()=>document.querySelector('[data-shell-inline-action="regenerate"]')?.getAttribute('aria-busy')==='true');
  assert.equal(await regenerate.getAttribute('aria-disabled'),'true');
  await regenerate.click({force:true});
  await page.waitForFunction(()=>fixtureNotices.includes('API 连接不可用'));
  await page.waitForFunction(()=>document.querySelector('[data-shell-inline-action="regenerate"]')?.getAttribute('aria-disabled')==='false');
  const consents=await page.evaluate(()=>fixtureConsents);
  assert.equal(consents.length,1,'a pending regenerate cannot start twice');
  assert.equal(consents[0].conversation,key);
  assert.equal(consents[0].messages.at(-1).content,'本地问题','the retry resends the prompt of the newest API reply');
  assert.equal(await pane.locator('article').count(),2,'a failed retry keeps the previous answer');
  assert.equal((await input.boundingBox()).y,editorTop,'regenerating does not move the composer');

  // The transcript was already handed back, so returning needs no upload.
  await page.evaluate(key=>{fixtureArchive.continuations[key].offset=100000;},key);
  await back.click();
  await page.getByRole('button',{name:'正在返回…',exact:true}).waitFor();
  assert.equal((await input.boundingBox()).y,editorTop,'pending takeover controls do not move the composer');
  try{await pane.waitFor({state:'detached',timeout:1600});}
  catch(error){throw new Error(await page.evaluate(()=>fixtureNotices.join('；'))||error.message,{cause:error});}
  assert(await input.isVisible(),'return still leaves the original editor');
  assert.equal(await page.evaluate(key=>fixtureData.continuations[key].inline,key),false);
  return regions;
};
