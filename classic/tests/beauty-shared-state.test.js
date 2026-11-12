const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const source=fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/beauty-bootstrap.js'),'utf8');
const KEY='dsc_companion_settings:v1';
function renderer(shared,initial={},loading=false){
 const values=new Map([[KEY,JSON.stringify(initial)]]),attrs=new Map(),listeners={},frames=[],writes=[];
 const node=()=>({style:{setProperty(){},removeProperty(){}},append(){},setAttribute(){},getAttribute(){return null;},removeAttribute(){},hasAttribute(){return false;}});
 const root={...node(),setAttribute:(k,v)=>attrs.set(k,v),removeAttribute:k=>attrs.delete(k)};
 const document={documentElement:root,head:node(),body:null,readyState:loading?'loading':'complete',activeElement:null,
  createElement:node,querySelector:()=>null,querySelectorAll:()=>[],addEventListener:(name,fn)=>listeners[name]=fn,removeEventListener(){}};
 const host={getBeautyMode:async()=>shared.read(),setBeautyMode:async state=>{writes.push(state);shared.write(state);return state;}};
 const window={addEventListener(){},removeEventListener(){}};if(!loading)window.ShellHost=host;
 const context=vm.createContext({window,document,localStorage:{getItem:k=>values.get(k),setItem:(k,v)=>values.set(k,v)},
  innerHeight:844,innerWidth:390,requestAnimationFrame:fn=>(frames.push(fn),frames.length),cancelAnimationFrame(){},setTimeout,clearTimeout});
 vm.runInContext(source,context);const api=window.__dscCompanionInstall({cssText:''});
 return {api,attrs,writes,values,host,window,listeners,flush:()=>{while(frames.length)frames.shift()();}};
}
(async()=>{
 let state={configured:false};const shared={read:()=>state,write:value=>state={...value,configured:true}};
 const website=renderer(shared,{beautyMode:'claude',messageBeautyVersion:3,bubbleColors:{user:'#aabbcc'}});
 await new Promise(setImmediate);website.flush();assert.equal(state.mode,'claude');
 const api=renderer(shared,{},true);assert.equal(api.attrs.get('data-shell-beauty'),undefined);
 api.window.ShellHost=api.host;api.listeners.DOMContentLoaded();await new Promise(setImmediate);api.flush();
 assert.equal(api.attrs.get('data-shell-beauty'),'claude');assert.equal(api.api.getState().bubbleColors.user,'#aabbcc');
 api.api.setBeautyMode('chatgpt');api.flush();assert.equal(state.mode,'chatgpt');
 const backToWebsite=renderer(shared,{beautyMode:'claude'});await new Promise(setImmediate);backToWebsite.flush();assert.equal(backToWebsite.attrs.get('data-shell-beauty'),'chatgpt');
 api.api.setBeautyMode('');const cleared=renderer(shared,{beautyMode:'claude'});await new Promise(setImmediate);cleared.flush();assert.equal(cleared.attrs.get('data-shell-beauty'),undefined,'explicit default must beat stale origin preferences');
 let resolve;const slow=renderer({read:()=>new Promise(done=>resolve=done),write(){}});slow.api.setBeautyMode('wechat');resolve({configured:true,mode:'claude'});await new Promise(setImmediate);slow.flush();assert.equal(slow.attrs.get('data-shell-beauty'),'wechat','late initial read must not overwrite a new selection');
 const standalone=renderer({read:()=>({configured:false}),write(){}},{beautyMode:'claude'});delete standalone.window.ShellHost;standalone.api.setBeautyMode('chatgpt');standalone.flush();assert.equal(standalone.attrs.get('data-shell-beauty'),'chatgpt');
 console.log('Beauty shared state: website/API switch, delayed bridge, colour migration, explicit reset and late-read race passed');
})().catch(error=>{console.error(error);process.exitCode=1;});
