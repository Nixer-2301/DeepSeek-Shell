const assert=require('node:assert/strict'),fs=require('node:fs/promises'),path=require('node:path');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
module.exports.run=async(page,out)=>{
 await fs.mkdir(out,{recursive:true});
 await page.route('http://shell-theme.test/**',r=>r.fulfill({contentType:'text/html; charset=utf-8',body:`<!doctype html><html data-theme="light"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><style>
 html{--dsw-alias-bg-base:#ffffff}html[data-theme=dark]{--dsw-alias-bg-base:#111111}body{margin:0;background:var(--dsw-alias-bg-base);font-family:system-ui}nav{display:flex;gap:6px;padding:10px;background:#eee}button{padding:10px;border:0;border-radius:12px}#root{padding:14px}textarea{max-width:90%}</style></head><body>
 <nav><button id="wallpaper">应用背景</button><button id="theme">深浅切换</button><button id="beauty">聊天样式</button></nav>
 <div id="root"><div data-message-role="assistant"><div class="ds-assistant-message-main-content"><p>自定义背景和头像兼容，深浅色切换保留未发送的内容。</p></div></div><div data-message-role="user"><div class="fbb737a4">我的消息</div></div><div><textarea>保留草稿</textarea><button>发送</button><button>附件</button></div></div>
 <script>let enabled=false;window.ShellHost={load:async()=>({backgroundEnabled:false}),informationState:async()=>({userName:'我',assistantName:'DeepSeek',userAvatar:'data:image/svg+xml,'+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64"><rect width="64" height="64" fill="#5799dd"/><circle cx="32" cy="26" r="12" fill="white"/></svg>')})};window.ShellNative={events:[],postMessage(s){this.events.push(JSON.parse(s))}};
 document.querySelector('#wallpaper').onclick=()=>{enabled=!enabled;__shellAppearance({backgroundEnabled:enabled})};document.querySelector('#theme').onclick=()=>{document.documentElement.dataset.theme=document.documentElement.dataset.theme==='dark'?'light':'dark'};document.querySelector('#beauty').onclick=()=>__shellOpenBeauty();</script></body></html>`}));
 await page.goto('http://shell-theme.test/');
 const install=async()=>{
  await page.addScriptTag({content:await fs.readFile(path.join(assets,'beauty-bootstrap.js'),'utf8')});
  const css=await fs.readFile(path.join(assets,'beauty.css'),'utf8');
  await page.addScriptTag({content:(await fs.readFile(path.join(assets,'beauty-shell.js'),'utf8')).replace('/*SHELL_BEAUTY_CSS*/null',JSON.stringify(css))});
  await page.addScriptTag({content:await fs.readFile(path.join(assets,'beauty-information.js'),'utf8')});
  await page.addScriptTag({content:await fs.readFile(path.join(assets,'appearance.js'),'utf8')});
 };
 await install();await page.locator('#beauty').click();await page.getByRole('button',{name:'微信',exact:true}).click();await page.getByRole('button',{name:'返回聊天',exact:true}).click();
 await page.waitForFunction(()=>document.querySelectorAll('[data-shell-beauty-row]').length===2);
 const avatars=()=>page.evaluate(()=>[...document.querySelectorAll('[data-shell-beauty-row]')].map(el=>getComputedStyle(el,'::before').backgroundImage));
 const before=await avatars();assert(before.every(value=>value.startsWith('url(')));
 await page.locator('#wallpaper').click();await page.waitForFunction(()=>document.documentElement.hasAttribute('data-shell-wallpaper'));
 assert.deepEqual(await avatars(),before,'wallpaper must not erase either avatar');
 const legacyTransparent={light:{user:{background:'#eef2ff',text:'#202124',opacity:0}},dark:{user:{background:'#eef2ff',text:'#202124',opacity:0}}};
 await page.evaluate(value=>__shellAppearance({backgroundEnabled:true,bubbleColors:value}),legacyTransparent);
 await page.waitForTimeout(400);
 const userBubble=page.locator('[data-shell-beauty-bubble="user"]');
 assert.equal(await userBubble.evaluate(el=>getComputedStyle(el).backgroundColor),'rgb(149, 236, 105)','legacy transparent user palette must not erase the WeChat bubble');
 assert.equal(await userBubble.evaluate(el=>getComputedStyle(el).color),'rgb(24, 24, 24)');
 await page.locator('#theme').click();await page.waitForFunction(()=>document.documentElement.hasAttribute('data-shell-dark'));
 assert.deepEqual(await avatars(),before);assert.equal(await page.locator('textarea').inputValue(),'保留草稿');
 assert.equal(await userBubble.evaluate(el=>getComputedStyle(el).backgroundColor),'rgb(149, 236, 105)','dark theme must preserve the user bubble');
 await page.waitForTimeout(300);
 await page.screenshot({path:path.join(out,'avatars-wallpaper-dark.png'),scale:'css'});
 await page.locator('#beauty').click();await page.waitForTimeout(300);
 assert.equal(await page.locator('.shell-beauty-sheet').evaluate(el=>getComputedStyle(el).backgroundColor),'rgb(0, 0, 0)');
 await page.screenshot({path:path.join(out,'beauty-settings-dark.png'),scale:'css'});
 await page.getByRole('button',{name:'抖音',exact:true}).click();await page.getByRole('button',{name:'返回聊天',exact:true}).click();
 await page.setViewportSize({width:320,height:720});
 await page.evaluate(()=>{const row=document.createElement('div');row.dataset.messageRole='assistant';row.innerHTML='<div class="ds-assistant-message-main-content">异步加载的新消息</div>';document.querySelector('#root').prepend(row);});
 await page.waitForFunction(()=>document.querySelectorAll('[data-shell-beauty-row]').length===3);assert((await avatars()).every(s=>s.startsWith('url(')));
 assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
 await page.locator('#theme').click();await page.waitForFunction(()=>!document.documentElement.hasAttribute('data-shell-dark'));
 await page.locator('#wallpaper').click();assert((await avatars()).every(s=>s.startsWith('url(')));
 await page.evaluate(()=>{document.documentElement.removeAttribute('data-theme');document.documentElement.style.setProperty('--dsw-alias-bg-base','initial');document.body.style.backgroundColor='rgb(12,12,12)';__shellAppearance({backgroundEnabled:true});});
 await page.waitForFunction(()=>document.documentElement.hasAttribute('data-shell-dark'));
 await page.evaluate(()=>{document.body.style.backgroundColor='white';});
 await page.waitForFunction(()=>!document.documentElement.hasAttribute('data-shell-dark'));
 await page.reload();await install();await page.waitForFunction(()=>document.documentElement.dataset.shellBeauty==='douyin');
 assert((await avatars()).every(s=>s.startsWith('url(')));
 const events=await page.evaluate(()=>ShellNative.events);assert(events.some(e=>e.action==='appearance-theme'));
 if(process.env.SHELL_THEME_DEBUG)await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:process.env.SHELL_THEME_DEBUG,hypothesisId:'H1,H2',msg:'post-fix-browser',data:{wallpaperAvatars:true,customAvatar:true,darkSheet:true,narrowRemount:true,themeEvents:events}})});
 return {wallpaperAvatars:true,customAvatar:true,themeRoundTrip:true,darkSettings:true,remountAndReload:true,narrowViewport:true,draftPreserved:true};
};
