const assert=require('node:assert/strict');
const fs=require('node:fs/promises'),path=require('node:path');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
const origin='https://chat.deepseek.com';
const key='test-account|saved';

module.exports.run=async page=>{
  await page.route(origin+'/**',route=>{
    const url=new URL(route.request().url());
    if(url.pathname==='/api/v0/users/current')return route.fulfill({json:{code:0,data:{biz_code:0,biz_data:{user:{id:'test-account'}}}}});
    if(url.pathname.startsWith('/api/'))return route.abort();
    return route.fulfill({contentType:'text/html',body:'<!doctype html><meta charset="utf-8"><style>*{box-sizing:border-box}body{margin:0;font:16px system-ui}header{height:56px}#card{position:fixed;inset:auto 0 20px;max-height:unset}.editor-shell{height:142px;padding:8px}textarea{width:100%}</style><div id="root"><header>DeepSeek</header><div id="card"></div></div>'});
  });
  await page.goto(origin+'/a/chat/s/saved');
  await page.evaluate(key=>{
    const text='本地历史 '.repeat(60);
    const data={schema:1,records:{},prompts:{},preinjections:{},
      continuationQuota:{[key]:{at:Date.now()-30000}},
      continuations:{[key]:{inline:true,approval:'fixture',approvalKey:key,inlineStart:0,offset:100000,
        messages:[{role:'assistant',content:text}],
        rows:[{message_id:1000000002,parent_id:null,role:'ASSISTANT',status:'FINISHED',fragments:[{type:'RESPONSE',content:text}]}]}}};
    window.fixtureData=data;window.fixtureNotices=[];
    window.ShellHost={load:async()=>({data}),save:async value=>{await new Promise(resolve=>setTimeout(resolve,300));window.fixtureData=value;},continuationConsent:async()=>'',continuationEnd:async()=>{},notice:message=>fixtureNotices.push(message)};
  },key);
  for(const asset of ['protocol.js','official.js'])await page.addScriptTag({content:await fs.readFile(path.join(assets,asset),'utf8')});
  await page.evaluate(()=>fetch('/api/v0/users/current',{headers:{authorization:'fixture'}}));
  const back=page.getByRole('button',{name:'回到官网账号',exact:true});
  await back.waitFor();
  assert.equal(await page.getByRole('region',{name:'API 续聊'}).count(),0);
  await page.evaluate(()=>{document.getElementById('card').innerHTML='<div class="_020ab5b editor-shell"><div class="_24fad49"><textarea></textarea></div></div>';});
  const pane=page.getByRole('region',{name:'API 续聊'});
  await pane.waitFor({timeout:1600});
  assert.match(await pane.innerText(),/本地历史/);
  assert.equal(await pane.locator('[data-shell-inline-actions]').count(),1);
  assert.equal(await pane.getByRole('button',{name:'复制',exact:true}).count(),1);
  assert.equal(await pane.getByRole('button',{name:'朗读',exact:true}).count(),1);
  assert.equal(await pane.getByRole('button',{name:'重试',exact:true}).count(),1);
  const paneStyle=await pane.evaluate(element=>({display:getComputedStyle(element).display,background:getComputedStyle(element).backgroundColor,border:getComputedStyle(element).borderTopWidth,shadow:getComputedStyle(element).boxShadow}));
  assert.equal(paneStyle.display,'block');
  assert.equal(paneStyle.background,'rgba(0, 0, 0, 0)');
  assert.equal(paneStyle.border,'0px');
  assert.equal(paneStyle.shadow,'none');
  const action=page.locator('#card [data-shell-takeover-action]:not([data-shell-takeover-fallback])');
  await action.waitFor();
  const regions=[];
  for(const size of [{width:320,height:680},{width:320,height:350},{width:390,height:760}]){
    await page.setViewportSize(size);
    await page.waitForTimeout(180);
    const bounds=await pane.boundingBox();
    const input=await page.locator('textarea').boundingBox(),offer=await action.boundingBox();
    assert(bounds.x>=0&&bounds.x+bounds.width<=size.width);
    assert(bounds.y>=56,'the reply pane cannot overlap the header');
    assert(bounds.y+bounds.height<=input.y,'the reply pane cannot cover the editor');
    assert(bounds.y+bounds.height<=offer.y&&offer.y+offer.height<=input.y,'the takeover action fits between replies and editor');
    regions.push({size,pane:bounds});
  }
  await back.click();
  await page.getByRole('button',{name:'正在返回…',exact:true}).waitFor();
  try{await pane.waitFor({state:'detached',timeout:1600});}
  catch(error){throw new Error(await page.evaluate(()=>fixtureNotices.join('；'))||error.message,{cause:error});}
  assert(await page.locator('textarea').isVisible(),'return still leaves the original editor');
  assert.equal(await page.evaluate(key=>fixtureData.continuations[key].inline,key),false);
  return regions;
};
