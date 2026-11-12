const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const {test,after}=require('node:test');
const source=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/beauty-bootstrap.js'),'utf8');
const functions=source.slice(source.indexOf('    function clearComposer(){'),source.indexOf('    const svg=body=>'));
const observations=[];
function element(){
 const attrs=new Map(),styles=new Map(),listeners=new Map();
 return {listeners,textContent:'',
  style:{setProperty:(k,v)=>styles.set(k,String(v)),getPropertyValue:k=>styles.get(k)||'',removeProperty:k=>styles.delete(k)},
  getAttribute:k=>attrs.get(k)??null,hasAttribute:k=>attrs.has(k),setAttribute:(k,v)=>attrs.set(k,String(v)),removeAttribute:k=>attrs.delete(k),
  toggleAttribute(k,on){if(on)attrs.set(k,'');else attrs.delete(k);},
  addEventListener(k,fn){if(!listeners.has(k))listeners.set(k,new Set());listeners.get(k).add(fn);},
  removeEventListener(k,fn){listeners.get(k)?.delete(fn);},closest(){return null;}
 };
}
function fixture({bottom=950,height=600,offsetTop=0,innerHeight=1000,scale=1,focused=true}={}){
 const state={bottom},timers=new Map();let timerId=0;
 const tools=['深度思考','智能搜索'].map(text=>{const el=element();el.textContent=text;el.closest=selector=>selector==='.ds-toggle-button'?el:null;return el;});
 const card=element(),box=element(),input={placeholder:'给 DeepSeek 发送消息 '};
 card.matches=selector=>selector==='._77cefa5';
 card.getBoundingClientRect=()=>({bottom:state.bottom-(parseFloat(card.style.getPropertyValue('--shell-claude-keyboard-offset'))||0)});
 box.parentElement=card;box.querySelectorAll=()=>tools;box.contains=el=>el===input||tools.includes(el);
 input.parentElement={parentElement:box};
 const viewport={height,offsetTop,scale};
 const document={activeElement:focused?input:null,querySelector:()=>input};
 const context={mode:'claude',document,window:{visualViewport:viewport},innerHeight,innerWidth:390,schedule(){},
  setTimeout(fn){const id=++timerId;timers.set(id,fn);return id;},clearTimeout:id=>timers.delete(id),requestAnimationFrame:fn=>{fn();return 1;}};
 vm.runInNewContext('let composer=null,editing=false,keyboardOpen=false,viewportHeight=1000,viewportWidth=390;\n'+functions+'\nthis.api={decorateComposer,focusComposer,blurComposer,resizeComposer,clearComposer};',context);
 const apply=()=>context.api.decorateComposer(),offset=()=>parseFloat(card.style.getPropertyValue('--shell-claude-keyboard-offset'))||0;
 const finishTimers=()=>{for(const[id,fn]of [...timers]){timers.delete(id);fn();}};
 const event=(type,target=tools[0],key)=>{const e={type,target,key,defaultPrevented:false,stopped:false,preventDefault(){this.defaultPrevented=true;},stopImmediatePropagation(){this.stopped=true;}};for(const fn of box.listeners.get(type)||[])fn(e);return e;};
 const observe=(name,hypothesisId)=>observations.push({name,hypothesisId,naturalBottom:state.bottom,visibleBottom:viewport.height+viewport.offsetTop,offset:offset(),actualBottom:card.getBoundingClientRect().bottom});
 return {state,card,box,input,tools,viewport,document,context,apply,offset,finishTimers,event,observe};
}
test('new conversation already above the keyboard is not lifted again',()=>{
 const f=fixture({bottom:540});f.apply();f.observe('new-chat-already-visible','H1');assert.equal(f.offset(),0);assert.equal(f.card.getBoundingClientRect().bottom,540);
});
test('only the actual hidden portion is moved above the keyboard',()=>{
 const f=fixture();f.apply();f.observe('history-overlaid-keyboard','H1,H2');assert.equal(f.offset(),350);assert.equal(f.card.getBoundingClientRect().bottom,600);
});
test('repeated renders do not accumulate or alternate the offset',()=>{
 const f=fixture();for(let i=0;i<6;i++){f.apply();assert.equal(f.offset(),350);}f.observe('repeated-render','H2');
});
test('the native page catching up removes the previous compensation',()=>{
 const f=fixture();f.apply();f.state.bottom=570;f.apply();f.observe('native-layout-catches-up','H2');assert.equal(f.offset(),0);assert.equal(f.card.getBoundingClientRect().bottom,570);
});
test('native viewport resizing needs no extra shift',()=>{
 const f=fixture({bottom:570,height:600,innerHeight:600});f.apply();assert.equal(f.offset(),0);
});
test('keyboard dismissal clears the offset even when the editor retains focus',()=>{
 const f=fixture();f.apply();f.viewport.height=1000;f.context.api.resizeComposer();f.apply();assert.equal(f.offset(),0);
});
test('visual viewport panning is included in the visible bottom',()=>{
 const f=fixture({offsetTop:200});f.apply();assert.equal(f.offset(),150);assert.equal(f.card.getBoundingClientRect().bottom,800);
});
test('browser chrome, pinch zoom and loss of focus do not lift the card',()=>{
 for(const options of [{height:950},{scale:1.5},{focused:false}]){const f=fixture(options);f.apply();assert.equal(f.offset(),0);}
});
test('tools reject click and keyboard activation throughout expansion',()=>{
 const f=fixture({height:1000,focused:false});f.apply();f.document.activeElement=f.input;f.context.api.focusComposer({target:f.input});f.apply();
 observations.push({name:'expanding-tools',hypothesisId:'H3',locked:f.box.hasAttribute('data-shell-claude-moving')});
 assert(f.box.hasAttribute('data-shell-claude-moving'));
 for(const [type,key]of [['click'],['keydown','Enter'],['keydown',' ']]){const e=f.event(type,f.tools[0],key);assert(e.defaultPrevented);assert(e.stopped);}
 assert(!f.event('keydown',f.tools[0],'Tab').defaultPrevented);
 assert(!f.event('click',f.input).defaultPrevented);
 f.finishTimers();assert(!f.box.hasAttribute('data-shell-claude-moving'));assert(!f.event('click').defaultPrevented);
});
test('tools unlock when the composer transition ends and lock again on collapse',()=>{
 const f=fixture({height:1000});f.apply();f.event('transitionend',f.box);assert(f.box.hasAttribute('data-shell-claude-moving'));
 const transition={type:'transitionend',target:f.box,propertyName:'padding-bottom'};for(const fn of f.box.listeners.get('transitionend')||[])fn(transition);
 assert(!f.box.hasAttribute('data-shell-claude-moving'));assert(!f.event('click').defaultPrevented);
 f.document.activeElement=null;f.context.api.blurComposer();f.apply();assert(f.box.hasAttribute('data-shell-claude-moving'));assert(f.event('click').defaultPrevented);
 f.finishTimers();assert(!f.event('click').defaultPrevented);
});
test('rapid expansion reversals keep both tools locked and settled renders do not relock',()=>{
 const f=fixture({height:1000});f.apply();
 for(let i=0;i<4;i++){
  f.document.activeElement=i%2?f.input:null;
  if(i%2)f.context.api.focusComposer({target:f.input});else f.context.api.blurComposer();
  f.apply();assert(f.box.hasAttribute('data-shell-claude-moving'));
  for(const tool of f.tools)assert(f.event('click',tool).defaultPrevented);
 }
 f.finishTimers();f.apply();assert(!f.box.hasAttribute('data-shell-claude-moving'));
 for(const tool of f.tools)assert(!f.event('click',tool).defaultPrevented);
});

test('motion completion preserves the native unavailable-search state',()=>{
 const f=fixture({height:1000});f.tools[1].setAttribute('aria-disabled','true');f.apply();f.finishTimers();
 assert.equal(f.tools[1].getAttribute('aria-disabled'),'true');
 f.context.api.clearComposer();assert.equal(f.tools[1].getAttribute('aria-disabled'),'true');
});

test('clearing the composer removes pending locks, listeners and offsets',()=>{
 const f=fixture();f.apply();f.context.api.clearComposer();f.finishTimers();assert.equal(f.offset(),0);assert(!f.box.hasAttribute('data-shell-claude-moving'));assert([...f.box.listeners.values()].every(list=>list.size===0));
});
after(async()=>{
 if(process.env.SHELL_DEBUG_SESSION)await fetch('http://localhost:8787/log',{method:'POST',signal:AbortSignal.timeout(1000),body:JSON.stringify({sessionId:process.env.SHELL_DEBUG_SESSION,msg:'composer-geometry-and-motion',hypothesisId:'H1,H2,H3',data:{runId:process.env.SHELL_DEBUG_RUN||'',observations}})}).catch(()=>{});
});
