/* Shell message presentation. Decorates the renderer's DOM; never proxies sending. */
(()=>{
  'use strict';
  if(window.__dscCompanionInstall)return;
  const KEY='dsc_companion_settings:v1',modes=['douyin','wechat','qq','post','ios_sms','claude','chatgpt'];
  const labels={douyin:'抖音',wechat:'微信',qq:'QQ',post:'帖子',ios_sms:'浅色短信',claude:'Claude 风格',chatgpt:'ChatGPT 风格'};
  const root=document.documentElement;
  window.__dscCompanionInstall=config=>{
    if(window.__shellMessageBeautyApi)return window.__shellMessageBeautyApi;
    let saved={};try{saved=JSON.parse(localStorage.getItem(KEY)||'{}')||{};}catch{}
    const profiles={};for(const m of modes)profiles[m]={assistantName:'DeepSeek',userName:'我',...saved.beautyProfiles?.[m]};
    const runtime={beautyAvatarUrls:{}};window.__dscCompanionRuntime=runtime;
    let mode=saved.beautyMode==='dark_sms'?'ios_sms':modes.includes(saved.beautyMode)?saved.beautyMode:saved.linkedMode?'douyin':saved.iosSmsMode?'ios_sms':'';
    let colors={assistant:saved.bubbleColors?.assistant||'',user:saved.bubbleColors?.user||''};
    if(!saved.messageBeautyVersion){if(colors.assistant==='#f1f6ff')colors.assistant='';if(colors.user==='#dce8ff')colors.user='';}
    let frame=0,panel,observer,active=true,composer=null,editing=false,keyboardOpen=false,stateRevision=0;
    let viewportHeight=window.visualViewport?.height||innerHeight,viewportWidth=innerWidth;
    const marked=new Map(),icons=new Set(),toolbars=new Set();
    let chatgptCharStates=new WeakMap();const activeChatgptChars=new Set();
    const graphemeSegmenter=typeof Intl.Segmenter==='function'?new Intl.Segmenter(undefined,{granularity:'grapheme'}):null;
    const splitCharacters=text=>graphemeSegmenter?Array.from(graphemeSegmenter.segment(text),part=>part.segment):Array.from(text);
    const claudeThinkingStates=new Map(),reducedMotionQuery=window.matchMedia?.('(prefers-reduced-motion: reduce)');
    function clearComposer(){
      if(!composer)return;
      clearTimeout(composer.motionTimer);composer.box.removeAttribute('data-shell-claude-moving');
      composer.box.removeEventListener('transitionend',finishComposerMotion);composer.box.removeEventListener('click',guardComposerTool,true);composer.box.removeEventListener('keydown',guardComposerTool,true);
      composer.box.removeAttribute('data-shell-claude-composer');composer.box.removeAttribute('data-shell-claude-expanded');
      composer.card.removeAttribute('data-shell-claude-card');composer.card.style.removeProperty('--shell-claude-keyboard-offset');composer.input.placeholder=composer.placeholder;
      for(const [button,attrs]of composer.tools)for(const [name,value]of attrs)value==null?button.removeAttribute(name):button.setAttribute(name,value);
      composer=null;editing=false;
    }
    function finishComposerMotion(event){
      if(!composer||event&&(event.target!==composer.box||event.propertyName!=='padding-bottom'))return;
      clearTimeout(composer.motionTimer);composer.box.removeAttribute('data-shell-claude-moving');
    }
    function guardComposerTool(event){
      if(!composer?.box.hasAttribute('data-shell-claude-moving')||!event.target.closest?.('.ds-toggle-button'))return;
      if(event.type==='keydown'&&event.key!=='Enter'&&event.key!==' ')return;
      event.preventDefault();event.stopImmediatePropagation();
    }
    function decorateComposer(){
      const input=mode==='claude'?document.querySelector('._020ab5b > ._24fad49 > textarea'):null;
      if(composer&&composer.input!==input)clearComposer();
      if(!input)return;
      const box=input.parentElement.parentElement,card=box.parentElement;
      if(!card.matches('._77cefa5')||box.querySelectorAll('.ec4f5d61 .ds-toggle-button').length!==2)return;
      if(!composer){
        composer={box,card,input,placeholder:input.placeholder,tools:new Map()};editing=document.activeElement===input;
        box.addEventListener('transitionend',finishComposerMotion);box.addEventListener('click',guardComposerTool,true);box.addEventListener('keydown',guardComposerTool,true);
      }
      box.setAttribute('data-shell-claude-composer','');card.setAttribute('data-shell-claude-card','');
      if(box.hasAttribute('data-shell-claude-expanded')!==editing){
        box.setAttribute('data-shell-claude-moving','');clearTimeout(composer.motionTimer);composer.motionTimer=setTimeout(finishComposerMotion,320);
      }
      box.toggleAttribute('data-shell-claude-expanded',editing);
      input.placeholder='输入内容';
      const viewport=window.visualViewport;
      const inset=viewport&&Math.abs(viewport.scale-1)<.05&&document.activeElement===input?Math.max(0,innerHeight-viewport.height-viewport.offsetTop):0;
      const previous=parseFloat(card.style.getPropertyValue('--shell-claude-keyboard-offset'))||0;
      const offset=inset>100?Math.max(0,card.getBoundingClientRect().bottom+previous-viewport.height-viewport.offsetTop):0;
      card.style.setProperty('--shell-claude-keyboard-offset',offset+'px');
      for(const button of box.querySelectorAll('.ds-toggle-button')){
        if(!composer.tools.has(button))composer.tools.set(button,['role','aria-label','title','data-shell-claude-tool-label'].map(name=>[name,button.getAttribute(name)]));
        button.setAttribute('data-shell-claude-tool-label',/搜索/.test(button.textContent)?'网络搜索':'深度思考');
        if(!button.hasAttribute('role'))button.setAttribute('role','button');
        if(!button.hasAttribute('aria-label'))button.setAttribute('aria-label',button.textContent.trim());
        if(!button.title)button.title=button.textContent.trim();
      }
    }
    function scheduleComposer(){schedule('composer');}
    function focusComposer(event){
      if(event.target===composer?.input){editing=true;scheduleComposer();}
    }
    function blurComposer(){
      requestAnimationFrame(()=>{if(composer&&!composer.box.contains(document.activeElement)){editing=false;scheduleComposer();}});
    }
    function resizeComposer(){
      const viewport=window.visualViewport;if(viewport&&Math.abs(viewport.scale-1)>.05)return;
      const height=viewport?.height||innerHeight;
      if(viewportWidth!==innerWidth){viewportWidth=innerWidth;viewportHeight=height;keyboardOpen=false;}
      else if(viewportHeight-height>100){keyboardOpen=true;if(document.activeElement===composer?.input)editing=true;}
      else if(keyboardOpen){keyboardOpen=false;editing=false;}
      viewportHeight=Math.max(viewportHeight,height);if(mode==='claude')scheduleComposer();
    }
    const svg=body=>'url("data:image/svg+xml,'+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="black" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">'+body+'</svg>')+'")';
    const actionIcons=[
      ['M6.14929 4.02032','copy',svg('<rect x="8" y="8" width="12" height="12" rx="3"/><path d="M16 8V6a3 3 0 0 0-3-3H6a3 3 0 0 0-3 3v7a3 3 0 0 0 3 3h2"/>')],
      ['M7.92136 0.349152','retry',svg('<path d="M20 10a8 8 0 1 0 .1 4M20 4v6h-6"/>')],
      ['M8.27868 0.811572','like',svg('<path d="M7 10v11H4a1 1 0 0 1-1-1v-9a1 1 0 0 1 1-1h3l5-7c1-1 3 0 2.5 2L13 10h5a3 3 0 0 1 3 3l-2 6a3 3 0 0 1-3 2H7"/>')],
      ['M7.72451 15.1086','dislike',svg('<g transform="rotate(180 12 12)"><path d="M7 10v11H4a1 1 0 0 1-1-1v-9a1 1 0 0 1 1-1h3l5-7c1-1 3 0 2.5 2L13 10h5a3 3 0 0 1 3 3l-2 6a3 3 0 0 1-3 2H7"/></g>')],
      ['M7.95889 1.52285','share',svg('<path d="M12 16V3m-5 5 5-5 5 5M5 13v6a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-6"/>')],
      ['M8.3125 0.980206','send',svg('<path d="m21 3-7 18-4-7-7-4 18-7ZM10 14 21 3"/>')]
    ];
    const virtualRow='[data-virtual-list-item-key]',bubbles='.fbb737a4,.ds-assistant-message-main-content';
    const dirtyRows=new Set();
    let fullRefresh=false,composerDirty=false;
    function* elements(scopes,selector){
      if(!scopes){yield* document.querySelectorAll(selector);return;}
      for(const el of scopes)if(el.isConnected){
        if(el.matches(selector))yield el;
        yield* el.querySelectorAll(selector);
      }
    }
    const composerSelector='[data-shell-composer-compact]';
    function obsolete(el,seen,scopes){
      if(!el.isConnected)return true;
      if(seen.has(el))return false;
      if(!scopes)return true;
      const owner=el.closest(virtualRow+','+composerSelector);
      return scopes.has(owner)||(!owner&&el.getAttribute('data-shell-beauty-icon')==='send');
    }
    function decorateActions(scopes){
      const seenIcons=new Set(),seenToolbars=new Set();
      if(mode==='claude'||mode==='chatgpt')for(const button of elements(scopes,'[data-virtual-list-item-key] .ds-button,[data-shell-composer-compact] .ds-button--primary.ds-button--circle')){
        const d=button.querySelector('svg path')?.getAttribute('d')||'',icon=actionIcons.find(item=>d.startsWith(item[0]));
        if(!icon||button.querySelector('.ds-cross-fade')?.children.length>1)continue;
        if(button.getAttribute('data-shell-beauty-icon')!==icon[1]){button.setAttribute('data-shell-beauty-icon',icon[1]);button.style.setProperty('--shell-beauty-icon',icon[2]);}
        seenIcons.add(button);icons.add(button);
        if(icon[1]!=='send'){const bar=button.parentElement;if(!bar.hasAttribute('data-shell-beauty-toolbar'))bar.setAttribute('data-shell-beauty-toolbar','');seenToolbars.add(bar);toolbars.add(bar);}
      }
      for(const el of icons)if(obsolete(el,seenIcons,scopes)){el.removeAttribute('data-shell-beauty-icon');el.style.removeProperty('--shell-beauty-icon');icons.delete(el);}
      for(const el of toolbars)if(obsolete(el,seenToolbars,scopes)){el.removeAttribute('data-shell-beauty-toolbar');toolbars.delete(el);}
    }
    function clearChatgptChars(){
      for(const span of activeChatgptChars)if(span.isConnected)span.replaceWith(...span.childNodes);
      activeChatgptChars.clear();chatgptCharStates=new WeakMap();
    }
    const dirtyBubbles=new WeakSet();
    function animateChatgptText(bubble){
      if(chatgptCharStates.has(bubble)&&!dirtyBubbles.delete(bubble))return;
      if(window.matchMedia?.('(prefers-reduced-motion: reduce)').matches)return;
      // Keep optional effects bounded, including highly fragmented Markdown.
      if(chatgptCharStates.get(bubble)===null)return;
      for(const span of activeChatgptChars)if(!span.isConnected)activeChatgptChars.delete(span);
      for(const span of bubble.querySelectorAll('[data-shell-chatgpt-char]'))if(splitCharacters(span.textContent).length!==1)span.replaceWith(...span.childNodes);
      const walker=document.createTreeWalker(bubble,NodeFilter.SHOW_TEXT,{acceptNode(node){
        return node.parentElement?.closest('pre,code,svg,math,button')?NodeFilter.FILTER_REJECT:NodeFilter.FILTER_ACCEPT;
      }}),nodes=[];let current='';
      while(walker.nextNode()){
        const node=walker.currentNode;
        if(nodes.length===128||current.length+node.length>4096){chatgptCharStates.set(bubble,null);return;}
        nodes.push(node);current+=node.nodeValue||'';
      }
      const previous=chatgptCharStates.get(bubble);
      if(previous===current)return;
      chatgptCharStates.set(bubble,current);
      // Animate short append-only deltas. History mounts, recycled rows and
      // Markdown rewrites must not create thousands of temporary inline spans.
      if(previous==null||current.length-previous.length>256||!current.startsWith(previous))return;
      let offset=0,stagger=0;
      for(const node of nodes){
        const text=node.nodeValue||'',start=offset;offset+=text.length;
        if(offset<=previous.length||node.parentElement?.closest('[data-shell-chatgpt-char]'))continue;
        const from=Math.max(0,previous.length-start);
        if(from&&/[\uDC00-\uDFFF\u200D\uFE0F\u0300-\u036F]/.test(text[from]))continue;
        const fragment=document.createDocumentFragment(),prefix=text.slice(0,from);
        if(prefix)fragment.append(document.createTextNode(prefix));
        for(const char of splitCharacters(text.slice(from))){
          const span=document.createElement('span');span.setAttribute('data-shell-chatgpt-char','');
          span.style.setProperty('--shell-chatgpt-char-delay',Math.min(stagger++,24)*8+'ms');span.textContent=char;
          span.addEventListener('animationend',()=>{if(span.isConnected)span.replaceWith(...span.childNodes);activeChatgptChars.delete(span);},{once:true});
          fragment.append(span);activeChatgptChars.add(span);
        }
        node.replaceWith(fragment);
      }
    }
    function setClaudeThinkingPhase(label,phase){
      label.setAttribute('data-shell-claude-thinking-phase',phase);
      if(phase==='idle')label.style.removeProperty('--shell-claude-thinking-image');
      else label.style.setProperty('--shell-claude-thinking-image','var(--shell-claude-thinking-'+phase+')');
    }
    function clearClaudeThinking(){
      for(const [label,state] of claudeThinkingStates){
        clearTimeout(state.timer);
        if(label.isConnected){label.removeAttribute('data-shell-claude-thinking-phase');label.style.removeProperty('--shell-claude-thinking-image');}
      }
      claudeThinkingStates.clear();
    }
    function startClaudeThinking(label,state){
      clearTimeout(state.timer);state.running=true;state.generation++;
      const generation=state.generation;setClaudeThinkingPhase(label,'open');
      state.timer=setTimeout(()=>{if(state.running&&state.generation===generation&&label.isConnected)setClaudeThinkingPhase(label,'loop-b');},550);
    }
    function stopClaudeThinking(label,state,animateClose){
      clearTimeout(state.timer);state.running=false;state.generation++;
      if(!animateClose){setClaudeThinkingPhase(label,'idle');return;}
      const generation=state.generation;setClaudeThinkingPhase(label,'close');
      state.timer=setTimeout(()=>{if(state.generation===generation&&!state.running&&label.isConnected)setClaudeThinkingPhase(label,'idle');},520);
    }
    function decorateClaudeThinking(scopes){
      const seen=new Set(),reduced=!!reducedMotionQuery?.matches;
      for(const label of elements(scopes,'[data-shell-reasoning-label]')){
        seen.add(label);let state=claudeThinkingStates.get(label);
        if(!state){state={running:false,generation:0,timer:0};claudeThinkingStates.set(label,state);setClaudeThinkingPhase(label,'idle');}
        const active=!!label.closest('[data-shell-reasoning-active]');
        if(active&&!reduced&&!state.running)startClaudeThinking(label,state);
        else if((!active||reduced)&&state.running)stopClaudeThinking(label,state,!active&&!reduced);
      }
      for(const [label,state] of claudeThinkingStates)if(obsolete(label,seen,scopes)){clearTimeout(state.timer);claudeThinkingStates.delete(label);}
    }
    function onReducedMotionChange(){schedule();}
    if(reducedMotionQuery?.addEventListener)reducedMotionQuery.addEventListener('change',onReducedMotionChange);
    else reducedMotionQuery?.addListener?.(onReducedMotionChange);
    const style=document.createElement('style');style.id='shell-message-beauty-style';style.textContent=config?.cssText||'';(document.head||root).append(style);
    const validColor=s=>/^#[0-9a-f]{6}$/i.test(s||'');
    function persist(){try{localStorage.setItem(KEY,JSON.stringify({...saved,messageBeautyVersion:3,beautyMode:mode,linkedMode:!!mode&&mode!=='ios_sms',iosSmsMode:mode==='ios_sms',beautyProfiles:profiles,bubbleColors:colors}));}catch{}}
    function avatar(role){return runtime.beautyAvatarUrls[mode+':'+role]||'data:image/svg+xml,'+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 96 96"><rect width="96" height="96" rx="24" fill="#e9edf5"/><g fill="none" stroke="#6e7e95" stroke-width="5" stroke-linecap="round"><circle cx="48" cy="34" r="13"/><path d="M24 75c0-30 48-30 48 0"/></g></svg>');}
    let fontStyle,fontRequest;
    function ensureFonts(){
      if(mode!=='claude'||fontRequest||fontStyle||typeof window.ShellHost?.beautyFonts!=='function')return;
      fontRequest=Promise.resolve().then(()=>window.ShellHost.beautyFonts()).then(css=>{
        if(!active||mode!=='claude'||typeof css!=='string'||!css)return;
        fontStyle=document.createElement('style');
        fontStyle.textContent=css;
        (document.head||root).append(fontStyle);
      }).catch(()=>{}).finally(()=>{fontRequest=null;});
    }
    // A data URL may be larger than all the visible messages combined.
    // Share one CSS value per role rather than parsing it for each row.
    const appliedAvatar={};
    function syncAvatars(){
      const visible=mode&&mode!=='claude'&&mode!=='chatgpt';
      for(const role of ['user','assistant']){
        const url=visible?avatar(role):'';
        if(appliedAvatar[role]===url)continue;
        const key='--shell-beauty-avatar-'+role;
        if(/^(data:image\/(?:jpeg|png|webp|svg\+xml)[;,]|https:\/\/)/i.test(url))root.style.setProperty(key,'url('+JSON.stringify(url)+')');
        else root.style.removeProperty(key);
        appliedAvatar[role]=url;
      }
    }
    function forget(row,record){
      for(const a of ['data-shell-beauty-row','data-shell-beauty-name'])row.removeAttribute(a);
      record.bubble.removeAttribute('data-shell-beauty-bubble');marked.delete(row);
    }
    function decorate(){
      frame=0;if(!active)return;
      const scopes=fullRefresh?null:new Set(dirtyRows);
      fullRefresh=false;dirtyRows.clear();
      if(!scopes){
        syncObserver();syncAvatars();ensureFonts();
        if(mode){if(root.getAttribute('data-shell-beauty')!==mode)root.setAttribute('data-shell-beauty',mode);}else root.removeAttribute('data-shell-beauty');
        for(const role of ['user','assistant']){const k='--shell-beauty-'+role;if(validColor(colors[role]))root.style.setProperty(k,colors[role]);else root.style.removeProperty(k);}
      }
      if(!scopes||composerDirty)decorateComposer();
      composerDirty=false;
      if(scopes&&!scopes.size)return;
      if(mode==='claude')decorateClaudeThinking(scopes);else if(claudeThinkingStates.size)clearClaudeThinking();
      const seen=new Set();
      if(mode)for(const bubble of elements(scopes,bubbles)){
        if(bubble.closest('form,[role="dialog"],aside,nav,[data-shell-beauty-panel],.ds-think-content,[contenteditable="true"]'))continue;
        const role=bubble.matches('.fbb737a4')?'user':'assistant';
        const row=bubble.closest('[data-message-role],[data-message-id]')||bubble.parentElement;
        if(!row||row===document.body||row.querySelector('textarea,input,[contenteditable="true"]'))continue;
        // A broad parent containing multiple messages is not a safe styling boundary.
        if(row.querySelectorAll('.fbb737a4,.ds-assistant-message-main-content').length>1)continue;
        seen.add(row);const old=marked.get(row);if(old&&old.bubble!==bubble)forget(row,old);
        if(old?.bubble!==bubble||old.role!==role)marked.set(row,{bubble,role});
        if(row.getAttribute('data-shell-beauty-row')!==role)row.setAttribute('data-shell-beauty-row',role);
        if(bubble.getAttribute('data-shell-beauty-bubble')!==role)bubble.setAttribute('data-shell-beauty-bubble',role);
        if(mode==='chatgpt'&&role==='assistant')animateChatgptText(bubble);
        const name=profiles[mode]?.[role==='user'?'userName':'assistantName']||(role==='user'?'我':'DeepSeek');
        if(row.getAttribute('data-shell-beauty-name')!==name)row.setAttribute('data-shell-beauty-name',name);
      }
      for(const [row,record] of marked)if(obsolete(row,seen,scopes))forget(row,record);
      decorateActions(scopes);
      for(const span of activeChatgptChars)if(!span.isConnected)activeChatgptChars.delete(span);
    }
    function enqueue(){if(!frame&&active)frame=requestAnimationFrame(decorate);}
    function schedule(scope){if(scope==='composer')composerDirty=true;else fullRefresh=true;enqueue();}
    function viewportScroll(){
      if(mode==='claude'&&composer&&(keyboardOpen||editing)){composerDirty=true;enqueue();}
    }
    function saveSharedState(){window.ShellHost?.setBeautyMode?.({mode,bubbleColors:colors}).catch(()=>{});}
    function loadSharedState(){
      const revision=stateRevision;
      window.ShellHost?.getBeautyMode?.().then(state=>{
        if(revision!==stateRevision||!state)return;
        if(state.configured){mode=modes.includes(state.mode)?state.mode:'';const shared=state.bubbleColors||{};colors={assistant:validColor(shared.assistant)?shared.assistant:'',user:validColor(shared.user)?shared.user:''};saved={...saved,beautyMode:mode,bubbleColors:colors};persist();schedule();if(panel)renderPanel();}
        else if(mode||colors.assistant||colors.user)saveSharedState();
      }).catch(()=>{});
    }
    function setMode(value){const next=modes.includes(value)?value:'';if(mode==='chatgpt'&&next!=='chatgpt')clearChatgptChars();if(mode==='claude'&&next!=='claude')clearClaudeThinking();mode=next;if(mode==='chatgpt')chatgptCharStates=new WeakMap();stateRevision++;persist();saveSharedState();syncObserver();schedule();if(panel)renderPanel();}
    function close(){if(!panel)return;panel.remove();panel=null;}
    function button(text,fn,cls){const b=document.createElement('button');b.type='button';b.textContent=text;if(cls)b.className=cls;b.addEventListener('click',fn);return b;}
    function renderPanel(){
      if(!panel)return;panel.replaceChildren();
      const sheet=document.createElement('section');sheet.className='shell-beauty-sheet';sheet.setAttribute('role','dialog');sheet.setAttribute('aria-modal','true');sheet.setAttribute('aria-label','聊天样式');
      const header=document.createElement('header');const back=button('',close,'shell-beauty-back');back.setAttribute('aria-label','返回聊天');
      back.innerHTML='<svg viewBox="0 0 24 24" aria-hidden="true"><path d="m14 5-7 7 7 7"/></svg>';header.append(back);const title=document.createElement('h2');title.textContent='聊天样式';header.append(title);sheet.append(header);
      const note=document.createElement('p');note.textContent='更换消息样式；Claude 风格同时调整输入区布局，保留原有工具。';sheet.append(note);
      const choices=document.createElement('div');choices.className='shell-beauty-choices';
      for(const m of ['',...modes]){const b=button(labels[m]||'默认',()=>setMode(m),'shell-beauty-choice');b.setAttribute('aria-pressed',String(mode===m));
        const preview=document.createElement('span');preview.className='shell-beauty-sample';preview.dataset.mode=m||'native';preview.setAttribute('aria-hidden','true');preview.innerHTML='<i></i><i></i>';b.prepend(preview);choices.append(b);}
      sheet.append(choices);
      for(const role of ['user','assistant']){const row=document.createElement('label');row.className='shell-beauty-color';row.append(document.createTextNode(role==='user'?'我的气泡颜色':'对方气泡颜色'));const input=document.createElement('input');input.type='color';input.value=validColor(colors[role])?colors[role]:role==='user'?'#009dff':'#ffffff';input.addEventListener('input',()=>{colors[role]=input.value;stateRevision++;persist();saveSharedState();schedule();});row.append(input);sheet.append(row);}
      sheet.append(button('恢复样式默认颜色',()=>{colors={user:'',assistant:''};stateRevision++;persist();saveSharedState();schedule();renderPanel();},'shell-beauty-reset'));
      panel.append(sheet);
    }
    function open(){if(panel)return;panel=document.createElement('div');panel.setAttribute('data-shell-beauty-panel','');panel.addEventListener('click',e=>{if(e.target===panel)close();});document.body.append(panel);renderPanel();panel.querySelector('button')?.focus({preventScroll:true});}
    const api={version:'shell-messages-3',getState:()=>({beautyMode:mode,beautyProfiles:profiles,bubbleColors:colors}),setBeautyMode:setMode,
      openSettings:open,closeSettings:close,setBeautyProfile:(m,p)=>{if(modes.includes(m)){profiles[m]={...profiles[m],...p};schedule();}},
      setConfig:value=>{if(Object.prototype.hasOwnProperty.call(value,'beautyMode'))setMode(value.beautyMode);},
      uninstall(){active=false;fontStyle?.remove();observer?.disconnect();if(frame)cancelAnimationFrame(frame);close();clearComposer();clearChatgptChars();clearClaudeThinking();if(reducedMotionQuery?.removeEventListener)reducedMotionQuery.removeEventListener('change',onReducedMotionChange);else reducedMotionQuery?.removeListener?.(onReducedMotionChange);document.removeEventListener('focusin',focusComposer);document.removeEventListener('focusout',blurComposer);document.removeEventListener('pointerdown',focusComposer);window.removeEventListener('resize',resizeComposer);window.visualViewport?.removeEventListener('resize',resizeComposer);window.visualViewport?.removeEventListener('scroll',viewportScroll);window.removeEventListener('popstate',schedule);for(const [row,record] of marked)forget(row,record);mode='';syncAvatars();decorateActions();root.removeAttribute('data-shell-beauty');for(const r of ['user','assistant'])root.style.removeProperty('--shell-beauty-'+r);style.remove();}
    };
    window.__shellMessageBeautyApi=api;
    let observingMode=null;
    function syncObserver(){
      if(!observer||!document.body)return;
      if(!active||!mode){
        if(observingMode!==null){observer.disconnect();observingMode=null;}
        return;
      }
      const next=mode==='chatgpt'?'chatgpt':'other';
      if(observingMode===next)return;
      observer.disconnect();
      observer.observe(document.body,{childList:true,characterData:mode==='chatgpt',subtree:true,
        attributes:true,attributeFilter:['data-shell-reasoning-active','data-shell-composer-compact','data-virtual-list-item-key']});
      observingMode=next;
    }
    function start(){
      observer=new MutationObserver(changes=>{
        for(const change of changes){
          const parent=change.target.nodeType===3?change.target.parentElement:change.target;
          if(!parent)continue;
          if(mode==='chatgpt'){
            if(change.attributeName==='data-virtual-list-item-key'){
              for(const node of parent.querySelectorAll('.ds-assistant-message-main-content'))chatgptCharStates.delete(node);
            }
            const bubble=parent.closest('.ds-assistant-message-main-content');
            if(bubble)dirtyBubbles.add(bubble);
            else if(change.type==='characterData')continue;
          }
          if(fullRefresh)continue;
          if(change.attributeName==='data-shell-composer-compact'){
            if(mode==='claude'||mode==='chatgpt'){composerDirty=true;dirtyRows.add(parent);}
            continue;
          }
          const row=parent.closest(virtualRow);
          if(row){dirtyRows.add(row);continue;}
          // Rebind the send/stop button without invalidating the chat list.
          const box=parent.closest(composerSelector);
          if(box&&!parent.closest(bubbles)){
            if(mode==='claude')composerDirty=true;
            if(mode==='claude'||mode==='chatgpt')dirtyRows.add(box);
            continue;
          }
          if(change.type==='childList'&&!parent.closest(bubbles)){
            for(const nodes of [change.addedNodes,change.removedNodes])for(const node of nodes){
              if(node.nodeType!==1)continue;
              if(node.matches(virtualRow)){dirtyRows.add(node);continue;}
              if(node.matches(composerSelector+',textarea')||node.querySelector('textarea')){
                composerDirty=true;
                if(mode==='claude'||mode==='chatgpt')fullRefresh=true;
              }
              if(node.matches(bubbles+',.ds-button--primary,[data-shell-reasoning-label]')||
                 node.querySelector(virtualRow+','+bubbles+',.ds-button--primary,[data-shell-reasoning-label]'))fullRefresh=true;
            }
            continue;
          }
          fullRefresh=true;
        }
        if(fullRefresh||composerDirty||dirtyRows.size)enqueue();
      });
      syncObserver();schedule();
    }
    document.addEventListener('keydown',e=>{if(e.key==='Escape'&&panel){e.preventDefault();close();}});
    document.addEventListener('focusin',focusComposer);document.addEventListener('focusout',blurComposer);document.addEventListener('pointerdown',focusComposer);
    window.addEventListener('resize',resizeComposer);window.visualViewport?.addEventListener('resize',resizeComposer);window.visualViewport?.addEventListener('scroll',viewportScroll);window.addEventListener('popstate',schedule);
    if(document.body)start();else document.addEventListener('DOMContentLoaded',start,{once:true});
    if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',loadSharedState,{once:true});else loadSharedState();
    return api;
  };
})();
