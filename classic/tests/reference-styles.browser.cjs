// Run in the persistent browser harness against the pinned API renderer.
const assert=require('node:assert/strict'),fs=require('node:fs/promises'),path=require('node:path');
const beauty=require('./beauty-messages.browser.cjs');
const inventory=[
 'Claude/ChatGPT: light and dark, no avatars, names or reserved avatar gutter',
 'title: no orphan fast-mode icon; original navigation and editor remain',
 'native controls: paper-plane send, unchanged stop, existing message actions',
 'thinking: collapsed initially, expand/collapse, collapse after completion',
 'waiting: one breathing dot, reduced motion, narrow screen and mode reset'
];
async function choose(page,name){
 await page.evaluate(()=>window.beauty.openSettings());
 await page.getByRole('button',{name,exact:true}).click();
 await page.getByRole('button',{name:'返回聊天',exact:true}).click();
 await page.waitForTimeout(100);
}
async function theme(page,dark){
 await page.evaluate(dark=>{
  for(const el of [document.body,document.documentElement]){
   el.classList.toggle('dark',dark);el.classList.toggle('light',!dark);
   el.toggleAttribute('data-ds-dark-theme',dark);
  }
 },dark);
 await page.waitForFunction(dark=>document.documentElement.hasAttribute('data-shell-dark')===dark,dark);
 await page.waitForTimeout(250);
}
module.exports={inventory,run:async(page,out)=>{
 await fs.mkdir(out,{recursive:true});await beauty.install(page);
 await page.evaluate(()=>window.qaOriginalEditor=document.querySelector('textarea'));
 const report=[];
 for(const [name,id] of [['Claude 风格','claude'],['ChatGPT 风格','chatgpt']]){
  await choose(page,name);
  for(const dark of [false,true]){
   await theme(page,dark);
   const state=await page.evaluate(()=>({
    mode:document.documentElement.dataset.shellBeauty,
    rows:[...document.querySelectorAll('[data-shell-beauty-row]')].map(el=>({
     role:el.dataset.shellBeautyRow,avatar:getComputedStyle(el,'::before').display,
     name:getComputedStyle(el,'::after').display,padding:getComputedStyle(el).padding,
     background:getComputedStyle(el.querySelector('[data-shell-beauty-bubble]')).backgroundColor,
     ink:getComputedStyle(el.querySelector('[data-shell-beauty-bubble]')).color
    })),
    badges:[...document.querySelectorAll('.the-header .c03d486a')].map(el=>getComputedStyle(el).display),
    actions:[...document.querySelectorAll('[data-shell-beauty-icon]')].map(el=>el.dataset.shellBeautyIcon),
    editor:window.qaOriginalEditor===document.querySelector('textarea'),overflow:document.documentElement.scrollWidth>innerWidth
   }));
   assert.equal(state.mode,id);assert(state.rows.length>=2);assert(state.editor);assert(!state.overflow);
   assert(state.rows.every(r=>r.avatar==='none'&&r.name==='none'&&r.padding==='0px'));
   assert(state.rows.filter(r=>r.role==='assistant').every(r=>r.background==='rgba(0, 0, 0, 0)'));
   assert(state.rows.filter(r=>r.role==='user').every(r=>r.ink===(dark?(id==='claude'?'rgb(241, 240, 236)':'rgb(245, 245, 245)'):(id==='claude'?'rgb(41, 40, 36)':'rgb(23, 23, 23)'))));
   assert(state.badges.length>0&&state.badges.every(v=>v==='none'));
   for(const action of ['copy','retry','like','dislike','share','send'])assert(state.actions.includes(action));
   await page.screenshot({path:path.join(out,`${id}-${dark?'dark':'light'}-390.png`),scale:'css'});
   report.push({id,dark,...state});
  }
 }
 await page.evaluate(()=>{
  window.ShellHost.stream=(id,messages,emit)=>{
   const chunk=delta=>emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta}]})+'\n\n'});
   setTimeout(()=>chunk({reasoning_content:'这是本地样式测试的思考内容。\n'.repeat(20)}),550);
   setTimeout(()=>chunk({content:'这是本地模拟回答，验证思考收起后正文仍正常显示。'}),4200);
   setTimeout(()=>{emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{},finish_reason:'stop'}]})+'\n\n'});emit({type:'end'});},4600);
  };
 });
 await page.locator('textarea').fill('本地样式回归，不调用付费模型');
 await page.locator('[data-shell-beauty-icon="send"]').click();
 const waiting=page.locator('.ds-message > .b4e4476b').last();await waiting.waitFor();
 assert.equal(await waiting.evaluate(el=>getComputedStyle(el,'::after').animationName),'shell-beauty-breathe');
 await page.screenshot({path:path.join(out,'chatgpt-waiting-390.png'),scale:'css'});
 const thinking=page.locator('[data-shell-reasoning-active]').last();await thinking.waitFor();
 assert.equal(await thinking.getAttribute('data-shell-reasoning-state'),'collapsed');
 const header=thinking.locator(':scope > ._245c867');
 assert.equal(await page.locator('[data-shell-beauty-icon="send"]').count(),0,'stop must keep its native icon');
 await page.screenshot({path:path.join(out,'chatgpt-thinking-390.png'),scale:'css'});
 await header.click();assert.equal(await thinking.getAttribute('data-shell-reasoning-state'),'expanded');
 await page.screenshot({path:path.join(out,'chatgpt-thinking-expanded-390.png'),scale:'css'});
 await header.click();assert.equal(await thinking.getAttribute('data-shell-reasoning-state'),'collapsed');
 await page.locator('[data-shell-beauty-icon="send"]').waitFor();
 assert.equal(await page.locator('[data-shell-reasoning-active]').count(),0);
 assert.equal(await page.getByText('回复传输中断。先查看对话中已收到的内容，再决定是否重试。',{exact:true}).count(),0);
 assert(await page.getByText('这是本地模拟回答，验证思考收起后正文仍正常显示。',{exact:true}).last().isVisible());
 const completed=page.locator('[data-shell-reasoning-state]').last();
 assert.equal(await completed.getAttribute('data-shell-reasoning-state'),'collapsed');
 await completed.locator(':scope > ._245c867').click();
 assert.equal(await completed.getAttribute('data-shell-reasoning-state'),'expanded');
 await completed.locator(':scope > ._245c867').click();
 await page.setViewportSize({width:320,height:720});
 assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
 await page.screenshot({path:path.join(out,'chatgpt-dark-320.png'),scale:'css'});
 await page.emulateMedia({reducedMotion:'reduce'});
 assert.equal(await page.locator('[data-shell-reasoning-label]').last().evaluate(el=>getComputedStyle(el,'::before').animationName),'none');
 await page.emulateMedia({reducedMotion:'no-preference'});
 await choose(page,'默认');
 assert.equal(await page.locator('[data-shell-beauty-row],[data-shell-beauty-icon],[data-shell-beauty-toolbar]').count(),0);
 assert(await page.evaluate(()=>window.qaOriginalEditor===document.querySelector('textarea')));
 await page.setViewportSize({width:390,height:844});await choose(page,'ChatGPT 风格');
 await fs.writeFile(path.join(out,'reference-styles-report.json'),JSON.stringify({inventory,report,thinking:true,modeReset:true,narrowFits:true},null,2));
 return {themes:report.length,thinking:true,modeReset:true,narrowFits:true};
}};
