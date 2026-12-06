const assert=require('assert'),fs=require('fs'),vm=require('vm'),path=require('path');
const P=require('../stable-src-1.1.9/assets/protocol.js');
async function run(mode,data,shouldSave,disconnected=false,readFailed=false){
 const writes=[],notices=[];
 const location={origin:mode==='official'?'https://chat.deepseek.com':'https://appassets.androidplatform.net',hostname:mode==='official'?'chat.deepseek.com':'appassets.androidplatform.net'};
 const disconnectMessage='聊天页面与 App 的连接已断开。先复制当前内容，再点悬浮球里的「刷新页面」。菜单打不开或刷新无效时，从手机最近任务划掉 DeepSeek Shell，再点图标打开。';
 const host={load:async()=>{if(disconnected)throw Error(disconnectMessage);if(readFailed)throw Error('fixture read failure');return {data};},save:async d=>{writes.push(d);},notice:m=>disconnected?false:notices.push(m)};
 const window={ShellProtocol:P,ShellHost:host,ShellNative:{connected:!disconnected},fetch:async()=>{throw Error('Network forbidden in fixture');},XMLHttpRequest:class{},addEventListener(){}};
 window.window=window;
 const readyListeners=[],elements=[];
 const document={readyState:'loading',head:{append(){}},addEventListener(name,fn){if(name==='DOMContentLoaded')readyListeners.push(fn);},
  getElementById(id){return elements.find(el=>el.id===id)||null;},createElement(){return {style:{},setAttribute(){}};}};
 const context={window,location,document,console,TextEncoder,TextDecoder,URL,Headers,Response,Request,ReadableStream,AbortController,EventTarget,Event,ProgressEvent:Event,
  setTimeout(){return 1;},clearTimeout(){},setInterval(){return 1;},clearInterval(){},requestAnimationFrame(){},MutationObserver:class{observe(){}}};
 context.self=window;
 context.navigator={userAgent:'Shell local regression'};
 context.crypto=require('crypto').webcrypto;
 context.XMLHttpRequest=window.XMLHttpRequest;
 context.fetch=window.fetch;
 context.Blob=Blob;
 context.performance=performance;
 const validateApiSettings=payload=>{
  const envelope=payload.data,data=envelope?.biz_data;
  assert.equal(payload.code,0);assert.equal(envelope?.biz_code,0);assert.equal(data?.version,2);
  const entries=data?.settings;
  assert(entries&&Object.values(entries).every(entry=>entry&&typeof entry.id==='number'&&Object.hasOwn(entry,'value')),
   'official renderer discards settings entries without numeric ids');
  const models=entries.model_configs.value;
  const model=models.find(item=>item.model_type==='default');
  assert.equal(model?.think_feature,true,'API renderer must keep its original thinking control');
  assert.equal(model?.search_feature,true,'API renderer must keep its original search control; the capability guard handles unavailable connections');
  assert(model?.file_feature,'API renderer treats file_feature as the upload capability gate');
  assert.equal(model.file_feature.max_input_file_count,Number.MAX_SAFE_INTEGER,'API renderer must not impose an attachment count cap');
  assert.equal(model.file_feature.max_upload_file_size,0x6400000,'keep the renderer 100 MiB fallback upload-size limit');
  assert.equal(model.file_feature.token_limit,61440,'keep the renderer default token limit when enabling file support');
  assert.equal(model.file_feature.token_limit_with_thinking,61440,'keep the renderer default thinking token limit when enabling file support');
  const rendererFileLimit=model?.file_feature?{maxCount:model.file_feature.max_input_file_count,maxSizeMB:model.file_feature.max_upload_file_size/1024/1024}:{maxCount:50,maxSizeMB:0x6400000/1024/1024};
  assert.equal(rendererFileLimit.maxCount,Number.MAX_SAFE_INTEGER,'renderer must not silently fall back to 50 attachments');
  const modelConfig=models.find(item=>item.model_type==='default');
  assert.equal(modelConfig.regenerate_quota,Number.MAX_SAFE_INTEGER,'API renderer regeneration quota must not impose a practical cap');
  assert.equal(modelConfig.edit_quota,Number.MAX_SAFE_INTEGER,'API renderer edit quota must not impose a practical cap');
  for(const quota of [modelConfig.regenerate_quota,modelConfig.edit_quota]){
   for(let siblings=0;siblings<=1000;siblings++)assert(Math.max(0,siblings-1)<quota,'retry/edit quota exhausted at sibling count '+siblings);
  }
 };
 let source=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/',mode==='official'?'official.js':'adapter.js'),'utf8');
 // Test-only closure probe; no instrumentation is written into product assets.
 source=source.replace(/\}\)\(\);\s*$/,mode==='official'?'window.__probe={ready,save:persist};})();':'window.__probe={ready,save};})();');
 vm.createContext(context);vm.runInContext(source,context);assert.ok(window.__probe);
 await window.__probe.ready;
 if(disconnected){
  document.body={append:el=>elements.push(el)};
  for(const listener of readyListeners)listener();
  assert(elements.some(el=>el.textContent===disconnectMessage),'early disconnect remains visible after the body is ready');
 }
 if(readFailed)assert(notices.some(text=>text.includes('原数据未被覆盖')&&text.includes('悬浮球')&&text.includes('刷新页面')));
 if(mode==='api'){
  const response=await window.fetch(location.origin+'/api/v0/client/settings');
  validateApiSettings(await response.json());
  const xhr=new window.XMLHttpRequest();
  const xhrPayload=await new Promise((resolve,reject)=>{
   xhr.open('GET',location.origin+'/api/v0/client/settings');xhr.responseType='json';
   xhr.onload=()=>resolve(xhr.response);xhr.onerror=()=>reject(Error('settings XHR failed'));xhr.send();
  });
  validateApiSettings(xhrPayload);
 }
 if(shouldSave){await window.__probe.save();assert.strictEqual(writes.length,1);assert.strictEqual(writes[0].schema,1);assert.strictEqual(notices.length,0);}
 else{await assert.rejects(window.__probe.save(),/保护状态/);assert.strictEqual(writes.length,0);}
}
async function main(){
 for(const mode of ['api','official']){
  for(const value of [null,{}, {schema:1}, {schema:1,sessions:{}}, {schema:1,records:{}}])await run(mode,value,true);
  for(const value of [{schema:99},{unknown:'preserve this'},{schema:1,sessions:[]},'bad'])await run(mode,value,false);
  await run(mode,null,false,true);
  await run(mode,null,false,false,true);
 }
 console.log('API adapter contract: empty stores, unrestricted model quotas and attachment count settings validated');
}
main().catch(error=>{console.error(error);process.exitCode=1;});
