(function(){
  if(window.ShellHost || !window.ShellNative)return;
  const pending=new Map();let sequence=0;
  const structuralNotice=/^(?:key|model|endpoint|prompt|text|authorization|api[_ -]?key)(?:\s*[:=].*)?$/i;
  function safeNotice(value){
    const text=String(value??'').trim();
    return text&&!structuralNotice.test(text)?text:'';
  }
  const documentNonce=Array.from(crypto.getRandomValues(new Uint8Array(16)),b=>b.toString(16).padStart(2,'0')).join('');
  function send(action,data,callback){const id='bridge-'+documentNonce+'-'+(++sequence);const request={...data,id,action};
    if(callback){pending.set(id,{callback});try{ShellNative.postMessage(JSON.stringify(request));}catch(error){pending.delete(id);throw error;}return id;}
    return new Promise((resolve,reject)=>{const timer=setTimeout(()=>{pending.delete(id);reject(Error('本机通道超时，未重试'));},['load','web-search-consent'].includes(action)?120000:15000);pending.set(id,{resolve,reject,timer});ShellNative.postMessage(JSON.stringify(request));});
  }
  ShellNative.onmessage=e=>{let value;try{value=JSON.parse(e.data);}catch{return;}const p=pending.get(value.id);if(!p)return;
    if(p.callback){p.callback(value);if(['end','error','cancel'].includes(value.type))pending.delete(value.id);}
    else{pending.delete(value.id);clearTimeout(p.timer);value.type==='error'?p.reject(Error(value.message)):p.resolve(value);}
  };
  // A WebView reload can replace the native reply port during startup. Only
  // this read-only operation may race one replacement read; never retry writes.
  function loadConfig(){return new Promise((resolve,reject)=>{
    let settled=false,failures=0;
    const success=value=>{if(settled)return;settled=true;clearTimeout(retry);resolve(value);};
    const failure=error=>{if(++failures===2&&!settled){settled=true;reject(error);}};
    const retry=setTimeout(()=>send('load',{}).then(success,failure),4000);
    send('load',{}).then(success,failure);
  });}
  window.ShellHost={notice:(text,kind='info')=>{const safe=safeNotice(text);if(!safe)return;ShellNative.postMessage(JSON.stringify({id:'notice-'+documentNonce+'-'+(++sequence),action:'status-brief',text:safe,kind:['info','success','warning'].includes(kind)?kind:'info'}));},load:loadConfig,authorize:()=>send('authorize',{}),importAttachment:async file=>{
    if(file.size>10*1024*1024||file.size===0)throw Error('单个附件需在 1 字节到 10 MB 之间');
    const bytes=new Uint8Array(await file.arrayBuffer()),parts=[];for(let offset=0;offset<bytes.length;offset+=32768)parts.push(String.fromCharCode(...bytes.subarray(offset,offset+32768)));
    return (await send('attachment-import',{name:file.name,mime:file.type,base64:btoa(parts.join(''))})).file;
  },attachmentInfo:async files=>(await send('attachment-info',{files})).files,retryAttachment:async file=>(await send('attachment-retry',{file})).file,
  resolvePrompt:()=>send('prompt-resolve',{}),save:data=>send('save',{data}),stream:(call,messages,emit)=>send('stream',{call,messages},emit),cancel:call=>ShellNative.postMessage(JSON.stringify({id:'cancel-'+documentNonce+'-'+(++sequence),action:'cancel',call})),settings:()=>ShellNative.postMessage(JSON.stringify({id:'settings-'+documentNonce+'-'+(++sequence),action:'settings'}))};
  const local=(action,data={})=>send(action,data).then(reply=>reply.result);
  window.ShellHost.toolImage=async image_id=>JSON.parse(await local('local-tool-image',{image_id})||'{}');
  window.ShellHost.stickerImage=async sticker_id=>JSON.parse(await local('local-tool-sticker-image',{sticker_id})||'{}');
  const toolRuns=new Map();
  window.ShellHost.toolRunStart=onStop=>{let ended=false;const run=send('tool-run-start',{},event=>{if(event.type==='cancel')onStop?.();if(['cancel','end','error'].includes(event.type)){ended=true;toolRuns.delete(run);}});const finish=()=>{toolRuns.delete(run);if(ended)return Promise.resolve();ended=true;pending.delete(run);return local('tool-run-finish',{run}).catch(()=>{});};toolRuns.set(run,()=>{onStop?.();finish();});return {update:(phase,tools=[])=>ended?Promise.resolve():local('tool-run-update',{run,phase,tools}).catch(()=>{}),finish};};
  window.ShellHost.toolRunError=text=>{const run=[...toolRuns.keys()].pop(),message=String(text||'').replace(/\s+/g,' ').trim().slice(0,300);return run&&message?local('tool-run-error',{run,message}).catch(()=>{}):Promise.resolve();};
  let toolDiagnosticEnabled;
  let toolDiagnosticWrites=Promise.resolve();
  window.ShellHost.toolDiagnostic=(event,data={})=>{
    if(!toolDiagnosticEnabled)toolDiagnosticEnabled=local('tool-diagnostics-enabled').then(raw=>JSON.parse(raw||'{}').enabled===true).catch(()=>false);
    const write=async()=>{if(await toolDiagnosticEnabled)await local('tool-diagnostic',{event,data});};
    toolDiagnosticWrites=toolDiagnosticWrites.then(write,write).catch(()=>{});
    return toolDiagnosticWrites;
  };
  window.ShellHost.toolDiagnosticsFlush=()=>toolDiagnosticWrites;
  window.ShellHost.searchCapabilities=async()=>JSON.parse(await local('web-search-capability')||'{}');
  window.ShellHost.searchConsent=async()=>JSON.parse(await local('web-search-consent')||'{}');
  const webRequest=(action,data,signal)=>new Promise((resolve,reject)=>{
    let ended=false,id,timer;
    const finish=(error,value)=>{if(ended)return;ended=true;clearTimeout(timer);signal?.removeEventListener('abort',abort);if(id)pending.delete(id);error?reject(error):resolve(value);};
    const cancel=()=>{if(id)ShellNative.postMessage(JSON.stringify({id:'search-cancel-'+documentNonce+'-'+(++sequence),action:'web-search-cancel',call:id}));};
    const abort=()=>{cancel();finish(new DOMException('已停止网页搜索','AbortError'));};
    if(signal?.aborted){abort();return;}signal?.addEventListener('abort',abort,{once:true});
    timer=setTimeout(()=>{cancel();finish(Error('网页搜索超时，未自动重试'));},35000);
    try{id=send(action,data,event=>{try{if(event.type==='end')finish(null,JSON.parse(event.result||'{}'));else if(event.type==='error')finish(Error(event.message||'网页搜索失败'));else if(event.type==='cancel')finish(new DOMException('已停止网页搜索','AbortError'));}catch{finish(Error('网页搜索响应格式无效'));}});}catch(error){finish(error);}
  });
  window.ShellHost.webSearch=(query,original,signal)=>webRequest('web-search',{query,ori_question:original},signal);
  window.ShellHost.webFetch=(url,signal)=>webRequest('web-fetch',{url},signal);
  let toolConversation='',toolContextReady=Promise.resolve();
  window.ShellHost.localToolContext=conversation=>{toolConversation=conversation;toolContextReady=local('local-tool-context',{conversation}).then(raw=>{const value=JSON.parse(raw||'{}');if(value.ok!==true)throw Error(value.error||'工具对话状态未就绪');});return toolContextReady;};
  window.ShellHost.localToolRevoke=()=>local('local-tool-revoke');
  const runLocalTool=(name,args,signal,origin='',conversation='')=>new Promise((resolve,reject)=>{
    let ended=false,id,timer;
    const cancel=()=>{if(id)ShellNative.postMessage(JSON.stringify({id:'local-cancel-'+documentNonce+'-'+(++sequence),action:'local-tool-cancel',call:id}));};
    const finish=(error,value)=>{if(ended)return;ended=true;clearTimeout(timer);signal?.removeEventListener('abort',abort);if(id)pending.delete(id);error?reject(error):resolve(value);};
    const abort=()=>{cancel();finish(new DOMException('已停止本地工具；已提交给系统的操作可能已发生，不会重试','AbortError'));};
    if(signal?.aborted){abort();return;}signal?.addEventListener('abort',abort,{once:true});
    timer=setTimeout(()=>{cancel();finish(Error('本地工具等待超时，可能部分已执行，未自动重试'));},155000);
    try{id=send('local-tool-run',{name,arguments:args,origin,conversation},event=>{try{if(event.type==='end')finish(null,JSON.parse(event.result||'{}'));else if(event.type==='error')finish(Error(event.message||'本地工具未完成'));}catch{finish(Error('本地工具响应格式无效'));}});}catch(error){finish(error);}
  });
  window.ShellHost.localTool=(name,args,signal,origin='',conversation='')=>{
    if(!conversation)return runLocalTool(name,args,signal,origin,conversation);
    if(conversation!==toolConversation)return Promise.reject(Error('当前对话已改变，工具未执行'));
    return toolContextReady.then(()=>{if(signal?.aborted)throw new DOMException('工具已停止','AbortError');if(conversation!==toolConversation)throw Error('当前对话已改变，工具未执行');return runLocalTool(name,args,signal,origin,conversation);});
  };
  window.addEventListener?.('pagehide',()=>{window.ShellHost.localToolContext('').catch(()=>{});},{once:true});
  window.ShellHost.localToolCatalog=async()=>JSON.parse(await local('local-tool-catalog')||'{}');
  window.ShellHost.personaState=async()=>JSON.parse(await local('persona-state')||'{}');
  window.ShellHost.informationState=async()=>JSON.parse(await local('information-state')||'{}');
  window.ShellHost.getBeautyMode=async()=>JSON.parse(await local('beauty-mode')||'{}');
  window.ShellHost.setBeautyMode=async state=>JSON.parse(await local('beauty-mode-set',{mode:state.mode,bubbleColors:state.bubbleColors})||'{}');
  window.ShellHost.speechTts=async data=>JSON.parse(await local('speech-tts',data)||'{}');
  window.ShellHost.speechAsr=async data=>JSON.parse(await local('speech-asr',data)||'{}');
  window.ShellHost.promptTurnState=async()=>JSON.parse(await local('prompt-turn-state')||'{}');
  window.ShellHost.promptTurnComplete=async token=>JSON.parse(await local('prompt-turn-complete',{token})||'{}');
  window.ShellSkills={
    prompt:()=>local('skill-prompt'),
    list:()=>local('skill-list'),
    read:(skillId,likes)=>local('skill-read',{skillId,likes}),
  };
  const memoryJobs=new Map();
  function memorySearch(json,signal){return new Promise((resolve,reject)=>{
    let id,ended=false,timer;
    const cancel=()=>{if(id)ShellNative.postMessage(JSON.stringify({id:'memory-cancel-'+documentNonce+'-'+(++sequence),action:'memory-search-cancel',call:id}));};
    const finish=(error,value)=>{if(ended)return;ended=true;clearTimeout(timer);signal?.removeEventListener('abort',abort);if(id){pending.delete(id);memoryJobs.delete(id);}error?reject(error):resolve(value);};
    const abort=()=>{cancel();finish(new DOMException('记忆检索已取消','AbortError'));};
    if(signal?.aborted){abort();return;}signal?.addEventListener('abort',abort,{once:true});
    timer=setTimeout(()=>{cancel();finish(Error('记忆检索等待超时，未自动重试'));},260000);
    try{id=send('memory-search',{json},event=>{if(event.type==='end')finish(null,event.result||'{}');else if(event.type==='error')finish(Error(event.message||'记忆检索未完成'));});if(!ended)memoryJobs.set(id,abort);}catch(error){finish(error);}
  });}
  window.addEventListener?.('pagehide',()=>{for(const abort of [...memoryJobs.values()])abort();for(const stop of [...toolRuns.values()])stop();});
  window.ShellMemory={
    snapshot:()=>local('memory-snapshot'),
    add:value=>local('memory-add',{value}),
    addScoped:json=>local('memory-tool-add',{json}),
    search:memorySearch,
    capability:()=>local('memory-capability'),
    read:json=>local('memory-read',{json}),
    workspace:json=>local('memory-workspace',{json}),
  };
  // First-turn files must not depend on the optional page command runtime
  // having initialized before the API renderer accepts the user's message.
  window.ShellHost.seedFiles=async(conversation)=>{
    const commands=String(await window.ShellSkills.prompt()||'').trim();
    if(!commands)throw Error('SKILL 命令说明读取失败，原消息未发送');
    const snapshot=JSON.parse(await (conversation?window.ShellMemory.workspace(JSON.stringify({operation:'snapshot',conversation})):window.ShellMemory.snapshot())||'{}');
    if(snapshot.ok===false)throw Error(snapshot.error||'对话记忆未读取');
    if(typeof snapshot.text!=='string')throw Error('记忆文件读取失败，原消息未发送');
    return [
      {name:'Shell-命令说明.txt',content:commands},
      {name:'记忆.txt',content:snapshot.text,revision:Number(snapshot.revision)||0}
    ];
  };
})();

