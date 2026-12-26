/* Presentation only. Image pixels stay encrypted/native, never in the page. */
(()=>{
  if(!window.ShellHost||window.__shellAppearance)return;
  let enabled=false,style,timer,lastDark=null,configured=false,colors={};
  // These selectors belong to the pinned original renderer. Protect its drawer AND scrim,
  // including while translated offscreen; geometry must never turn navigation transparent.
  const sidebar='.b8812f16,.dc04ec1d',scrim='._4cbcd96';
  const root=document.documentElement,marks=new Map(),foldedUsers=new Set(),blocked=`aside,nav,[role=dialog],[role=menu],pre,code,${sidebar},${scrim}`;
  const categories={user:'user',thinkingControl:'thinking-control',thinking:'thought-body',assistant:'assistant',composer:'composer',footer:'footer-leaf'};
  function clean(value){const result={};for(const theme of ['light','dark']){const group={};for(const key of Object.keys(categories)){const v=value?.[theme]?.[key];if(v&&/^#[0-9a-f]{6}$/i.test(v.background)&&/^#[0-9a-f]{6}$/i.test(v.text)&&Number.isInteger(v.opacity)&&v.opacity>=0&&v.opacity<=100)group[key]={background:v.background,text:v.text,opacity:v.opacity};}result[theme]=group;}return result;}
  function rgba(hex,opacity){return `rgba(${[1,3,5].map(i=>parseInt(hex.slice(i,i+2),16)).join(',')},${opacity/100})`;}
  function palette(dark){const values=colors[dark?'dark':'light']||{};for(const[key,mark]of Object.entries(categories)){root.toggleAttribute('data-shell-custom-'+mark,!!values[key]);}return Object.entries(values).map(([key,v])=>{
    const selector=`html[data-shell-custom-${categories[key]}][data-shell-custom-${categories[key]}] [data-shell-${categories[key]}]${key==='user'?':not([data-shell-beauty-bubble="user"]):not([data-shell-user-folded])':''}`;
    return `${selector}{background:${rgba(v.background,v.opacity)}!important;color:${v.text}!important;background-image:none!important;--dsw-alias-label-primary:${v.text};--dsw-alias-label-secondary:${v.text};--dsw-alias-label-tertiary:${v.text}}
    ${selector} .ds-markdown,${selector} textarea{color:${v.text}!important}
    ${selector} textarea::placeholder{color:${v.text}!important;opacity:.55}`;
  }).join('\n');}
  const css=`html[data-shell-wallpaper]{--shell-reading:rgba(255,255,255,.84);--shell-panel:rgba(255,255,255,.94);--shell-ink:#202124;--shell-muted:#50545c}
  html .ds-markdown,html .ds-think-content,html [data-shell-assistant],html [data-shell-thought-body]{-webkit-user-select:text!important;user-select:text!important;-webkit-tap-highlight-color:transparent!important}
  html .ds-markdown::selection,html .ds-think-content::selection,html [data-shell-assistant]::selection,html [data-shell-thought-body]::selection{background:rgba(49,95,239,.28)!important;color:inherit!important}
  html [data-shell-user-folded][data-shell-user-folded]{background:transparent!important;background-color:transparent!important;background-image:none!important;box-shadow:none!important}
  html [data-shell-user-folded][data-shell-user-folded]::before,html [data-shell-user-folded][data-shell-user-folded]::after{background:transparent!important;background-color:transparent!important;background-image:none!important;box-shadow:none!important}
  html .the-header .c03d486a > .a1ac5b47,html .the-header .c03d486a:has(> ._46a12ab:empty){display:none!important}
  html[data-shell-wallpaper][data-shell-dark]{--shell-reading:rgba(24,25,29,.88);--shell-panel:rgba(28,29,33,.95);--shell-ink:#f0f1f3;--shell-muted:#c3c6ce}
  html[data-shell-wallpaper],html[data-shell-wallpaper] body,html[data-shell-wallpaper] #root,
  html[data-shell-wallpaper] [data-shell-background],html[data-shell-wallpaper] [data-shell-header],html[data-shell-wallpaper] [data-shell-thinking],html[data-shell-wallpaper] [data-shell-footer]{background:transparent!important;background-image:none!important;box-shadow:none!important}
  html[data-shell-wallpaper] :is([data-shell-background],[data-shell-header],[data-shell-thinking],[data-shell-footer]):not([data-shell-beauty-row])::before,
  html[data-shell-wallpaper] :is([data-shell-background],[data-shell-header],[data-shell-thinking],[data-shell-footer])::after{background:transparent!important;background-image:none!important;box-shadow:none!important}
  html[data-shell-wallpaper] [data-shell-reading]{background:var(--shell-reading)!important;color:var(--shell-ink)!important;border-radius:14px;padding:12px;box-sizing:border-box}
  html[data-shell-wallpaper] .ds-think-content,html[data-shell-wallpaper] .ds-think-content .ds-markdown{color:var(--shell-muted)!important}
  html[data-shell-wallpaper] [data-shell-thinking-control]{display:inline-flex!important;width:fit-content!important;max-width:100%;background:var(--shell-panel)!important;color:var(--shell-muted)!important;border-radius:24px!important;box-shadow:none!important;padding:8px 12px!important;box-sizing:border-box}
  html[data-shell-wallpaper] [data-shell-thinking-control]::before,html[data-shell-wallpaper] [data-shell-thinking-control]::after{background:none!important;box-shadow:none!important}
  html[data-shell-wallpaper] [data-shell-composer]{background:var(--shell-panel)!important;color:var(--shell-ink)!important;background-image:none!important;box-shadow:0 1px 8px #00000012!important;border-radius:22px!important}
  html[data-shell-wallpaper] [data-shell-composer] textarea{background:transparent!important;color:var(--shell-ink)!important}
  html[data-shell-wallpaper] [data-shell-header]{background:var(--shell-panel)!important;color:var(--shell-ink)!important}
  html[data-shell-wallpaper] [data-shell-header] [data-shell-header]{background:transparent!important}
  html[data-shell-wallpaper] [data-shell-footer]{background:transparent!important;color:var(--shell-muted)!important}
  html[data-shell-wallpaper] [data-shell-footer]:not(:has([data-shell-footer])){background:var(--shell-reading)!important;border-radius:10px;padding:2px 8px;width:fit-content;max-width:100%;box-sizing:border-box;margin-inline:auto}
  html[data-shell-wallpaper] [role=dialog],html[data-shell-wallpaper] [role=menu]{background:var(--shell-panel)!important;color:var(--shell-ink)!important}
  html[data-shell-wallpaper] .b8812f16{--dsw-specific-sidebar-fill:#f7f8fa;--dsw-alias-bg-base:#f7f8fa;background:#f7f8fa!important;background-image:none!important;color:#202124;box-shadow:8px 0 28px #10182818}
  html[data-shell-wallpaper][data-shell-dark] .b8812f16{--dsw-specific-sidebar-fill:#1b1c20;--dsw-alias-bg-base:#1b1c20;background:#1b1c20!important;color:#f0f1f3;box-shadow:8px 0 28px #00000040}
  html[data-shell-wallpaper] ._4cbcd96{background:rgba(12,16,24,.4)!important}
  html:is([data-shell-wallpaper],[data-shell-custom-assistant]) [data-shell-assistant],html:is([data-shell-wallpaper],[data-shell-custom-thought-body]) [data-shell-thought-body]{border-radius:14px;padding:12px;box-sizing:border-box}
  html[data-shell-custom-thinking-control] [data-shell-thinking-control]{display:inline-flex!important;width:fit-content!important;max-width:100%;border-radius:24px!important;padding:8px 12px!important;box-sizing:border-box}
  html[data-shell-custom-thinking-control] [data-shell-thinking-control]::before,html[data-shell-custom-thinking-control] [data-shell-thinking-control]::after,html[data-shell-custom-thinking-control] [data-shell-thinking-control] .c99b79f8{background:none!important;box-shadow:none!important}
  @supports (content-visibility:auto) and (contain-intrinsic-block-size:auto 1px){
    [data-virtual-list-item-key][data-shell-far]:not(:focus-within){
      content-visibility:auto;contain-intrinsic-block-size:auto var(--shell-row-height)
    }
  }
  .ds-textarea,[data-shell-editor-compact]{max-height:144px!important;max-height:min(144px,30dvh)!important;overflow:hidden!important}
  [data-shell-composer-compact]{max-height:216px!important;max-height:min(216px,40dvh)!important;overflow-y:auto!important;overscroll-behavior:contain}
  .ds-textarea textarea,[data-shell-editor-compact] textarea,[data-shell-composer-compact] textarea{max-height:128px!important;max-height:min(128px,28dvh)!important;overflow-y:auto!important;overscroll-behavior:contain;line-height:1.5!important}
  html[data-shell-custom-composer] [data-shell-composer]{border-radius:22px!important}
  html[data-shell-custom-composer] [data-shell-composer] [data-shell-background],html[data-shell-custom-composer] [data-shell-composer] textarea{background:transparent!important;background-image:none!important;box-shadow:none!important}
  html[data-shell-custom-footer-leaf] [data-shell-footer-leaf]{border-radius:10px;padding:2px 8px;width:fit-content;max-width:100%;box-sizing:border-box;margin-inline:auto}`;
  function mark(el,key){if(!el||el.closest(blocked))return;const name='data-shell-'+key;if(!el.hasAttribute(name))el.setAttribute(name,'');if(!marks.has(el))marks.set(el,new Set());marks.get(el).add(name);}
  function userMessageFolded(el){
    if((el.textContent||'').length<512)return false;
    const expand=/\b(?:show more|read more|see more|expand(?: text| message)?)\b|展开(?:全文|更多|内容)?|显示更多|查看更多|阅读全文|继续阅读/i;
    return [...el.querySelectorAll('button,[role="button"]')].some(control=>expand.test([control.getAttribute('aria-label'),control.getAttribute('title'),control.textContent].filter(Boolean).join(' ')));
  }
  function syncFoldedUser(el){
    const folded=userMessageFolded(el);
    if(folded===foldedUsers.has(el))return;
    el.toggleAttribute('data-shell-user-folded',folded);
    if(folded)foldedUsers.add(el);else foldedUsers.delete(el);
  }
  function pruneMessages(){
    for(const el of foldedUsers)if(!el.isConnected||!el.matches('.fbb737a4')){el.removeAttribute('data-shell-user-folded');foldedUsers.delete(el);}
    for(const [el,attrs] of marks)if(!el.isConnected){for(const attr of attrs)el.removeAttribute(attr);marks.delete(el);}
  }
  function clear(){for(const[el,attrs]of marks)for(const attr of attrs)el.removeAttribute(attr);marks.clear();}
  function theme(){
    // Foreground colors are NOT theme evidence: light-mode secondary text is grey.
    if([document.body,root].some(el=>el?.hasAttribute('data-ds-dark-theme')))return true;
    for(const el of [document.body,root]){const v=el?.getAttribute('data-theme');if(v==='dark'||el?.classList.contains('dark'))return true;if(v==='light'||el?.classList.contains('light'))return false;}
    for(const el of [document.body,root]){const token=getComputedStyle(el).getPropertyValue('--dsw-alias-bg-base').trim();const rgb=token.match(/^rgba?\(\s*(\d+)[, ]+\s*(\d+)[, ]+\s*(\d+)/);if(rgb)return .2126*Number(rgb[1])+.7152*Number(rgb[2])+.0722*Number(rgb[3])<100;const hex=token.match(/^#([\da-f]{6}|[\da-f]{3})$/i);if(hex){const h=hex[1].length===3?[...hex[1]].map(c=>c+c).join(''):hex[1];return [0,2,4].map(i=>parseInt(h.slice(i,i+2),16)).reduce((a,b)=>a+b,0)<300;}}
    // Wallpaper makes the original surfaces transparent. Sample the page's own
    // background synchronously, restoring the attribute before the next paint.
    const wallpaper=root.hasAttribute('data-shell-wallpaper');
    try{
      if(wallpaper)root.removeAttribute('data-shell-wallpaper');
      for(const el of [document.getElementById('root'),document.body,root]){
        if(!el)continue;const color=getComputedStyle(el).backgroundColor;
        const rgb=color.match(/^rgba?\(\s*(\d+)[, ]+\s*(\d+)[, ]+\s*(\d+)/);
        if(!rgb||color.startsWith('rgba(')&&parseFloat(color.split(',')[3])<.95)continue;
        return .2126*Number(rgb[1])+.7152*Number(rgb[2])+.0722*Number(rgb[3])<100;
      }
    }finally{if(wallpaper)root.setAttribute('data-shell-wallpaper','');}
    return window.matchMedia?.('(prefers-color-scheme: dark)').matches||false;
  }
  function surface(el){const c=getComputedStyle(el);return c.backgroundColor!=='rgba(0, 0, 0, 0)'||c.backgroundImage!=='none'||c.boxShadow!=='none';}
  function ancestors(el,limit=16){for(let i=0;el&&el!==document.body&&i<limit;i++,el=el.parentElement){if(el.closest(blocked))break;mark(el,'background');}}
  const compactEditors=new Set(),compactComposers=new Set();
  function compactInputs(){
    const editors=new Set(),composers=new Set();
    for(const input of document.querySelectorAll('textarea')){
      if(input.closest(blocked))continue;
      const editor=input.closest('.ds-textarea')||input.parentElement;if(editor)editors.add(editor);
      let composer=editor;
      for(let el=input.parentElement,n=0;el&&el!==document.body&&n<10;el=el.parentElement,n++)if(el.querySelectorAll('textarea').length===1&&el.querySelectorAll('button,[role=button]').length>=2){composer=el;break;}
      if(composer)composers.add(composer);
    }
    for(const el of compactEditors)if(!editors.has(el)||!el.isConnected){el.removeAttribute('data-shell-editor-compact');compactEditors.delete(el);}
    for(const el of compactComposers)if(!composers.has(el)||!el.isConnected){el.removeAttribute('data-shell-composer-compact');compactComposers.delete(el);}
    for(const el of editors)if(!compactEditors.has(el)){el.setAttribute('data-shell-editor-compact','');compactEditors.add(el);}
    for(const el of composers)if(!compactComposers.has(el)){el.setAttribute('data-shell-composer-compact','');compactComposers.add(el);}
  }
  const messageSelector='.fbb737a4,.ds-assistant-message-main-content,.ds-think-content,._245c867,[aria-expanded]';
  const layoutSelector='textarea,header,[role=banner]';
  const pendingMessages=new Set();
  let messageFrame=0;
  function decorateContent(el){
    if(el.closest(blocked))return;
    if(el.matches('.fbb737a4')){ancestors(el.parentElement);mark(el,'user');}
    if(el.matches('.ds-assistant-message-main-content,.ds-think-content')){
      ancestors(el.parentElement);mark(el,'reading');mark(el,el.matches('.ds-think-content')?'thought-body':'assistant');
    }
    if(el.matches('._245c867')||el.matches('[aria-expanded]')&&/已思考|思考中|Thinking|Reasoning/.test(el.textContent.slice(0,100))){
      mark(el,'thinking-control');
      for(let p=el.parentElement,n=0;p&&n<4&&!p.matches('.ds-assistant-message-main-content');p=p.parentElement,n++){
        if(p.querySelector('textarea'))break;mark(p,'thinking');
      }
    }
  }
  function paintMessages(){
    messageFrame=0;pruneMessages();
    const themed=enabled||Object.keys(colors[lastDark?'dark':'light']||{}).length>0;
    for(const row of trackedRows.keys())if(!row.isConnected)unwatchRow(row);
    for(const el of pendingMessages)if(el.isConnected){
      watchRow(el);
      if(el.matches('.fbb737a4'))syncFoldedUser(el);
      if(themed)decorateContent(el);
    }
    pendingMessages.clear();
  }
  // The renderer owns scroll offsets. Only skip a distant message after its
  // real content box has been measured; never estimate the size of a new row.
  const rowSelector='[data-virtual-list-item-key]',trackedRows=new Map();
  const canSkip=typeof ResizeObserver==='function'&&typeof IntersectionObserver==='function'&&
    window.CSS?.supports('content-visibility','auto')&&CSS.supports('contain-intrinsic-block-size','auto 1px');
  function reveal(row){
    if(!row.hasAttribute('data-shell-far'))return;
    row.removeAttribute('data-shell-far');row.style.removeProperty('--shell-row-height');
  }
  function syncRow(row,state){
    if(!state.far||state.height<=0||row.contains(document.activeElement))return reveal(row);
    if(row.hasAttribute('data-shell-far'))return;
    row.style.setProperty('--shell-row-height',state.height+'px');
    row.setAttribute('data-shell-far','');
  }
  const distances=canSkip&&new IntersectionObserver(entries=>{
    for(const {target:row,isIntersecting} of entries){
      const state=trackedRows.get(row);if(!state)continue;
      state.far=!isIntersecting;syncRow(row,state);
    }
  },{rootMargin:'640px 0px'});
  function isolatedBox(row){
    // Containment stops margin collapse. Only use it where the renderer
    // already separates child margins, or the scroll range would change.
    const style=getComputedStyle(row);
    return /^(flex|grid|flow-root)$/.test(style.display)||style.position==='absolute'||
      /^(hidden|auto|scroll)$/.test(style.overflowY);
  }
  const sizes=canSkip&&new ResizeObserver(entries=>{
    const ready=[];
    for(const {target:row,contentRect:box} of entries){
      const state=trackedRows.get(row);if(!state)continue;
      if(!row.hasAttribute('data-shell-far')&&!isolatedBox(row)){unwatchRow(row);continue;}
      ready.push([row,state,box]);
    }
    for(const [row,state,box] of ready){
      if(state.width!==box.width&&row.hasAttribute('data-shell-far')){
        reveal(row);state.height=0;state.width=box.width;continue;
      }
      state.width=box.width;state.height=box.height;syncRow(row,state);
    }
  });
  const dynamicContent='textarea,input,[contenteditable=true],img,video,iframe,details';
  function watchRow(el){
    if(!canSkip||!el.matches('.fbb737a4,.ds-assistant-message-main-content'))return;
    const row=el.closest(rowSelector);
    if(!row||trackedRows.has(row)||row.closest(blocked)||row.querySelector(dynamicContent))return;
    trackedRows.set(row,{height:0,far:false});sizes.observe(row);distances.observe(row);
  }
  function unwatchRow(row){
    if(!trackedRows.delete(row))return;
    distances.unobserve(row);sizes.unobserve(row);reveal(row);
  }
  // Recycling a virtual row does not change page geometry or the color scheme.
  function messageMutations(records){
    let removed=false;
    for(const record of records){
      const target=record.target.nodeType===1?record.target:record.target.parentElement;
      if(canSkip&&record.type==='attributes'&&record.attributeName==='data-virtual-list-item-key'){
        unwatchRow(target);
        target.querySelectorAll(messageSelector).forEach(node=>pendingMessages.add(node));
        continue;
      }
      if(canSkip&&(record.type==='childList'||record.type==='characterData')){
        const row=target?.closest(rowSelector);
        if(row&&trackedRows.has(row)){
          if(record.type==='childList'&&Array.from(record.addedNodes).some(node=>node.nodeType===1&&
              (node.matches(dynamicContent)||node.querySelector(dynamicContent)))){
            unwatchRow(row);
          }else if(row.hasAttribute('data-shell-far')){
            // Re-measure rewritten or streaming rows before skipping again.
            reveal(row);trackedRows.get(row).height=0;
          }
        }
      }
      const user=target?.closest('.fbb737a4');
      if(user)pendingMessages.add(user);
      if(record.type!=='childList')continue;
      for(const el of record.addedNodes)if(el.nodeType===1){
        if(el.matches(layoutSelector)||el.querySelector(layoutSelector))schedule();
        if(el.matches(messageSelector))pendingMessages.add(el);
        el.querySelectorAll(messageSelector).forEach(node=>pendingMessages.add(node));
      }
      for(const el of record.removedNodes)if(el.nodeType===1){
        if(el.matches(layoutSelector)||el.querySelector(layoutSelector))schedule();
        if(!removed&&(el.matches(messageSelector+','+rowSelector)||el.querySelector(messageSelector+','+rowSelector)))removed=true;
      }
    }
    if(!messageFrame&&(removed||pendingMessages.size))messageFrame=requestAnimationFrame(paintMessages);
  }
  let themeDirty=true,refreshMessages=true;
  function themeChanged(){themeDirty=true;schedule();}
  function* layoutDivs(){
    const container=document.getElementById('root');
    if(!container)return;
    // Reject the whole message subtree before traversing its descendants.
    // A selector followed by closest() still visits every Markdown node.
    const skip=blocked+','+rowSelector;
    const walker=document.createTreeWalker(container,NodeFilter.SHOW_ELEMENT,{
      acceptNode(el){
        if(el.matches(skip))return NodeFilter.FILTER_REJECT;
        return el.tagName==='DIV'?NodeFilter.FILTER_ACCEPT:NodeFilter.FILTER_SKIP;
      }
    });
    for(let n=0;n<900&&walker.nextNode();n++)yield walker.currentNode;
  }
  function update(){
    timer=null;if(!document.body)return;
    pruneMessages();
    const dark=themeDirty||lastDark===null?theme():lastDark;
    const allMessages=refreshMessages||lastDark!==dark;
    themeDirty=refreshMessages=false;
    if(allMessages)document.querySelectorAll('.fbb737a4').forEach(syncFoldedUser);
    root.toggleAttribute('data-shell-dark',dark);
    root.toggleAttribute('data-shell-wallpaper',enabled);
    if(lastDark!==dark){lastDark=dark;window.ShellNative?.postMessage(JSON.stringify({id:'appearance-theme',action:'appearance-theme',dark}));}
    const customCss=palette(dark),allCss=css+customCss;if(style&&style.textContent!==allCss)style.textContent=allCss;compactInputs();
    if(!enabled&&!Object.keys(colors[dark?'dark':'light']||{}).length){clear();return;}
    for(const[el,attrs]of marks){if(!el.isConnected){marks.delete(el);continue;}if(el.closest(blocked)){for(const attr of attrs)el.removeAttribute(attr);marks.delete(el);}}
    const bgToMark=[],queue=[[document.getElementById('root')||document.body,0]];let count=0;
    while(queue.length&&count++<180){const[el,depth]=queue.shift();if(el.matches(blocked+', [data-virtual-list-item-key]'))continue;const r=el.getBoundingClientRect();if(r.width>=innerWidth*.65&&r.height>=innerHeight*.55)bgToMark.push(el);if(depth<4)for(const child of el.children)queue.push([child,depth+1]);}
    for(const el of bgToMark)mark(el,'background');
    for(const input of document.querySelectorAll('textarea')){
      if(input.closest(blocked))continue;
      const editor=input.closest('[data-shell-editor-compact]')||input.parentElement;
      const composer=input.closest('[data-shell-composer-compact]')||editor;
      ancestors(input.parentElement);mark(composer,'composer');
      for(const el of composer.querySelectorAll('div'))if(!el.matches('[role=button]')&&!el.closest('button,[role=button]')&&surface(el))mark(el,'background');
    }
    if(allMessages)document.querySelectorAll(messageSelector).forEach(decorateContent);
    for(const el of document.querySelectorAll('header,[role=banner]')){
      if(el.closest(blocked))continue;
      mark(el,'header');ancestors(el.parentElement);
      for(const child of el.querySelectorAll('div'))if(surface(child))mark(child,'background');
    }
    // Hashed official header/footer: bounded geometry scan batched read-then-write to avoid layout thrashing.
    const headersFound=[],footersFound=[];
    for(const el of layoutDivs()){const r=el.getBoundingClientRect();if(r.width<innerWidth*.6||r.height>130||r.height<12)continue;
      if(r.top>=0&&r.top<8&&!el.querySelector('textarea')&&(el.querySelectorAll('button,[role=button]').length>=2||['fixed','sticky','absolute'].includes(getComputedStyle(el).position)))headersFound.push(el);
      if(el.childElementCount<3&&/^(内容由 AI 生成|AI-generated|AI can make mistakes)/i.test(el.textContent.trim())){footersFound.push(el);if(el.parentElement&&el.parentElement.getBoundingClientRect().height<100)footersFound.push(el.parentElement);}
    }
    const headerBg=[];
    for(const el of headersFound)for(const child of el.querySelectorAll('div'))if(surface(child))headerBg.push(child);
    for(const el of headersFound)mark(el,'header');
    for(const child of headerBg)mark(child,'background');
    for(const el of footersFound)mark(el,'footer');
    for(const el of document.querySelectorAll('[data-shell-footer]'))if(!el.querySelector('[data-shell-footer]'))mark(el,'footer-leaf');
  }
  function schedule(){if(timer==null)timer=setTimeout(update,100);}
  window.__shellAppearance=value=>{themeDirty=refreshMessages=true;configured=true;enabled=!!value.backgroundEnabled;colors=clean(value.bubbleColors);style ||=document.createElement('style');if(!style.textContent)style.textContent=css;if(!style.isConnected)(document.head||root).append(style);if(timer!=null)clearTimeout(timer);update();};
  (ShellHost.loadAppearance?.()??ShellHost.load()).then(value=>{if(!configured)window.__shellAppearance(value);}).catch(()=>{});
  const start=()=>{
    if(canSkip){
      const reset=()=>{
        for(const row of trackedRows.keys())unwatchRow(row);
        document.querySelectorAll('.fbb737a4,.ds-assistant-message-main-content').forEach(watchRow);
      };
      reset();
      new MutationObserver(reset).observe(root,{attributes:true,attributeFilter:['data-shell-beauty']});
    }
    new MutationObserver(messageMutations).observe(document.body,{childList:true,characterData:true,
      attributes:true,attributeFilter:['aria-expanded','aria-label','title','data-virtual-list-item-key'],subtree:true});
    for(const el of [root,document.body])new MutationObserver(themeChanged).observe(el,
      {attributes:true,attributeFilter:['class','data-ds-dark-theme','data-theme','style']});
    window.addEventListener('resize',schedule);
    window.matchMedia?.('(prefers-color-scheme: dark)').addEventListener?.('change',themeChanged);
    refreshMessages=true;
    themeChanged();
  };
  if(document.body)start();else document.addEventListener('DOMContentLoaded',start,{once:true});
})();

/* Double-tap the conversation title, not the toolbar or a rendered message. */
(()=>{
  if(!window.ShellHost||window.__shellChatTitleJump)return;
  window.__shellChatTitleJump=true;
  const selector='.the-header :is(.d00ed9c9,._05e9ed8,.afa34042),._03eadec ._05e9ed8';
  const style=document.createElement('style');
  style.textContent=`${selector}{touch-action:manipulation;-webkit-user-select:none!important;user-select:none!important}`;
  (document.head||document.documentElement).append(style);
  let tap=null,renameTimer=0;
  const titleFor=event=>event.target?.closest?.(selector);
  const isPointerClick=event=>event.detail>0&&event.button===0&&!event.altKey&&!event.ctrlKey&&!event.metaKey&&!event.shiftKey;
  document.addEventListener('mousedown',event=>{
    // The desktop title enters rename on focus, before the first click.
    if(event.button===0&&!event.ctrlKey&&!event.metaKey&&!event.shiftKey&&!event.altKey&&titleFor(event)?.matches('.afa34042.e0a1edb7'))event.preventDefault();
  },true);
  document.addEventListener('click',event=>{
    const title=titleFor(event);
    if(!title||!isPointerClick(event)){tap=null;return;}
    const editable=title.matches('.afa34042.e0a1edb7'),page=location.href,now=performance.now();
    if(tap?.title===title&&tap.page===page&&now-tap.time<=320){
      tap=null;clearTimeout(renameTimer);
      const list=Array.from(document.querySelectorAll('#root .ds-virtual-list')).find(
        el=>el.getClientRects().length&&el.querySelector('[data-virtual-list-item-key] .ds-message'));
      if(list){
        event.preventDefault();event.stopImmediatePropagation();
        list.scrollTo({top:0,behavior:'instant'});
        return;
      }
    }
    tap={title,page,time:now};
    if(editable){
      event.preventDefault();event.stopImmediatePropagation();clearTimeout(renameTimer);
      renameTimer=setTimeout(()=>{if(title.isConnected&&location.href===page)title.click();},320);
    }
  },true);
})();

/* Reasoning presentation for pinned renderer e76f2210, shared by API and Web.
 * Never rewrite fragments, intercept transport, persist state or use the native
 * two-state toggle (it unmounts fragments). Unknown markup is left untouched. */
(()=>{
  'use strict';
  if(!window.ShellHost||window.__shellReasoningView)return;
  window.__shellReasoningView=true;
  const states=new WeakMap(),observed=new Map();let queued=false;
  const resizeObserver=typeof ResizeObserver==='function'?new ResizeObserver(entries=>{
    for(const {target} of entries){
      const root=target.closest('._74c0879'),state=root&&states.get(root);
      if(state?.mode!=='preview'||state.header!==target)continue;
      state.height=null;schedule(root);
    }
  }):null;
  const css=`
  [data-shell-reasoning-state]{--shell-reasoning-neutral:#62666e;min-width:0;max-width:100%;box-sizing:border-box}
  html [data-shell-reasoning-state],html [data-shell-reasoning-state] > ._245c867,html [data-shell-reasoning-state] > ._245c867 .c99b79f8,html [data-shell-reasoning-state] .ds-think-content{background:transparent!important;background-image:none!important;border:0!important;border-radius:0!important;box-shadow:none!important}
  html [data-shell-reasoning-state] > ._245c867{font-size:12px!important;padding:0!important}
  html [data-shell-reasoning-state] .ds-think-content{font-size:13px!important;padding:4px 0 8px!important;padding-inline-start:22px!important}
  html [data-shell-reasoning-state] .ds-think-content .ds-markdown{font-size:13px!important;line-height:1.65}
  html [data-shell-reasoning-state] .ds-think-content::before,html [data-shell-reasoning-state] .ds-think-content::after{border:0!important;background:none!important;box-shadow:none!important}
  html[data-shell-dark] [data-shell-reasoning-state],html[data-ds-dark-theme] [data-shell-reasoning-state],html body[data-ds-dark-theme] [data-shell-reasoning-state]{--shell-reasoning-neutral:#b0b3ba}
  [data-shell-reasoning-state] > ._245c867{position:relative;top:auto;cursor:pointer;min-height:40px;box-sizing:border-box}
  html [data-shell-reasoning-state] > ._245c867{color:var(--shell-reasoning-neutral)!important;-webkit-text-fill-color:currentColor}
  [data-shell-reasoning-state] > ._245c867 > :not([data-shell-reasoning-label]){display:none!important}
  [data-shell-reasoning-label]{display:inline-flex;align-items:center;gap:10px;max-width:100%;font:inherit;color:inherit}
  [data-shell-reasoning-label]::after{content:'';width:7px;height:7px;border-right:1.5px solid currentColor;border-bottom:1.5px solid currentColor;transform:rotate(45deg);flex:none;margin:0 5px 4px}
  [data-shell-reasoning-state=expanded] [data-shell-reasoning-label]::after{transform:rotate(225deg);margin-top:5px}
  [data-shell-reasoning-state=collapsed] > :not(._245c867){display:none!important}
  [data-shell-reasoning-state=collapsed]{max-height:none!important;overflow:visible!important}
  [data-shell-reasoning-state=preview]{max-height:var(--shell-reasoning-height)!important;overflow-y:auto!important;overflow-x:hidden!important;overscroll-behavior-y:contain;scrollbar-width:thin;overflow-anchor:none}
  html [data-shell-reasoning-state=preview] > ._245c867{position:sticky;top:0;z-index:2;background:var(--dsw-alias-bg-base,Canvas)!important}
  html[data-shell-wallpaper] [data-shell-reasoning-state] > ._245c867{background:var(--shell-reading)!important;border-radius:18px!important;padding:8px 12px!important}
  html[data-shell-wallpaper] [data-shell-reasoning-state] .ds-think-content{border-radius:14px!important}
  [data-shell-reasoning-state=expanded]{max-height:none!important;overflow:visible!important}
  [data-shell-reasoning-state] .ds-think-content{min-width:0;max-width:100%;box-sizing:border-box}
  [data-shell-reasoning-state] .ds-think-content pre{min-width:0;max-width:100%;overflow-x:auto}
  [data-shell-reasoning-state] .ds-think-content .ds-markdown{min-width:0;overflow-wrap:anywhere}
  `;
  function selectionInside(root){const s=window.getSelection();return s&&!s.isCollapsed&&(root.contains(s.anchorNode)||root.contains(s.focusNode));}
  function observeSize(s){
    // Only a live, compact preview depends on header height. Completed and
    // expanded blocks shouldn't each get a resize callback on keyboard open.
    const previous=observed.get(s.root);
    const next=s.mode==='preview'?s.header:null;
    if(previous===next||(!previous&&!next))return;
    if(previous)resizeObserver?.unobserve(previous);
    if(next){observed.set(s.root,next);resizeObserver?.observe(next);}
    else observed.delete(s.root);
    s.height=null;
  }
  function paint(s){
    const {root,header,label}=s;
    observeSize(s);
    if(!label.isConnected)header.append(label);
    if(root.getAttribute('data-shell-reasoning-state')!==s.mode)root.setAttribute('data-shell-reasoning-state',s.mode);
    root.toggleAttribute('data-shell-reasoning-active',s.active);
    const time=s.seconds==null?'':` ${s.seconds} s`;
    const text=s.active?'正在思考'+time:(s.stopped?'思考已停止':'思考完成')+time;
    if(label.textContent!==text)label.textContent=text;
    const expanded=s.mode==='expanded';
    const aria=text+'，'+(expanded?'收起思考':'展开完整思考');
    if(header.getAttribute('role')!=='button')header.setAttribute('role','button');
    if(header.getAttribute('tabindex')!=='0')header.setAttribute('tabindex','0');
    if(header.getAttribute('aria-expanded')!==String(expanded))header.setAttribute('aria-expanded',String(expanded));
    if(header.getAttribute('aria-label')!==aria)header.setAttribute('aria-label',aria);
    if(s.mode==='preview'&&s.height==null){
      const content=root.querySelector('.ds-think-content .ds-markdown,.ds-think-content');
      const style=getComputedStyle(content||root);
      const line=parseFloat(style.lineHeight)||parseFloat(style.fontSize)*1.6||26;
      const height=Math.ceil(header.getBoundingClientRect().height+line*6.5);
      s.height=height;root.style.setProperty('--shell-reasoning-height',height+'px');
    }
    if(s.mode==='preview'&&s.follow&&!selectionInside(root))root.scrollTop=Number.MAX_SAFE_INTEGER;
  }
  let scanAll=true;const dirtyRoots=new Set();
  function forgetRoot(root){const header=observed.get(root);if(header)resizeObserver?.unobserve(header);observed.delete(root);states.delete(root);}
  function collectRoots(node,into){
    if(node.nodeType!==1)return;
    if(node.matches('._74c0879'))into.add(node);
    node.querySelectorAll('._74c0879').forEach(root=>into.add(root));
  }
  function scan(){
    queued=false;const roots=scanAll?document.querySelectorAll('._74c0879'):[...dirtyRoots];scanAll=false;dirtyRoots.clear();
    for(const root of roots){if(!root.isConnected){forgetRoot(root);continue;}
      const header=root.querySelector(':scope > ._245c867');
      const nativeTitle=header?.querySelector('._4d41763');
      if(!nativeTitle||!root.querySelector('.ds-think-content')&&!states.has(root))continue;
      const text=nativeTitle.textContent.trim();
      const stopped=/停止|中断|取消|stopped|interrupted|cancelled/i.test(text);
      const done=stopped||/已.*思考|思考完成|thought|finished|completed/i.test(text);
      const active=!done&&/正在思考|思考中|thinking|reasoning/i.test(text);
      if(!active&&!done)continue;
      const compact=['claude','chatgpt'].includes(document.documentElement.getAttribute('data-shell-beauty'));
      let s=states.get(root);
      if(!s||s.header!==header){
        s={root,header,label:header.querySelector('[data-shell-reasoning-label]')||document.createElement('span'),active,stopped,compact,mode:active&&!compact?'preview':'collapsed',started:active?performance.now():null,seconds:null,follow:true,inputUntil:0,touchY:null};
        s.label.setAttribute('data-shell-reasoning-label','');states.set(root,s);
        const toggle=event=>{
          if(event.type==='keydown'&&event.key!=='Enter'&&event.key!==' ')return;
          if(selectionInside(root))return;
          event.preventDefault();event.stopImmediatePropagation();
          s.mode=s.mode==='expanded'?(s.active&&!s.compact?'preview':'collapsed'):'expanded';s.follow=true;
          root.scrollTop=0;paint(s);
        };
        header.addEventListener('click',toggle,true);header.addEventListener('keydown',toggle,true);
        // A renderer/layout-driven scroll is not a request to stop following.
        // Only actual pointer, touch, wheel or navigation-key input may pause it.
        const input=event=>{if(event.isTrusted)s.inputUntil=performance.now()+1200;};
        root.addEventListener('pointerdown',input,{passive:true});
        root.addEventListener('wheel',event=>{if(event.ctrlKey)return;input(event);if(event.isTrusted&&event.deltaY<0)s.follow=false;},{passive:true});
        root.addEventListener('touchstart',event=>{input(event);s.touchY=event.touches[0]?.clientY??null;},{passive:true});
        root.addEventListener('touchmove',event=>{input(event);const y=event.touches[0]?.clientY;if(event.isTrusted&&s.touchY!=null&&y>s.touchY+1)s.follow=false;s.touchY=y??null;},{passive:true});
        root.addEventListener('keydown',event=>{if(['ArrowUp','ArrowDown','PageUp','PageDown','Home','End',' '].includes(event.key)){input(event);if(event.isTrusted&&['ArrowUp','PageUp','Home'].includes(event.key))s.follow=false;}});
        root.addEventListener('scroll',()=>{if(s.mode==='preview'&&performance.now()<s.inputUntil)s.follow=root.scrollHeight-root.clientHeight-root.scrollTop<16;},{passive:true});
      }
      if(s.active&&!active){s.mode='collapsed';root.scrollTop=0;}
      if(!s.active&&active){s.mode=compact?'collapsed':'preview';s.started=performance.now();s.follow=true;s.seconds=null;}
      if(s.compact!==compact){s.compact=compact;if(active&&s.mode!=='expanded')s.mode=compact?'collapsed':'preview';}
      s.active=active;s.stopped=stopped;
      const duration=text.match(/(\d+(?:\.\d+)?)\s*(?:秒|seconds?\b|s\b)/i);
      if(duration)s.seconds=Number(duration[1]);
      else if(!active&&s.started!=null&&s.seconds==null)s.seconds=Math.max(0,Math.round((performance.now()-s.started)/1000));
      paint(s);
    }
  }
  function schedule(target=null){if(target?.matches?.('._74c0879'))dirtyRoots.add(target);else scanAll=true;if(!queued){queued=true;requestAnimationFrame(scan);}}
  function onMutations(records){
    const roots=new Set();
    for(const record of records){
      if(record.type==='attributes'){const root=record.target.matches?.('._74c0879')?record.target:record.target.closest?.('._74c0879');if(root)roots.add(root);continue;}
      const target=record.target.nodeType===1?record.target:record.target.parentElement;
      const owner=target?.closest?.('._74c0879');if(owner)roots.add(owner);
      for(const node of record.addedNodes)collectRoots(node,roots);
      for(const node of record.removedNodes){const removed=new Set();collectRoots(node,removed);for(const root of removed)if(!root.isConnected)forgetRoot(root);}
    }
    roots.forEach(root=>schedule(root));
  }
  function start(){
    const style=document.createElement('style');style.id='shell-reasoning-view-style';style.textContent=css;(document.head||document.documentElement).append(style);
    new MutationObserver(onMutations).observe(document.body,{childList:true,characterData:true,subtree:true,attributes:true,attributeFilter:['class']});
    new MutationObserver(schedule).observe(document.documentElement,{attributes:true,attributeFilter:['data-shell-beauty']});
    window.addEventListener('resize',()=>{
      for(const root of observed.keys()){
        const state=states.get(root);
        if(state){state.height=null;schedule(root);}
      }
    });
    // Resume auto-follow only for previews that actually lost a selection.
    // Input caret changes must not scan all historical reasoning blocks.
    let selected=new Set();
    document.addEventListener('selectionchange',()=>{
      const selection=window.getSelection();
      if(!selected.size&&(!selection||selection.isCollapsed))return;
      const next=new Set();
      if(selection&&!selection.isCollapsed)for(const node of [selection.anchorNode,selection.focusNode]){
        const owner=(node?.nodeType===1?node:node?.parentElement)?.closest?.('._74c0879');
        if(owner)next.add(owner);
      }
      for(const owner of selected)if(!next.has(owner)&&owner.isConnected)schedule(owner);
      selected=next;
    });
    schedule();
  }
  if(document.body)start();else document.addEventListener('DOMContentLoaded',start,{once:true});
})();
