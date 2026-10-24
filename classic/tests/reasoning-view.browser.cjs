// Browser QA fixture for the pinned e76f2210 DOM contract, not an Android test.
const assert=require('node:assert/strict');
const path=require('node:path');
const asset=path.resolve(__dirname,'../stable-src-1.1.9/assets/appearance.js');
const inventory=[
  'generating: 6.5-line preview and tail following',
  'click/keyboard: preview <-> expanded; done collapsed <-> expanded',
  'completion: immediately collapse even when manually expanded',
  'preserve all thought DOM, answer text and native title',
  'manual scrolling/selection pauses tail following',
  'long code, narrow phone, dark/light and enlarged font fit',
  'history/stop/regeneration/remount/idempotent installation',
  'unknown title/DOM is fail-open, no transport or storage access'
];
async function stage(page,{title='正在思考',code=false,dark=false,font=16}={}){
  await page.goto('about:blank');
  await page.setContent(`<!doctype html><meta name="viewport" content="width=device-width,initial-scale=1">
    <style>:root{color-scheme:${dark?'dark':'light'};--dsw-alias-bg-base:${dark?'#202124':'#fff'}}
    body{font:${font}px/1.65 sans-serif;margin:18px;background:var(--dsw-alias-bg-base);color:${dark?'#ddd':'#333'}}
    ._245c867{padding:8px 0;color:inherit}.ds-think-content{padding-left:14px;border-left:1px solid #aaa}
    .e1675d8b{padding:5px 0 5px 22px;position:relative}.e1675d8b ._9ecc93a{border-left:1px solid #aaa;height:calc(100% - 24px);position:absolute;top:31px;left:7.5px}
    .ds-markdown p{margin:0}pre{white-space:pre}._4d41763{font:inherit}</style>
    <div id="root"><div class="_74c0879"><div class="_245c867"><div class="_5ab5d64"><span class="_4d41763"></span></div><div class="c99b79f8"></div></div><div class="c2b72bb8"></div>
    <div class="e1675d8b ds-think-content"><div class="_9ecc93a"></div><div class="ds-markdown"></div></div><div class="_8f7678d"></div></div>
    <div class="ds-assistant-message-main-content">正文原样保留。Answer unchanged.</div></div>`);
  await page.evaluate(({title,code})=>{
    window.ShellHost={load:async()=>({})};window.ShellNative={postMessage(){}};
    document.querySelector('._4d41763').textContent=title;
    const md=document.querySelector('.ds-markdown');
    for(let i=0;i<30;i++){const p=document.createElement('p');p.textContent='这是一段用于布局回归的思考内容 '+(i+1);md.append(p);}
    if(code){const pre=document.createElement('pre');pre.textContent='code_'.repeat(80);md.append(pre);}
    // Native React handler unmounts on click. Our capture listener must stop it.
    window.nativeToggleCount=0;
    document.querySelector('._245c867').addEventListener('click',()=>{window.nativeToggleCount++;document.querySelector('.ds-think-content')?.remove();});
  },{title,code});
  await page.addScriptTag({path:asset});
  await page.waitForFunction(()=>document.querySelector('[data-shell-reasoning-state]'));
}
async function snapshot(page){return page.locator('._74c0879').evaluate(root=>({
  mode:root.dataset.shellReasoningState,height:root.clientHeight,scrollHeight:root.scrollHeight,
  scrollTop:root.scrollTop,title:root.querySelector('[data-shell-reasoning-label]').textContent,
  lines:root.querySelectorAll('.ds-markdown p').length,
  nativeToggleCount:window.nativeToggleCount,overflow:document.documentElement.scrollWidth>innerWidth,
  answer:document.querySelector('.ds-assistant-message-main-content').textContent
}));}
async function setTitle(page,text){await page.locator('._4d41763').evaluate((el,text)=>el.textContent=text,text);}
async function mode(page,value){await page.waitForFunction(value=>document.querySelector('[data-shell-reasoning-state]')?.dataset.shellReasoningState===value,value);}
async function run(page,out){
  const report=[];
  for(const width of [320,390,768]){
    await page.setViewportSize({width,height:844});await stage(page,{code:true,dark:width===390,font:width===320?22:16});
    await mode(page,'preview');const initial=await snapshot(page);assert(initial.height<initial.scrollHeight);assert(initial.scrollTop>0);assert(!initial.overflow);
    const headerHeight=await page.locator('._245c867').evaluate(el=>el.getBoundingClientRect().height);
    assert(initial.height<=headerHeight+Math.ceil((width===320?22:16)*1.65*6.5)+2);
    if(out)await page.screenshot({path:path.join(out,`reasoning-preview-${width}.png`),scale:'css'});
    await page.getByRole('button',{name:/展开完整思考/}).click();await mode(page,'expanded');
    const expanded=await snapshot(page);assert(expanded.height>initial.height*2);assert.equal(expanded.lines,30);assert.equal(expanded.nativeToggleCount,0);
    assert(await page.locator('.ds-think-content').evaluate(el=>el.querySelector('.ds-markdown').getBoundingClientRect().left-el.querySelector('._9ecc93a').getBoundingClientRect().right>=12),'native guide must keep its text gutter');
    if(out&&width===390)await page.screenshot({path:path.join(out,'reasoning-expanded-390.png'),scale:'css'});
    await page.getByRole('button',{name:/收起思考/}).press('Enter');await mode(page,'preview');
    await page.getByRole('button',{name:/展开完整思考/}).click();
    await setTitle(page,'已思考（用时 12 秒）');await mode(page,'collapsed');
    const completed=await snapshot(page);assert(completed.height<80);assert.equal(completed.title,'思考完成 12 s');assert.equal(completed.lines,30);assert.equal(completed.answer,initial.answer);
    if(out&&width===390)await page.screenshot({path:path.join(out,'reasoning-completed-390.png'),scale:'css'});
    await page.getByRole('button',{name:/展开完整思考/}).click();await mode(page,'expanded');
    await page.getByRole('button',{name:/收起思考/}).press('Space');await mode(page,'collapsed');
    await page.addScriptTag({path:asset});assert.equal(await page.locator('[data-shell-reasoning-label]').count(),1);
    report.push({width,initial,expanded,completed});
  }
  await stage(page);await page.locator('._74c0879').hover();await page.mouse.wheel(0,-400);
  await page.waitForFunction(()=>{const el=document.querySelector('._74c0879');return el.scrollHeight-el.clientHeight-el.scrollTop>50;});
  await page.waitForTimeout(100);const browsedTop=(await snapshot(page)).scrollTop;
  await page.locator('.ds-markdown p').first().evaluate(el=>el.textContent+='（追加）');
  await page.waitForTimeout(80);assert.equal((await snapshot(page)).scrollTop,browsedTop,'manual scroll must pause tail follow');
  await page.locator('._74c0879').evaluate(el=>{
    el.scrollTop=el.scrollHeight;
    const range=document.createRange();range.selectNodeContents(el.querySelector('.ds-markdown p'));
    const selection=window.getSelection();selection.removeAllRanges();selection.addRange(range);
  });
  const selectedTop=(await snapshot(page)).scrollTop;
  await page.locator('.ds-markdown').evaluate(el=>{const p=document.createElement('p');p.textContent='选字时追加的测试行';el.append(p);});
  await page.waitForTimeout(80);assert.equal((await snapshot(page)).scrollTop,selectedTop,'selection must not be dragged to tail');
  await page.evaluate(()=>window.getSelection().removeAllRanges());
  await setTitle(page,'思考已停止');await mode(page,'collapsed');assert.match((await snapshot(page)).title,/思考已停止/);
  await setTitle(page,'正在思考');await mode(page,'preview');
  await stage(page,{title:'已思考（用时 3.5 秒）'});await mode(page,'collapsed');assert.equal((await snapshot(page)).title,'思考完成 3.5 s');
  await page.locator('._74c0879').evaluate(el=>el.replaceWith(el.cloneNode(true)));
  await page.waitForTimeout(100);await page.getByRole('button',{name:/展开完整思考/}).click();await mode(page,'expanded');
  assert.equal(await page.locator('[data-shell-reasoning-label]').count(),1);
  return {inventory,report,extraCases:'scroll, stopped, regeneration, history, remount, idempotency passed'};
}
async function scrollColor(page){
 const report=[];
 for(const dark of [false,true]){
  await stage(page,{dark});
  await page.addStyleTag({content:'._245c867{color:rgb(180,0,180)}'});
  const color=await page.locator('[data-shell-reasoning-label]').evaluate(el=>getComputedStyle(el).color);
  assert.equal(color,dark?'rgb(176, 179, 186)':'rgb(98, 102, 110)');
  // Simulate renderer scroll restoration, not user input.
  await page.locator('._74c0879').evaluate(el=>el.scrollTop=0);await page.waitForTimeout(60);
  for(let i=0;i<12;i++){
   await page.locator('.ds-markdown').evaluate((el,i)=>{const p=document.createElement('p');p.textContent='持续到达的分块 '+i;el.append(p);},i);
   await page.waitForFunction(()=>{const el=document.querySelector('._74c0879');return el.scrollHeight-el.clientHeight-el.scrollTop<2;});
  }
  // Image/code/font layout can change without text or child-list mutations.
  await page.locator('.ds-markdown').evaluate(el=>el.style.paddingBottom='240px');
  await page.waitForFunction(()=>{const el=document.querySelector('._74c0879');return el.scrollHeight-el.clientHeight-el.scrollTop<2;});
  const s=await snapshot(page);report.push({dark,color,...s});
  assert(await page.locator('._74c0879').evaluate(el=>{const r=el.getBoundingClientRect(),h=el.querySelector('._245c867').getBoundingClientRect();return h.top>=r.top-1&&h.bottom<=r.bottom+1;}),'title must remain visible while following');
  await page.locator('._74c0879').hover();await page.mouse.wheel(0,-350);await page.waitForTimeout(100);
  const paused=(await snapshot(page)).scrollTop;
  await page.locator('.ds-markdown').evaluate(el=>{const p=document.createElement('p');p.textContent='上滑暂停后的分块';el.append(p);});
  await page.waitForTimeout(100);assert.equal((await snapshot(page)).scrollTop,paused);
  await page.mouse.wheel(0,2000);await page.waitForTimeout(100);
  await page.locator('.ds-markdown').evaluate(el=>{const p=document.createElement('p');p.textContent='回到底部后恢复跟随';el.append(p);});
  await page.waitForFunction(()=>{const el=document.querySelector('._74c0879');return el.scrollHeight-el.clientHeight-el.scrollTop<2;});
 }
 for(const dark of [false,true]){
  await stage(page,{dark});await page.evaluate(()=>__shellAppearance({backgroundEnabled:true}));
  for(const expanded of [false,true]){
   if(expanded)await page.locator('._245c867').click();
   const style=await page.locator('._245c867').evaluate(el=>({radius:getComputedStyle(el).borderRadius,background:getComputedStyle(el).backgroundColor}));
   assert.equal(style.radius,'18px');assert.equal(style.background,dark?'rgba(24, 25, 29, 0.88)':'rgba(255, 255, 255, 0.84)');
  }
 }
 return report;
}
module.exports={stage,snapshot,run,scrollColor,inventory};
