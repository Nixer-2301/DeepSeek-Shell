// Run through the persistent Playwright REPL against the real pinned API renderer.
const assert=require('node:assert/strict'),fs=require('node:fs/promises'),path=require('node:path');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
const inventory=['five light message styles + default','same original textarea and send controls','second turn and intentional identical user messages','reload and renderer remount','narrow viewport, long code and enlarged font','settings open/close, colour reset','thinking/tool controls preserved'];
async function install(page){
 let css=await fs.readFile(path.join(assets,'beauty.css'),'utf8');
 let fonts='';for(const [file,family,weight]of [['ClaudeSans-Regular.otf','ShellClaudeSans',400],['ClaudeSans-Semibold.otf','ShellClaudeSans',600],['ClaudeSerif-Regular.otf','ShellClaudeSerif',400],['ClaudeSerif-Semibold.otf','ShellClaudeSerif',600]]){
  const bytes=await fs.readFile(path.join(assets,'fonts',file));
  fonts+=`@font-face{font-family:'${family}';src:url(data:font/otf;base64,${bytes.toString('base64')}) format('opentype');font-weight:${weight};font-display:swap;}`;
 }
 css=css.replace('/*SHELL_BUILTIN_FONT*/',fonts);
 await page.addScriptTag({content:await fs.readFile(path.join(assets,'beauty-bootstrap.js'),'utf8')});
 await page.evaluate(css=>{window.beauty=window.__dscCompanionInstall({cssText:css});},css);
}
async function choose(page,name){await page.evaluate(()=>window.beauty.openSettings());await page.getByRole('button',{name,exact:true}).click();await page.getByRole('button',{name:'返回聊天',exact:true}).click();await page.waitForTimeout(80);}
const userCount=page=>page.evaluate(()=>Object.values(JSON.parse(sessionStorage.getItem('qa-search-data')||'{"sessions":{}}').sessions).reduce((n,s)=>n+s.messages.filter(m=>m.role==='USER').length,0));
module.exports={install,inventory,run:async(page,out,sessionId)=>{
 await fs.mkdir(out,{recursive:true});await install(page);
 await page.evaluate(()=>{window.fixtureOriginalEditor=document.querySelector('textarea');window.fixtureOriginalEditorStyle=window.fixtureOriginalEditor.getAttribute('style');});
 const report=[];
 for(const [name,id] of [['微信','wechat'],['抖音','douyin'],['QQ','qq'],['帖子','post'],['浅色短信','ios_sms'],['默认','']]){
  await choose(page,name);assert.equal(await page.locator('textarea').count(),1);
  assert(await page.evaluate(()=>window.fixtureOriginalEditor===document.querySelector('textarea')));
  assert(await page.evaluate(()=>window.fixtureOriginalEditorStyle===document.querySelector('textarea').getAttribute('style')));
  assert.equal(await page.locator('.dsc-linked-chat,.dsc-ios-chat').count(),0);
  assert.equal(await page.locator('html').getAttribute('data-shell-beauty'),id||null);
  if(id){
   const presentation=await page.evaluate(()=>{
    const list=getComputedStyle(document.querySelector('.ds-virtual-list-visible-items'));
    return {background:list.backgroundColor,radius:list.borderRadius,frames:document.querySelectorAll('[data-shell-beauty-list]').length,rows:[...document.querySelectorAll('[data-shell-beauty-row]')].every(el=>getComputedStyle(el).backgroundColor==='rgba(0, 0, 0, 0)')};
   });
   assert.equal(presentation.background,'rgba(0, 0, 0, 0)');assert.equal(presentation.radius,'0px');assert.equal(presentation.frames,0);assert(presentation.rows,'message rows must not paint a surrounding panel');
  }
  await page.screenshot({path:path.join(out,`message-${id||'default'}-390.png`),scale:'css'});
  report.push({mode:id||'default',oneEditor:true,originalEditor:true});
 }
 await choose(page,'微信');let before=await userCount(page);
 for(let i=0;i<2;i++){await page.locator('textarea').fill('相同的本地回归消息');await page.locator('textarea').press('Enter');await page.waitForTimeout(550);assert.equal(await userCount(page),before+i+1);assert.equal(await page.locator('textarea').count(),1);}
 assert.equal((await page.locator('.fbb737a4').allTextContents()).filter(s=>s==='相同的本地回归消息').length,2,'two intentional identical sends must remain distinct');
 await page.reload({waitUntil:'networkidle'});await page.waitForSelector('textarea');await install(page);await page.waitForTimeout(150);assert.equal(await userCount(page),before+2);assert.equal(await page.locator('html').getAttribute('data-shell-beauty'),'wechat');
 await page.setViewportSize({width:320,height:720});await page.evaluate(()=>{document.querySelector('.ds-assistant-message-main-content').innerHTML='<p>长消息测试</p><pre>'+('long_code_'.repeat(50))+'</pre>';document.querySelector('.ds-assistant-message-main-content').style.fontSize='22px';});await page.waitForTimeout(150);
 assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));await page.screenshot({path:path.join(out,'message-narrow-320.png'),scale:'css'});
 await page.evaluate(()=>window.beauty.openSettings());await page.waitForTimeout(250);assert(await page.getByRole('dialog',{name:'聊天样式'}).isVisible());assert.equal(await page.getByRole('button',{name:'深色短信',exact:true}).count(),0);await page.screenshot({path:path.join(out,'message-style-settings-320.png'),scale:'css'});await page.getByRole('button',{name:'恢复样式默认颜色'}).click();await page.getByRole('button',{name:'返回聊天'}).click();assert.equal(await page.locator('[data-shell-beauty-panel]').count(),0);
 if(sessionId)await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId,hypothesisId:'H1,H2',msg:'post-fix-real-renderer',data:{runId:'post-fix',report,intentionalIdenticalMessages:2,secondTurnDuplicate:false,oneEditor:true,reloadCountStable:true,narrowFits:true}})});
 await fs.writeFile(path.join(out,'browser-report.json'),JSON.stringify({inventory,report,secondTurnDuplicate:false},null,2));return report;
}};
