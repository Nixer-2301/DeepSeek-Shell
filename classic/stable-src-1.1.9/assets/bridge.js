(function(){
  if(window.ShellHost || !window.ShellNative)return;
  // DeepSeek can render a guest composer at / before deciding to sign in.
  // Reuse the current browser partition; never change or copy its credentials.
  try {
    if(window.location.href==='https://chat.deepseek.com/' &&
       !window.localStorage.getItem('userToken') &&
       !window.sessionStorage.getItem('shell-official-login-shown')){
      window.sessionStorage.setItem('shell-official-login-shown','1');
      window.location.replace('/sign_in');
      return;
    }
  } catch (_) { /* If storage is unavailable, let the website handle sign-in. */ }
  const pending=new Map();let sequence=0;
  const flowNow=()=>globalThis.performance?.now?.()??Date.now();
  let flowEnabled=false,flowId='',flowStart=flowNow(),flowLines=[],flowBody,flowPaint=0;
  const flowNames={input_pointer:'点击输入框',input_focus:'输入框获得焦点',input_change:'输入内容变化',send_intent:'用户触发发送',bridge_start:'原生桥接开始',bridge_reply:'原生桥接返回',bridge_timeout:'原生桥接超时',bridge_error:'原生桥接异常',page_ready:'页面诊断就绪',page_hidden:'页面进入后台',page_visible:'页面回到前台',page_error:'页面脚本异常',promise_error:'异步任务异常'};
  const flowFields=new Set(['traceId','phase','round','rounds','transport','method','httpStatus','responseBytes','messageId','requestMessageId','responseMessageId','parentMessageId','currentMessageId','messageStatus','hasProtocol','hasTool','hasFinal','pending','parseError','callCount','stepCount','hiddenCount','historyCount','completed','finalLength','durationMs','errorType','responseContentType','parserEvents','closeEvents','ready','scopeChanged','inputKind','attachmentCount','contextCount','promptFileCount','chunkCount','requestPath','flowId','elapsedMs','preparationStage','sourceMode']);
  Object.assign(flowNames,{api_request_intercepted:'捕获 API 页面请求',api_preparation_start:'准备消息',api_prompt_policy_ready:'提示词策略就绪',api_attachments_ready:'用户附件就绪',api_search_policy_ready:'搜索策略就绪',api_memory_scope_ready:'对话记忆范围就绪',api_preinjection_start:'开始预注入',api_preinjection_ready:'预注入就绪',preinjection_step_start:'预注入子步骤开始',preinjection_step_end:'预注入子步骤完成',preinjection_step_error:'预注入子步骤失败',api_preinjection_request_start:'发送初始化确认请求',api_preinjection_model_snapshot:'收到初始化模型输出',api_preinjection_model_complete:'初始化模型输出完成',api_preinjection_model_error:'初始化模型输出异常',api_turn_prompt_ready:'本轮人设/提示词附件就绪',api_history_context_ready:'历史上下文就绪',api_context_organize_start:'检查摘要/上下文整理',api_context_organize_ready:'上下文整理完成',api_preparation_saved:'发送前会话已保存',api_native_stream_start:'提交原生流式请求',native_request_started:'原生模型请求开始',native_materialize_start:'原生附件/图片实体化开始',native_body_ready:'模型协议请求体构造完成',native_http_response:'原生 HTTP 响应',api_model_snapshot:'解析模型增量并投影',api_stream_finishing:'模型流结束/开始收尾',api_tools_start:'检查并执行工具调用',api_tools_complete:'工具流程完成',api_result_saved:'模型结果已保存',api_renderer_stream_closed:'页面响应流已关闭',api_request_failed:'API 请求异常',api_request_released:'释放本轮发送状态',official_request_started:'捕获官网聊天请求',official_stage_start:'官网准备阶段开始',official_stage_end:'官网准备阶段结束',official_stage_error:'官网准备阶段异常',official_http_start:'提交官网模型请求',official_http_response:'官网 HTTP 响应',official_http_error:'官网 HTTP 请求异常',official_transport_error:'官网传输异常',official_stream_rejected:'官网未返回有效响应流',official_first_sse:'收到官网首个 SSE 事件',official_sse_progress:'解析官网 SSE 事件',official_transport_chunk:'官网网络分块进度',official_transport_progress:'官网 XHR 接收进度',official_model_stream_end:'官网模型流完成',official_projection_complete:'官网最终回复投影',official_renderer_stream_closed:'官网页面响应流关闭'});
  function flow(event,data={}){
    if(!flowEnabled)return;
    const safe={};for(const key of flowFields){const value=data?.[key];if(value==null)continue;if(typeof value==='boolean'||typeof value==='number'&&Number.isFinite(value)){safe[key]=value;continue;}if(typeof value!=='string')continue;const valid=key==='flowId'||key==='traceId'?/^[a-fA-F0-9-]{8,64}$/.test(value):key==='inputKind'?['textarea','contenteditable','input','unknown'].includes(value):key==='requestPath'?['completion','regenerate','continue','edit_message','resume_stream'].includes(value):key==='sourceMode'?['api','official'].includes(value):key==='method'?['GET','POST','XHR','fetch'].includes(value):key==='messageStatus'?['WIP','FINISHED','INCOMPLETE','UNKNOWN'].includes(value):key==='responseContentType'?['event-stream','json','other','missing'].includes(value):key==='transport'?['fetch','xhr','unknown'].includes(value):['phase','preparationStage','errorType'].includes(key)?/^[A-Za-z_$][A-Za-z0-9_$-]{0,63}$/.test(value):false;if(valid)safe[key]=value;}
    const entry={flowId,elapsedMs:Math.round(flowNow()-flowStart),...safe};
    window.ShellHost?.toolDiagnostic?.(event,entry);
    flowLines.push(new Date().toLocaleTimeString()+' +'+entry.elapsedMs+'ms '+(flowNames[event]||event.replaceAll('_',' '))+' '+JSON.stringify(entry));
    if(flowLines.length>250)flowLines.shift();
    if(!flowPaint)flowPaint=setTimeout(()=>{flowPaint=0;if(flowBody){flowBody.textContent=flowLines.join('\n');flowBody.scrollTop=flowBody.scrollHeight;}},120);
  }
  window.__shellFlow=flow;
  const structuralNotice=/^(?:key|model|endpoint|prompt|text|authorization|api[_ -]?key)(?:\s*[:=].*)?$/i;
  function safeNotice(value){
    const text=String(value??'').trim();
    return text&&!structuralNotice.test(text)?text:'';
  }
  const documentNonce=Array.from(crypto.getRandomValues(new Uint8Array(16)),b=>b.toString(16).padStart(2,'0')).join('');
  const nextId=()=>'bridge-'+documentNonce+'-'+(++sequence);
  const operationLabels={
    'attachment-info':'读取本机附件信息','attachment-import':'导入附件','attachment-retry':'重新解析附件',
    'chat-features':'读取聊天设置','prompt-turn-state':'读取本轮提示词设置','local-tool-catalog':'读取本机工具设置',
    'prompt-resolve':'加载提示词',authorize:'确认发送权限'
  };
  function timeoutError(action){
    if(action==='save')return Error('未确认聊天是否已保存。先复制当前内容，再点悬浮球里的「刷新页面」并核对聊天记录。');
    if(action==='history')return Error('读取本机聊天记录超时，原记录未更改。请点「重试加载」。');
    if(action==='load')return Error('读取本机存档超时，原数据未覆盖。请点悬浮球里的「刷新页面」。');
    const label=operationLabels[action];
    return Error(label?'App 响应超时：'+label+'未完成。请稍后重试。':'App 响应超时。请先核对操作结果再决定是否重试。若仍无响应，点悬浮球里的「刷新页面」。');
  }
  // Android silently drops requests larger than this. In particular, streams
  // have no request timer, so reject an oversized payload before posting it.
  function post(wire){
    if(wire.length>16_000_000)throw Error('本机请求过大，未提交。请缩短消息或减少附件。');
    ShellNative.postMessage(wire);
  }
  function finish(p,value,error){
    pending.delete(p.id);
    if(p.probe)pending.delete(p.probe);
    clearTimeout(p.timer);
    if(error)p.reject(error);else p.resolve(value);
  }
  function expire(p){
    if(!pending.has(p.id))return;
    // A lost page reply must not hold the session's shared loading promise
    // for two minutes. Race one identical, revision-pinned read. Never retry
    // a write, attachment operation, model request or speculative preview.
    if(p.history&&!p.probe){
      p.probe=nextId();
      pending.set(p.probe,p);
      p.timer=setTimeout(()=>expire(p),26000);
      try{post(JSON.stringify({id:p.probe,action:'load',history:p.history}));}
      catch{ /* The original read is still pending. */ }
      return;
    }
    if(!p.action.startsWith('tool-diagnostic'))flow('bridge_timeout',{phase:p.history?'history':p.action});
    if(p.action==='save'&&!p.probe){
      // The original write may still be on the disk queue. Race its reply
      // against one scoped, read-only check, never a second write.
      p.probe=nextId();
      pending.set(p.probe,p);
      p.timer=setTimeout(()=>expire(p),30000);
      try{
        ShellNative.postMessage(JSON.stringify({id:p.probe,action:'load',saveReceipt:p.id}));
        return;
      }catch{ /* The port may have closed before the check was posted. */ }
    }
    finish(p,null,timeoutError(p.history?'history':p.action));
  }
  function send(action,data,callback,archiveJson){const id=nextId();const request={...data,id,action};
    const trace=!action.startsWith('tool-diagnostic');
    if(trace)flow('bridge_start',{phase:action,contextCount:Array.isArray(data?.messages)?data.messages.length:0});
    if(callback){pending.set(id,{callback,action,started:flowNow(),chunks:0});try{post(JSON.stringify(request));}catch(error){pending.delete(id);if(trace)flow('bridge_error',{phase:action,errorType:error.name});throw error;}return id;}
    return new Promise((resolve,reject)=>{
      const p={id,resolve,reject,action,started:flowNow()};
      const history=action==='load'&&data.history;
      if(history&&!history.preview)p.history={...history};
      const timeout=history?4000:['load','web-search-consent','continuation-consent','speech-tts'].includes(action)?120000:15000;
      p.timer=setTimeout(()=>expire(p),timeout);
      pending.set(id,p);
      try{
        const wire=archiveJson===undefined?JSON.stringify(request):JSON.stringify({id,action}).slice(0,-1)+',"data":'+archiveJson+'}';
        post(wire);
      }catch(error){if(trace)flow('bridge_error',{phase:action,errorType:error.name});finish(p,null,error);}
    });
  }
  ShellNative.onmessage=e=>{let value;try{value=JSON.parse(e.data);}catch{return;}if(value.id==='dss-native-diagnostic'&&value.type==='diagnostic'){flow(value.event,value.data||{});return;}const p=pending.get(value.id);if(!p)return;
    if(p.action&&!p.action.startsWith('tool-diagnostic')){if(value.type==='data')p.chunks++;if(value.type!=='data'||p.chunks===1||p.chunks%50===0)flow('bridge_reply',{phase:p.action,durationMs:Math.round(flowNow()-p.started),chunkCount:p.chunks||0,httpStatus:Number.isInteger(value.httpStatus)?value.httpStatus:undefined,completed:['end','error','cancel'].includes(value.type),errorType:value.type==='error'?'NativeError':'None'});}
    if(p.callback){p.callback(value);if(['end','error','cancel'].includes(value.type))pending.delete(value.id);}
    else if(p.action==='save'&&value.id===p.probe){
      if(value.type!=='result'||value.saveReceipt!==p.id)finish(p,null,timeoutError('save'));
      else finish(p,{...value,id:p.id});
    }else finish(p,value,value.type==='error'?Error(value.message):null);
  };
  if('ondisconnect' in ShellNative)ShellNative.ondisconnect=error=>{
    const requests=[...pending];
    pending.clear();
    for(const [id,request] of requests){
      if(id===request.probe)continue;
      clearTimeout(request.timer);
      if(request.callback){
        try{request.callback({id,type:'error',message:error.message});}
        catch(callbackError){window.reportError?.(callbackError);}
      }else request.reject(error);
    }
  };
  // A WebView reload can replace the native reply port during startup.
  // Startup and version-pinned history reads may race one replacement read.
  function loadConfig(){return new Promise((resolve,reject)=>{
    let settled=false,failures=0;
    const success=value=>{if(settled)return;settled=true;clearTimeout(retry);resolve(value);};
    const failure=error=>{
      if(settled||(++failures<2&&ShellNative.connected!==false))return;
      settled=true;clearTimeout(retry);reject(error);
    };
    const retry=setTimeout(()=>send('load',{}).then(success,failure),4000);
    send('load',{}).then(success,failure);
  });}
  window.ShellHost={notice:(text,kind='info')=>{const safe=safeNotice(text);if(!safe)return;if(ShellNative.connected===false)return false;ShellNative.postMessage(JSON.stringify({id:'notice-'+documentNonce+'-'+(++sequence),action:'status-brief',text:safe,kind:['info','success','warning'].includes(kind)?kind:'info'}));},load:loadConfig,authorize:()=>send('authorize',{}),importAttachment:async (file,approval)=>{
    if(file.size>10*1024*1024||file.size===0)throw Error('单个附件需在 1 字节到 10 MB 之间');
    const bytes=new Uint8Array(await file.arrayBuffer()),parts=[];for(let offset=0;offset<bytes.length;offset+=32768)parts.push(String.fromCharCode(...bytes.subarray(offset,offset+32768)));
    return (await send('attachment-import',{...approval,name:file.name,mime:file.type,base64:btoa(parts.join(''))})).file;
  },attachmentInfo:async (files,approval)=>(await send('attachment-info',{...approval,files})).files,retryAttachment:async file=>(await send('attachment-retry',{file})).file,
  resolvePrompt:()=>send('prompt-resolve',{}),save:data=>send('save',{data}),stream:(call,messages,emit)=>send('stream',{call,messages},emit),cancel:call=>{if(ShellNative.connected!==false)ShellNative.postMessage(JSON.stringify({id:'cancel-'+documentNonce+'-'+(++sequence),action:'cancel',call}));},settings:()=>ShellNative.postMessage(JSON.stringify({id:'settings-'+documentNonce+'-'+(++sequence),action:'settings'}))};
  // Serialize once at the persistence barrier. The closure cannot observe later
  // mutations while waiting for an earlier save to finish.
  window.ShellHost.prepareSave=data=>{
    const text=JSON.stringify(data);
    return ()=>send('save',{},null,text);
  };
  window.ShellHost.readHistory=history=>send('load',{history}).then(reply=>reply.pages);
  window.ShellHost.saveHistory=historyPatch=>send('save',{historyPatch});
  const local=(action,data={})=>send(action,data).then(reply=>reply.result);
  window.ShellHost.memoryEnabled=false;
  function applyFeatures(state){
    window.ShellHost.memoryEnabled=state?.memoryEnabled===true;
    return {structuredReplies:state?.structuredReplies===true,memoryEnabled:window.ShellHost.memoryEnabled,healthToolsPaused:state?.healthToolsPaused===true,healthPromptsPaused:state?.healthPromptsPaused===true,quotaTakeover:state?.quotaTakeover!==false,newChatTakeover:state?.newChatTakeover===true};
  }
  window.ShellHost.featureState=async()=>{
    let state;
    try{state=JSON.parse(await local('chat-features'));}catch{state={};}
    return applyFeatures(state);
  };
  const loadWithFeatures=window.ShellHost.load;
  let loading,appearance,initialApiLoad;
  // api.html can overlap the native index read with parsing its local scripts.
  // One consumer, one document. Don't keep a completed archive for later loads.
  window.ShellHost.prepareApiLoad=()=>{
    if(window.location?.origin!=='https://appassets.androidplatform.net'||window!==window.top||
       window.__shellAdapter||document.readyState!=='loading'||initialApiLoad)return;
    initialApiLoad=window.ShellHost.load();
    initialApiLoad.catch(()=>{}); // The adapter handles the original rejection.
    document.addEventListener('DOMContentLoaded',()=>{initialApiLoad=null;},{once:true});
  };
  window.ShellHost.load=()=>{
    if(initialApiLoad){const first=initialApiLoad;initialApiLoad=null;return first;}
    if(!loading)loading=loadWithFeatures().then(async config=>{
      const features=config.chatFeatures?applyFeatures(config.chatFeatures):await window.ShellHost.featureState();
      // appearance.js can execute after the main adapter has already loaded.
      // Share the two style fields, not a stale archive or a resolved load promise.
      appearance={backgroundEnabled:config.backgroundEnabled,bubbleColors:config.bubbleColors};
      return {...config,...features};
    }).finally(()=>{loading=null;});
    return loading;
  };
  window.ShellHost.loadAppearance=async()=>{
    if(!appearance)await window.ShellHost.load();
    return appearance;
  };
  window.ShellHost.continuationCheck=(conversation,automatic=false)=>local('continuation-check',{conversation,automatic});
  window.ShellHost.continuationEnd=(conversation,approval)=>local('continuation-end',{conversation,approval});
  window.ShellHost.continuationConsent=(messages,conversation='',approval='',approvalKey='',thinking=false)=>local('continuation-consent',{messages,conversation,approval,approvalKey,thinking});
  window.ShellHost.continuationArchiveRead=async account=>JSON.parse(await local('continuation-archive-read',{account}));
  window.ShellHost.continuationArchive=data=>local('continuation-archive',data);
  window.ShellHost.officialHealthObservation=(kind,account)=>{
    ShellNative.postMessage(JSON.stringify({id:'official-health-'+documentNonce+'-'+(++sequence),action:'official-health-observation',kind,account}));
  };
  if(window.location?.origin==='https://chat.deepseek.com'){
    window.ShellHost.officialLatencyObservation=samples=>{
      try{
        ShellNative.postMessage(JSON.stringify({id:'official-latency-'+documentNonce+'-'+(++sequence),
          action:'official-latency-observation',samples:samples.slice(-30)}));
      }catch{}
    };
  }
  if(window.ShellHost.officialLatencyObservation&&typeof PerformanceObserver==='function'){
    const origin=window.location.origin;
    // Streaming replies are measured at headers by official.js, not again when the body finishes.
    const streaming=/^\/api\/v0\/chat\/(completion|regenerate|continue|edit_message|resume_stream)$/;
    try{
      new PerformanceObserver(list=>{
        const samples=[];
        for(const entry of list.getEntries()){
          if(entry.initiatorType!=='fetch'&&entry.initiatorType!=='xmlhttprequest')continue;
          if(!entry.name.startsWith(origin+'/api/v0/')||
            streaming.test(entry.name.slice(origin.length).split('?',1)[0]))continue;
          if(entry.transferSize<=0||entry.workerStart>0||entry.redirectStart>0||
            entry.responseStatus&&!(entry.responseStatus>=200&&entry.responseStatus<300)||
            entry.requestStart<=0)continue;
          const duration=entry.responseStart-(entry.fetchStart>0?entry.fetchStart:entry.requestStart);
          if(Number.isFinite(duration)&&duration>0)samples.push(Math.max(1,Math.round(duration)));
        }
        if(samples.length)window.ShellHost.officialLatencyObservation(samples);
      }).observe({type:'resource',buffered:true});
    }catch{} // Timing support is optional.
  }
  window.ShellHost.officialAccountObservation=kind=>{
    if(kind!=='quota'&&kind!=='quota-cleared')return;
    ShellNative.postMessage(JSON.stringify({id:'official-status-'+documentNonce+'-'+(++sequence),action:'official-account-observation',kind}));
  };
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
  if(typeof document!=='undefined')local('tool-diagnostics-enabled').then(raw=>{
    flowEnabled=JSON.parse(raw||'{}').enabled===true;if(!flowEnabled)return;
    const install=()=>{
      const panel=document.createElement('details');panel.id='shell-flow-console';panel.open=true;
      panel.style.cssText='position:fixed;left:2%;right:2%;top:env(safe-area-inset-top,8px);z-index:2147483646;background:rgba(15,20,26,.94);color:#d7eadf;border:1px solid #788a80;border-radius:12px;font:10px/1.45 monospace;box-shadow:0 2px 8px #0005;';
      const summary=document.createElement('summary');summary.textContent='DSS DEBUG · 实时流程日志（点击折叠）';summary.style.cssText='padding:8px;cursor:pointer;font-size:12px';
      flowBody=document.createElement('pre');flowBody.style.cssText='height:24vh;min-height:80px;margin:0;padding:8px;overflow:auto;white-space:pre-wrap;overflow-wrap:anywhere;user-select:text';
      const clear=document.createElement('button');clear.textContent='清屏';clear.style.cssText='float:right;margin-right:8px';clear.onclick=()=>{flowLines=[];flowBody.textContent='';};
      panel.append(summary,clear,flowBody);document.documentElement.append(panel);flow('page_ready',{sourceMode:location.hostname==='chat.deepseek.com'?'official':'api'});
    };
    if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',install,{once:true});else install();
    const editor=e=>e.target?.closest?.('textarea,input:not([type]),input[type="text"],[contenteditable="true"]');
    const kind=el=>el?.isContentEditable?'contenteditable':el?.tagName?.toLowerCase()||'unknown';
    const startFlow=()=>{flowId=globalThis.crypto?.randomUUID?.()||Date.now().toString(16)+'-'+Math.random().toString(16).slice(2);flowStart=flowNow();};
    document.addEventListener('pointerdown',e=>{if(editor(e)){startFlow();flow('input_pointer',{inputKind:kind(editor(e))});}},true);
    document.addEventListener('focusin',e=>{if(editor(e)){if(!flowId)startFlow();flow('input_focus',{inputKind:kind(editor(e))});}},true);
    let inputTimer;document.addEventListener('input',e=>{if(!editor(e))return;clearTimeout(inputTimer);const inputKind=kind(editor(e));inputTimer=setTimeout(()=>flow('input_change',{inputKind}),200);},true);
    document.addEventListener('keydown',e=>{if(editor(e)&&e.key==='Enter'&&!e.shiftKey&&!e.isComposing)flow('send_intent',{phase:'enter'});},true);
    document.addEventListener('submit',e=>{if(editor(e)||e.target?.querySelector?.('textarea,[contenteditable="true"]'))flow('send_intent',{phase:'form'});},true);
    document.addEventListener('click',e=>{const b=e.target?.closest?.('button,[role="button"]');if(b&&!b.closest('#shell-flow-console')&&/发送|send/i.test((b.getAttribute('aria-label')||'')+' '+(b.getAttribute('data-testid')||'')))flow('send_intent',{phase:'button'});},true);
    document.addEventListener('visibilitychange',()=>flow(document.hidden?'page_hidden':'page_visible'));
    window.addEventListener('error',()=>flow('page_error',{errorType:'ScriptError'}));
    window.addEventListener('unhandledrejection',()=>flow('promise_error',{errorType:'UnhandledRejection'}));
  }).catch(()=>{});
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
  window.ShellHost.beautyFonts=()=>local('beauty-fonts');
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
  window.ShellHost.seedFiles=async(conversation,includeMemory=true)=>{
    const commands=String(await window.ShellSkills.prompt()||'').trim();
    if(!commands)throw Error('SKILL 命令说明读取失败，原消息未发送');
    const commandFile={name:'Shell-命令说明.txt',content:commands};
    if(!includeMemory||!window.ShellHost.memoryEnabled)return [commandFile];
    const snapshot=JSON.parse(await (conversation?window.ShellMemory.workspace(JSON.stringify({operation:'snapshot',conversation})):window.ShellMemory.snapshot())||'{}');
    if(snapshot.ok===false)throw Error(snapshot.error||'对话记忆未读取');
    if(typeof snapshot.text!=='string')throw Error('记忆文件读取失败，原消息未发送');
    return [
      commandFile,
      {name:'记忆.txt',content:snapshot.text,revision:Number(snapshot.revision)||0}
    ];
  };
})();
