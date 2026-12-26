// Offline, synthetic rows. Measure work and scroll geometry, not wall-clock thresholds.
const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
module.exports.run=async page=>{
  await page.route('**/*',route=>route.fulfill({contentType:'text/html',body:
    '<!doctype html><style>section.flex{display:flex;flex-direction:column}</style><div id="root"><main></main>'+
    '<aside></aside><div id="editor"><textarea></textarea><button></button><button class="ds-button--primary ds-button--circle"></button></div></div>'}));
  await page.goto('http://localhost/api.html');
  const height=await page.evaluate(()=>{
    window.ShellHost={load:async()=>({}),beautyFonts:async()=>{window.fontsRequested++;return ':root{--test-font:loaded}';}};
    window.fontsRequested=0;
    window.framesDone=async(n=3)=>{while(n-->0)await new Promise(r=>requestAnimationFrame(r));};
    const root=document.querySelector('main');
    for(let i=0;i<40;i++){
      const row=document.createElement('section');
      if(i%2===0)row.className='flex';
      row.setAttribute('data-virtual-list-item-key',String(i));
      const role=i%3===0?'fbb737a4':'ds-assistant-message-main-content';
      row.innerHTML='<div class="'+role+'"><p>first</p><p>'+('paragraph '.repeat(45))+'</p></div>';
      root.append(row);
    }
    return root.scrollHeight;
  });
  await page.addScriptTag({path:path.join(assets,'appearance.js')});
  await page.waitForFunction(()=>!!document.querySelector('[data-shell-far]'));
  for(const bottom of [false,true,false]){
    const geometry=await page.evaluate(async bottom=>{
      scrollTo(0,bottom?document.body.scrollHeight:0);
      await framesDone(5);
      const main=document.querySelector('main');
      return [main.scrollHeight,!!main.querySelector('section:not(.flex)[data-shell-far]'),
        (bottom?main.lastChild:main.firstChild).hasAttribute('data-shell-far')];
    },bottom);
    assert.deepEqual(geometry,[height,false,false]);
  }
  // Resizing for the keyboard must still find new chrome without re-sampling
  // wallpaper colors or traversing every message to locate the header.
  const resize=await page.evaluate(async()=>{
    __shellAppearance({backgroundEnabled:true});
    await framesDone();
    const root=document.documentElement,query=document.querySelectorAll;
    const marker=document.createElement('div');
    marker.style.cssText='position:fixed;inset:0 0 auto;height:40px';
    document.getElementById('root').prepend(marker);
    let scans=0,toggles=0;
    const observer=new MutationObserver(records=>{toggles+=records.length;});
    observer.observe(root,{attributes:true,attributeFilter:['data-shell-wallpaper']});
    document.querySelectorAll=function(sel,...args){
      if(sel.includes('.fbb737a4')||sel.includes('.ds-assistant-message-main-content')||sel==='#root div')scans++;
      return query.call(this,sel,...args);
    };
    try{
      window.dispatchEvent(new Event('resize'));
      await new Promise(resolve=>setTimeout(resolve,160));
      return [marker.hasAttribute('data-shell-header'),scans,toggles];
    }finally{
      document.querySelectorAll=query;observer.disconnect();marker.remove();
      __shellAppearance({backgroundEnabled:false});
    }
  });
  assert.deepEqual(resize,[true,0,0]);
  await page.addScriptTag({path:path.join(assets,'beauty-bootstrap.js')});
  await page.evaluate(css=>{
    const api=__dscCompanionInstall({cssText:css});
    for(const role of ['user','assistant'])__dscCompanionRuntime.beautyAvatarUrls['wechat:'+role]='data:image/png;base64,'+'A'.repeat(32768);
    api.setBeautyMode('wechat');
  },fs.readFileSync(path.join(assets,'beauty.css'),'utf8'));
  await page.waitForTimeout(250);
  const stats=await page.evaluate(async()=>{
    const api=__shellMessageBeautyApi,root=document.documentElement;
    const roles=['user','assistant'].every(k=>root.style.getPropertyValue('--shell-beauty-avatar-'+k).length>32768);
    const target=document.querySelector('#editor button:last-child');
    const query=document.querySelectorAll,style=CSSStyleDeclaration.prototype.setProperty;
    let scans=0,avatars=0;
    document.querySelectorAll=function(...args){scans++;return query.apply(this,args);};
    CSSStyleDeclaration.prototype.setProperty=function(key,...args){
      if(key.startsWith('--shell-beauty-avatar'))avatars++;
      return style.call(this,key,...args);
    };
    try{
      for(let i=0;i<12;i++){
        document.dispatchEvent(new Event('selectionchange'));
        target.textContent='input '+i;
        document.querySelector('aside').replaceChildren(document.createElement('button'));
        await framesDone(1);
      }
      await framesDone();
    }finally{document.querySelectorAll=query;CSSStyleDeclaration.prototype.setProperty=style;}
    const early=fontsRequested;
    api.setBeautyMode('chatgpt');
    const send='<svg><path d="M8.3125 0.980206"></path></svg>';
    target.innerHTML=send;await framesDone();
    const icons=[target.dataset.shellBeautyIcon];
    target.innerHTML='<svg></svg>';await framesDone();icons.push(target.hasAttribute('data-shell-beauty-icon'));
    target.innerHTML=send;await framesDone();icons.push(target.dataset.shellBeautyIcon);
    const answer=document.querySelector('.ds-assistant-message-main-content');
    answer.innerHTML='<span>word</span>'.repeat(350);await framesDone();
    const walk=document.createTreeWalker;let walks=0;
    document.createTreeWalker=function(...args){walks++;return walk.apply(this,args);};
    try{
      for(let i=0;i<6;i++){answer.append('x');await framesDone(2);}
    }finally{document.createTreeWalker=walk;}
    const text=answer.textContent==='word'.repeat(350)+'xxxxxx';
    api.setBeautyMode('claude');await framesDone();
    const fonts=getComputedStyle(root).getPropertyValue('--test-font');
    api.setBeautyMode('wechat');await framesDone();
    api.setBeautyMode('claude');await framesDone();
    api.uninstall();
    const cleaned=!getComputedStyle(root).getPropertyValue('--test-font');
    return {roles,scans,avatars,early,icons,walks,text,fonts,fontsRequested,cleaned};
  });
  assert.deepEqual(stats,{roles:true,scans:0,avatars:0,early:0,icons:['send',false,'send'],
    walks:0,text:true,fonts:'loaded',fontsRequested:1,cleaned:true});
  return stats;
};
