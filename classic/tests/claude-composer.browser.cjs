// Run in the persistent Playwright harness against the pinned renderer and synthetic APIs.
const assert=require('node:assert/strict'),fs=require('node:fs/promises'),path=require('node:path');
const beauty=require('./beauty-messages.browser.cjs');
const inventory=[
 'Original thinking/search controls: default, Claude and ChatGPT; on/off and search consent',
 'Claude: compact icons, expanded tool labels, short placeholder, original textarea and editing layouts in both themes',
 'Animated layout between endpoints, keyboard viewport restore, long draft and 320px width',
 'Supplied Sans/Serif load, send/stop, retained draft and mode cleanup, reduced motion',
 'Unavailable search remains visible and disabled without issuing a search request'
];
async function choose(page,name){
 await page.evaluate(()=>window.beauty.openSettings());
 await page.getByRole('button',{name,exact:true}).click();
 await page.getByRole('button',{name:'返回聊天',exact:true}).click();
 await page.waitForTimeout(330);
}
async function theme(page,dark){
 await page.evaluate(dark=>{for(const el of [document.body,document.documentElement]){
  el.classList.toggle('dark',dark);el.classList.toggle('light',!dark);el.toggleAttribute('data-ds-dark-theme',dark);
 }},dark);
 await page.waitForFunction(dark=>document.documentElement.hasAttribute('data-shell-dark')===dark,dark);
 await page.waitForTimeout(280);
}
async function bounds(page){return page.locator('[data-shell-claude-composer]').evaluate(box=>({
 expanded:box.hasAttribute('data-shell-claude-expanded'),padding:parseFloat(getComputedStyle(box).paddingBottom),
 box:box.getBoundingClientRect().toJSON(),input:box.querySelector('textarea').getBoundingClientRect().toJSON(),
  tools:[...box.querySelectorAll('.ds-toggle-button')].map(el=>({rect:el.getBoundingClientRect().toJSON(),label:el.getAttribute('aria-label'),text:getComputedStyle(el.querySelector('span')).display,expandedLabel:el.getAttribute('data-shell-claude-tool-label'),labelOpacity:getComputedStyle(el,'::after').opacity})),
 send:box.querySelector('.ds-button--primary').getBoundingClientRect().toJSON(),
 same:window.qaEditor===box.querySelector('textarea'),overflow:document.documentElement.scrollWidth>innerWidth
}));}
function fits(state){
 assert(!state.overflow);assert(state.same);assert.equal(state.tools.length,2);
 for(const tool of state.tools){assert(tool.label);assert.equal(tool.text,'none');assert(['深度思考','网络搜索'].includes(tool.expandedLabel));assert.equal(tool.labelOpacity,state.expanded?'1':'0');assert(tool.rect.left>=state.box.left&&tool.rect.right<=state.box.right);}
 assert(state.tools[1].rect.right<=state.send.left-36,'expanded tool labels must leave room for attachments and send');
 assert(state.send.right<=state.box.right&&state.send.bottom<=state.box.bottom);
 assert(state.input.left>=state.box.left&&state.input.right<=state.box.right);
 if(!state.expanded){assert(state.input.left>=state.tools[1].rect.right);assert(state.input.right<=state.send.left);}
 else assert(state.input.bottom<=state.tools[0].rect.top,'editor must not cover its tools');
}
module.exports={inventory,run:async(page,out)=>{
 await fs.mkdir(out,{recursive:true});await beauty.install(page);
 await page.evaluate(()=>{window.qaEditor=document.querySelector('textarea');window.qaTools=[...document.querySelectorAll('.ds-toggle-button')];});
 const thought=page.locator('.ds-toggle-button').filter({hasText:'深度思考'}),search=page.locator('.ds-toggle-button').filter({hasText:'智能搜索'});
 assert(await thought.isVisible());assert(await search.isVisible());
 const initial=await thought.getAttribute('aria-pressed');await thought.click();assert.notEqual(await thought.getAttribute('aria-pressed'),initial);await thought.click();assert.equal(await thought.getAttribute('aria-pressed'),initial);
 await search.click();assert.equal(await search.getAttribute('aria-pressed'),'false','declining consent must keep search off');
 await page.evaluate(()=>window.__qa.accepted=true);await search.click();await page.waitForFunction(()=>document.querySelector('.ds-toggle-button[aria-label^="联网搜索"]').getAttribute('aria-pressed')==='true');
 await search.click();assert.equal(await search.getAttribute('aria-pressed'),'false');
 const report=[];
 for(const dark of [false,true]){
  await theme(page,dark);await choose(page,'Claude 风格');
  assert(await page.evaluate(()=>qaTools.every(el=>el.isConnected&&el.closest('[data-shell-claude-composer]'))));
  let compact=await bounds(page);fits(compact);assert(!compact.expanded);
  assert.equal(await page.locator('textarea').getAttribute('placeholder'),'输入内容');
  await page.screenshot({path:path.join(out,`claude-${dark?'dark':'light'}-compact.png`),scale:'css'});
  await page.locator('textarea').click();await page.waitForFunction(()=>document.querySelector('[data-shell-claude-expanded]'));
  await page.waitForTimeout(45);const middle=await bounds(page);
  assert(middle.padding>8&&middle.padding<54,'there must be an observable in-between layout');
  await page.screenshot({path:path.join(out,`claude-${dark?'dark':'light'}-transition.png`),scale:'css'});
  await page.waitForTimeout(300);let expanded=await bounds(page);fits(expanded);assert(expanded.box.height>compact.box.height+35);
  await page.screenshot({path:path.join(out,`claude-${dark?'dark':'light'}-editing.png`),scale:'css'});
  await page.setViewportSize({width:390,height:520});await page.waitForTimeout(100);
  await page.setViewportSize({width:390,height:844});await page.waitForTimeout(330);
  assert(!(await bounds(page)).expanded,'keyboard close must collapse even while the textarea keeps focus');
  await page.locator('textarea').click();await page.waitForTimeout(330);
  await page.locator('textarea').fill('English typography — 中文输入，保留草稿。\n'+('长文与附件测试 '.repeat(90)));
  await page.waitForTimeout(330);fits(await bounds(page));
  await page.setViewportSize({width:320,height:720});await page.waitForTimeout(350);fits(await bounds(page));
  await page.screenshot({path:path.join(out,`claude-${dark?'dark':'light'}-draft-320.png`),scale:'css'});
  const draft=await page.locator('textarea').inputValue();await choose(page,'ChatGPT 风格');
  assert.equal(await page.locator('[data-shell-claude-composer],[data-shell-claude-card]').count(),0);
  assert.equal(await page.locator('textarea').inputValue(),draft);assert(await thought.isVisible());assert(await search.isVisible());
  await choose(page,'默认');assert(await page.evaluate(()=>qaEditor===document.querySelector('textarea')));
  assert.equal(await page.locator('textarea').getAttribute('placeholder'),'给 DeepSeek 发送消息 ');
  assert.equal(await page.locator('textarea').inputValue(),draft);
  await page.locator('textarea').fill('');await page.setViewportSize({width:390,height:844});
  report.push({dark,compact,expanded,middlePadding:middle.padding});
 }
 await choose(page,'Claude 风格');await page.emulateMedia({reducedMotion:'reduce'});
 assert.equal(await page.locator('[data-shell-claude-composer]').evaluate(el=>getComputedStyle(el).transitionDuration),'0s');
 await page.emulateMedia({reducedMotion:'no-preference'});
 const fonts=await page.evaluate(async()=>{await Promise.all([document.fonts.load('16px ShellClaudeSans'),document.fonts.load('16px ShellClaudeSerif')]);return {sans:[...document.fonts].some(f=>f.family==='ShellClaudeSans'&&f.status==='loaded'),serif:[...document.fonts].some(f=>f.family==='ShellClaudeSerif'&&f.status==='loaded')};});assert(fonts.sans&&fonts.serif);
 await page.evaluate(()=>{
  window.__qa.sent=[];window.ShellHost.stream=(id,messages,emit)=>{window.__qa.sent.push(id);setTimeout(()=>emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{content:'Typography sample: a thoughtful reply. 这是本地测试回答。'},finish_reason:'stop'}]})+'\n\n'}),350);setTimeout(()=>emit({type:'end'}),450);};
 });
 await thought.click();assert.equal(await thought.getAttribute('aria-pressed'),'true');
 await page.locator('textarea').fill('验证原始深度思考开关');await page.locator('[data-shell-beauty-icon="send"]').click();
 await page.getByText('Typography sample: a thoughtful reply. 这是本地测试回答。',{exact:true}).waitFor();
 assert((await page.evaluate(()=>window.__qa.sent)).every(id=>id.includes('-medium-')));
 await page.locator('.ds-button--primary:not(.ds-button--disabled)').waitFor({state:'hidden'});
 await page.screenshot({path:path.join(out,'claude-reply-and-fonts.png'),scale:'css'});
 await fs.writeFile(path.join(out,'composer-report.json'),JSON.stringify({inventory,report,fonts,thinkingRequest:true},null,2));
 return {themes:report.length,fonts,keyboardRestore:true,originalControls:true};
},runUnavailable:async page=>{
 const search=page.locator('.ds-toggle-button').filter({hasText:'智能搜索'});
 await search.waitFor();assert(await search.isVisible());assert.equal(await search.getAttribute('aria-disabled'),'true');
 await search.click({force:true});assert.equal(await search.getAttribute('aria-pressed'),'false');
 assert.equal(await page.evaluate(()=>window.__qa.searches),0);
}};
