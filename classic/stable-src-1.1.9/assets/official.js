/* Official-mode enhancement. Does not change login, endpoints, modes or UI layout. */
(function(){
  'use strict';
  if(location.origin!=='https://chat.deepseek.com'||window.__shellOfficial||!window.ShellHost)return;
  window.__shellOfficial=true;
  const P=window.ShellProtocol,host=window.ShellHost,NativeXHR=window.XMLHttpRequest,nativeFetch=window.fetch.bind(window);
  let config,scope=null,archive={schema:1,records:{},prompts:{},preinjections:{},memoryRevisions:{},withdrawnRevisionsSent:{}},writes=Promise.resolve(),saveTimer,preinjection,officialRuntime,persistenceError=false;
  const running=new Map(),toolRuns=new Map(),toolControllers=new Map();let resumeHeaders=null,identityHeader=null,identityEpoch=0,identityPending=null;
  // Observe the original runtime; never replace its auth or PoW modules.
  (window.rspackChunk_deepseek_chat ||= []).push([['shell-preinjection-runtime'],{},runtime=>{officialRuntime=runtime;}]);
  const ready=host.load().then(c=>{config=c&&typeof c==='object'?c:{};if(config.serverPromptsOnly||config.managedPromptsOnly){config.prompt='';config.promptDelivery='file-first';}if(!P.emptyLocalData(config.data)){if(config.data.schema!==1||!config.data.records||typeof config.data.records!=='object'||Array.isArray(config.data.records))throw Error('保留数据格式不兼容');archive=config.data;archive.prompts ||= {};}archive.preinjections||={};archive.memoryRevisions||={};archive.withdrawnRevisionsSent||={};preinjection=new P.Preinjection(archive.preinjections,persist,host.usage?event=>host.usage(event):null);return config;}).catch(error=>{persistenceError=true;config={};archive={schema:1,records:{},prompts:{},preinjections:{},memoryRevisions:{},withdrawnRevisionsSent:{}};preinjection=new P.Preinjection(archive.preinjections,persist,null);host.notice?.('本机保留数据暂时无法读取，原数据未被覆盖；请重启应用后重试','warning');return config;});
  window.__shellOfficialScope=()=>scope||'';
  window.__shellOfficialBusy=()=>running.size>0||toolRuns.size>0;
  let noticeTimer;
  function notify(text,temporary=false,kind='warning'){let el=document.getElementById('shell-official-status');clearTimeout(noticeTimer);if(host.notice){el?.remove?.();host.notice(text,temporary?'info':kind);return;}if(!el){el=document.createElement('div');el.id='shell-official-status';el.setAttribute('role','status');el.style.cssText='position:fixed;top:8px;left:12px;right:12px;background:#fff3d8;color:#563700;padding:10px;border-radius:10px;z-index:2147483647;font:13px sans-serif';document.body.append(el);}el.hidden=false;el.textContent=text;noticeTimer=setTimeout(()=>{el.hidden=true;},temporary?2600:3800);}
  function persist(){if(persistenceError)return Promise.reject(new Error('本机数据处于保护状态，未覆盖原存档'));const data=P.copy(archive);const pending=writes.then(()=>host.save(data));writes=pending.catch(()=>notify('本机保存失败，请勿清除数据'));return pending;}
  function save(){if(saveTimer)return;saveTimer=setTimeout(()=>{saveTimer=null;persist().catch(()=>{});},350);}
  const usagePending=new Set();
  function reportRetention(key){const record=archive.records[key];if(!host.usage||!record?.usageEventId||record.usageQueued||usagePending.has(record.usageEventId))return;const id=record.usageEventId;usagePending.add(id);Promise.resolve().then(()=>host.usage({event_id:id,kind:'retention_success'})).then(()=>{if(archive.records[key]?.usageEventId===id){archive.records[key].usageQueued=true;save();}}).catch(()=>{}).finally(()=>usagePending.delete(id));}
  ready.then(()=>{archive.withdrawnRevisionsSent||={};for(const key of Object.keys(archive.records))reportRetention(key);}).catch(()=>{});
  function urlOf(input){try{return new URL(typeof input==='string'?input:input.url,location.href);}catch{return null;}}
  function isChat(url){return url&&url.origin===location.origin&&/^\/api\/v0\/chat\/(completion|regenerate|continue|edit_message|resume_stream)$/.test(url.pathname);}
  function check(signal){if(signal?.aborted)throw Error('已停止，原消息未继续发送');}
  function bounded(promise,signal,ms=60000){return new Promise((resolve,reject)=>{
    let finished=false;const done=(fn,value)=>{if(finished)return;finished=true;clearTimeout(timer);signal?.removeEventListener('abort',cancel);fn(value);};
    const cancel=()=>done(reject,Error('已停止，原消息未继续发送'));
    const timer=setTimeout(()=>done(reject,Error('预注入等待超时，原消息未发送；请核对历史')),ms);
    signal?.addEventListener('abort',cancel,{once:true});if(signal?.aborted)cancel();Promise.resolve(promise).then(v=>done(resolve,v),e=>done(reject,e));
  });}
  function privateHeaders(source){const h=new Headers();for(const [k,v]of new Headers(source||{}))if(k==='authorization'||k.startsWith('x-client-'))h.set(k,v);return h;}
  function clearPending(){document.getElementById('shell-pending')?.remove?.();const root=document.getElementById('root');if(root?.dataset?.shellPending){root.style.display=root.dataset.shellPending==='default'?'':root.dataset.shellPending;delete root.dataset.shellPending;}}
  function setScope(next){if(scope!==next){host.localToolContext?.('').catch(()=>{});for(const value of running.values())value.controller.abort();for(const controller of toolControllers.values())controller.abort();resumeHeaders=null;clearPending();}scope=next;}
  async function ensureScope(headers,signal){
    await ready;check(signal);const authorization=new Headers(headers||{}).get('authorization');
    if(scope&&(!authorization||authorization===identityHeader))return scope;
    if(!authorization)throw Error('账号尚未就绪，请刷新');
    if(identityPending?.authorization===authorization)return bounded(identityPending.promise,signal,20000);
    const epoch=++identityEpoch;setScope(null);
    const promise=(async()=>{const data=await business('/api/v0/users/current',privateHeaders(headers),undefined,undefined,'GET');
      const id=String(data?.user?.id||data?.id||'');
      if(epoch!==identityEpoch||!id)throw Error('账号状态已变化，请刷新');
      identityHeader=authorization;setScope(id);return scope;
    })();identityPending={authorization,promise};
    try{return await bounded(promise,signal,20000);}finally{if(identityPending?.promise===promise)identityPending=null;}
  }
  function fullHistoryUrl(url){const full=new URL(url.href);if(full.pathname==='/api/v0/chat/history_messages'){full.searchParams.delete('cache_version');full.searchParams.delete('cache_reset_at');}return full;}
  function responseHeaders(source){const headers=new Headers(source);headers.delete('content-length');headers.delete('content-encoding');return headers;}
  async function business(path,headers,signal,body,method='POST'){
    check(signal);const response=await nativeFetch(location.origin+path,{method,headers,body,credentials:'same-origin',redirect:'error',signal});
    if(!response.ok||!response.headers.get('content-type')?.includes('application/json'))throw Error('官网文件或校验请求未成功，原消息未发送');
    const value=await response.json();check(signal);
    if(value.code!==0||value.data?.biz_code!==0)throw Error('官网拒绝了文件或校验请求，原消息未发送');return value.data.biz_data;
  }
  async function proof(path,source,signal){
    if(!officialRuntime)throw Error('未识别当前官网校验模块，原消息未发送');
    const module=officialRuntime(26306);if(typeof module.gx!=='function'||typeof module.Bx!=='function')throw Error('官网校验接口已变化，原消息未发送');
    const headers=privateHeaders(source);headers.set('content-type','application/json');
    const value=await business('/api/v0/chat/create_pow_challenge',headers,signal,JSON.stringify({target_path:path}));
    if(!value?.challenge)throw Error('官网未返回有效请求校验，原消息未发送');
    // No challenge, credential or prompt is sent to a logger. Solve using the
    // unmodified official worker, respecting rejection/expiry/cancellation.
    const tracker={info(){},error(){},withError(){return {};}};
    let solved;try{solved=await bounded(module.gx(P.officialChallenge(value.challenge),tracker),signal);}
    catch(error){check(signal);throw Error('官网请求校验失败，请点消息旁的重试');}
    check(signal);if(!Number.isSafeInteger(solved?.challengeResponse?.answer))throw Error('官网请求校验失败，原消息未发送');
    const [name,answer]=module.Bx(solved.challengeResponse,path,text=>btoa(text));
    const result=privateHeaders(source);result.set(name,answer);return result;
  }
  async function uploadSeed(text,headers,signal,name=P.seedFilename){
    return uploadToolFile(new File([text],name,{type:'text/plain'}),headers,signal);
  }
  async function uploadToolFile(blob,headers,signal){
    const name=blob.name;
    const path='/api/v0/file/upload_file',authenticated=await proof(path,headers,signal);
    const form=new FormData();form.append('file',blob);
    const file=await business(path,authenticated,signal,form);
    if(typeof file?.id!=='string'||!file.id)throw Error('官网文件上传未确认，原消息未发送');
    const deadline=Date.now()+180000;
    for(;;){
      const result=await business('/api/v0/file/fetch_files?file_ids='+encodeURIComponent(file.id),privateHeaders(headers),signal,undefined,'GET');
      const found=result?.files?.find(f=>f.id===file.id);
      if(found?.status==='SUCCESS')return {id:file.id,file_name:name,status:'SUCCESS'};
      if(!found||!['PENDING','PARSING'].includes(found.status)||Date.now()>deadline)throw Error('官网预注入文件解析未成功，原消息未发送');
      await bounded(new Promise(resolve=>setTimeout(resolve,500)),signal,1000);
    }
  }
  async function readHistory(sessionId,headers,signal){
    const data=await bounded(business('/api/v0/chat/history_messages?chat_session_id='+encodeURIComponent(sessionId),privateHeaders(headers),signal,undefined,'GET'),signal,20000);
    if(data?.chat_session?.id!==sessionId||!Array.isArray(data.chat_messages))throw Error('会话记录未确认，请刷新后重试');return data;
  }
  async function recoverRecord(sessionId,record,headers,signal){
    const expectedScope=scope;await host.authorize?.();check(signal);if(scope!==expectedScope)throw Error('账号已切换');
    const history=await readHistory(sessionId,headers,signal);check(signal);if(scope!==expectedScope)throw Error('账号已切换');
    const seed=P.initializationReceipt(history.chat_messages,record);return {seed,original:seed?.complete?P.originalReceipt(history.chat_messages,record,seed):null};
  }
  async function sendSeed(data,file,authenticated,signal,onReady,files=[file]){
    const path='/api/v0/chat/completion';authenticated.set('content-type','application/json');
    const payload={...data,parent_message_id:null,prompt:P.seedInstruction,ref_file_ids:files.map(item=>item.id),search_enabled:false,thinking_enabled:false};
    let parent=null,requestId=null,total=0,pendingSave=Promise.resolve(),reader;
    const expectedScope=scope,record={file,files};
    const reducer=new P.OfficialReducer();
    const parser=new P.SseReader(event=>{
      const value=JSON.parse(event.data);
      if(['error','failed','hint'].includes(event.event)||event.event==='toast'&&value.type==='error')throw Error('官网预注入被拒绝或中断，原消息未发送');
      if(event.event==='ready'){
        if(!Number.isSafeInteger(value.response_message_id)||!Number.isSafeInteger(value.request_message_id))throw Error('会话编号未确认');
        if(parent!==null&&(parent!==value.response_message_id||requestId!==value.request_message_id))throw Error('会话编号已变化');
        parent=value.response_message_id;requestId=value.request_message_id;record.parent=parent;record.seedRequestId=requestId;
        pendingSave=pendingSave.then(()=>onReady?.({parent,requestId}));pendingSave.catch(()=>{});
      }
      if(['message','delta'].includes(event.event)&&Object.hasOwn(value,'v'))reducer.apply(value);
    });
    const decoder=new TextDecoder(),deadline=Date.now()+600000;
    try{
      check(signal);const response=await nativeFetch(location.origin+path,{method:'POST',headers:authenticated,body:JSON.stringify(payload),credentials:'same-origin',redirect:'error',signal});
      if(!response.ok||!response.body||!response.headers.get('content-type')?.includes('text/event-stream'))throw Error('初始化请求未确认');
      reader=response.body.getReader();
      for(;;){const part=await bounded(reader.read(),signal);if(part.done)break;total+=part.value.length;if(total>8*1024*1024||Date.now()>deadline)throw Error('初始化响应超时');parser.feed(decoder.decode(part.value,{stream:true}));}
      parser.feed(decoder.decode());
    }catch(error){check(signal);/* Reconcile the actual history, never resend the seed. */}
    finally{if(reader)await reader.cancel().catch(()=>{});}
    await pendingSave;check(signal);
    for(let attempt=0;attempt<4;attempt++){
      if(scope!==expectedScope)throw Error('账号已切换');
      const receipt=await recoverRecord(data.chat_session_id,record,authenticated,signal);
      if(receipt.seed?.complete)return {parent:receipt.seed.parent,requestId:receipt.seed.requestId};
      if(attempt<3)await bounded(new Promise(resolve=>setTimeout(resolve,750)),signal,1500);
    }
    throw Error('初始化仍未完成，请刷新后继续；不会重复发送');
  }
  function stop(body){try{const data=JSON.parse(body);for(const value of running.values())if(value.session===data.chat_session_id)value.controller.abort();toolControllers.get(scope+'|'+data.chat_session_id)?.abort();}catch{}}
  async function attachChangedCommands(data,binding,transport){
    if(!scope||!host.localToolCatalog||!window.ShellSkills?.prompt)return;
    const catalog=await host.localToolCatalog();if(catalog?.ok!==true)throw Error('本地工具目录暂不可用，原消息未发送');
    // No new attachment traffic when the user has not enabled local tools.
    if(!catalog.tools?.some(tool=>tool.enabled))return;
    const content=String(await window.ShellSkills.prompt()||'');if(!content.trim())throw Error('本地工具说明为空，原消息未发送');
    const digest=await crypto.subtle.digest('SHA-256',new TextEncoder().encode(content)),signature=Array.from(new Uint8Array(digest),b=>b.toString(16).padStart(2,'0')).join('');
    const key=scope+'|'+data.chat_session_id;archive.commandRevisions||={};
    if(archive.commandRevisions[key]===signature)return;
    // First-turn seed already contains the current commands; never upload them twice.
    if(!binding.seedKey){
      if((data.ref_file_ids||[]).length>=5)throw Error('本地工具说明无法附加：本轮附件已达上限');
      const file=await uploadSeed(content,transport.headers,transport.signal,'Shell-本地工具说明.txt');
      check(transport.signal);if(scope!==binding.scope)throw Error('账号已切换，原消息未发送');
      data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];binding.body=JSON.stringify(data);
    }
    binding.commandRevision={key,signature};
  }
  async function attachChangedMemory(data,binding,transport){
    if(!scope||!window.__shellMemorySnapshot||data.parent_message_id===null)return;
    const key=scope+'|'+data.chat_session_id,snapshot=await window.__shellMemorySnapshot(key);
    const last=archive.memoryRevisions[key]??archive.preinjections[key]?.memoryRevision??0;
    if(snapshot.revision===last)return;
    if((data.ref_file_ids||[]).length>=5)throw Error('记忆文件无法附加：本轮附件已达上限');
    const file=await uploadSeed(snapshot.content,transport.headers,transport.signal,snapshot.name);
    data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];
    binding.memoryRevision={key,revision:snapshot.revision};
    binding.body=JSON.stringify(data);
  }
  async function attachWithdrawn(data,binding,transport){
    if(!scope||data.parent_message_id===null||!config?.retention)return;
    const prefix=scope+'|'+data.chat_session_id, chunks=[];
    for(const key of Object.keys(archive.records)){
      if(!key.startsWith(prefix+'|'))continue;
      const record=archive.records[key];if(!Array.isArray(record?.revisions)||!record.revisions.length)continue;
      const messageId=key.slice((prefix+'|').length),text=P.withdrawnText(record.revisions);if(text)chunks.push(`助手消息 ${messageId}\n${text}`);
    }
    const content=chunks.join('\n\n');if(!content)return;
    let hash=0x811c9dc5;for(let i=0;i<content.length;i++){hash^=content.charCodeAt(i);hash=Math.imul(hash,0x01000193);}
    const signature=(hash>>>0).toString(16)+':'+content.length,last=archive.withdrawnRevisionsSent[prefix]||'';
    if(signature===last)return;
    if((data.ref_file_ids||[]).length>=5)throw Error('撤回原文无法附加：本轮附件已达上限');
    const file=await uploadSeed(content,transport.headers,transport.signal,'Shell-撤回原文.txt');
    data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];binding.withdrawnRevision={key:prefix,signature};binding.body=JSON.stringify(data);
  }
  async function prepare(url,body,transport={}){
    const c=await ready;
    if(!isChat(url)||typeof body!=='string')return {body};
    if(host.authorize)await host.authorize();
    let data;try{data=body?JSON.parse(body):{};}catch{return {body};}
    if(url.pathname==='/api/v0/chat/resume_stream'&&!data.chat_session_id)
      data.chat_session_id=url.searchParams.get('chat_session_id');
    if(typeof data.chat_session_id!=='string')return {body};
    const persona=typeof host.personaState==='function'?await host.personaState():null;
    const turnPlan=await window.__shellOneShotPrompt?.state(c);
    const promptEnabled=(turnPlan?.baseEnabled??c.promptEnabled??!!c.prompt)||persona?.enabled===true;
    if(new Headers(transport.headers||{}).has('authorization'))await ensureScope(transport.headers,transport.signal);
    if(scope)await window.ShellConversationMemory?.register(scope+'|'+data.chat_session_id,undefined,'official');
    const binding={body,session:data.chat_session_id,scope,operation:url.pathname};
    if(window.ShellToolsAgent&&scope){
      const pending=toolRuns.get(scope+'|'+data.chat_session_id);if(pending)await bounded(pending,transport.signal,60000);
      if(scope!==binding.scope)throw Error('账号状态已改变，未发送');
      for(const record of Object.values(archive.toolTraces||{}))if(record.account===scope&&record.session===data.chat_session_id&&record.messageId===data.parent_message_id&&record.head){data.parent_message_id=record.head;binding.body=JSON.stringify(data);break;}
      binding.toolHeaders=privateHeaders(transport.headers);binding.toolPayload=P.copy(data);binding.toolOrigin={content:typeof data.prompt==='string'?data.prompt:null,attachment_ids:[...(data.ref_file_ids||[])]};binding.toolSignal=transport.signal;refreshToolView(data.chat_session_id);
    }
    if((c.serverPromptsOnly||c.managedPromptsOnly)&&!scope)throw Error('账号尚未就绪，请刷新后重试');
    if((c.serverPromptsOnly||c.managedPromptsOnly)&&scope){const key=scope+'|'+data.chat_session_id,record=archive.preinjections[key];if(archive.prompts[key]||record?.template&&!P.seedAllowed(record,{serverOnly:c.serverPromptsOnly,allowLocalPresets:c.allowLocalPresets}))throw Error('旧模板会话仅供查看，请新建会话');}
    if((turnPlan?.baseEveryMessage??c.promptEveryMessage)&&data.parent_message_id!==null&&promptEnabled&&url.pathname==='/api/v0/chat/completion'&&typeof data.prompt==='string'){
      const resolved=host.resolvePrompt?await host.resolvePrompt():{content:c.prompt||''};
      if(scope!==binding.scope)throw Error('账号状态已改变，未发送');
      if(typeof resolved.content!=='string')throw Error('模板格式异常，未发送');
      if(resolved.content.length>200000)throw Error('提示词超过 200000 字安全上限，未发送');
      // Keep the persistent prompt out of the visible user message.  The
      // previous implementation prefixed the full template to data.prompt;
      // that made the prompt appear in the official DeepSeek transcript even
      // though Shell hides it locally.  Deliver it as a normal text
      // attachment instead, matching the first-turn file-first path.
      if((data.ref_file_ids||[]).length>=5)throw Error('持久化提示词无法附加：本轮附件已达上限');
      const promptFile=await uploadSeed(resolved.content,transport.headers,transport.signal,P.seedFilename);
      if(!promptFile?.id)throw Error('持久化提示词附件未准备好，未发送');
      data.ref_file_ids=[...(data.ref_file_ids||[]),promptFile.id];
      binding.body=JSON.stringify(data);
      return finishPrepare(data,binding,transport,turnPlan);
    }
    if(url.pathname==='/api/v0/chat/completion'&&data.parent_message_id===null&&(promptEnabled||scope&&(archive.prompts[scope+'|'+data.chat_session_id]||archive.preinjections[scope+'|'+data.chat_session_id]))){
      if(!scope)throw Error('尚未确认官方账号身份，预注入未发送，请登录后重试');
      if(typeof data.prompt!=='string')throw Error('未识别当前官网请求格式，预注入未发送');
      const key=scope+'|'+data.chat_session_id;
      if(!Object.hasOwn(archive.prompts,key)){
        if(running.has(key))throw Error('本会话仍在准备或发送，请勿重复发送');
        const controller=new AbortController(),relay=()=>controller.abort();transport.signal?.addEventListener('abort',relay,{once:true});if(transport.signal?.aborted)controller.abort();
        running.set(key,{controller,session:data.chat_session_id});
        binding.release=()=>{transport.signal?.removeEventListener('abort',relay);if(running.get(key)?.controller===controller)running.delete(key);};
        const authorize=async()=>{check(controller.signal);if(scope!==binding.scope)throw Error('官方账号状态已改变，未发送');await host.authorize?.();check(controller.signal);if(scope!==binding.scope)throw Error('官方账号状态已改变，未发送');};
        try{
          const prepared=await preinjection.prepare(key,data,{authorize,notify,explicitRetry:()=>window.__shellPendingExplicitRetry===key,serverOnly:c.serverPromptsOnly,managedOnly:c.managedPromptsOnly,allowLocalPresets:c.allowLocalPresets,
            resolve:()=>{if((c.serverPromptsOnly||c.managedPromptsOnly)&&!host.resolvePrompt)throw Error('所选提示词未加载，请重试');return host.resolvePrompt?host.resolvePrompt():Promise.resolve({content:c.prompt||''});},
            upload:(text,signal)=>uploadSeed(text,transport.headers,signal),
            requiredFiles:P.seedFilenames.slice(1),
            extraFiles:()=>{if(typeof window.__shellSeedFiles!=='function')throw Error('SKILL 与记忆初始化尚未就绪，原消息未发送');return window.__shellSeedFiles(scope+'|'+data.chat_session_id);},
            uploadExtra:(extra,signal)=>uploadSeed(extra.content,transport.headers,signal,extra.name),
            prepareSeed:async(file,text,signal)=>{const headers=await proof('/api/v0/chat/completion',transport.headers,signal);await authorize();return headers;},
            recover:(record,signal)=>recoverRecord(data.chat_session_id,record,transport.headers,signal),
            seed:(file,text,signal,headers,onReady,files)=>sendSeed(data,file,headers,signal,onReady,files)
          },controller.signal);
          if(prepared.receipt){binding.replay=P.frame('ready',{request_message_id:prepared.receipt.requestId,response_message_id:prepared.receipt.parent,model_type:'default'})+P.frame('delta',{v:{response:prepared.receipt.answer}})+P.frame('title',{content:P.initializationTitle(prepared.record)})+P.frame('finish',{})+P.frame('close',{});binding.release();return binding;}
          await authorize();binding.headers=await proof('/api/v0/chat/completion',transport.headers,controller.signal);await authorize();
          await preinjection.forwarding(key);check(controller.signal);
          binding.body=JSON.stringify(prepared.request);binding.seedKey=key;
          return await finishPrepare(prepared.request,binding,transport,turnPlan);
        }catch(error){controller.abort();binding.release();throw error;}
      }
      if(!Object.hasOwn(archive.prompts,key)){
        const resolved=host.resolvePrompt?await host.resolvePrompt():{content:c.prompt||''};
        if(scope!==binding.scope)throw Error('账号状态已改变，未发送');
        if(typeof resolved.content!=='string')throw Error('模板格式异常，未发送');
        if(resolved.content.length>200000)throw Error('提示词超过 200000 字安全上限，未发送');
        archive.prompts[key]=resolved.content;await persist();
      }
      const prefix=archive.prompts[key]+'\n\n';
      if(!data.prompt.startsWith(prefix))data.prompt=prefix+data.prompt;
      binding.body=JSON.stringify(data);
    }
    return finishPrepare(data,binding,transport,turnPlan);
  }
  async function finishPrepare(data,binding,transport,plan){
    if(binding.operation!=='/api/v0/chat/completion'||typeof data.prompt!=='string')return binding;
    const turns=window.__shellOneShotPrompt;
    try{
      binding.turn=await turns?.begin(plan||{},scope+'|'+binding.session);
      for(const extra of binding.turn?.files||[]){
        if((data.ref_file_ids||[]).length>=5)throw Error('本次提示词无法附加：本轮附件已达上限');
        const file=await uploadSeed(extra.content,transport.headers,transport.signal,extra.name);
        data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];
      }
      binding.body=JSON.stringify(data);
      await attachChangedCommands(data,binding,transport);await attachChangedMemory(data,binding,transport);await attachWithdrawn(data,binding,transport);
      if(binding.seedKey){archive.preinjections[binding.seedKey].userFiles=[...(data.ref_file_ids||[])];await persist();}
      const release=binding.release;
      binding.release=()=>{release?.();turns?.release(binding.turn);};
    }catch(error){turns?.release(binding.turn);binding.release?.();throw error;}
    return binding;
  }
  const projectedPath=url=>url&&/^\/api\/v0\/(chat\/history_messages|chat_session\/(fetch_page|get|create|update|update_title))$/.test(url.pathname);
  function sessionRecord(id){return scope&&archive.preinjections[scope+'|'+id];}
  function refreshToolView(session){window.ShellToolsAgent?.setView(session,Object.values(archive.toolTraces||{}).filter(r=>r.account===scope&&r.session===session).map(r=>({message_id:r.messageId,shell_tools:r})),scope+'|'+session);}
  function toolProjection(session,messages,meta){
    const agent=window.ShellToolsAgent,hidden=new Set(),parents=new Map(),finals=new Map(),handled=new Set();
    for(const r of Object.values(archive.toolTraces||{}))if(r.account===scope&&r.session===session){handled.add(r.messageId);if(agent&&(r.final||r.phase==='failed'))finals.set(r.messageId,agent.displayText(r));for(const id of r.hiddenIds||[]){hidden.add(id);parents.set(id,r.messageId);}}
    if(meta&&hidden.has(meta.current_message_id))meta.current_message_id=parents.get(meta.current_message_id);
    const shown=messages.filter(m=>!hidden.has(m.message_id)).map(m=>{
      const copy=P.copy(m);if(parents.has(copy.parent_id))copy.parent_id=parents.get(copy.parent_id);
      if(copy.role==='ASSISTANT')for(const f of copy.fragments||[])if(['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type))f.content=P.ToolProtocol.display(f.content,!!agent&&handled.has(copy.message_id));
      if(finals.has(copy.message_id))copy.fragments=[...(copy.fragments||[]).filter(f=>!['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),...P.fragments(finals.get(copy.message_id)).filter(f=>f.type==='RESPONSE')];
      return copy;
    });refreshToolView(session);return shown;
  }
  function officialToolTurn(binding,messageId,raw){
    const agent=window.ShellToolsAgent;if(!agent||binding.scope!==scope||!P.ToolProtocol.parse(raw).hasProtocol)return;
    archive.toolTraces||={};const key=scope+'|'+binding.session+'|'+messageId,runKey=scope+'|'+binding.session;
    if(archive.toolTraces[key])return toolRuns.get(runKey)||Promise.resolve(archive.toolTraces[key]);
    if(!binding.toolHeaders||binding.operation==='/api/v0/chat/resume_stream')return;
    if(toolRuns.has(runKey))return Promise.resolve(null);
    const parsed=P.ToolProtocol.parse(raw),r=agent.record(binding.session,messageId,raw,parsed.calls);r.account=scope;r.hiddenIds=[];archive.toolTraces[key]=r;refreshToolView(binding.session);
    const controller=new AbortController();toolControllers.set(runKey,controller);
    const abort=()=>controller.abort();binding.toolSignal?.addEventListener('abort',abort,{once:true});if(binding.toolSignal?.aborted)abort();
    const progress=host.toolRunStart?.(()=>controller.abort());
    const work=(async()=>{
      let reader;
      try{
        await persist();if(parsed.error||parsed.pending)throw Error(parsed.error||'工具标签未闭合，未执行');
        const origin={...binding.toolOrigin};
        if(!Number.isSafeInteger(origin.message_id))origin.message_id=binding.toolRequestId;
        if(origin.content===null){
          const history=await readHistory(binding.session,binding.toolHeaders,controller.signal);check(controller.signal);if(scope!==r.account)throw Error('账号已切换');
          const assistant=history.chat_messages.find(m=>m.message_id===messageId&&m.role==='ASSISTANT');
          const user=history.chat_messages.find(m=>m.message_id===(origin.message_id||assistant?.parent_id)&&m.role==='USER');
          if(!user)throw Error('未确认本次回复对应的用户消息，未自动续接');
          origin.message_id=user.message_id;origin.content=P.messageText(user);origin.attachment_ids=[...(user.ref_file_ids||[])];
        }
        P.ToolProtocol.continuation(origin);r.origin=origin;await persist();
        let currentRaw=raw,parent=messageId,finalOnly=false,stepOnly=0;const ids=new Set();
        r.calls=[];
        for(let round=0;;round++){
        check(controller.signal);const part=P.ToolProtocol.parse(currentRaw);if(part.error||part.pending)throw Error(part.error||'协议标签未闭合，未执行');agent.addSteps(r,part,round);
        // The website transport supports one tool batch only.  A response after
        // that batch is the final confirmation turn: accept a clean final answer
        // (including <final_answer>), but never execute a second tool batch.
        if(round>0&&part.calls.length)throw Error('官网模式只支持一轮工具调用，最终确认阶段未给出最终回答');
        if(round>0&&part.hasProtocol&&!part.hasFinal)throw Error('官网模式最终确认阶段未给出最终回答');
        if(part.hasFinal){if(!part.final)throw Error('工具后的最终回答为空');r.ack=part.final;r.final=part.final;r.head=parent;r.phase='done';break;}
        let calls=P.copy(part.calls);if(calls.length>5)throw Error('单轮最多调用 5 个工具');if(calls.length&&finalOnly)throw Error('操作失败或被拒绝后未继续执行工具');
        if(!calls.length&&!part.hasProtocol){if(!currentRaw.trim())throw Error('工具后的回答为空');r.ack=currentRaw;r.final=currentRaw;r.head=parent;r.phase='done';break;}
        if(!calls.length&&++stepOnly>1)throw Error('模型连续只返回步骤，未给出工具或最终回答');if(calls.length)stepOnly=0;
        for(let i=0;i<calls.length;i++){const call=calls[i];if(call.id?.startsWith('shell-call-'))call.id='official-'+messageId+'-'+round+'-'+i;if(ids.has(call.id)||!call.id)throw Error('工具 ID 无效或重复');ids.add(call.id);}
        const batch=agent.record(binding.session,messageId,currentRaw,calls);batch.origin=origin;r.calls.push(...calls);
        if(calls.length){await progress?.update('executing',calls.map(c=>c.function.name));await agent.execute(batch,scope+'|'+binding.session,controller.signal,persist,r);}
        check(controller.signal);if(scope!==r.account)throw Error('账号已切换');r.phase='confirming';await persist();agent.register(r);
        const files=[];for(const result of batch.results){const id=result.ok&&result.result?.screenshot?.image_id;if(!id)continue;if(!host.toolImage)throw Error('截图附件通道未就绪');const image=await host.toolImage(id);check(controller.signal);const bytes=Uint8Array.from(atob(image.base64),c=>c.charCodeAt(0));files.push(await uploadToolFile(new File([bytes],image.name||'工具截图.jpg',{type:image.mime||'image/jpeg'}),binding.toolHeaders,controller.signal));}
        await progress?.update('thinking');
        const path='/api/v0/chat/completion',headers=await proof(path,binding.toolHeaders,controller.signal);
        headers.set('content-type','application/json');
        finalOnly=finalOnly||batch.results.some(v=>!v.ok);
        const instruction=P.ToolProtocol.continuation(r.origin,batch.results,{finalOnly,repair:!calls.length});
        const payload={...binding.toolPayload,chat_session_id:binding.session,parent_message_id:parent,prompt:instruction,ref_file_ids:files.map(f=>f.id),search_enabled:false,thinking_enabled:false};delete payload.client_stream_id;
        let nextId=null;
        const reducer=new P.OfficialReducer(),parser=new P.SseReader(event=>{
          const value=JSON.parse(event.data);
          if(event.event==='ready'){
            if(!Number.isSafeInteger(value.request_message_id)||!Number.isSafeInteger(value.response_message_id))throw Error('工具确认编号无效');
            nextId=value.response_message_id;r.ackId=nextId;r.hiddenIds.push(value.request_message_id,value.response_message_id);save();
          }
          if(['message','delta'].includes(event.event)&&Object.hasOwn(value,'v'))reducer.apply(value);
          if(['error','failed'].includes(event.event)||event.event==='toast'&&value.type==='error')throw Error('官网工具确认失败');
        });
        const response=await bounded(nativeFetch(location.origin+path,{method:'POST',headers,body:JSON.stringify(payload),credentials:'same-origin',redirect:'error',signal:controller.signal}),controller.signal);
        if(!response.ok||!response.body||!response.headers.get('content-type')?.includes('text/event-stream'))throw Error('工具确认请求未成功');
        reader=response.body.getReader();const decoder=new TextDecoder();let bytes=0;
        for(;;){const part=await bounded(reader.read(),controller.signal,45000);if(part.done)break;bytes+=part.value.length;if(bytes>1024*1024)throw Error('工具确认响应过大');parser.feed(decoder.decode(part.value,{stream:true}));}
        parser.feed(decoder.decode());if(!nextId||!P.completedMessage({...reducer.root.response,role:'ASSISTANT'}))throw Error('工具后的回答中断，未自动重试');
        await reader.cancel().catch(()=>{});reader=null;
        const answer=P.messageText(reducer.root.response);if(!answer.trim()||answer.length>200000)throw Error('工具后的回答为空或过长，未自动重试');
        check(controller.signal);if(scope!==r.account)throw Error('账号已切换');
        currentRaw=answer;parent=nextId;r.head=nextId;await persist();
        }
      }catch(error){r.phase='failed';r.error=error.message||'工具结果未确认，未自动重试';}
      finally{binding.toolSignal?.removeEventListener('abort',abort);if(reader)await reader.cancel().catch(()=>{});await persist().catch(()=>{});agent.register(r);toolControllers.delete(runKey);await progress?.finish();}
      return r;
    })();toolRuns.set(runKey,work);work.finally(()=>toolRuns.delete(runKey));return work;
  }
  function displaySession(meta,record,messages){
    const result={...meta};
    for(const r of Object.values(archive.toolTraces||{}))if(r.account===scope&&r.session===meta.id&&(r.hiddenIds||[]).includes(result.current_message_id))result.current_message_id=r.messageId;
    if(!record)return result;result.title=P.initializationTitle(record);
    if(messages){const visible=P.projectInitialization(messages,record);if(!visible.some(m=>m.message_id===result.current_message_id))result.current_message_id=visible.at(-1)?.message_id??null;}
    else if(result.current_message_id===record.parent)result.current_message_id=null;
    return result;
  }
  function observeJson(url,text,headers,requestBody,expectedScope=scope){
    try{
      if(projectedPath(url)&&persistenceError)throw Error('本机归档未读到，不能安全投影隐藏的工具回执');
      if(projectedPath(url)&&(!scope||scope!==expectedScope))throw Error('账号状态待确认');
      const obj=JSON.parse(text),business=obj.data?.biz_data;
      if(obj.code===0&&obj.data?.biz_code===0)rememberRename(url,requestBody);
      if(url.pathname==='/api/v0/users/current'&&business){
        const currentHeader=new Headers(headers||{}).get('authorization'),next=String(business.user?.id||business.id||'')||null;
        // The normal frontend identity call can finish alongside our cold-load
        // lookup. The same credential is not an account switch.
        if(identityPending&&identityPending.authorization!==currentHeader)return text;
        if(!identityPending&&(scope!==next||identityHeader!==currentHeader))identityEpoch++;
        identityHeader=currentHeader;setScope(next);
      }
      if(scope&&headers&&new Headers(headers).has('authorization'))resumeHeaders={scope,headers:privateHeaders(headers)};
      if(scope&&url.pathname==='/api/v0/chat_session/create'&&business?.chat_session?.id)refreshToolView(business.chat_session.id);
      if(url.pathname==='/api/v0/chat/history_messages'&&scope&&business?.chat_session&&Array.isArray(business.chat_messages)){
        const id=business.chat_session.id;
        window.ShellConversationMemory?.register(scope+'|'+id,business.chat_session.title||'官网对话 '+id.slice(0,8),'official').catch(()=>{});
        const record=sessionRecord(id),raw=P.copy(business.chat_messages),seed=P.initializationReceipt(raw,record);
        if(record&&seed){record.seedRequestId=seed.requestId;if(seed.parent)record.parent=seed.parent;if(!record.title){const user=P.projectInitialization(raw,record).find(m=>m.role==='USER');record.title=(record.original?.prompt||P.messageText(user)).trim().slice(0,40)||'附件会话';}save();}
        const original=seed?.complete&&P.originalReceipt(raw,record,seed);
        if(original?.complete&&record){record.userRequestId=original.requestId;record.userResponseId=original.parent;if(record.original)record.identity={session:id,parent:null,prompt:record.original.prompt,files:record.original.ref_file_ids||[]};delete record.original;record.phase='done';save();}
        for(const message of business.chat_messages){
          const saved=archive.records[scope+'|'+id+'|'+message.message_id];
          if(config?.retention&&saved?.revisions?.length){const retention=new P.Retention();retention.current=saved.current;retention.revisions=saved.revisions;const display=retention.display(true);message.fragments=replaceText(message.fragments||[],display);}
        }
        business.chat_messages=toolProjection(id,P.projectInitialization(business.chat_messages,record),business.chat_session);
        business.chat_session=displaySession(business.chat_session,record,raw);
        if(business.cache_control&&business.cache_control!=='REPLACE')throw Error('需要完整会话历史');
        business.cache_control='REPLACE';
        if(record?.original&&!['done'].includes(record.phase)&&!running.has(scope+'|'+id))showPending(id,record,!business.chat_messages.length);
        else clearPending();
        return JSON.stringify(obj);
      }
      if(business&&scope&&projectedPath(url)){
        if(Array.isArray(business.chat_sessions))business.chat_sessions=business.chat_sessions.map(meta=>displaySession(meta,sessionRecord(meta.id)));
        if(business.chat_session)business.chat_session=displaySession(business.chat_session,sessionRecord(business.chat_session.id));
        const record=sessionRecord(url.searchParams.get('chat_session_id'));if(record&&typeof business.title==='string')business.title=P.initializationTitle(record);
        return JSON.stringify(obj);
      }
    }catch{if(projectedPath(url))return JSON.stringify({code:0,data:{biz_code:500,biz_msg:'会话展示暂不可用，请刷新',biz_data:null}});}
    return text;
  }
  function rememberRename(url,body){if(!scope||!['/api/v0/chat_session/update','/api/v0/chat_session/update_title'].includes(url?.pathname))return;try{const data=JSON.parse(body),record=sessionRecord(data.chat_session_id);if(record&&typeof data.title==='string'){record.userTitle=data.title.slice(0,200);save();}}catch{}}
  // Resume is deliberately kept outside the patched XHR/fetch wrappers.  The
  // old retry button constructed an EnhancedXHR, which could re-enter the
  // pre-injection wrapper while the seed request was still being reconciled;
  // the visible result was "发送提示词…" with the original request never
  // forwarded.  Prepare the seed once, send the returned original request
  // through the native transport, then verify history before clearing state.
  async function resumePending(id,record){
    if(!resumeHeaders||resumeHeaders.scope!==scope)throw Error('请先刷新页面再继续');
    const key=scope+'|'+id, headers=new Headers(resumeHeaders.headers);headers.set('content-type','application/json');
    const controller=new AbortController(), original=P.copy(record.original);
    try{
      const binding=await prepare(new URL('/api/v0/chat/completion',location.origin),JSON.stringify(original),{headers,signal:controller.signal});
      if(binding.replay)throw Error('预注入已完成，请刷新会话');
      const response=await nativeFetch(location.origin+'/api/v0/chat/completion',{method:'POST',headers:binding.headers||headers,body:binding.body,credentials:'same-origin',redirect:'error',signal:controller.signal});
      if(!response.ok||!response.body)throw Error('继续发送请求未成功');
      const reader=response.body.getReader();while(!(await reader.read()).done){}
      binding.release?.();
      const receipt=await recoverRecord(id,record,resumeHeaders.headers,controller.signal);
      if(!receipt?.original?.complete)throw Error('原消息仍未确认，请稍后再试');
      await preinjection.complete(key);
      clearPending();
    }catch(error){
      throw error;
    }finally{controller.abort();}
  }
  function showPending(id,record,empty=false){
    if(!document.body||!record.original)return;
    clearPending();
    const panel=document.createElement('div');panel.id='shell-pending';panel.setAttribute('role','status');panel.style.cssText='position:fixed;top:8px;left:12px;right:12px;padding:8px 12px;background:#eef3ff;color:#315fef;border-radius:12px;z-index:2147483646;font:13px sans-serif';
    panel.textContent=record.phase==='forwarding'?'发送结果待确认':'首条消息待发送';
    if(empty){const root=document.getElementById('root');if(root?.style&&root.dataset){root.dataset.shellPending=root.style.display||'default';root.style.display='none';}panel.style.cssText='position:fixed;inset:0;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:16px;background:var(--dsw-alias-bg-base,#fff);color:#315fef;z-index:2147483646;font:15px sans-serif';}
    const button=document.createElement('button');button.type='button';button.textContent='继续发送';button.style.cssText='margin-left:12px;min-height:44px;border:0;border-radius:8px;background:#fff;color:#315fef;padding:0 14px';
    button.onclick=async()=>{
      if(!resumeHeaders||resumeHeaders.scope!==scope){notify('请先刷新页面再继续');return;}button.disabled=true;
      const retryKey=scope+'|'+id;window.__shellPendingExplicitRetry=retryKey;
      try{await resumePending(id,record);if(window.__shellPendingExplicitRetry===retryKey)delete window.__shellPendingExplicitRetry;location.href=location.origin+'/a/chat/s/'+encodeURIComponent(id);}
      catch(error){if(window.__shellPendingExplicitRetry===retryKey)delete window.__shellPendingExplicitRetry;button.disabled=false;notify(error?.message||'继续发送失败');}
    };panel.append(button);if(empty){const back=document.createElement('button');back.type='button';back.textContent='新会话';back.style.cssText='min-height:44px;padding:0 18px;border:0;background:transparent;color:#666';back.onclick=()=>{location.href=location.origin+'/';};panel.append(back);}document.body.append(panel);
  }
  function replaceText(list,display){return [...list.filter(f=>!['THINK','RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),...P.fragments(display.text,display.reasoning)];}
  function capture(binding){
    let output='',messageId=null,changed=false,reported=false,uncertain=false,finalized=false,toolWork=null,completion;
    const retention=new P.Retention();
    const reducer=new P.OfficialReducer(s=>{const before=retention.revisions.length;retention.accept(s,config.retention);if(retention.revisions.length!==before)changed=true;});
    const reader=new P.SseReader(e=>{
      let data;try{data=JSON.parse(e.data);}catch{output+=(e.event==='message'?'':'event: '+e.event+'\n')+'data: '+e.data+'\n\n';return;}
      const ended=!finalized&&(e.event==='finish'||e.event==='close');if(ended)finalized=true;
      if(e.event==='ready'){messageId=data.response_message_id;binding.toolRequestId=data.request_message_id;if(binding.toolOrigin)binding.toolOrigin.message_id=data.request_message_id;if(binding.seedKey){const record=archive.preinjections[binding.seedKey];record.userRequestId=data.request_message_id;record.userResponseId=data.response_message_id;save();}}
      if(e.event==='title'&&binding.scope===scope&&sessionRecord(binding.session))data.content=P.initializationTitle(sessionRecord(binding.session));
      if(ended){
        if(binding.commandRevision&&binding.scope===scope&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'})){archive.commandRevisions||={};archive.commandRevisions[binding.commandRevision.key]=binding.commandRevision.signature;persist().catch(()=>notify('工具说明状态保存失败，下轮会重新附加说明'));}
        if(binding.turn&&binding.scope===scope&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'}))
          window.__shellOneShotPrompt?.complete(binding.turn,config).catch(()=>notify('一次性提示词状态保存失败，预约已保留'));
        if(binding.memoryRevision){archive.memoryRevisions[binding.memoryRevision.key]=binding.memoryRevision.revision;persist().catch(()=>notify('记忆版本保存失败，下轮会重送记忆'));}
        if(binding.withdrawnRevision){archive.withdrawnRevisionsSent[binding.withdrawnRevision.key]=binding.withdrawnRevision.signature;persist().catch(()=>notify('撤回原文状态保存失败，下轮会重送'));}
        if(window.ShellToolsAgent&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'}))toolWork=officialToolTurn(binding,messageId,P.messageText(reducer.root.response))||null;
        else setTimeout(()=>window.__shellSkillHandle?.(P.messageText(reducer.root.response),'official:'+binding.session+':'+messageId),250);
      }
      if(ended&&binding.seedKey&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'})){preinjection.complete(binding.seedKey).then(()=>notify('预设已发送',true),()=>notify('保存状态失败，请核对历史'));}
      if(ended&&config.retention&&!retention.revisions.length&&(reducer.root.response?.fragments||[]).some(f=>f.type==='TEMPLATE_RESPONSE'))notify('防撤回未成功：未收到可保留内容');
      if((e.event==='message'||e.event==='delta')&&data&&typeof data==='object'&&Object.hasOwn(data,'v')){
        try{reducer.apply(data);}catch{uncertain=true;output+=P.frame(e.event==='message'?'delta':e.event,data);notify('防撤回未确认：响应格式已变化');return;}
        // Our extra retention snapshots change the frontend's inherited path.
        // Explicitly resolve EVERY subsequent original top-level delta using
        // the independent server parser state to prevent cross-frame corruption.
        if(P.ToolProtocol.parse(P.messageText(reducer.root.response)).hasProtocol){
          const projected=P.copy(reducer.root.response);for(const f of projected.fragments||[])if(['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type))f.content=P.ToolProtocol.visible(f.content);
          // The official mobile renderer rejects mid-stream response-root SET.
          output+=P.frame('delta',{p:'response/fragments',o:'SET',v:projected.fragments||[]});
          if(projected.status)output+=P.frame('delta',{p:'response/status',o:'SET',v:projected.status==='FINISHED'&&binding.operation!=='/api/v0/chat/resume_stream'?'WIP':projected.status});
        }else output+=P.frame('delta',{...data,p:reducer.path,o:reducer.op});
        if(config.retention&&retention.revisions.length){const display=retention.display(true);display.text=P.ToolProtocol.visible(display.text);if(display.text!==retention.current.text||display.reasoning!==retention.current.reasoning)output+=P.frame('delta',{p:'response/fragments',o:'SET',v:replaceText(reducer.root.response?.fragments||[],display)});}
        if(binding.scope&&binding.scope===scope&&messageId!=null&&changed){
          const key=binding.scope+'|'+binding.session+'|'+messageId,previous=archive.records[key];archive.records[key]={current:P.copy(retention.current),revisions:P.copy(retention.revisions),...(host.usage?{usageEventId:previous?.usageEventId||crypto.randomUUID(),usageQueued:!!previous?.usageQueued}:{})};
          if(!reported){reported=true;persist().then(()=>{if(binding.scope===scope&&!uncertain){notify('防撤回已生效',false,'success');reportRetention(key);}},()=>{if(binding.scope===scope)notify('防撤回保存失败，请勿清除数据');});}else save();
        }
      }else if(!toolWork||!['finish','close'].includes(e.event))output+=P.frame(e.event==='message'?'delta':e.event,data);
    });
    return {feed(text){reader.feed(text);const out=output;output='';return out;},get waiting(){return !!toolWork;},complete(){
      return completion||=(async()=>{
        if(!toolWork){
          const raw=P.messageText(reducer.root.response),parsed=P.ToolProtocol.parse(raw);if(!(parsed.hasTool||(!parsed.hasFinal&&parsed.steps.length)))return '';
          const shown=P.ToolProtocol.display(raw,false);return P.frame('delta',{p:'response/fragments',o:'SET',v:[...(reducer.root.response?.fragments||[]).filter(f=>!['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),...P.fragments(shown).filter(f=>f.type==='RESPONSE')]})+P.frame('toast',{type:'error',content:'工具指令未执行；工具通道未就绪或本次请求未授权'} )+P.frame('delta',{p:'response/status',o:'SET',v:'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
        }
        const r=await toolWork;let out='';
        if(binding.scope!==scope)return P.frame('delta',{p:'response/status',o:'SET',v:'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
        const shown=r?window.ShellToolsAgent.displayText(r):P.ToolProtocol.display(P.messageText(reducer.root.response),false);
        if(shown)out+=P.frame('delta',{p:'response/fragments',o:'SET',v:[...(reducer.root.response?.fragments||[]).filter(f=>!['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),...P.fragments(shown).filter(f=>f.type==='RESPONSE')]});
        if(!r?.final)out+=P.frame('toast',{type:'error',content:'工具处理未完成，请点 > 查看记录；未自动重试'});
        return out+P.frame('delta',{p:'response/status',o:'SET',v:r?.final?'FINISHED':'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
      })();
    }};
  }
  window.fetch=async function(input,init){
    const url=urlOf(input);
    if(!url||url.origin!==location.origin)return nativeFetch(input,init);
    if(!isChat(url)){
      if(url.pathname==='/api/v0/chat/stop_stream')stop(init?.body);
      const headers=init?.headers||(typeof input==='object'?input.headers:undefined),signal=init?.signal||(typeof input==='object'?input.signal:undefined);
      const expectedScope=projectedPath(url)?await ensureScope(headers,signal):scope;
      let target=input;if(url.pathname==='/api/v0/chat/history_messages')target=typeof input==='object'?new Request(fullHistoryUrl(url).href,input):fullHistoryUrl(url).href;
      const response=await nativeFetch(target,init);
      if(url.pathname==='/api/v0/users/current'||projectedPath(url)){
        const text=await response.text();
        return new Response(observeJson(url,text,headers,init?.body,expectedScope),{status:response.status,statusText:response.statusText,headers:responseHeaders(response.headers)});
      }
      return response;
    }
    const request=new Request(input,init),body=await request.clone().text(),binding=await prepare(url,body,{headers:request.headers,signal:request.signal});
    if(binding.replay)return new Response(binding.replay,{headers:{'Content-Type':'text/event-stream'}});
    const headers=new Headers(request.headers);if(binding.headers)for(const[k,v]of binding.headers)headers.set(k,v);
    // GET resume requests carry their identifiers in the URL. Supplying even
    // an empty body makes Request throw before it can reach the official site.
    const options=['GET','HEAD'].includes(request.method)?{headers}:{body:binding.body,headers};
    let response;try{check(request.signal);response=await nativeFetch(new Request(request,options));}catch(error){binding.release?.();throw error;}
    if(binding.release&&response.body){const read=response.body.getReader();response=new Response(new ReadableStream({async pull(controller){try{const p=await read.read();if(p.done){binding.release();controller.close();}else controller.enqueue(p.value);}catch(error){binding.release();controller.error(error);}},cancel(){binding.release();return read.cancel();}}),{status:response.status,statusText:response.statusText,headers:response.headers});}else binding.release?.();
    if(!response.ok||!response.body||!response.headers.get('content-type')?.includes('text/event-stream'))return response;
    const parser=capture(binding),decoder=new TextDecoder(),encoder=new TextEncoder();
    const stream=response.body.pipeThrough(new TransformStream({transform(chunk,controller){controller.enqueue(encoder.encode(parser.feed(decoder.decode(chunk,{stream:true}))));},async flush(controller){controller.enqueue(encoder.encode(parser.feed(decoder.decode())));controller.enqueue(encoder.encode(await parser.complete()));}}));
    return new Response(stream,{status:response.status,statusText:response.statusText,headers:responseHeaders(response.headers)});
  };
  class EnhancedXHR extends EventTarget{
    constructor(){super();this.real=new NativeXHR();this.upload=this.real.upload;this.epoch=0;this.readyState=0;this.output='';this.seen=0;
      for(const type of ['readystatechange','progress','load','loadend','error','abort','timeout','loadstart'])this.real.addEventListener(type,e=>{
        this.readyState=this.real.readyState;
        if((type==='readystatechange'||type==='progress'||type==='load')&&this.readyState>=3)this.process();
        if(this.real.readyState===4&&this.parser?.waiting&&['readystatechange','progress','load','loadend'].includes(type)){
          this.readyState=3;
          if(!this.deferred){this.deferred=true;const epoch=this.epoch;this.parser.complete().then(tail=>{
            if(epoch!==this.epoch)return;this.output+=tail;
            const fire=t=>{const e=t==='progress'?new ProgressEvent(t,{loaded:this.output.length,lengthComputable:false}):new Event(t);this.dispatchEvent(e);this['on'+t]?.(e);};
            fire('readystatechange');fire('progress');this.readyState=4;fire('readystatechange');fire('load');fire('loadend');this.binding?.release?.();
          }).catch(()=>{if(epoch!==this.epoch)return;this.failed=true;this.readyState=4;for(const t of ['readystatechange','error','loadend']){const e=new Event(t);this.dispatchEvent(e);this['on'+t]?.(e);}this.binding?.release?.();});}
          return;
        }
        const event=type==='progress'?new ProgressEvent(type,{loaded:e.loaded,total:e.total,lengthComputable:e.lengthComputable}):new Event(type);
        if(['loadend','error','abort','timeout'].includes(type))this.binding?.release?.();
        this.dispatchEvent(event);if(typeof this['on'+type]==='function')this['on'+type](event);
      });
    }
    open(method,url,async=true,user,password){this.abortController?.abort();this.binding?.release?.();this.epoch++;this.deferred=false;this.headers=new Headers();this.virtual=false;this.failed=false;this.jsonOutput=null;this.url=urlOf(url);this.binding=null;this.parser=null;this.output='';this.seen=0;this.async=async;this.real.open(method,this.url?fullHistoryUrl(this.url).href:url,async,user,password);}
    send(body){
      const epoch=this.epoch;
      const dispatch=(body,overrides)=>{const headers=new Headers(this.headers);if(overrides)for(const[k,v]of overrides)headers.set(k,v);for(const[k,v]of headers)this.real.setRequestHeader(k,v);this.real.send(body);};
      this.requestBody=body;
      const fail=error=>{if(epoch!==this.epoch)return;this.failed=true;this.readyState=4;notify(error.message);for(const type of ['readystatechange','error','loadend']){const event=new Event(type);this.dispatchEvent(event);this['on'+type]?.(event);}};
      if(!isChat(this.url)){if(this.url?.pathname==='/api/v0/chat/stop_stream')stop(body);const send=expectedScope=>{if(epoch!==this.epoch)return;this.expectedScope=expectedScope;dispatch(body);};if(projectedPath(this.url)){this.abortController=new AbortController();ensureScope(this.headers,this.abortController.signal).then(send,fail);}else send(scope);return;}
      if(!this.async){throw Error('增强功能不支持同步聊天请求');}
      this.abortController=new AbortController();
      prepare(this.url,body,{headers:this.headers,signal:this.abortController.signal}).then(binding=>{if(epoch!==this.epoch){binding.release?.();return;}this.binding=binding;if(binding.replay){this.replay(binding.replay);return;}dispatch(binding.body,binding.headers);},fail);
    }
    replay(text){this.virtual=true;const epoch=this.epoch,fire=type=>{const event=type==='progress'?new ProgressEvent(type,{loaded:this.output.length,lengthComputable:false}):new Event(type);this.dispatchEvent(event);this['on'+type]?.(event);};fire('loadstart');this.readyState=2;fire('readystatechange');if(epoch!==this.epoch)return;this.output=text;this.readyState=3;fire('readystatechange');fire('progress');if(epoch!==this.epoch)return;this.readyState=4;fire('readystatechange');fire('load');fire('loadend');}
    process(){
      if(this.real.responseType==='json'&&this.readyState===4){this.jsonOutput=JSON.parse(observeJson(this.url,JSON.stringify(this.real.response),this.headers,this.requestBody,this.expectedScope));return;}
      if(this.real.responseType&&this.real.responseType!=='text')return;
      let raw;try{raw=this.real.responseText;}catch{return;}
      if(this.binding&&this.real.getResponseHeader('content-type')?.includes('text/event-stream')){
        this.parser ||= capture(this.binding);this.output+=this.parser.feed(raw.slice(this.seen));this.seen=raw.length;
      }else this.output=this.readyState===4&&this.url?observeJson(this.url,raw,this.headers,this.requestBody,this.expectedScope):projectedPath(this.url)?'':raw;
    }
    get responseText(){return this.output;}get response(){return !this.real.responseType||this.real.responseType==='text'?this.output:this.real.responseType==='json'&&this.readyState===4?this.jsonOutput:this.real.response;}
    get status(){return this.failed?0:this.virtual?200:this.real.status;}get statusText(){return this.failed?'':this.virtual?'OK':this.real.statusText;}get responseURL(){return this.virtual?this.url.href:this.real.responseURL;}get responseXML(){return this.real.responseXML;}
    get responseType(){return this.real.responseType;}set responseType(v){this.real.responseType=v;}get timeout(){return this.real.timeout;}set timeout(v){this.real.timeout=v;}
    get withCredentials(){return this.real.withCredentials;}set withCredentials(v){this.real.withCredentials=v;}
    setRequestHeader(k,v){this.headers.append(k,v);}getAllResponseHeaders(){return this.virtual?'content-type: text/event-stream\r\n':this.real.getAllResponseHeaders();}getResponseHeader(k){return this.virtual?(k.toLowerCase()==='content-type'?'text/event-stream':null):this.real.getResponseHeader(k);}overrideMimeType(v){this.real.overrideMimeType(v);}
    abort(){this.epoch++;this.abortController?.abort();this.binding?.release?.();this.real.abort();}
  }
  for(const [k,v] of Object.entries({UNSENT:0,OPENED:1,HEADERS_RECEIVED:2,LOADING:3,DONE:4})){EnhancedXHR[k]=v;EnhancedXHR.prototype[k]=v;}
  window.XMLHttpRequest=EnhancedXHR;
  window.addEventListener('pagehide',()=>{for(const value of running.values())value.controller.abort();for(const controller of toolControllers.values())controller.abort();if(saveTimer){clearTimeout(saveTimer);saveTimer=null;persist().catch(()=>{});}});
  ready.catch(()=>notify('增强设置读取失败，未覆盖本机数据；聊天增强暂不可用'));
})();
