const assert=require('node:assert/strict');
const fs=require('node:fs/promises'),path=require('node:path');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
const origin='https://chat.deepseek.com',key='test-account|saved';
const photo='data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAP//////////////////////////////////////////////////////////////////////////////////////wAALCAABAAEBAREA/8QAFAABAAAAAAAAAAAAAAAAAAAAAP/EABQQAQAAAAAAAAAAAAAAAAAAAAD/2gAIAQEAAD8Af//Z';
const button=(name,icon='')=>'<button class="ds-button db183363" aria-label="'+name+'">'+(icon?'<svg><path d="'+icon+'"/></svg>':'')+'</button>';
const actions=button('复制')+button('重新生成')+button('朗读')+button('','M8.27868 0.811572')+button('点踩')+button('分享');
const html='<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><style>'+
  'body{margin:0;font:16px system-ui}.db183363{width:28px;height:28px;color:#434343}.ds-virtual-list-items{margin:16px}.sticky{position:sticky;bottom:0}'+
  '</style><main id="root"><div class="ds-virtual-list-items">'+
  '<article data-virtual-list-item-key="2"><div class="ds-assistant-message-main-content">官网历史回答</div>'+actions+'</article>'+
  '<article data-virtual-list-item-key="1000000001">本地问题</article>'+
  '<article data-virtual-list-item-key="1000000002"><div class="ds-assistant-message-main-content ds-markdown"><strong>原生排版的 API 回答</strong></div>'+actions+'</article>'+
  '</div><div class="sticky"><div class="_020ab5b"><div class="_24fad49"><textarea></textarea></div></div><div data-shell-footer-leaf>内容由 AI 生成，请仔细甄别</div></div></main>';

module.exports.run=async page=>{
  const failures=[];
  page.on('pageerror',error=>failures.push(error.message));
  await page.setViewportSize({width:390,height:760});
  await page.route(origin+'/**',route=>{
    const url=new URL(route.request().url());
    if(url.pathname==='/api/v0/users/current')return route.fulfill({json:{code:0,data:{biz_code:0,biz_data:{user:{id:'test-account'}}}}});
    if(url.pathname.startsWith('/api/'))return route.abort();
    return route.fulfill({contentType:'text/html',body:html});
  });
  await page.goto(origin+'/a/chat/s/saved');
  await page.evaluate(({key,photo})=>{
    const data={schema:1,records:{},prompts:{},preinjections:{},continuations:{[key]:{inline:true,inlineStart:0,approval:'fixture',approvalKey:key,offset:0,
      history:{chat_session:{current_message_id:null},chat_messages:[]},
      messages:[{role:'user',content:'本地问题'},{role:'assistant',content:'原生排版的 API 回答'}],
      rows:[{message_id:1000000001,parent_id:null,role:'USER',status:'FINISHED',fragments:[{type:'REQUEST',content:'本地问题'}],
        shellTakeoverOriginalFiles:[{name:'图片.jpg',preview:photo}]},
        {message_id:1000000002,parent_id:1000000001,role:'ASSISTANT',status:'FINISHED',fragments:[{type:'RESPONSE',content:'**原生排版的 API 回答**'}]}]}}};
    const original=Array.from(document.querySelectorAll('[data-virtual-list-item-key="1000000002"] button')).slice(0,3);
    let copied=0,sent=0;
    original[0].onclick=()=>copied++;
    document.querySelector('textarea').addEventListener('keydown',event=>{if(event.key==='Enter'&&!event.defaultPrevented)sent++;});
    window.fixtureChecks=()=>({copied,sent,original:original.every(node=>node.isConnected)});
    window.fixtureSpeech=[];
    window.fixtureAudio=0;
    window.Audio=class extends EventTarget {play(){fixtureAudio++;return Promise.resolve();}pause(){}};
    window.ShellHost={load:async()=>({data}),save:async()=>{},
      continuationConsent:async()=>'',speechTts:async payload=>{fixtureSpeech.push(payload);return {ok:true,base64:'AA=='};}};
  },{key,photo});
  for(const asset of ['protocol.js','official.js','readaloud.js'])await page.addScriptTag({content:await fs.readFile(path.join(assets,asset),'utf8')});
  await page.evaluate(()=>fetch('/api/v0/users/current',{headers:{authorization:'fixture'}}));
  const row=page.locator('[data-virtual-list-item-key="1000000002"]');
  const photoRow=page.locator('[data-virtual-list-item-key="1000000001"]');
  await row.locator('strong').waitFor();
  await row.locator('button:nth-child(5)').waitFor({state:'hidden'});
  await photoRow.getByRole('img',{name:'图片.jpg'}).waitFor();
  assert.equal(await photoRow.getByRole('img').getAttribute('src'),photo);
  assert.equal(await row.locator('button:visible').count(),3);
  assert.deepEqual(await row.locator('button:visible').evaluateAll(nodes=>nodes.map(el=>el.getAttribute('aria-label'))),['复制','重新生成','朗读']);
  assert.equal(await page.locator('[data-virtual-list-item-key="2"] button:visible').count(),6);
  assert.equal(await row.locator('button:visible').first().evaluate(el=>getComputedStyle(el).width),'28px');
  assert.equal(await page.locator('[data-shell-inline-pane],[data-shell-takeover-action]').count(),0);
  assert.equal(await page.locator('[data-shell-footer-leaf]').innerText(),'内容由 AI 生成，请仔细甄别 · 已被 API 接管');
  await row.getByRole('button',{name:'复制'}).click();
  await page.locator('textarea').fill('续问');
  await page.locator('textarea').press('Enter');
  assert.deepEqual(await page.evaluate(()=>fixtureChecks()),{copied:1,sent:1,original:true});
  await row.getByRole('button',{name:'朗读'}).click();
  await row.getByRole('button',{name:'停止朗读'}).waitFor();
  assert.deepEqual(await page.evaluate(()=>fixtureSpeech),[{text:'原生排版的 API 回答',format:'wav',filter_markdown:true}]);
  assert.equal(await page.evaluate(()=>fixtureAudio),1);
  await row.getByRole('button',{name:'停止朗读'}).click();
  await row.getByRole('button',{name:'朗读'}).waitFor();
  // Recycled list elements must release all takeover-only presentation.
  await row.evaluate(el=>el.setAttribute('data-virtual-list-item-key','3'));
  await photoRow.evaluate(el=>el.setAttribute('data-virtual-list-item-key','4'));
  await page.locator('[data-virtual-list-item-key="3"] button:nth-child(5)').waitFor();
  await page.locator('[data-shell-takeover-previews]').waitFor({state:'detached'});
  assert.equal(await page.locator('[data-virtual-list-item-key="3"] button:visible').count(),6);
  assert.deepEqual(failures,[]);
};
