const fs=require('node:fs/promises'),path=require('node:path'),assert=require('node:assert/strict');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
module.exports.inventory=[
 'Idle and streaming: appearance updates, reasoning scans, compact-input marker churn and layout reads',
 'Unrelated document changes must not rescan every historical reasoning block',
 'Light/dark, wallpaper toggle, original editor and expanded reasoning remain functional'
];
module.exports.run=async function(page,{runId,sessionId,verify=false}){
 await page.route('http://shell-perf.test/**',r=>r.fulfill({contentType:'text/html; charset=utf-8',body:'<!doctype html><html data-theme="light"><head><meta name="viewport" content="width=device-width,initial-scale=1"><style>body{margin:0;font:14px sans-serif;background:#fff;color:#222}.message{padding:12px;border-bottom:1px solid #ddd}.ds-think-content{line-height:22px}#composer{position:fixed;bottom:0;background:#eee;padding:12px}textarea{width:230px}#long-user-message{position:relative}#long-user-message::after{content:"";position:absolute;inset:auto 0 0;height:24px;background:rgba(22,140,255,.22);pointer-events:none}html[data-theme=dark] body{background:#111;color:#eee}</style></head><body><button id="theme">深浅切换</button><button id="wallpaper">背景</button><div id="root"><div id="messages"></div><div id="composer"><div class="ds-textarea"><textarea placeholder="输入内容"></textarea></div><button>发送</button><button>附件</button></div></div></body></html>'}));
 await page.goto('http://shell-perf.test/');
 await page.evaluate(()=>{
  window.metrics={updates:0,scans:0,compactMutations:0,rectReads:0,styleReads:0,scrollHeightReads:0};
  const rect=Element.prototype.getBoundingClientRect,style=window.getComputedStyle;
  Element.prototype.getBoundingClientRect=function(){metrics.rectReads++;return rect.call(this);};
  window.getComputedStyle=function(...args){metrics.styleReads++;return style(...args);};
  const scrollHeight=Object.getOwnPropertyDescriptor(Element.prototype,'scrollHeight');
  Object.defineProperty(Element.prototype,'scrollHeight',{configurable:true,get(){metrics.scrollHeightReads++;return scrollHeight.get.call(this);}});
  new MutationObserver(records=>{metrics.compactMutations+=records.filter(r=>r.attributeName==='data-shell-editor-compact'||r.attributeName==='data-shell-composer-compact').length;}).observe(document.body,{attributes:true,subtree:true});
  window.ShellHost={load:async()=>({backgroundEnabled:false})};window.ShellNative={postMessage(){}};
  const messages=document.getElementById('messages');
  for(let i=0;i<50;i++){
   const row=document.createElement('div');row.className='message';row.innerHTML='<div class="_74c0879"><div class="_245c867"><span class="_4d41763">已思考 3 秒</span></div><div class="ds-think-content"><div class="ds-markdown">historical reasoning</div></div></div><div class="ds-assistant-message-main-content"><p>历史正文 '+i+'</p></div>';messages.append(row);
  }
  const longUser=document.createElement('div');longUser.id='long-user-message';longUser.className='fbb737a4';longUser.style.backgroundColor='rgb(22, 140, 255)';longUser.textContent='用户长消息 '.repeat(100);
  const expand=document.createElement('button');expand.type='button';expand.setAttribute('aria-expanded','false');expand.textContent='展开全文';expand.onclick=()=>{const open=expand.getAttribute('aria-expanded')==='true';expand.setAttribute('aria-expanded',String(!open));expand.textContent=open?'展开全文':'收起';};longUser.append(expand);messages.append(longUser);
  let wallpaper=false;document.getElementById('wallpaper').onclick=()=>__shellAppearance({backgroundEnabled:wallpaper=!wallpaper});
  document.getElementById('theme').onclick=()=>document.documentElement.dataset.theme=document.documentElement.dataset.theme==='dark'?'light':'dark';
 });
 // Test-only instrumentation is applied to the loaded script, never written into APK assets.
 let appearance=await fs.readFile(path.join(assets,'appearance.js'),'utf8');
 appearance=appearance.replace('function update(){','function update(){window.metrics.updates++;').replace('function scan(){','function scan(){window.metrics.scans++;');
 await page.addScriptTag({content:appearance});await page.waitForTimeout(350);
 const collapsed={marked:await page.locator('#long-user-message').getAttribute('data-shell-user-folded'),background:await page.locator('#long-user-message').evaluate(el=>getComputedStyle(el).backgroundColor),fade:await page.locator('#long-user-message').evaluate(el=>getComputedStyle(el,'::after').backgroundColor)};
 assert.equal(collapsed.marked,'');assert.equal(collapsed.background,'rgba(0, 0, 0, 0)','folded long user messages should not retain a blue background');assert.equal(collapsed.fade,'rgba(0, 0, 0, 0)','fold fade should not tint the folded message blue');
 await page.locator('#long-user-message button').click();await page.waitForTimeout(180);
 const expanded={marked:await page.locator('#long-user-message').getAttribute('data-shell-user-folded'),background:await page.locator('#long-user-message').evaluate(el=>getComputedStyle(el).backgroundColor),fade:await page.locator('#long-user-message').evaluate(el=>getComputedStyle(el,'::after').backgroundColor)};
 assert.equal(expanded.marked,null);assert.equal(expanded.background,'rgb(22, 140, 255)','expanded user messages should restore their original style');assert.equal(expanded.fade,'rgba(22, 140, 255, 0.22)','expansion should restore the renderer fade style');
 const collect=()=>page.evaluate(()=>({...metrics})),reset=()=>page.evaluate(()=>{for(const key of Object.keys(metrics))metrics[key]=0;});
 await reset();await page.waitForTimeout(400);const idle=await collect();
 await reset();
 await page.evaluate(async()=>{const text=document.querySelector('.ds-assistant-message-main-content p');for(let i=0;i<20;i++){text.textContent+=' chunk';await new Promise(r=>setTimeout(r,25));}});
 await page.waitForTimeout(250);const stream=await collect();
 await reset();
 await page.evaluate(async()=>{const target=document.querySelector('.ds-assistant-message-main-content');for(let i=0;i<10;i++){const p=document.createElement('p');p.textContent='new paragraph';target.append(p);await new Promise(r=>setTimeout(r,40));}});
 await page.waitForTimeout(250);const paragraphs=await collect();
 await page.locator('#wallpaper').click();await page.waitForTimeout(220);
 assert(await page.locator('html').evaluate(el=>el.hasAttribute('data-shell-wallpaper')));
 await page.locator('#theme').click();await page.waitForTimeout(220);
 assert(await page.locator('html').evaluate(el=>el.hasAttribute('data-shell-dark')));
 await page.locator('._245c867').first().click();assert.equal(await page.locator('[data-shell-reasoning-state=expanded]').count(),1);
 await page.locator('#wallpaper').click();
 assert.equal(await page.locator('textarea').count(),1);
 await page.evaluate(()=>{const row=document.createElement('div');row.className='message';row.innerHTML='<div class="_74c0879"><div class="_245c867"><span class="_4d41763">正在思考</span></div><div class="ds-think-content"><div class="ds-markdown">思考开始</div></div></div>';document.getElementById('messages').append(row);});
 await page.waitForTimeout(100);
 await reset();
 await page.evaluate(async()=>{const root=document.querySelector('#messages > .message:last-child ._74c0879'),text=root.querySelector('.ds-think-content .ds-markdown').firstChild;for(let i=0;i<24;i++){text.textContent+=' 思考过程逐步流入缓冲区域，保持跟随最新内容。';await new Promise(r=>setTimeout(r,24));}});
 const reasoning=await collect();
 const reasoningState=await page.locator('#messages > .message:last-child ._74c0879').getAttribute('data-shell-reasoning-state');
 const following=await page.locator('#messages > .message:last-child ._74c0879').evaluate(el=>Math.abs(el.scrollHeight-el.clientHeight-el.scrollTop)<=1);
 assert.equal(reasoningState,'preview','active reasoning remains in the compact streaming state');
 assert(following,'preview stays at the newest thought content');
 if(verify){assert.equal(reasoning.rectReads,0,'streaming reasoning must not force geometry reads');assert.equal(reasoning.styleReads,0,'streaming reasoning must use its cached preview height');assert.equal(reasoning.scrollHeightReads,0,'auto-follow must not synchronously read scrollHeight');}
 await page.locator('#messages > .message:last-child ._4d41763').evaluate(el=>{el.textContent='已思考 2 秒';});
 await page.waitForTimeout(80);
 const completedState=await page.locator('#messages > .message:last-child ._74c0879').getAttribute('data-shell-reasoning-state');
 assert.equal(completedState,'collapsed','completed reasoning automatically collapses');
 const report={runId,idle,stream,paragraphs,reasoning,reasoningState,following,completedState,collapsedUser:collapsed,expandedUser:expanded};
 if(sessionId)await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId,hypothesisId:'H1,H2,H3',msg:'appearance runtime counters',data:report})});
 if(verify){assert.equal(stream.scans,0,'body text outside reasoning should not rescan reasoning');assert.equal(paragraphs.compactMutations,0,'unchanged composer markers should not be removed and reapplied');}
 return report;
};
