/* Official-mode enhancement. Does not change login, endpoints, modes or UI layout. */
(function(){
  'use strict';
  if(location.origin!=='https://chat.deepseek.com'||window.__shellOfficial||!window.ShellHost)return;
  window.__shellOfficial=true;
  const P=window.ShellProtocol,host=window.ShellHost,NativeXHR=window.XMLHttpRequest,nativeFetch=window.fetch.bind(window);
  const diagnostic=(event,data)=>{try{if(window.__shellFlow)window.__shellFlow(event,{sourceMode:'official',...data});else host.toolDiagnostic?.(event,data||{});}catch{}};
  const diagnosticTags=raw=>[...new Set(Array.from(String(raw||'').matchAll(/<\/?\s*(tool_step|tool_use|tool_call|final[\w -]{0,12})\s*>/gi),m=>m[1].trim().toLowerCase()).filter(tag=>['tool_step','tool_use','tool_call','final_answer','final answer','final-answer'].includes(tag)))];
  const diagnosticId=()=>crypto.randomUUID();
  let config,scope=null,archive={schema:1,records:{},prompts:{},preinjections:{},memoryRevisions:{},withdrawnRevisionsSent:{}},writes=Promise.resolve(),saveTimer,preinjection,officialRuntime,persistenceError=false;
  const running=new Map(),toolRuns=new Map(),toolControllers=new Map();let resumeHeaders=null,identityHeader=null,identityEpoch=0,identityPending=null,skillDispatch=null;
  const KEEPALIVE=': shell-keepalive\n\n',KEEPALIVE_MS=10000;
  // Observe the original runtime; never replace its auth or PoW modules.
  (window.rspackChunk_deepseek_chat ||= []).push([['shell-preinjection-runtime'],{},runtime=>{officialRuntime=runtime;}]);
  const ready=host.load().then(c=>{config=c&&typeof c==='object'?c:{};if(config.serverPromptsOnly||config.managedPromptsOnly){config.prompt='';config.promptDelivery='file-first';}if(!P.emptyLocalData(config.data)){if(config.data.schema!==1||!config.data.records||typeof config.data.records!=='object'||Array.isArray(config.data.records))throw Error('保留数据格式不兼容');archive=config.data;archive.prompts ||= {};}archive.preinjections||={};archive.memoryRevisions||={};archive.withdrawnRevisionsSent||={};preinjection=new P.Preinjection(archive.preinjections,persist,host.usage?event=>host.usage(event):null);return config;}).catch(error=>{persistenceError=true;config={};archive={schema:1,records:{},prompts:{},preinjections:{},memoryRevisions:{},withdrawnRevisionsSent:{}};preinjection=new P.Preinjection(archive.preinjections,persist,null);host.notice?.('本机保留数据暂时无法读取，原数据未被覆盖；请重启应用后重试','warning');return config;});
  window.__shellOfficialScope=()=>scope||'';
  const officialTransports=new Set();
  function enterOfficialTransport(){
    const id={};officialTransports.add(id);
    return ()=>officialTransports.delete(id);
  }
  window.__shellOfficialBusy=()=>running.size>0||toolRuns.size>0||localBranchBusy||officialTransports.size>0||takeoverRuns.size>0||!!inlineSend||!!quotaProbe;
  let noticeTimer;
  function notify(text,temporary=false,kind='warning'){let el=document.getElementById('shell-official-status');clearTimeout(noticeTimer);if(host.notice){el?.remove?.();host.notice(text,temporary?'info':kind);return;}if(!el){el=document.createElement('div');el.id='shell-official-status';el.setAttribute('role','status');el.style.cssText='position:fixed;top:8px;left:12px;right:12px;background:#fff3d8;color:#563700;padding:10px;border-radius:10px;z-index:2147483647;font:13px sans-serif';document.body.append(el);}el.hidden=false;el.textContent=text;noticeTimer=setTimeout(()=>{el.hidden=true;},temporary?1500:2500);}
  function persist(){if(persistenceError)return Promise.reject(new Error('本机数据处于保护状态，未覆盖原存档'));const data=P.copy(archive);const pending=writes.then(()=>host.save(data));writes=pending.catch(()=>notify('本机保存失败，请勿清除数据'));return pending;}
  function save(){if(saveTimer)return;saveTimer=setTimeout(()=>{saveTimer=null;persist().catch(()=>{});},150);}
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
  function setScope(next){if(scope!==next){host.localToolContext?.('').catch(()=>{});for(const value of running.values())value.controller.abort();for(const controller of toolControllers.values())controller.abort();for(const controller of takeoverRuns.values())controller.abort();inlineSend?.controller.abort();skillDispatch?.controller.abort();quotaProbe?.abort();resumeHeaders=null;newTakeoverSession=null;pendingHomeTakeover=null;clearPending();for(const entry of warmed.values())entry.controller.abort();warmed.clear();}scope=next;scheduleQuotaBanner();if(next)void loadContinuations(next);}
  async function ensureScope(headers,signal){
    await ready;check(signal);const authorization=new Headers(headers||{}).get('authorization');
    if(scope&&(!authorization||authorization===identityHeader)){
      const account=scope;await bounded(loadContinuations(account),signal);
      if(scope!==account)throw Error('账号状态已变化，请刷新');
      return account;
    }
    if(!authorization)throw Error('账号尚未就绪，请刷新');
    if(identityPending?.authorization===authorization)return bounded(identityPending.promise,signal,20000);
    const epoch=++identityEpoch;setScope(null);
    const promise=(async()=>{const data=await business('/api/v0/users/current',privateHeaders(headers),undefined,undefined,'GET');
      const id=String(data?.user?.id||data?.id||'');
      if(epoch!==identityEpoch||!id)throw Error('账号状态已变化，请刷新');
      identityHeader=authorization;setScope(id);await loadContinuations(id);
      if(scope!==id)throw Error('账号状态已变化，请刷新');
      return id;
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
  // Stable attachments (preset template, command instructions) are uploaded while idle and each
  // upload is consumed at most once, so a send is identical to uploading at that moment.
  const warmed=new Map(),WARM_TTL=1800000;let warming=null;
  async function warmKey(name,text){const digest=await crypto.subtle.digest('SHA-256',new TextEncoder().encode(name+'|'+text));return scope+'|'+Array.from(new Uint8Array(digest),b=>b.toString(16).padStart(2,'0')).join('');}
  async function takeWarm(name,text,headers,signal){
    if(!scope)return null;const owner=scope,key=await warmKey(name,text),entry=warmed.get(key);if(!entry)return null;warmed.delete(key);
    try{
      const file=await bounded(entry.promise,signal,30000);if(owner!==scope||Date.now()-entry.at>WARM_TTL)return null;
      if(Date.now()-entry.at>300000){const result=await business('/api/v0/file/fetch_files?file_ids='+encodeURIComponent(file.id),privateHeaders(headers),signal,undefined,'GET');if(result?.files?.find(f=>f.id===file.id)?.status!=='SUCCESS')return null;}
      return file;
    }catch{check(signal);return null;}
  }
  function prewarm(files){
    if(!scope||!resumeHeaders||resumeHeaders.scope!==scope||!officialRuntime)return;
    const owner=scope,headers=new Headers(resumeHeaders.headers);
    for(const file of files){
      if(!file?.name||typeof file.content!=='string'||!file.content.trim()||file.content.length>200000)continue;
      warmKey(file.name,file.content).then(key=>{
        if(owner!==scope||warmed.has(key)||warmed.size>=8)return;
        const controller=new AbortController(),promise=uploadToolFile(new File([file.content],file.name,{type:'text/plain'}),headers,controller.signal);
        warmed.set(key,{promise,controller,at:Date.now()});promise.catch(()=>{if(warmed.get(key)?.promise===promise)warmed.delete(key);});
      }).catch(()=>{});
    }
  }
  function warmNext(session){
    if(warming)return;
    warming=(async()=>{
      const c=await ready;if(!scope||persistenceError||c.serverPromptsOnly||c.managedPromptsOnly)return;
      if(takeoverUploadsHere()||session&&takeoverBranch(session)?.inline)return;
      const plan=await window.__shellOneShotPrompt?.state(c),files=[];
      if((plan?.baseEnabled??c.promptEnabled??!!c.prompt)&&host.resolvePrompt){const resolved=await host.resolvePrompt();if(typeof resolved?.content==='string')files.push({name:P.seedFilename,content:resolved.content},...(Array.isArray(resolved.files)?resolved.files:[]));}
      if(session&&typeof window.__shellSeedFiles==='function'){
        await registerMemory(scope+'|'+session);
        files.push(...await officialSeedFiles(scope+'|'+session));
      }
      else if(typeof window.__shellOfficialSkillPrompt==='function')files.push({name:'Shell-命令说明.txt',content:String(await window.__shellOfficialSkillPrompt()||'')});
      if(!takeoverUploadsHere())prewarm(files);
    })().catch(()=>{}).finally(()=>{warming=null;});
  }
  async function uploadSeed(text,headers,signal,name=P.seedFilename){
    const account=scope;
    const file=await takeWarm(name,text,headers,signal)||await uploadToolFile(new File([text],name,{type:'text/plain'}),headers,signal);
    if(host.continuationConsent&&account&&scope===account&&!persistenceError&&!name.startsWith('Shell-API-续聊'))
      rememberContinuationFile(account,file,{name,text,...(name==='记忆.txt'?{shellMemory:true}:{})});
    return file;
  }
  function rememberContinuationFile(account,file,value){
    if(typeof value.text!=='string'||value.text.length>200000||!file?.id)return;
    archive.continuationFiles||={};
    const records=archive.continuationFiles[account]||={};
    if(!Object.hasOwn(records,file.id)){
      const ids=Object.keys(records);
      let retained=ids.reduce((n,id)=>n+records[id].text.length,0);
      while(ids.length&&(ids.length>=48||retained+value.text.length>400000)){
        const id=ids.shift();retained-=records[id].text.length;delete records[id];
      }
      records[file.id]=value;save();
    }
  }
  async function cacheUploadedText(account,form,body){
    if(!host.continuationConsent||!account||scope!==account||persistenceError)return;
    const attached=form instanceof FormData?form.get('file'):null;
    if(!(attached instanceof File))return;
    const result=typeof body==='string'?JSON.parse(body):body;
    if(result?.code!==0||result?.data?.biz_code!==0)return;
    let text=null;
    if(attached.size<=200000&&(/^text\//i.test(attached.type)||/\.(?:txt|md|json|csv|log|xml|ya?ml|html|js|css|py|kt|java|toml)$/i.test(attached.name))){
      try{text=new TextDecoder('utf-8',{fatal:true}).decode(await attached.arrayBuffer());}catch{}
    }
    const name=attached.name.slice(0,120);
    if(scope===account)rememberContinuationFile(account,result.data.biz_data,{name,text:text??('[当前 API 无法读取此附件：'+name+']')});
  }
  async function uploadToolFile(blob,headers,signal){
    const name=blob.name;
    const path='/api/v0/file/upload_file',authenticated=await proof(path,headers,signal);
    const form=new FormData();form.append('file',blob);
    const file=await business(path,authenticated,signal,form);
    if(typeof file?.id!=='string'||!file.id)throw Error('官网文件上传未确认，原消息未发送');
    const deadline=Date.now()+180000;let wait=120;
    for(;;){
      const result=await business('/api/v0/file/fetch_files?file_ids='+encodeURIComponent(file.id),privateHeaders(headers),signal,undefined,'GET');
      const found=result?.files?.find(f=>f.id===file.id);
      if(found?.status==='SUCCESS')return {id:file.id,file_name:name,status:'SUCCESS'};
      if(!found||!['PENDING','PARSING'].includes(found.status)||Date.now()>deadline)throw Error('官网预注入文件解析未成功，原消息未发送');
      await bounded(new Promise(resolve=>setTimeout(resolve,wait)),signal,1000);wait=Math.min(500,Math.round(wait*1.6));
    }
  }
  async function readHistory(sessionId,headers,signal){
    const data=await bounded(business('/api/v0/chat/history_messages?chat_session_id='+encodeURIComponent(sessionId),privateHeaders(headers),signal,undefined,'GET'),signal,20000);
    if(data?.chat_session?.id!==sessionId||!Array.isArray(data.chat_messages))throw Error('会话记录未确认，请刷新后重试');return data;
  }
  window.__shellSkillSending=(key,id)=>skillDispatch?.record.key===key&&skillDispatch.item.id===id?'发送中…':'';
  window.__shellSendSkillAttachment=async(key,id)=>{
    await ready;
    const r=Object.values(archive.toolTraces||{}).find(record=>record.key===key&&record.account===scope),item=r?.skillRequests?.find(item=>item.id===id);
    if(!item){notify('Skill 请求已失效，请回到原对话');throw Error('Skill 请求已失效，请回到原对话');}
    if(item.sent||skillDispatch)return;
    const pending={record:r,item,controller:new AbortController(),queued:false,claimed:false};skillDispatch=pending;window.ShellToolsAgent?.register(r);
    let editor,inserted=false;
    const current=()=>{
      check(pending.controller.signal);
      if(scope!==r.account)throw Error('账号已切换');
      if(decodeURIComponent(location.pathname.split('/a/chat/s/')[1]||'').replace(/\/$/,'')!==r.session)throw Error('请回到请求该 Skill 的对话再发送');
      if(running.size||toolRuns.size)throw Error('请等待当前回复完成再发送 Skill');
    };
    const visible=el=>!!el?.isConnected&&el.getBoundingClientRect().width>0&&el.getBoundingClientRect().height>0;
    const setText=text=>{Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype,'value').set.call(editor,text);editor.dispatchEvent(new Event('input',{bubbles:true}));};
    try{
      current();if(!resumeHeaders||resumeHeaders.scope!==scope)throw Error('请先刷新页面，再发送 Skill');
      editor=[...document.querySelectorAll('textarea')].reverse().find(el=>visible(el)&&!el.disabled&&!el.closest('[role="dialog"]'));
      if(!editor)throw Error('未找到官网输入框，请刷新后重试');
      if(editor.value!=='')throw Error('请先发送或清空输入框中的草稿，再发送 Skill');
      const headers=new Headers(resumeHeaders.headers),catalog=JSON.parse(await window.ShellSkills.list()||'[]');current();
      if(!catalog.some(skill=>skill.id===id))throw Error('该 Skill 已删除，请选择其他 Skill');
      if(item.pending&&item.file){
        const history=await readHistory(r.session,headers,pending.controller.signal);current();
        if(history.chat_messages.some(message=>message.role==='USER'&&message.ref_file_ids?.includes(item.file.id))){item.sent=true;delete item.pending;await persist();return;}
        delete item.pending;
      }
      if(!item.file){
        const skill=JSON.parse(await window.ShellSkills.read(id,2)||'{}');current();
        if(skill.ok!==true||typeof skill.content!=='string'||skill.truncated===true)throw Error(skill.error||'Skill 完整内容读取失败，未发送');
        const name=String(skill.name||item.name||'Skill').replace(/[\\/:*?"<>|\x00-\x1f]/g,'_').slice(0,80).replace(/\.(?:txt|md)$/i,'')+'.md';
        item.file=await bounded(uploadSeed(skill.content,headers,pending.controller.signal,name),pending.controller.signal,210000);current();await persist();
      }
      current();if(!visible(editor)||editor.value!=='')throw Error('输入框已改变，Skill 未发送；请保留草稿后重试');
      const receipt=new Promise((resolve,reject)=>{pending.resolve=resolve;pending.reject=reject;});receipt.catch(()=>{});
      setText('请参阅附件内容');inserted=true;
      let button;
      for(let attempt=0;attempt<30;attempt++){
        await new Promise(resolve=>setTimeout(resolve,50));current();
        if(editor.value!=='请参阅附件内容')throw Error('输入内容已改变，Skill 未发送');
        for(let owner=editor,depth=0;owner&&depth<12;owner=owner.parentElement,depth++){
          button=[...owner.querySelectorAll('button[type="submit"],[data-testid*="send" i],[aria-label*="发送"],[aria-label*="send" i],[role="button"].ds-button--primary.ds-button--circle')].find(el=>visible(el)&&!el.disabled&&el.getAttribute('aria-disabled')!=='true'&&!el.classList.contains('ds-button--disabled'));
          if(button)break;
        }
        if(button)break;
      }
      if(!button)throw Error('官网发送按钮尚未就绪，请稍后重试');
      pending.queued=true;button.click();await bounded(receipt,pending.controller.signal,30000);await persist();
    }catch(error){
      if(inserted&&!pending.claimed&&editor?.value==='请参阅附件内容')setText('');
      notify(error.message||'Skill 附件发送失败，请重试');throw error;
    }finally{if(skillDispatch===pending)skillDispatch=null;pending.controller.abort();window.ShellToolsAgent?.register(r);}
  };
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
      if(attempt<3)await bounded(new Promise(resolve=>setTimeout(resolve,300)),signal,600);
    }
    throw Error('初始化仍未完成，请刷新后继续；不会重复发送');
  }
  function stop(body){try{const data=JSON.parse(body),key=scope+'|'+data.chat_session_id;for(const value of running.values())if(value.session===data.chat_session_id)value.controller.abort();toolControllers.get(key)?.abort();const takeover=takeoverRuns.get(key);takeover?.abort();return !!takeover;}catch{return false;}}
  async function attachChangedCommands(data,binding,transport){
    if(!scope||!window.ShellSkills?.prompt)return;
    if(!window.__shellOfficialSkillPrompt){if(!host.localToolCatalog)return;const catalog=await host.localToolCatalog();if(catalog?.ok!==true)throw Error('本地工具目录暂不可用，原消息未发送');if(!catalog.tools?.some(tool=>tool.enabled))return;}
    const content=String(await (window.__shellOfficialSkillPrompt?window.__shellOfficialSkillPrompt():window.ShellSkills.prompt())||'');if(!content.trim())throw Error('工具说明为空，原消息未发送');
    const digest=await crypto.subtle.digest('SHA-256',new TextEncoder().encode(content)),signature=Array.from(new Uint8Array(digest),b=>b.toString(16).padStart(2,'0')).join('');
    const key=scope+'|'+data.chat_session_id;archive.commandRevisions||={};
    if(archive.commandRevisions[key]===signature)return;
    // First-turn seed already contains the current commands; never upload them twice.
    if(!binding.seedKey){
      P.assertAttachmentCapacity(data.ref_file_ids||[],1,'本地工具说明');
      const file=await uploadSeed(content,transport.headers,transport.signal,'Shell-本地工具说明.txt');
      check(transport.signal);if(scope!==binding.scope)throw Error('账号已切换，原消息未发送');
      data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];binding.body=JSON.stringify(data);
    }
    binding.commandRevision={key,signature};
  }
  async function attachChangedMemory(data,binding,transport){
    if(config?.memoryEnabled!==true||!scope||!window.__shellMemorySnapshot||data.parent_message_id===null)return;
    const key=scope+'|'+data.chat_session_id,snapshot=await window.__shellMemorySnapshot(key);
    const last=archive.memoryRevisions[key]??archive.preinjections[key]?.memoryRevision??0;
    if(snapshot.revision===last)return;
    P.assertAttachmentCapacity(data.ref_file_ids||[],1,'记忆文件');
    const file=await uploadSeed(snapshot.content,transport.headers,transport.signal,snapshot.name);
    data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];
    binding.memoryRevision={key,revision:snapshot.revision};
    binding.body=JSON.stringify(data);
  }
  function registerMemory(key,title){
    if(config?.memoryEnabled===true)return window.ShellConversationMemory?.register(key,title,'official');
  }
  async function officialSeedFiles(key){
    const files=await window.__shellSeedFiles(key,config?.memoryEnabled===true);
    return config?.memoryEnabled===true?files:files.filter(file=>file.name!=='记忆.txt');
  }
  const preloadedMemory=new Set();
  function preloadMemory(id,title){
    if(config?.memoryEnabled!==true||!scope||!id||!window.__shellMemorySnapshot)return;
    const key=scope+'|'+id;
    if(preloadedMemory.has(key))return;
    preloadedMemory.add(key);
    Promise.resolve(registerMemory(key,title)).then(()=>scope+'|'+id===key?window.__shellMemorySnapshot(key):null)
      .catch(()=>preloadedMemory.delete(key));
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
    P.assertAttachmentCapacity(data.ref_file_ids||[],1,'撤回原文');
    const file=await uploadSeed(content,transport.headers,transport.signal,'Shell-撤回原文.txt');
    data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];binding.withdrawnRevision={key:prefix,signature};binding.body=JSON.stringify(data);
  }
  async function prepare(url,body,transport={}){
    const pendingSkill=skillDispatch?.queued?skillDispatch:null;
    const c=await ready;
    if(!isChat(url))return {body};
    if(body==null&&url.pathname.endsWith('/resume_stream'))body='';
    if(typeof body!=='string')return {body};
    if(host.authorize)await host.authorize();
    let data;try{data=body?JSON.parse(body):{};}catch{return {body};}
    P.assertAttachmentCapacity(data.ref_file_ids||[],0,'本条消息');
    if(url.pathname==='/api/v0/chat/resume_stream'&&!data.chat_session_id)
      data.chat_session_id=url.searchParams.get('chat_session_id');
    if(typeof data.chat_session_id!=='string')return {body};
    Object.assign(c,await host.featureState?.());
    if(new Headers(transport.headers||{}).has('authorization'))await ensureScope(transport.headers,transport.signal);
    if(scope&&new Headers(transport.headers||{}).has('authorization'))resumeHeaders={scope,headers:privateHeaders(transport.headers)};
    const session=data.chat_session_id,key=scope+'|'+session;
    const home=pendingHomeTakeover;
    if(home?.account===scope&&home.id===session&&data.parent_message_id==null&&url.pathname.endsWith('/completion')){
      await (home.binding||=bindHomeTakeover(home));
      check(transport.signal);
      if(scope!==home.account)throw Error('账号状态已变化，请刷新');
    }
    let branch=takeoverBranch(session);
    if(scope&&!branch&&c.newChatTakeover===true&&emptyQuotaSessions.has(key)&&data.parent_message_id==null&&url.pathname.endsWith('/completion')){
      const entry={id:session,key,account:scope,newSession:true,nativeMessages:true};
      const approval=await host.continuationCheck?.(key,true);
      check(transport.signal);
      if(approval&&entry.account===scope&&(quotaPage()===session||quotaPage()==='')){
        branch=await activateTakeover(entry,approval,quotaForPage(session));
      }else throw Error('新对话 API 接管未就绪，请检查当前连接');
    }
    if(scope&&branch){
      const headers=privateHeaders(transport.headers);
      const requested=Number(data.response_message_id??data.message_id??url.searchParams.get('response_message_id')??url.searchParams.get('message_id')??branch.rows?.at(-1)?.message_id);
      const cached=branch.rows?.find(row=>row.message_id===requested&&row.role==='ASSISTANT');
      if(url.pathname.endsWith('/resume_stream')&&cached)return {takeover:true,cached,scope,session:data.chat_session_id};
      const retry=url.pathname.endsWith('/regenerate');
      if(branch.inline&&(retry||url.pathname.endsWith('/completion')))return {takeover:true,branch,data,headers,scope,session,retry};
      if(branch.inline&&/\/(?:continue|edit_message)$/.test(url.pathname))throw Error('API 接管期间，请在原输入框发送新消息');
      if(!branch.inline&&url.pathname.endsWith('/completion')&&data.parent_message_id!=null&&data.parent_message_id===branch.rows?.at(-1)?.message_id){
        data.parent_message_id=branch.officialHead;body=JSON.stringify(data);
      }
    }
    if(scope&&url.pathname.endsWith('/resume_stream')){
      const id=Number(data.response_message_id??data.message_id??url.searchParams.get('response_message_id')??url.searchParams.get('message_id'));
      const trace=archive.toolTraces?.[key+'|'+id];
      if(trace?.account===scope&&trace.session===session){
        const work=toolRuns.get(key);
        if(work)await bounded(work,transport.signal);
        if(scope!==trace.account)throw Error('账号状态已改变，无法恢复回复');
        const requestId=trace.origin?.message_id??trace.requestId;
        if(Number.isSafeInteger(requestId)){
          const done=!!trace.final||trace.phase==='awaiting-skill';
          const text=toolDisplay(trace)||'工具处理未完成，未自动重试。请点 > 查看记录。';
          const response={message_id:trace.messageId,parent_id:requestId,role:'ASSISTANT',
            status:done?'FINISHED':'INCOMPLETE',fragments:P.fragments(text)};
          return {replay:P.frame('ready',{request_message_id:requestId,response_message_id:trace.messageId,model_type:'default'})
            +P.frame('delta',{v:{response}})+P.frame('finish',{})+P.frame('close',{})};
        }
      }
    }
    const turnPlan=await window.__shellOneShotPrompt?.state(c);
    const promptEnabled=turnPlan?.baseEnabled??c.promptEnabled??!!c.prompt;
    if(scope)await registerMemory(scope+'|'+data.chat_session_id);
    const binding={body,session:data.chat_session_id,scope,operation:url.pathname,originalDraft:data.prompt,flowId:globalThis.crypto?.randomUUID?.()||Date.now().toString(16)+'-'+Math.random().toString(16).slice(2),diagnosticStarted:Date.now()};
    diagnostic('official_request_started',{flowId:binding.flowId,phase:'request_intercepted',requestPath:url.pathname.split('/').at(-1),attachmentCount:data.ref_file_ids?.length||0});
    if(pendingSkill&&data.prompt==='请参阅附件内容'){
      check(pendingSkill.controller.signal);
      if(pendingSkill.record.account!==scope||pendingSkill.record.session!==binding.session)throw Error('账号或对话已改变，Skill 未发送');
      binding.skillCandidate=pendingSkill;
    }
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
      P.assertAttachmentCapacity(data.ref_file_ids||[],1,'持久化提示词');
      for(const extra of resolved.files||[])if(!extra?.name||typeof extra.content!=='string'||!extra.content.trim())throw Error('预注入附件读取失败，原消息未发送');
      const [promptFile,...extraFiles]=await Promise.all([{name:P.seedFilename,content:resolved.content},...(resolved.files||[])].map(file=>uploadSeed(file.content,transport.headers,transport.signal,file.name)));
      if(!promptFile?.id)throw Error('持久化提示词附件未准备好，未发送');
      data.ref_file_ids=[...(data.ref_file_ids||[]),promptFile.id,...extraFiles.map(file=>file.id)];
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
            requiredFiles:c.memoryEnabled===true?P.seedFilenames.slice(1):P.seedFilenames.slice(1,2),
            extraFiles:()=>{if(typeof window.__shellSeedFiles!=='function')throw Error('工具说明未就绪，原消息未发送');return officialSeedFiles(scope+'|'+data.chat_session_id);},
            uploadExtra:(extra,signal)=>uploadSeed(extra.content,transport.headers,signal,extra.name),
            fastSeed:true,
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
    if(binding.skillCandidate){
      if(data.ref_file_ids?.length)throw Error('请先发送或移除输入框中的其他附件，再发送 Skill');
      const pending=binding.skillCandidate;check(pending.controller.signal);if(pending.claimed)throw Error('Skill 正在发送，请勿重复发送');pending.claimed=true;
      data.ref_file_ids=[pending.item.file.id];pending.item.pending=true;binding.skillDelivery=pending;
      await persist();
    }
    const turns=window.__shellOneShotPrompt;
    try{
      binding.turn=await turns?.begin(plan||{},scope+'|'+binding.session);
      const turnFiles=binding.turn?.files||[];P.assertAttachmentCapacity(data.ref_file_ids||[],turnFiles.length,'本次提示词');
      // Each attach step appends its own ID synchronously after its upload, so running them together loses nothing.
      const steps=await Promise.allSettled([Promise.all(turnFiles.map(extra=>uploadSeed(extra.content,transport.headers,transport.signal,extra.name))),attachChangedCommands(data,binding,transport),attachChangedMemory(data,binding,transport),attachWithdrawn(data,binding,transport)]);
      const failed=steps.find(step=>step.status==='rejected');if(failed)throw failed.reason;
      data.ref_file_ids=[...(data.ref_file_ids||[]),...steps[0].value.map(file=>file.id)];P.assertAttachmentCapacity(data.ref_file_ids,0,'本条消息');
      binding.body=JSON.stringify(data);
      if(binding.seedKey){archive.preinjections[binding.seedKey].userFiles=[...(data.ref_file_ids||[])];await persist();}
      const release=binding.release;
      binding.release=()=>{release?.();turns?.release(binding.turn);};
    }catch(error){binding.skillDelivery?.reject(error);turns?.release(binding.turn);binding.release?.();throw error;}
    return binding;
  }
  const deletionPath=url=>url&&/^\/api\/v0\/chat_session\/delete(?:_all)?$/.test(url.pathname);
  const projectedPath=url=>deletionPath(url)||url&&/^\/api\/v0\/(chat\/history_messages|chat_session\/(fetch_page|get|create|update|update_title))$/.test(url.pathname);
  function sessionRecord(id){return scope&&archive.preinjections[scope+'|'+id];}
  function refreshToolView(session){window.ShellToolsAgent?.setView(session,[
    ...Object.values(archive.toolTraces||{}).filter(r=>r.account===scope&&r.session===session).map(r=>({message_id:r.messageId,shell_tools:r})),
    ...(takeoverBranch(session)?.rows||[]).filter(row=>row.shell_tools)
  ],scope+'|'+session);}
  const toolDisplay=r=>r.final||window.ShellToolsAgent?.displayText(r)||'';
  const replaceReply=(list,text)=>[...(list||[]).filter(f=>!['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),
    ...P.fragments(text).filter(f=>f.type==='RESPONSE')];
  function toolProjection(session,messages,meta){
    const agent=window.ShellToolsAgent,hidden=new Set(),parents=new Map(),finals=new Map(),handled=new Set();
    for(const r of Object.values(archive.toolTraces||{}))if(r.account===scope&&r.session===session){handled.add(r.messageId);if(r.final||agent&&(r.phase==='failed'||r.skillRequests))finals.set(r.messageId,toolDisplay(r));for(const id of r.hiddenIds||[]){hidden.add(id);parents.set(id,r.messageId);}}
    for(const r of Object.values(archive.toolTraces||{}))if(r.account===scope&&r.session===session)diagnostic('history_tool_projection',{phase:r.phase||'unknown',messageId:r.messageId,currentMessageId:meta?.current_message_id??0,hiddenCount:(r.hiddenIds||[]).length,historyCount:messages.length,hasFinal:!!r.final,finalLength:r.final?.length||0,visibleMessagePresent:messages.some(message=>message.message_id===r.messageId)});
    if(meta&&hidden.has(meta.current_message_id)){const previous=meta.current_message_id;meta.current_message_id=parents.get(previous);diagnostic('history_current_remapped',{currentMessageId:previous,parentMessageId:meta.current_message_id,historyCount:messages.length});}
    const shown=messages.filter(m=>!hidden.has(m.message_id)).map(m=>{
      const copy=P.copy(m);if(parents.has(copy.parent_id))copy.parent_id=parents.get(copy.parent_id);
      if(copy.role==='ASSISTANT'&&!finals.has(copy.message_id)){
        const raw=P.messageText(copy);
        if(P.ToolProtocol.parse(raw).hasProtocol)copy.fragments=replaceReply(copy.fragments,P.ToolProtocol.display(raw,!!agent&&handled.has(copy.message_id)));
      }
      if(finals.has(copy.message_id))copy.fragments=replaceReply(copy.fragments,finals.get(copy.message_id));
      return copy;
    });refreshToolView(session);return shown;
  }
  function officialToolTurn(binding,messageId,raw){
    const agent=window.ShellToolsAgent;if(!agent||binding.scope!==scope||!P.ToolProtocol.parse(raw).hasProtocol)return;
    archive.toolTraces||={};const key=scope+'|'+binding.session+'|'+messageId,runKey=scope+'|'+binding.session;
    if(archive.toolTraces[key])return toolRuns.get(runKey)||Promise.resolve(archive.toolTraces[key]);
    if(!binding.toolHeaders||binding.operation==='/api/v0/chat/resume_stream')return;
    if(toolRuns.has(runKey))return Promise.resolve(null);
    const traceId=diagnosticId(),parsed=P.ToolProtocol.parse(raw),r=agent.record(binding.session,messageId,raw,parsed.calls);r.account=scope;r.requestId=binding.toolRequestId;r.hiddenIds=[];archive.toolTraces[key]=r;refreshToolView(binding.session);
    diagnostic('official_tool_turn_started',{traceId,phase:'first_response',messageId,hasProtocol:parsed.hasProtocol,hasTool:parsed.hasTool,hasFinal:parsed.hasFinal,pending:parsed.pending,parseError:!!parsed.error,tagNames:diagnosticTags(raw),callCount:parsed.calls.length,stepCount:parsed.steps.length});
    const controller=new AbortController();toolControllers.set(runKey,controller);
    // Only stop_stream, account/scope changes and pagehide cancel tools. The renderer may drop or
    // resume its transport (watchdog, background, visibility) while tools are legitimately running.
    const progress=parsed.calls.some(call=>call.function.name==='skill_read')?null:host.toolRunStart?.(()=>controller.abort());
    const work=(async()=>{
      let reader;
      try{
        if(parsed.error||parsed.pending)throw Error(parsed.error||'工具标签未闭合，未执行');
        const origin={...binding.toolOrigin};
        if(!Number.isSafeInteger(origin.message_id))origin.message_id=binding.toolRequestId;
        if(origin.content===null){
          const history=await readHistory(binding.session,binding.toolHeaders,controller.signal);check(controller.signal);if(scope!==r.account)throw Error('账号已切换');
          const assistant=history.chat_messages.find(m=>m.message_id===messageId&&m.role==='ASSISTANT');
          const user=history.chat_messages.find(m=>m.message_id===(origin.message_id||assistant?.parent_id)&&m.role==='USER');
          if(!user)throw Error('未确认本次回复对应的用户消息，未自动续接');
          origin.message_id=user.message_id;origin.content=P.messageText(user);origin.attachment_ids=[...(user.ref_file_ids||[])];
        }
        P.ToolProtocol.continuation(origin);r.origin=origin;
        let currentRaw=raw,parent=messageId,finalOnly=false,stepOnly=0,rounds=0,overLimit=0;const ids=new Set(),limit=P.ToolProtocol.maxRounds;
        r.calls=[];
        for(let round=0;;round++){
        check(controller.signal);const part=P.ToolProtocol.parse(currentRaw);diagnostic('continuation_response_parsed',{traceId,phase:'model_response',round,rounds,hasProtocol:part.hasProtocol,hasTool:part.hasTool,hasFinal:part.hasFinal,pending:part.pending,parseError:!!part.error,tagNames:diagnosticTags(currentRaw),callCount:part.calls.length,stepCount:part.steps.length,finalLength:part.final?.length||0});if(part.error||part.pending)throw Error(part.error||'协议标签未闭合，未执行');agent.addSteps(r,part,round);
        if(part.hasFinal){if(!part.final)throw Error('工具后的最终回答为空');r.ack=part.final;r.final=part.final;r.head=parent;r.phase='done';break;}
        let calls=P.copy(part.calls);if(calls.length>5)throw Error('单轮最多调用 5 个工具');if(calls.length&&finalOnly)throw Error('操作失败或被拒绝后未继续执行工具');
        // A user-confirmed Skill request is still a tool round and must obey the same cap.
        if(calls.some(call=>call.function.name==='skill_read')&&rounds<limit){
          if(calls.some(call=>call.function.name!=='skill_read'))throw Error('请单独请求 Skill 附件，不与其他工具混用');
          const catalog=JSON.parse(await window.ShellSkills.list()||'[]');check(controller.signal);if(scope!==r.account)throw Error('账号已切换');
          const requested=[];
          for(const call of calls){const args=JSON.parse(call.function.arguments||'{}'),item=catalog.find(item=>item.id===args.id);if(!item)throw Error('请求的 Skill 已删除或编号无效');if(!requested.some(value=>value.id===item.id))requested.push({id:item.id,name:item.name,sent:false});}
          r.calls.push(...calls);r.skillRequests=requested;r.head=parent;r.phase='awaiting-skill';break;
        }
        if(!calls.length&&!part.hasProtocol){if(!currentRaw.trim())throw Error('工具后的回答为空');r.ack=currentRaw;r.final=currentRaw;r.head=parent;r.phase='done';break;}
        if(!calls.length&&++stepOnly>1)throw Error('模型连续只返回步骤，未给出工具或最终回答');if(calls.length)stepOnly=0;
        for(let i=0;i<calls.length;i++){const call=calls[i];if(call.id?.startsWith('shell-call-'))call.id='official-'+messageId+'-'+round+'-'+i;if(ids.has(call.id)||!call.id)throw Error('工具 ID 无效或重复');ids.add(call.id);}
        const batch=agent.record(binding.session,messageId,currentRaw,calls);batch.origin=origin;r.calls.push(...calls);
        diagnostic('tool_round_dispatch',{traceId,phase:'tool_dispatch',round,rounds,callCount:calls.length,toolNames:calls.map(call=>call.function.name)});
        if(calls.length&&rounds>=limit){
          // The model ignored the round limit: report the calls as not executed and ask once more for the answer.
          if(++overLimit>1)throw Error('已达本次 '+limit+' 轮工具调用上限，模型仍在调用工具');
          batch.results=calls.map((call,index)=>({index,name:call.function.name,ok:false,error:'已达本条消息 '+limit+' 轮工具调用上限，本次未执行；请直接回答，未完成的部分请用户下一轮继续'}));batch.phase='results';
        }else if(calls.length){rounds++;r.round=rounds;void progress?.update('executing',calls.map(c=>c.function.name));await agent.execute(batch,scope+'|'+binding.session,controller.signal,persist,r);}
        check(controller.signal);if(scope!==r.account)throw Error('账号已切换');r.phase='confirming';await persist();agent.register(r);
        diagnostic('tool_round_results',{traceId,phase:'tool_results',round,rounds,resultCount:batch.results.length,successCount:batch.results.filter(item=>item.ok).length,failedCount:batch.results.filter(item=>!item.ok).length});
        const files=[];for(const result of batch.results){const id=result.ok&&result.result?.screenshot?.image_id;if(!id)continue;if(!host.toolImage)throw Error('截图附件通道未就绪');const image=await host.toolImage(id);check(controller.signal);const bytes=Uint8Array.from(atob(image.base64),c=>c.charCodeAt(0));files.push(await uploadToolFile(new File([bytes],image.name||'工具截图.jpg',{type:image.mime||'image/jpeg'}),binding.toolHeaders,controller.signal));}
        void progress?.update('thinking');
        const path='/api/v0/chat/completion',headers=await proof(path,binding.toolHeaders,controller.signal);
        headers.set('content-type','application/json');
        finalOnly=finalOnly||P.ToolProtocol.halts(batch.results);
        const instruction=P.ToolProtocol.continuation(r.origin,batch.results,{finalOnly:finalOnly||overLimit>0,repair:!calls.length,round:rounds});
        const payload={...binding.toolPayload,chat_session_id:binding.session,parent_message_id:parent,prompt:instruction,ref_file_ids:files.map(f=>f.id),search_enabled:false,thinking_enabled:!!binding.toolPayload.thinking_enabled};delete payload.client_stream_id;
        diagnostic('continuation_request_started',{traceId,phase:'continuation_request',round,rounds,parentMessageId:parent,toolCount:calls.length,screenshotAttachmentCount:files.length,finalOnly});
        let nextId=null;
        const reducer=new P.OfficialReducer();let parserEvents=0,closeEvents=0;
        const parser=new P.SseReader(event=>{
          const value=JSON.parse(event.data);
          parserEvents++;if(event.event==='close'||event.event==='finish')closeEvents++;
          if(event.event==='ready'){
            if(!Number.isSafeInteger(value.request_message_id)||!Number.isSafeInteger(value.response_message_id))throw Error('工具确认编号无效');
            nextId=value.response_message_id;r.ackId=nextId;r.hiddenIds.push(value.request_message_id,value.response_message_id);save();diagnostic('continuation_ready',{traceId,phase:'continuation_ready',round,requestMessageId:value.request_message_id,responseMessageId:value.response_message_id,parentMessageId:parent,hiddenCount:r.hiddenIds.length});
          }
          if(['message','delta'].includes(event.event)&&Object.hasOwn(value,'v'))reducer.apply(value);
          if(['error','failed'].includes(event.event)||event.event==='toast'&&value.type==='error')throw Error('官网工具确认失败');
        });
        let response;try{response=await bounded(nativeFetch(location.origin+path,{method:'POST',headers,body:JSON.stringify(payload),credentials:'same-origin',redirect:'error',signal:controller.signal}),controller.signal);}
        catch(error){diagnostic('continuation_transport_error',{traceId,phase:'continuation_transport',round,errorType:error?.name||'Error'});throw error;}
        diagnostic('continuation_http_response',{traceId,phase:'continuation_http',round,httpStatus:response.status,responseContentType:response.headers.get('content-type')?.includes('text/event-stream')?'event-stream':response.headers.get('content-type')?.includes('json')?'json':'other'});
        if(!response.ok||!response.body||!response.headers.get('content-type')?.includes('text/event-stream'))throw Error('工具确认请求未成功');
        reader=response.body.getReader();const decoder=new TextDecoder();let bytes=0;
        for(;;){const part=await bounded(reader.read(),controller.signal,45000);if(part.done)break;bytes+=part.value.length;if(bytes>1024*1024)throw Error('工具确认响应过大');parser.feed(decoder.decode(part.value,{stream:true}));}
        parser.feed(decoder.decode());const continuationCompleted=P.completedMessage({...reducer.root.response,role:'ASSISTANT'});diagnostic('continuation_stream_complete',{traceId,phase:'continuation_stream',round,rounds,ready:!!nextId,responseMessageId:nextId,parentMessageId:reducer.root.response?.parent_id,messageStatus:reducer.root.response?.status||'UNKNOWN',completed:continuationCompleted,responseBytes:bytes,parserEvents,closeEvents});if(!nextId||!continuationCompleted)throw Error('工具后的回答中断，未自动重试');
        await reader.cancel().catch(()=>{});reader=null;
        const answer=P.messageText(reducer.root.response);if(!answer.trim()||answer.length>200000)throw Error('工具后的回答为空或过长，未自动重试');
        check(controller.signal);if(scope!==r.account)throw Error('账号已切换');
        currentRaw=answer;parent=nextId;r.head=nextId;diagnostic('continuation_answer_classified',{traceId,phase:'answer_classification',round,rounds,...(()=>{const result=P.ToolProtocol.parse(answer);return {hasProtocol:result.hasProtocol,hasTool:result.hasTool,hasFinal:result.hasFinal,pending:result.pending,parseError:!!result.error,tagNames:diagnosticTags(answer),finalLength:result.final?.length||0};})()});
        }
      }catch(error){r.phase='failed';r.error=error.message||'工具结果未确认，未自动重试';diagnostic('official_tool_turn_failed',{traceId,phase:r.phase,rounds:r.round||0,errorType:error?.name||'Error',hiddenCount:r.hiddenIds.length,hasFinal:!!r.final});}
      finally{if(reader)await reader.cancel().catch(()=>{});await persist().catch(()=>{});diagnostic('official_tool_turn_finished',{traceId,phase:r.phase,rounds:r.round||0,hiddenCount:r.hiddenIds.length,hasFinal:!!r.final,finalLength:r.final?.length||0});agent.register(r);toolControllers.delete(runKey);void progress?.finish();}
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
        const fresh=scope!==next;identityHeader=currentHeader;setScope(next);
        if(fresh&&next){preloadMemory(currentChat());setTimeout(()=>warmNext(null),1500);}
      }
      if(scope&&headers&&new Headers(headers).has('authorization'))resumeHeaders={scope,headers:privateHeaders(headers)};
      if(scope&&url.pathname==='/api/v0/chat_session/create'&&business?.chat_session?.id){
        const id=business.chat_session.id,home=scope+'|',branch=archive.continuations?.[home];
        emptyQuotaSessions.add(scope+'|'+id);
        const page=quotaPage();
        if(branch?.inline&&config?.newChatTakeover===true&&(page===''||page===id)){
          if(!pendingHomeTakeover?.binding)pendingHomeTakeover={id,account:scope,branch};
          if(page==='')newTakeoverSession=pendingHomeTakeover.id;
        }else if(branch?.inline&&branch.inlineStart==null&&(page===''||page===id)){
          branch.history={chat_session:{current_message_id:null},chat_messages:[]};
          archive.continuations[scope+'|'+id]=branch;
          if(archive.continuationQuota?.[home]){
            archive.continuationQuota[scope+'|'+id]=archive.continuationQuota[home];
            delete archive.continuationQuota[home];
          }
          delete archive.continuations[home];
          if(page==='')newTakeoverSession=id;
          void saveTakeover(scope+'|'+id,[home]).catch(()=>{});
        }
        scheduleQuotaBanner();
        refreshToolView(id);if(config?.newChatTakeover!==true&&!takeoverBranch(id)?.inline)warmNext(id);
      }
      if(url.pathname==='/api/v0/chat/history_messages'&&scope&&business?.chat_session&&Array.isArray(business.chat_messages)){
        const id=business.chat_session.id,rawHead=business.chat_session.current_message_id;
        preloadMemory(id,business.chat_session.title||'官网对话 '+id.slice(0,8));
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
        const key=scope+'|'+id;
        if(raw.length)emptyQuotaSessions.delete(key);else emptyQuotaSessions.add(key);
        const continuation=takeoverBranch(id);
        if(continuation?.legacy){
          restoreLegacyRows(continuation,business);
          void saveTakeover(scope+'|'+id).catch(()=>{});
        }
        takeoverHistory(business,continuation,false);
        if(!archive.continuationQuota?.[key]){
          const last=raw.find(row=>row.message_id===rawHead);
          const notice=last?.role==='ASSISTANT'?quotaNotice(null,quotaTemplate(last)):'';
          const user=notice&&raw.find(row=>row.message_id===last.parent_id&&row.role==='USER');
          if(user)recordQuota(id,{draft:P.messageText(user),parent:user.parent_id??null,files:P.messageFiles(user)},notice);
        }
        if(archive.continuations?.[key]||quotaForPage(id))
          setTimeout(()=>{if(scope===expectedScope)offerLocalBranch(id);},25);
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
  async function rememberDeletion(url,text,body,account){
    if(!deletionPath(url)||!account||scope!==account||persistenceError)return;
    let result,data,ids;
    try{result=JSON.parse(text);data=body?JSON.parse(body):{};}catch{return;}
    if(result.code!==0||result.data?.biz_code!==0)return;
    const prefix=account+'|',items=archive.continuations||{},quotas=archive.continuationQuota||{};
    if(url.pathname.endsWith('/delete_all'))ids=[...Object.keys(items),...Object.keys(quotas)]
      .filter(key=>key.startsWith(prefix)).map(key=>key.slice(prefix.length));
    else ids=data.chat_session_ids??[data.chat_session_id??url.searchParams.get('chat_session_id')];
    if(!Array.isArray(ids)||ids.some(id=>typeof id!=='string'||id.includes('|')||id.length>160))return;
    const removed=[...new Set(ids)].map(id=>prefix+id);
    if(!removed.length)return;
    for(const key of removed){
      const branch=items[key];
      if(inlineSend?.branch===branch&&branch)inlineSend.controller.abort();
      takeoverRuns.get(key)?.abort();
      delete items[key];delete quotas[key];
      if(branch?.approval)host.continuationEnd?.(branch.approvalKey,branch.approval).catch(()=>{});
    }
    await saveTakeover(prefix,removed);
    if(scope===account)scheduleQuotaBanner();
  }

  let localBranchEntry,localBranchBusy=false,quotaProbe,newTakeoverSession=null,pendingHomeTakeover=null;
  const quotaEvents=new Set(['error','failed','toast']);
  const emptyQuotaSessions=new Set();
  function currentChat(){
    try{return decodeURIComponent(/^\/a\/chat\/s\/([^/]+)\/?$/.exec(location.pathname)?.[1]||'');}catch{return '';}
  }
  const quotaPage=()=>currentChat()||(/^\/(?:a\/chat\/?)?$/.test(location.pathname)?'':null);
  function quotaForPage(id){
    const direct=archive.continuationQuota?.[scope+'|'+id];
    if(direct||id&&!emptyQuotaSessions.has(scope+'|'+id))return direct;
    const prefix=scope+'|';
    return Object.entries(archive.continuationQuota||{}).reduce((latest,[key,quota])=>
      key.startsWith(prefix)&&!quota.restored&&quota.at>Date.now()&&quota.at>(latest?.at||0)?quota:latest,null);
  }
  const quotaText=text=>String(text||'').replace(/\s+/g,'');
  const visibleQuotaText=text=>text.length<=180&&/服务器繁忙/.test(text)&&/使用(?:额)?度已达上限/.test(text)&&/\d{1,2}[:：]\d{2}/.test(text);
  const fadedQuotaCards=new Map();
  let quotaStyle;
  function fadeQuotaCard(card,notice){
    if(fadedQuotaCards.has(card))return;
    if(!quotaStyle){
      quotaStyle=document.createElement('style');
      quotaStyle.textContent='[data-shell-quota-fading]{opacity:0!important;pointer-events:none!important;transition:opacity 200ms ease-out!important}[data-shell-quota-hidden]{display:none!important}@media(prefers-reduced-motion:reduce){[data-shell-quota-fading]{transition:none!important}}';
      (document.head||document.body).append(quotaStyle);
    }
    fadedQuotaCards.set(card,notice);
    card.setAttribute('data-shell-quota-fading','');
    setTimeout(()=>{if(fadedQuotaCards.get(card)===notice)card.setAttribute('data-shell-quota-hidden','');},210);
  }
  function resetQuotaCards(active){
    for(const [card,notice] of fadedQuotaCards){
      if(active&&card.isConnected&&quotaText(card.textContent)===notice)continue;
      card.removeAttribute('data-shell-quota-fading');card.removeAttribute('data-shell-quota-hidden');fadedQuotaCards.delete(card);
    }
  }
  let bannerTimer,bannerObserver,bannerPath;
  function scheduleQuotaBanner(){
    if(!host.continuationConsent||bannerTimer!=null)return;
    bannerTimer=setTimeout(()=>{bannerTimer=null;scanQuotaBanner();},80);
  }
  function scanQuotaBanner(){
    const id=quotaPage();
    bannerPath=location.pathname;
    if(inlineSend&&inlineSend.page!==id)inlineSend.controller.abort();
    if(id!==''&&newTakeoverSession)newTakeoverSession=null;
    const active=!!scope&&id!==null&&!!takeoverBranchForPage(id)?.inline;
    resetQuotaCards(active);
    takeoverFooter(active);
    renderAttachmentDraft();
    renderInlineReplies();
    fitInlineReplies();
    if(!scope||id===null||!document.body||persistenceError)return;
    const key=scope+'|'+id;
    if(active||archive.continuations?.[key]||quotaForPage(id))offerLocalBranch(id);
    if(!document.createTreeWalker)return;
    const root=document.getElementById('root')||document.body;
    const walker=document.createTreeWalker(root,4); // SHOW_TEXT
    for(let node; (node=walker.nextNode());){
      if(!/服务器|使用|额度/.test(node.nodeValue||''))continue;
      const el=node.parentElement;
      if(!el||!el.getClientRects().length||el.closest('script,style,textarea,[contenteditable],.ds-markdown,.ds-message,[data-message-id],[data-message-role],[data-virtual-list-item-key],[aria-hidden="true"]')||
        (typeof getComputedStyle==='function'&&getComputedStyle(el).visibility==='hidden'))continue;
      for(let card=el,depth=0;card&&depth<5&&card!==root;card=card.parentElement,depth++){
        if(card.childElementCount>8)break;
        const notice=quotaText(card.textContent);
        if(notice.length>180)break;
        if(!visibleQuotaText(notice)||card.querySelector?.('textarea,input,[contenteditable]'))continue;
        if(active){
          // Fade the whole notice when its wrapper contains only the notice text.
          while(card.parentElement&&card.parentElement!==root&&quotaText(card.parentElement.textContent)===notice
            &&!card.parentElement.querySelector?.('textarea,input,[contenteditable]'))card=card.parentElement;
          fadeQuotaCard(card,notice);break;
        }
        const previous=archive.continuationQuota?.[key],at=previous?.notice===notice?previous.at:P.quotaResetAt(notice,Date.now(),false);
        if(!at)continue;
        if(previous?.at!==at&&!previous?.pending){
          recordQuota(id,null,notice,at);
          try{host.officialAccountObservation?.('quota');}catch{}
        }else offerLocalBranch(id);
        return;
      }
    }
  }
  function watchQuotaBanner(){
    if(!host.continuationConsent||!document.body||!document.createTreeWalker||bannerObserver)return;
    for(const event of ['change','paste','drop'])document.addEventListener(event,stageTakeoverAttachments,true);
    for(const event of ['click','keydown','submit'])document.addEventListener(event,handleTakeoverSend,true);
    const composerChanged=node=>node.nodeType===1&&(node.matches?.('textarea')||node.querySelector?.('textarea'));
    bannerObserver=new MutationObserver(records=>{
      if(bannerPath!==location.pathname||attachmentStrip&&!attachmentStrip.isConnected||inlinePane&&!inlinePane.isConnected||
        inlinePane&&inlineScroller!==inlinePane&&!inlinePane.previousElementSibling?.matches('.ds-virtual-list-items,.ds-virtual-list-empty')||records.some(row=>row.type==='characterData'
        ?/服务器|使用|额度|将于|AI\s*生成|AI-generated/.test(row.target.parentElement?.textContent||'')||fadedQuotaCards.size>0
        :Array.from(row.addedNodes||[]).some(node=>composerChanged(node)||/服务器|使用额度|额度已达|将于|AI\s*生成|AI-generated/.test(node.textContent||''))||
          Array.from(row.removedNodes||[]).some(composerChanged)))scheduleQuotaBanner();
    });
    bannerObserver.observe(document.body,{childList:true,subtree:true,characterData:true});
    const relayout=()=>{fitInlineReplies();if(localBranchEntry?.box)placeTakeoverAction(localBranchEntry);};
    window.addEventListener('resize',relayout);
    window.visualViewport?.addEventListener('resize',relayout);
    scheduleQuotaBanner();
  }
  function quotaNotice(value,notice=''){
    try{
      const body=typeof value==='string'?JSON.parse(value):value;
      return [notice,typeof body==='string'?body:'',body?.msg,body?.message,body?.data?.biz_msg,body?.error?.message,body?.code,body?.data?.biz_code,body?.error?.code]
        .find(field=>typeof field==='string'&&(/^(?:quota[_-](?:exceeded|exhausted|limit_reached)|(?:insufficient|exceeded)[_-]quota|usage[_-]limit[_-](?:reached|exceeded))$/i.test(field.trim())
          ||/(?:\bquota\s+(?:exceeded|exhausted)\b|\busage limit (?:reached|exceeded)\b|(?:额度|次数)(?:已达|已到达|达到|超过)(?:了)?(?:上限|限制)|(?:已达|达到|超过).{0,12}(?:额度|次数)(?:上限|限制)|额度.{0,8}(?:用完|用尽|耗尽|不足)|(?:用完|用尽|耗尽).{0,8}额度)/i.test(field)))||'';
    }catch{return '';}
  }
  const quotaBlocked=value=>!!quotaNotice(value);
  const quotaTemplate=response=>(response?.fragments||[]).filter(f=>f.type==='TEMPLATE_RESPONSE').map(f=>f.content||'').join('');
  function streamQuota(event,value){
    if(!quotaEvents.has(event))return '';
    return typeof value==='string'?quotaNotice(null,value):quotaNotice(value,value?.content);
  }
  function offerAfterLimit(binding,notice){
    if(!notice||!host.continuationConsent||binding.quotaHit||binding.operation!=='/api/v0/chat/completion'||!scope||binding.scope!==scope)return;
    binding.quotaHit=true;
    try{host.officialAccountObservation?.('quota');}catch{}
    let pending;
    try{
      const sent=JSON.parse(binding.body);
      pending={draft:typeof binding.originalDraft==='string'?binding.originalDraft:'',parent:sent.parent_message_id??null,files:sent.ref_file_ids||[]};
    }catch{}
    if(pending)recordQuota(binding.session,pending,notice);
  }
  function recordQuota(id,pending,notice,at=P.quotaResetAt(notice,Date.now())){
    const account=scope,key=account+'|'+id;
    const quotas=archive.continuationQuota||={};
    const previous=quotas[key];
    if(previous?.restored&&previous.at===at)return;
    quotas[key]={at,pending,notice:String(notice||'').replace(/\s+/g,'')};
    save();
    offerLocalBranch(id,pending);
    // The site sometimes changes the SPA route only after the last stream frame.
    setTimeout(()=>{if(account===scope)offerLocalBranch(id,quotas[key]?.pending);},300);
  }
  const takeoverRuns=new Map();
  const takeoverBranch=(id,account=scope)=>archive.continuations?.[account+'|'+id];
  const takeoverBranchForPage=id=>takeoverBranch(id)||(id===''&&newTakeoverSession?takeoverBranch(newTakeoverSession):null);
  const useNativeTakeoverPage=(id,branch)=>branch?.nativeMessages||config?.newChatTakeover===true&&
    (id===''||!branch&&emptyQuotaSessions.has(scope+'|'+id));
  async function bindHomeTakeover(home){
    const {account,id,branch}=home,homeKey=account+'|',key=homeKey+id;
    const store=archive.continuations,quotas=archive.continuationQuota||={};
    if(store[homeKey]!==branch||store[key])throw Error('新对话接管状态已改变，请重试');
    const homeQuota=quotas[homeKey],previousQuota=quotas[key],previousNative=branch.nativeMessages;
    const hadRemoval=archive.continuationRemovals?.[homeKey];
    branch.nativeMessages=true;
    store[key]=branch;delete store[homeKey];
    if(homeQuota){quotas[key]=homeQuota;delete quotas[homeKey];}
    try{await saveTakeover(key,[homeKey]);}
    catch(error){
      delete store[key];store[homeKey]=branch;
      if(previousNative===undefined)delete branch.nativeMessages;else branch.nativeMessages=previousNative;
      if(homeQuota)quotas[homeKey]=homeQuota;
      if(previousQuota===undefined)delete quotas[key];else quotas[key]=previousQuota;
      if(!hadRemoval)delete archive.continuationRemovals?.[homeKey];
      home.binding=null;
      throw error;
    }
    if(pendingHomeTakeover===home)pendingHomeTakeover=null;
    scheduleQuotaBanner();
  }
  const attachmentDrafts=new WeakMap();
  let attachmentStrip,attachmentBox;
  let inlineSend,inlinePane,inlineBox,inlinePaneBranch,inlineRender,inlineStop;
  const inlineNodes=new Map();
  function takeoverUploadsHere(){
    const id=quotaPage();
    if(id===null)return false;
    const branch=takeoverBranchForPage(id);
    return branch?branch.inline:config?.newChatTakeover===true&&(!id||emptyQuotaSessions.has(scope+'|'+id));
  }
  const uploadBlocked=url=>url?.origin===location.origin&&url.pathname==='/api/v0/file/upload_file'&&takeoverUploadsHere();
  const composer=()=>document.querySelector?.('._020ab5b > ._24fad49 > textarea');
  function changeDraft(editor,text){
    Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype,'value').set.call(editor,text);
    editor.dispatchEvent(new Event('input',{bubbles:true}));
  }
  function imagePreview(file){
    if(!/^data:image\/jpeg;base64,[A-Za-z0-9+/=]+$/.test(file.preview||''))return null;
    const image=document.createElement('img');
    image.alt=file.name;image.src=file.preview;
    image.style.cssText='display:block;width:64px;height:64px;object-fit:cover;border-radius:8px';
    return image;
  }
  async function makePreview(file){
    if(!/^image\//i.test(file.type)&&!/\.(?:jpg|jpeg|png|webp|gif|heic|avif)$/i.test(file.name))return '';
    if(typeof createImageBitmap!=='function')return '';
    let bitmap;
    try{
      bitmap=await createImageBitmap(file);
      const canvas=document.createElement('canvas'),scale=Math.min(1,160/Math.max(bitmap.width,bitmap.height));
      canvas.width=Math.max(1,Math.round(bitmap.width*scale));canvas.height=Math.max(1,Math.round(bitmap.height*scale));
      canvas.getContext('2d').drawImage(bitmap,0,0,canvas.width,canvas.height);
      return canvas.toDataURL('image/jpeg',.73);
    }catch{return '';}finally{bitmap?.close();}
  }
  const attachmentApproval=(branch,session)=>({conversation:session,approval:branch.approval,approvalKey:branch.approvalKey});
  function renderAttachmentDraft(){
    const branch=takeoverBranchForPage(quotaPage()),draft=branch?.inline&&attachmentDrafts.get(branch);
    const box=composer()?.parentElement?.parentElement;
    if(!draft?.files?.length||!box){
      if(attachmentStrip){attachmentStrip.remove();attachmentStrip=null;fitInlineReplies();}
      return;
    }
    if(!attachmentStrip?.isConnected||attachmentBox!==box){
      attachmentStrip?.remove();attachmentBox=box;
      attachmentStrip=document.createElement('div');
      attachmentStrip.setAttribute('aria-label','API 附件');
      attachmentStrip.style.cssText='display:flex;gap:6px;overflow-x:auto;padding:6px 10px';
      box.before(attachmentStrip);
    }
    const ids=draft.files.map(file=>file.id).join(',');
    if(attachmentStrip.getAttribute('data-shell-attachment-ids')===ids)return;
    attachmentStrip.setAttribute('data-shell-attachment-ids',ids);
    const chips=draft.files.map(file=>{
      const button=document.createElement('button');
      button.type='button';button.textContent=file.name+' ×';button.setAttribute('aria-label','移除附件 '+file.name);
      button.style.cssText='flex:none;max-width:75%;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;border:1px solid currentColor;border-radius:12px;background:transparent;color:inherit;padding:4px 8px;font:inherit;font-size:12px';
      button.onclick=()=>{draft.files=draft.files.filter(item=>item!==file);renderAttachmentDraft();};
      const preview=imagePreview(file);if(preview)button.append(preview);
      return button;
    });
    attachmentStrip.replaceChildren(...chips);
    fitInlineReplies();
  }
  function stageTakeoverAttachments(event){
    if(event.isTrusted===false||!takeoverUploadsHere())return;
    const editor=composer(),target=event.target;
    if(!editor)return;
    const changing=event.type==='change',box=editor.parentElement.parentElement;
    if(changing?target!==document.querySelector('input[type=file]'):!box.parentElement.contains(target))return;
    const files=Array.from((changing?target.files:event.clipboardData?.files||event.dataTransfer?.files)||[]);
    if(!files.length)return;
    event.preventDefault();event.stopImmediatePropagation();if(changing)target.value='';
    const account=scope,id=quotaPage();
    void (async()=>{
      if(!account)throw Error('请等待官网会话加载完成后再添加附件');
      const key=account+'|'+(id||newTakeoverSession||'');
      let branch=takeoverBranchForPage(id);
      if(!branch&&config?.newChatTakeover===true){
        const approval=await host.continuationCheck(key,true);
        if(scope!==account||quotaPage()!==id)return;
        branch=takeoverBranchForPage(id)||await activateTakeover({id,key,account,newSession:emptyQuotaSessions.has(key),nativeMessages:true},approval,quotaForPage(id));
      }
      if(!branch?.approval)throw Error('请先重新启用 API 接管');
      let draft=attachmentDrafts.get(branch);
      if(!draft){draft={files:[],pending:Promise.resolve()};attachmentDrafts.set(branch,draft);}
      draft.pending=draft.pending.then(async()=>{
        for(const file of files){
          if(scope!==account||takeoverBranchForPage(quotaPage())!==branch)return;
          try{
            const current=account+'|'+(quotaPage()||newTakeoverSession||'');
            const stored=await host.importAttachment(file,attachmentApproval(branch,current));
            if(!stored?.id)throw Error('本机未保存附件');
            const preview=await makePreview(file);
            draft.files.push({id:stored.id,name:stored.file_name||file.name,preview});
            renderAttachmentDraft();
            if(takeoverBranchForPage(quotaPage())===branch&&!editor.value.trim()){
              changeDraft(editor,'请参阅附件内容');
            }
          }catch(error){notify(file.name+'：'+error.message);}
        }
      });
      await draft.pending;
    })().catch(error=>notify(error.message));
  }
  async function localTakeoverFiles(branch,key,signal){
    const draft=attachmentDrafts.get(branch);
    if(!draft)return [];
    await draft.pending;
    const files=draft.files.slice();
    if(!files.length)return files;
    const ids=files.map(file=>file.id),deadline=Date.now()+180000;
    while(Date.now()<deadline){
      check(signal);
      const current=await host.attachmentInfo(ids,attachmentApproval(branch,key));
      const failed=current.find(file=>file.missing||file.status==='FAILED');
      if(failed)throw Error(failed.error_message||'有附件无法读取，请移除后重试');
      if(current.length===files.length&&current.every(file=>file.status==='SUCCESS'))
        return files.map(file=>({localId:file.id,name:file.name,preview:file.preview,text:'[原附件保存在本机]'}));
      await bounded(new Promise(resolve=>setTimeout(resolve,350)),signal);
    }
    throw Error('附件解析超时，请稍后重试');
  }
  // Paths of the website's own message-action icons (copy, copied, regenerate, read aloud).
  const inlineIconPaths={
    copy:"M6.14929 4.02032C7.11197 4.02032 7.87983 4.02016 8.49597 4.07598C9.12128 4.13269 9.65792 4.25188 10.1415 4.53106C10.7202 4.8653 11.2008 5.3459 11.535 5.92462C11.8142 6.40818 11.9334 6.94481 11.9901 7.57012C12.0459 8.18625 12.0458 8.95419 12.0458 9.9168C12.0458 10.8795 12.0459 11.6473 11.9901 12.2635C11.9334 12.8888 11.8142 13.4254 11.535 13.909C11.2008 14.4877 10.7202 14.9683 10.1415 15.3025C9.65792 15.5817 9.12128 15.7009 8.49597 15.7576C7.87984 15.8134 7.11196 15.8133 6.14929 15.8133C5.18667 15.8133 4.41874 15.8134 3.80261 15.7576C3.1773 15.7009 2.64067 15.5817 2.1571 15.3025C1.5784 14.9683 1.09778 14.4877 0.76355 13.909C0.484366 13.4254 0.365184 12.8888 0.308472 12.2635C0.252649 11.6473 0.252808 10.8795 0.252808 9.9168C0.252808 8.95418 0.252664 8.18625 0.308472 7.57012C0.365184 6.94481 0.484366 6.40818 0.76355 5.92462C1.09777 5.34589 1.57839 4.86529 2.1571 4.53106C2.64067 4.25188 3.1773 4.13269 3.80261 4.07598C4.41874 4.02017 5.18666 4.02032 6.14929 4.02032ZM6.14929 5.37774C5.16181 5.37774 4.46634 5.37761 3.92566 5.42657C3.39434 5.47472 3.07859 5.56574 2.83582 5.70587C2.4632 5.92106 2.15354 6.2307 1.93835 6.60333C1.79823 6.8461 1.70721 7.16185 1.65906 7.69317C1.6101 8.23385 1.61023 8.92933 1.61023 9.9168C1.61023 10.9043 1.61009 11.5998 1.65906 12.1404C1.70721 12.6717 1.79823 12.9875 1.93835 13.2303C2.15356 13.6029 2.46321 13.9126 2.83582 14.1277C3.07859 14.2679 3.39434 14.3589 3.92566 14.407C4.46634 14.456 5.16182 14.4559 6.14929 14.4559C7.13682 14.4559 7.83224 14.456 8.37292 14.407C8.90425 14.3589 9.21999 14.2679 9.46277 14.1277C9.83535 13.9126 10.145 13.6029 10.3602 13.2303C10.5004 12.9875 10.5914 12.6717 10.6395 12.1404C10.6885 11.5998 10.6884 10.9043 10.6884 9.9168C10.6884 8.92934 10.6885 8.23384 10.6395 7.69317C10.5914 7.16185 10.5004 6.8461 10.3602 6.60333C10.1451 6.23071 9.83536 5.92107 9.46277 5.70587C9.21999 5.56574 8.90424 5.47472 8.37292 5.42657C7.83224 5.3776 7.13682 5.37774 6.14929 5.37774ZM9.80164 0.367975C10.7638 0.367975 11.5314 0.36788 12.1473 0.423639C12.7726 0.480307 13.3093 0.598759 13.7928 0.877741C14.3717 1.21192 14.8521 1.69355 15.1864 2.27227C15.4655 2.75574 15.5857 3.29164 15.6425 3.9168C15.6983 4.53301 15.6971 5.3016 15.6971 6.26446V7.82989C15.6971 8.29264 15.6989 8.58993 15.6649 8.84844C15.4668 10.3525 14.401 11.5738 12.9833 11.9988V10.5467C13.6973 10.1903 14.2105 9.49662 14.3192 8.67169C14.3387 8.52347 14.3407 8.3358 14.3407 7.82989V6.26446C14.3407 5.27706 14.3398 4.58149 14.2909 4.04083C14.2428 3.50968 14.1526 3.19372 14.0126 2.95098C13.7974 2.57849 13.4876 2.26869 13.1151 2.05352C12.8724 1.91347 12.5564 1.82237 12.0253 1.77423C11.4847 1.72528 10.7888 1.7254 9.80164 1.7254H7.71472C6.7562 1.72558 5.92665 2.27697 5.52332 3.07891H4.07019C4.54221 1.51132 5.9932 0.368186 7.71472 0.367975H9.80164Z",
    copied:"M15.0498 3.92579L8.49512 12.3818C8.25774 12.6881 8.04517 12.9645 7.84668 13.1689C7.63957 13.3823 7.38732 13.5841 7.04492 13.6719C6.86373 13.7183 6.6757 13.7346 6.48926 13.7197C6.13666 13.6915 5.8528 13.5355 5.6123 13.3604C5.38201 13.1926 5.12573 12.9567 4.83984 12.6953L1.03125 9.21289L1.96875 8.1875L5.77734 11.6699C6.08684 11.9529 6.27773 12.1249 6.43066 12.2363C6.50183 12.2882 6.54699 12.3135 6.57324 12.3252C6.58525 12.3305 6.59269 12.3322 6.5957 12.333C6.59802 12.3336 6.59961 12.334 6.59961 12.334C6.63317 12.3367 6.66758 12.3335 6.7002 12.3252C6.7002 12.3252 6.70211 12.3251 6.7041 12.3242C6.70698 12.3229 6.71348 12.319 6.72461 12.3115C6.74849 12.2956 6.78843 12.2642 6.84961 12.2012C6.98138 12.0654 7.13957 11.8628 7.39648 11.5313L13.9502 3.07422L15.0498 3.92579Z",
    regenerate:"M7.92136 0.349152C10.3744 0.349234 12.5564 1.5052 13.9557 3.29894L15.1281 2.12759C15.3303 1.92546 15.6767 2.06943 15.6767 2.35538V5.53923C15.6766 5.71626 15.5329 5.85976 15.3559 5.86002H12.171C11.8854 5.8597 11.7426 5.51465 11.9443 5.31249L12.9641 4.29056C11.8237 2.74305 9.98908 1.74106 7.92136 1.74097C4.46436 1.74097 1.66233 4.543 1.66233 8C1.66233 11.457 4.46436 14.259 7.92136 14.259C11.3782 14.2589 14.1804 11.4569 14.1804 8H15.5722C15.5722 12.2251 12.1465 15.6507 7.92136 15.6508C3.69614 15.6508 0.270508 12.2252 0.270508 8C0.270508 3.77478 3.69614 0.349152 7.92136 0.349152Z",
    speak:"M9.31006 14.8936C9.30005 14.9767 9.26249 15.2257 9.03858 15.4171C8.95084 15.492 8.84784 15.5468 8.73682 15.5782C8.45324 15.6584 8.22543 15.5514 8.15088 15.5137C8.07158 15.4737 7.98931 15.4174 7.95068 15.3917L3.15479 12.1944H2.86572C2.50642 12.1944 2.18033 12.195 1.91358 12.1661C1.63391 12.1357 1.33732 12.0666 1.0669 11.8702C0.922729 11.7654 0.795709 11.6383 0.690919 11.4942C0.494309 11.2236 0.424376 10.9264 0.394044 10.6466C0.365138 10.3798 0.365724 10.0538 0.365724 9.69441V6.29206C0.365723 5.933 0.365196 5.60754 0.394044 5.34089C0.42437 5.06099 0.494281 4.76388 0.690919 4.49323C0.795763 4.34895 0.922602 4.22209 1.0669 4.11726C1.33741 3.92073 1.6338 3.85073 1.91358 3.82038C2.18033 3.79148 2.50642 3.79206 2.86572 3.79206H3.71826L7.91065 0.647532C7.95088 0.617359 8.03247 0.555178 8.11084 0.509836C8.18041 0.469607 8.41182 0.341459 8.71045 0.41511C8.79681 0.436447 8.87927 0.471498 8.95361 0.519602L9.0249 0.57136L9.10498 0.647532C9.27169 0.829111 9.30067 1.03833 9.30908 1.10847C9.31986 1.19842 9.31885 1.30131 9.31885 1.35163V14.6593C9.31885 14.7057 9.32069 14.8054 9.31006 14.8936ZM1.76611 9.69441C1.76611 10.0846 1.76686 10.3213 1.78565 10.4952C1.79436 10.5757 1.805 10.6216 1.81299 10.6466C1.81667 10.658 1.81947 10.6644 1.8208 10.6671C1.8219 10.6693 1.82275 10.671 1.82275 10.671C1.84121 10.6964 1.86377 10.7189 1.88916 10.7374C1.88916 10.7374 1.8908 10.7382 1.89307 10.7393C1.89569 10.7406 1.90216 10.7435 1.91358 10.7471C1.93852 10.7551 1.98446 10.7658 2.06494 10.7745C2.23879 10.7933 2.47538 10.795 2.86572 10.795H3.57959L7.91943 13.6876V2.3907L4.18408 5.19245H2.86572C2.47542 5.19245 2.23878 5.19317 2.06494 5.21198C1.98446 5.2207 1.93852 5.23134 1.91358 5.23933C1.90209 5.24302 1.8957 5.24584 1.89307 5.24714C1.89068 5.24833 1.88916 5.25007 1.88916 5.25007C1.86389 5.26851 1.84114 5.29117 1.82275 5.31648L1.8208 5.31941C1.8195 5.32203 1.81666 5.3285 1.81299 5.33991C1.805 5.36486 1.79436 5.4108 1.78565 5.49128C1.76682 5.66512 1.76611 5.90173 1.76611 6.29206V9.69441Z|M11.2036 4.90008C12.9119 6.60839 12.9118 9.37826 11.2036 11.0866L10.2133 10.0964C11.3748 8.93476 11.3749 7.05189 10.2133 5.89032L11.2036 4.90008Z|M13.4306 2.67302C16.3689 5.61129 16.3688 10.3753 13.4306 13.3136L12.4404 12.3234C14.8319 9.93183 14.8319 6.0548 12.4404 3.66326L13.4306 2.67302Z"
  };
  const inlineActionClass='ds-button ds-button--iconLabelTertiary ds-button--icon ds-button--capsule ds-button--xs ds-button--icon-relative-l db183363';
  const inlinePaneStyle='display:block;min-width:0;background:transparent!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow-anchor:none';
  let inlineScroller,inlinePlaced=false,inlineAudio=null;
  function setInlineIcon(button,name){
    const icon=button.shellIcon;
    if(icon.name===name)return;
    icon.name=name;
    icon.glyph.innerHTML='<svg width="16" height="16" viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg">'
      +inlineIconPaths[name].split('|').map(d=>'<path d="'+d+'" fill="currentColor"></path>').join('')+'</svg>';
  }
  // Same markup and classes as the website's message actions, so the website
  // styles, Shell themes and tool badges treat API replies like native ones.
  function inlineAction(label,name,handler){
    const button=document.createElement('div'),background=document.createElement('div'),slot=document.createElement('div'),glyph=document.createElement('div');
    button.setAttribute('role','button');button.setAttribute('tabindex','0');button.setAttribute('aria-label',label);
    button.setAttribute('data-shell-inline-action',name);button.className=inlineActionClass;
    background.className='ds-button__background';slot.className='ds-button__icon ds-button__icon--last-child';glyph.className='ds-icon';
    slot.append(glyph);button.append(background,slot);button.shellIcon={glyph,name:''};setInlineIcon(button,name);
    const activate=event=>{
      if(event?.isTrusted===false||button.getAttribute('aria-disabled')==='true')return;
      Promise.resolve().then(handler).catch(error=>notify(error.message));
    };
    button.onclick=activate;
    button.onkeydown=event=>{
      if(event.key!=='Enter'&&event.key!==' ')return;
      event.preventDefault();event.stopPropagation();activate(event);
    };
    return button;
  }
  function setInlineDisabled(button,disabled,busy){
    const state=String(disabled),className=inlineActionClass+(disabled?' ds-button--disabled':'');
    if(button.getAttribute('aria-disabled')!==state)button.setAttribute('aria-disabled',state);
    if(button.className!==className)button.className=className;
    if(busy)button.setAttribute('aria-busy','true');else button.removeAttribute('aria-busy');
  }
  async function copyInline(button,row){
    try{await navigator.clipboard.writeText(P.messageText(row));}catch{throw Error('复制失败');}
    setInlineIcon(button,'copied');clearTimeout(button.shellIcon.timer);
    button.shellIcon.timer=setTimeout(()=>setInlineIcon(button,'copy'),1200);
  }
  function stopInlineAudio(){
    const current=inlineAudio;
    if(!current)return;
    inlineAudio=null;
    if(current.audio){current.audio.pause();current.audio.src='';}
    current.button.setAttribute('aria-label','朗读');current.button.removeAttribute('aria-busy');
  }
  async function speakInline(button,row){
    if(inlineAudio?.button===button){stopInlineAudio();return;}
    stopInlineAudio();
    const current={button};inlineAudio=current;
    button.setAttribute('aria-busy','true');
    try{
      const result=await host.speechTts({text:P.messageText(row),format:'wav',filter_markdown:true});
      if(inlineAudio!==current)return;
      if(result?.ok!==true||!result.base64)throw Error(result?.error||'TTS 请求失败');
      current.audio=new Audio('data:'+(result.mime||'audio/wav')+';base64,'+result.base64);
      current.audio.onended=current.audio.onerror=()=>{if(inlineAudio===current)stopInlineAudio();};
      button.removeAttribute('aria-busy');button.setAttribute('aria-label','停止朗读');
      await current.audio.play();
    }catch(error){
      if(inlineAudio===current)stopInlineAudio();
      throw Error(error.message||'朗读失败');
    }
  }
  // The regenerate action of an API reply only ever retries the newest reply of
  // the branch it was rendered for; streamTakeover checks the id once more.
  async function retryInline(branch,row){
    if(inlineSend||takeoverBranchForPage(quotaPage())!==branch||branch.rows?.at(-1)?.message_id!==row.message_id)return;
    await sendInline(composer(),row.message_id);
  }
  function inlineItems(box){
    const list=box.closest?.('.ds-virtual-list');
    return list&&Array.from(list.children).find(el=>el.matches?.('.ds-virtual-list-items,.ds-virtual-list-empty'))||null;
  }
  function placeInlinePane(box,items){
    if(items){
      // In a chat the website renders its composer as the sticky footer of the
      // message scroller: the replies follow the website messages there.
      if(inlinePane.previousElementSibling!==items)items.after(inlinePane);
      const column=Array.from(items.classList).filter(name=>!name.startsWith('ds-virtual-list')).join(' ');
      if(inlineScroller!==items.parentElement||inlinePane.className!==column){
        inlinePane.className=column;
        inlinePane.style.cssText=inlinePaneStyle+(column?'':';margin-inline:20px');
        inlineScroller=items.parentElement;
      }
      return;
    }
    // Without a website message list (the new-chat home) the replies stay just
    // above the composer card, never inside it.
    const card=box.parentElement;
    if(card?.before&&card.parentElement){if(inlinePane.nextElementSibling!==card)card.before(inlinePane);}
    else if(!inlinePlaced)box.before(inlinePane);
    inlinePlaced=true;
    if(inlineScroller!==inlinePane){
      inlinePane.className='';
      inlinePane.style.cssText=inlinePaneStyle+';overflow:auto;overscroll-behavior:contain;margin:0 0 12px;padding:8px 12px';
      inlineScroller=inlinePane;
      fitInlineReplies();
    }
  }
  function renderInlineReplies(){
    const id=quotaPage(),branch=takeoverBranchForPage(id);
    const box=composer()?.parentElement?.parentElement;
    const all=!useNativeTakeoverPage(id,branch)&&branch?.inline&&branch.inlineStart!=null?branch.rows?.slice(branch.inlineStart):null;
    if(!box||!all?.length){stopInlineAudio();inlinePane?.remove();inlinePane=null;inlineStop=null;inlineScroller=null;inlineNodes.clear();return;}
    let created=false;
    if(!inlinePane?.isConnected||inlinePaneBranch!==branch||inlineBox!==box){
      stopInlineAudio();inlinePane?.remove();inlineNodes.clear();inlinePane=document.createElement('section');inlinePaneBranch=branch;inlineBox=box;
      inlineScroller=null;inlinePlaced=false;created=true;
      inlinePane.setAttribute('aria-label','API 续聊');
      inlinePane.setAttribute('data-shell-inline-pane','');
      inlineStop=document.createElement('button');inlineStop.type='button';inlineStop.textContent='停止回复';
      inlineStop.style.cssText='margin:0 0 12px;padding:4px 12px;border:1px solid currentColor;border-radius:999px;background:transparent;color:inherit;font:inherit;font-size:13px;opacity:.72';
      inlineStop.onclick=()=>inlineSend?.controller.abort();inlinePane.append(inlineStop);
    }
    // Follow new output only while the reader is already at the bottom.
    const items=inlineItems(box),measured=items?.parentElement||(created?null:inlinePane);
    const before=measured?.scrollHeight;
    const follow=!measured||before-measured.clientHeight-measured.scrollTop<=8;
    placeInlinePane(box,items);
    inlineStop.hidden=inlineSend?.branch!==branch;
    // Show the active branch: a regenerated answer replaces its sibling.
    const byId=new Map(all.map(row=>[row.message_id,row])),rows=[];
    for(let row=all.at(-1);row&&rows.length<all.length;row=byId.get(row.parent_id))rows.unshift(row);
    const shown=new Set(rows.map(row=>row.message_id)),latest=rows.at(-1);
    for(const [id,node] of inlineNodes){
      if(shown.has(id))continue;
      if(node.speak&&inlineAudio?.button===node.speak)stopInlineAudio();
      node.group.remove();inlineNodes.delete(id);
    }
    for(const row of rows){
      let node=inlineNodes.get(row.message_id);
      if(!node){
        const group=document.createElement('article'),message=document.createElement('div'),user=row.role==='USER';
        group.setAttribute('data-virtual-list-item-key',String(row.message_id));
        group.setAttribute('data-message-id',String(row.message_id));
        group.setAttribute('data-message-role',row.role.toLowerCase());
        group.style.cssText=(user?'display:flex;flex-direction:column;align-items:flex-end;':'')+'margin:0 0 16px;min-width:0;background:transparent!important;border:0!important;border-radius:0!important;box-shadow:none!important';
        message.className=user?'fbb737a4':'ds-assistant-message-main-content';
        message.style.cssText='white-space:pre-wrap;overflow-wrap:anywhere';
        if(user){
          for(const file of row.shellTakeoverOriginalFiles||[]){
            const preview=imagePreview(file),label=document.createElement('span');
            label.textContent=file.name;label.style.cssText='display:inline-flex;flex-direction:column;gap:4px;margin:0 8px 4px 0;font-size:12px';
            if(preview)label.append(preview);group.append(label);
          }
        }
        group.append(message);node={group,message};
        if(!user){
          const toolbar=document.createElement('div');
          toolbar.className='ds-flex';toolbar.setAttribute('data-shell-inline-actions','');
          toolbar.style.cssText='display:flex;align-items:center;gap:10px;margin-top:8px';
          node.toolbar=toolbar;
          node.copy=inlineAction('复制','copy',()=>copyInline(node.copy,node.row));toolbar.append(node.copy);
          if(typeof host.speechTts==='function'){
            node.speak=inlineAction('朗读','speak',()=>speakInline(node.speak,node.row));toolbar.append(node.speak);
          }
          group.append(toolbar);
        }
        inlineStop.before(group);inlineNodes.set(row.message_id,node);
      }
      node.row=row;
      const content=P.messageText(row);
      if(node.message.textContent!==content)node.message.textContent=content;
      const thinking=row.fragments?.find(fragment=>fragment.type==='THINK');
      if(thinking){
        if(!node.think){
          const details=document.createElement('details'),label=document.createElement('summary'),text=document.createElement('div');
          label.setAttribute('data-shell-reasoning-label','');details.setAttribute('data-shell-reasoning-state','expanded');
          text.style.cssText='white-space:pre-wrap;color:inherit;opacity:.8';
          details.append(label,text);node.message.before(details);node.think={details,label,text};
        }
        const active=row.status==='WIP'&&thinking.elapsed_secs==null;
        const {details,label,text}=node.think;
        const caption=active?'正在思考':'思考完成'+(thinking.elapsed_secs==null?'':' '+thinking.elapsed_secs+' s');
        details.toggleAttribute('data-shell-reasoning-active',active);
        if(label.textContent!==caption)label.textContent=caption;
        if(text.textContent!==thinking.content)text.textContent=thinking.content;
      }
      if(!node.toolbar)continue;
      const display=row.status==='WIP'?'none':'flex';
      if(node.toolbar.style.display!==display)node.toolbar.style.display=display;
      if(row===latest&&!node.regenerate){
        node.regenerate=inlineAction('重新生成','regenerate',()=>retryInline(branch,node.row));
        if(node.speak)node.speak.before(node.regenerate);else node.toolbar.append(node.regenerate);
      }else if(row!==latest&&node.regenerate){node.regenerate.remove();node.regenerate=null;}
      if(node.regenerate)setInlineDisabled(node.regenerate,!!inlineSend,inlineSend?.retry===row.message_id);
    }
    if(follow&&inlineScroller&&(created||inlineScroller.scrollHeight!==before))inlineScroller.scrollTop=inlineScroller.scrollHeight;
  }
  function fitInlineReplies(){
    if(!inlinePane||inlineScroller!==inlinePane)return;
    const card=(inlinePane.nextElementSibling||inlineBox)?.getBoundingClientRect?.();
    if(!card)return;
    const viewport=window.visualViewport,top=viewport?.offsetTop||0,height=viewport?.height||innerHeight;
    const header=document.querySelector('#root header,#root [role=banner],#root .the-header')?.getBoundingClientRect();
    const margin=header&&header.top<top+24&&header.height<144?Math.max(16,header.bottom-top+8):16;
    // Size from the surrounding column without the pane itself, so the result
    // does not depend on the pane's own height.
    const column=inlinePane.parentElement?.parentElement?.getBoundingClientRect?.();
    const others=column?Math.max(card.height,column.height-inlinePane.getBoundingClientRect().height-12):card.height;
    const limit=Math.round(Math.max(72,Math.min(height-2*margin-others,height-margin-card.height-24)))+'px';
    if(inlinePane.style.maxHeight===limit)return;
    const follow=inlinePane.scrollHeight-inlinePane.clientHeight-inlinePane.scrollTop<=8;
    inlinePane.style.maxHeight=limit;
    if(follow)inlinePane.scrollTop=inlinePane.scrollHeight;
  }
  function scheduleInlineReplies(){
    if(inlineRender!=null)return;
    inlineRender=setTimeout(()=>{inlineRender=null;renderInlineReplies();},33);
  }
  function handleTakeoverSend(event){
    if(event.isTrusted===false||!takeoverUploadsHere())return;
    const id=quotaPage();
    if(useNativeTakeoverPage(id,takeoverBranchForPage(id)))return;
    const editor=composer(),box=editor?.parentElement?.parentElement;
    if(!box)return;
    const target=event.target;
    if(event.type==='keydown'){
      if(target!==editor||event.key!=='Enter'||event.shiftKey||event.altKey||event.isComposing||event.keyCode===229)return;
    }else if(event.type==='submit'){
      if(!target.contains(editor))return;
    }else{
      const button=target.closest?.('.ds-button--primary.ds-button--circle,button[type=submit]');
      if(!button||!box.contains(button))return;
    }
    if(event.type==='keydown'&&!editor.value.trim()&&!attachmentDrafts.get(takeoverBranchForPage(quotaPage()))?.files.length)return;
    event.preventDefault();event.stopImmediatePropagation();
    if(inlineSend)return;
    void sendInline(editor);
  }
  async function sendInline(editor,retryId){
    if(!editor||inlineSend)return;
    const id=quotaPage(),account=scope,session=id||newTakeoverSession||'',key=account+'|'+session,prompt=editor.value;
    const controller=new AbortController();inlineSend={controller,page:id,retry:retryId};scheduleInlineReplies();
    try{
      if(!account||id===null)throw Error('请等待官网会话加载完成');
      let branch=takeoverBranchForPage(id);
      if(!branch&&config.newChatTakeover===true){
        const approval=await host.continuationCheck(key,true);
        check(controller.signal);
        if(scope!==account||quotaPage()!==id)return;
        branch=takeoverBranchForPage(id)||await activateTakeover({id,key,account},approval,quotaForPage(id));
      }
      if(!branch?.inline)return;
      inlineSend.branch=branch;
      const draft=attachmentDrafts.get(branch);
      await draft?.pending;check(controller.signal);
      if(scope!==account||quotaPage()!==id||!retryId&&!prompt.trim()&&!draft?.files.length)return;
      const thinking=Array.from(editor.parentElement.parentElement.querySelectorAll('.ds-toggle-button')).find(button=>/深度思考|DeepThink/i.test(button.textContent));
      const data={chat_session_id:session,prompt:prompt.trim()?prompt:'请参阅附件内容',ref_file_ids:[],
        thinking_enabled:thinking?.matches('[aria-pressed=true],[aria-checked=true],.ds-toggle-button--selected,.ds-toggle-button--active')||false,
        child_message_id:retryId};
      await streamTakeover({branch,scope:account,session,data,retry:!!retryId,direct:true,headers:resumeHeaders?.headers,
        accepted:()=>{if(!retryId&&composer()===editor&&editor.value===prompt)changeDraft(editor,'');}},scheduleInlineReplies,controller.signal);
    }catch(error){if(!controller.signal.aborted)notify(error.message);}
    finally{inlineSend=null;scheduleInlineReplies();}
  }
  let takeoverFooterText;
  function takeoverFooter(active){
    if(!active){takeoverFooterText?.remove();takeoverFooterText=null;return;}
    if(takeoverFooterText?.isConnected||!document.createTextNode)return;
    const candidates=document.querySelectorAll?.('[data-shell-footer-leaf],main span,main div,#root span,#root div')||[];
    for(const el of Array.from(candidates).reverse()){
      if(el.childElementCount||!/^内容由\s*AI\s*生成|^AI-generated content|^AI can make mistakes/i.test(el.textContent.trim()))continue;
      if(el.closest?.('.ds-markdown,.ds-message,[data-message-id],[data-message-role]'))continue;
      takeoverFooterText=document.createTextNode(' · 已被API接管');el.append(takeoverFooterText);return;
    }
  }
  let takeoverActionStyle;
  // The takeover controls float at the top-left of the page, outside the chat
  // and composer layout, so showing or relabelling them never moves the editor.
  function placeTakeoverAction(entry){
    const box=entry.box;
    if(!box)return;
    if(entry.mounted!==box||!box.isConnected){entry.mounted=box;document.body.append(box);}
    const header=document.querySelector?.('#root header,#root [role=banner],#root .the-header')?.getBoundingClientRect?.();
    const card=composer()?.parentElement?.parentElement?.parentElement?.getBoundingClientRect?.();
    const top=header&&header.height>0&&header.height<144&&header.top<=24?Math.round(Math.max(0,header.bottom)+8)+'px':'';
    const left=card&&card.width>0?Math.round(Math.max(14,card.left))+'px':'';
    if(box.style.top!==top)box.style.top=top;
    if(box.style.left!==left)box.style.left=left;
  }
  function offerLocalBranch(id){
    if(!host.continuationConsent||!scope||quotaPage()!==id||!document.body)return;
    const key=scope+'|'+id;
    const quota=quotaForPage(id),branch=takeoverBranchForPage(id);
    const active=!!branch?.inline;
    takeoverFooter(active);
    if(localBranchEntry?.key!==key){
      localBranchEntry?.box?.remove();
      const entry={id,key,account:scope,box:null};localBranchEntry=entry;
      const track=()=>{
        if(localBranchEntry!==entry)return;
        if(entry.account!==scope||quotaPage()!==id){entry.box?.remove();takeoverFooter(false);localBranchEntry=null;scheduleQuotaBanner();return;}
        offerLocalBranch(id);setTimeout(track,1000);
      };
      setTimeout(track,1000);
    }
    const entry=localBranchEntry;
    const mode=active?(branch!==takeoverBranch(id)?'':!branch.approval?'reauthorize':
      quota?.at&&Date.now()>=quota.at&&!entry.dismissed?'restore':''):
      config?.quotaTakeover!==false&&quota&&!quota.restored?'takeover':'';
    if(entry.mode===mode){placeTakeoverAction(entry);return;}
    entry.mode=mode;entry.box?.remove();entry.box=null;
    if(!mode)return;
    if(!takeoverActionStyle){
      takeoverActionStyle=document.createElement('style');
      takeoverActionStyle.textContent=`
        [data-shell-takeover-action]{position:fixed;left:calc(env(safe-area-inset-left,0px) + 14px);top:calc(env(safe-area-inset-top,0px) + 58px);z-index:2147483500;display:flex;flex-wrap:wrap;align-items:center;gap:6px;max-width:calc(100vw - 28px);pointer-events:none;animation:shell-takeover-enter .18s ease-out}
        [data-shell-takeover-action] button{pointer-events:auto;min-height:38px;max-width:100%;padding:6px 14px;border:1px solid #748cca55;border-radius:999px;background:#edf2ff;color:#304d92;font:500 13px/1.35 system-ui;box-shadow:0 2px 10px #1d2b5214;transition:transform .15s ease,background-color .18s ease,opacity .18s ease}
        [data-shell-takeover-action] button:active:not(:disabled){transform:scale(.97);background-color:#dfe8ff}
        [data-shell-takeover-action] button:disabled{opacity:.68}
        html:is([data-shell-dark],[data-ds-dark-theme]) [data-shell-takeover-action] button,body[data-ds-dark-theme] [data-shell-takeover-action] button{color:#d9e4ff;background:#222d49}
        @keyframes shell-takeover-enter{from{opacity:0;transform:translateY(4px)}to{opacity:1;transform:translateY(0)}}
        @media(prefers-reduced-motion:reduce){[data-shell-takeover-action]{animation:none}[data-shell-takeover-action] button{transition:none}}
      `;
      (document.head||document.body).append(takeoverActionStyle);
    }
    const box=document.createElement('div');entry.box=box;
    box.setAttribute('data-shell-takeover-action','');
    const action=(label,fn,pending)=>{
      const button=document.createElement('button');button.type='button';button.textContent=label;
      if(label==='×')button.setAttribute('aria-label','关闭接管提示');
      button.onclick=async event=>{
        if(event?.isTrusted===false||button.disabled||entry.account!==scope||quotaPage()!==id)return;
        button.disabled=true;
        if(pending){
          const width=button.getBoundingClientRect?.().width;
          if(width)button.style.minInlineSize=width+'px';
          button.setAttribute('aria-busy','true');button.textContent=pending;
        }
        try{await fn();}catch(error){notify(error.message);}
        finally{
          button.disabled=false;
          if(pending){button.textContent=label;button.removeAttribute('aria-busy');button.style.minInlineSize='';}
        }
      };
      box.append(button);
    };
    if(mode==='takeover'||mode==='reauthorize')action(mode==='reauthorize'?'重新启用 API 接管':'用当前配置的 API 继续聊天',async()=>{
      if(localBranchBusy||running.size||toolRuns.size||officialTransports.size)throw Error('请先结束正在进行的回复');
      const approval=await host.continuationCheck?.(key);
      if(entry.account!==scope||quotaPage()!==id)return;
      await activateTakeover(entry,approval,quota);
    },'正在接管…');
    else{
      action('回到官网账号',()=>restoreTakeover(entry),'正在返回…');
      action('×',()=>{entry.dismissed=true;offerLocalBranch(id);});
    }
    placeTakeoverAction(entry);
  }
  async function activateTakeover(entry,approval,quota){
    const {id,key,account}=entry,store=archive.continuations||={};
    await loadContinuations(account);
    if(!approval)throw Error('无法启用 API 接管，请检查已配置的 API');
    const old=store[key],next={messages:[],offset:0,...old,inline:true,approval,approvalKey:key};
    if(entry.nativeMessages)next.nativeMessages=true;
    if(old&&!old.inline)delete next.inlineStart;
    if(!next.history&&id&&!entry.newSession&&resumeHeaders?.scope===account){
      next.history=takeoverSnapshot(await readHistory(id,resumeHeaders.headers));
    }else if(!next.history&&(!id||emptyQuotaSessions.has(key)))next.history={chat_session:{current_message_id:null},chat_messages:[]};
    if(account!==scope||(quotaPage()!==id&&!(quotaPage()===''&&emptyQuotaSessions.has(key))))
      throw Error('账号或会话已切换');
    const quotas=archive.continuationQuota||={},previousQuota=quotas[key];
    if(!previousQuota&&quota)quotas[key]={at:quota.at,notice:quota.notice};
    store[key]=next;
    try{await persist();}catch(error){if(old)store[key]=old;else delete store[key];if(!previousQuota)delete quotas[key];throw error;}
    void writeTakeoverArchive(id,account);
    if(old&&attachmentDrafts.has(old))attachmentDrafts.set(next,attachmentDrafts.get(old));
    for(const item of warmed.values())item.controller.abort();
    warmed.clear();offerLocalBranch(id);scanQuotaBanner();notify('API已接管当次对话',true,'success');
    return next;
  }
  window.__shellOfficialTakeoverSettings=(input={})=>{
    if(input.refresh){
      void refreshOfficialFeatures();
      return true;
    }
    const id=quotaPage();
    if(!scope||id===null||persistenceError)return null;
    const key=scope+'|'+id,entry={id,key,account:scope},branch=takeoverBranch(id);
    const quota=archive.continuationQuota?.[key];
    if(input.action){
      if(input.key!==key||inlineSend||localBranchBusy||takeoverRuns.size||running.size||toolRuns.size||officialTransports.size)return false;
      if(input.action==='activate'&&!branch?.inline&&typeof input.approval==='string'&&input.approval){
        void activateTakeover(entry,input.approval,quotaForPage(id)).catch(error=>notify(error.message));return true;
      }
      if(input.action==='restore'&&branch?.inline&&(!quota?.at||Date.now()>=quota.at)){
        void restoreTakeover(entry).catch(error=>notify(error.message));return true;
      }
      return false;
    }
    return {key,active:!!branch?.inline,canReturn:!quota?.at||Date.now()>=quota.at};
  };
  async function refreshOfficialFeatures(){
    const c=await ready,wasEnabled=c.memoryEnabled===true;
    Object.assign(c,await host.featureState?.());
    if(wasEnabled&&c.memoryEnabled!==true)preloadedMemory.clear();
    preloadMemory(currentChat());
    scheduleQuotaBanner();
  }
  const returnText=branch=>branch.messages.map(row=>(row.role==='user'?'用户\n':'助手\n')+row.content+'\n\n'
    +(row.files||[]).map(file=>'[附件 '+file.name+']\n'+file.text+'\n\n').join('')
    +(row.systemFiles||[]).map(file=>'[系统提示词 '+file.name+']\n'+file.text+'\n\n').join('')).join('');
  const continuationReads=new Map(),continuationWarnings=new Set();
  let continuationWrites=Promise.resolve();
  const continuationFields=['inline','inlineStart','nativeMessages','rows','history','systemPreset','offset',
    'officialHead','receipts','returnSession','delivery','limit','legacy'];
  function continuationSnapshot(key,current){
    const branch=Object.fromEntries(continuationFields.filter(field=>Object.hasOwn(current,field)).map(field=>[field,current[field]]));
    return {messages:current.messages||[],branch,quota:archive.continuationQuota?.[key]};
  }
  function continuationWarning(action,error){
    if(continuationWarnings.has(action))return;
    continuationWarnings.add(action);notify(error.message);
  }
  function loadContinuations(account){
    if(!host.continuationArchiveRead)return Promise.resolve();
    if(!continuationReads.has(account))continuationReads.set(account,ready.then(async()=>{
      if(persistenceError)return;
      const records=await host.continuationArchiveRead(account);
      const items=archive.continuations||={},quotas=archive.continuationQuota||={};
      const localKeys=Object.keys(items).filter(key=>key.startsWith(account+'|'));
      for(const [key,record] of Object.entries(records||{})){
        if(!key.startsWith(account+'|')||archive.continuationRemovals?.[key]||!Array.isArray(record?.messages)||Object.hasOwn(items,key))continue;
        const branch={messages:record.messages,offset:0,inline:true};
        if(record.branch)for(const field of continuationFields){
          if(Object.hasOwn(record.branch,field))branch[field]=record.branch[field];
        }else branch.legacy=true;
        if(branch.rows&&!Array.isArray(branch.rows))continue;
        if(branch.rows)branch.rows=branch.rows.map(row=>row?.status==='WIP'?{...row,status:'INCOMPLETE'}:row);
        items[key]=branch;
        if(record.quota&&typeof record.quota==='object'&&!quotas[key])quotas[key]=record.quota;
      }
      continuationWarnings.delete('read');
      if(scope===account)scheduleQuotaBanner();
      // Recover unsynced changes and upgrade the former export-only entries.
      for(const key of localKeys)if(JSON.stringify(continuationSnapshot(key,items[key]))!==JSON.stringify(records?.[key]))
        void writeTakeoverArchive(key.slice(account.length+1),account);
      if(Object.keys(archive.continuationRemovals||{}).some(key=>key.startsWith(account+'|')))
        void writeTakeoverArchive(null,account);
    }).catch(error=>{continuationReads.delete(account);continuationWarning('read',error);}));
    return continuationReads.get(account);
  }
  function writeTakeoverArchive(id,account,removed=[]){
    if(!account||!host.continuationArchive)return Promise.resolve();
    const key=id===null?null:account+'|'+id,current=key&&archive.continuations?.[key],conversations={};
    if(current)conversations[key]=P.copy(continuationSnapshot(key,current));
    removed=[...new Set([...removed,...Object.keys(archive.continuationRemovals||{}).filter(key=>key.startsWith(account+'|'))])]
      .filter(key=>!Object.hasOwn(archive.continuations||{},key));
    if(!current&&!removed.length)return Promise.resolve();
    continuationWrites=continuationWrites.then(()=>host.continuationArchive({account,conversations,removed}))
      .then(()=>{
        continuationWarnings.delete('write');
        if(removed.some(key=>archive.continuationRemovals?.[key])){
          for(const key of removed)delete archive.continuationRemovals[key];
          save();
        }
      },error=>continuationWarning('write',error));
    return continuationWrites;
  }
  function saveTakeover(key,removed=[]){
    const split=key.indexOf('|');
    const account=key.slice(0,split),id=key.slice(split+1);
    if(removed.length){
      const pending=archive.continuationRemovals||={};
      for(const key of removed)pending[key]=true;
    }
    return persist().then(()=>writeTakeoverArchive(id,account,removed));
  }
  function restoreLegacyRows(branch,history){
    let next=Math.max(1000000000,...history.chat_messages.map(row=>row.message_id));
    let parent=history.chat_session.current_message_id;
    branch.history=takeoverSnapshot(history);
    branch.inlineStart=0;
    branch.rows=branch.messages.filter(row=>row&&typeof row.content==='string'&&['user','assistant'].includes(row.role)).map(row=>{
      const user=row.role==='user',messageId=++next;
      const files=Array.isArray(row.files)?row.files:[];
      const result={message_id:messageId,parent_id:parent,role:user?'USER':'ASSISTANT',status:'FINISHED',
        fragments:[P.fragment(user?'REQUEST':'RESPONSE',row.content)],...(files.length?{shellTakeoverOriginalFiles:files}:{})};
      parent=messageId;return result;
    });
    delete branch.legacy;
  }
  function takeFiles(ids,account,rows=[]){
    const files=new Map(rows.flatMap(row=>(row.fragments||[]).flatMap(f=>(Array.isArray(f.files)?f.files:[]).map(file=>[file.id,file]))));
    return [...new Set(ids)].map(id=>{
      const cached=archive.continuationFiles?.[account]?.[id];
      if(config?.memoryEnabled!==true&&cached?.shellMemory)return null;
      const name=cached?.name||files.get(id)?.file_name||files.get(id)?.name||String(id);
      return {name,text:cached?.text??('[当前 API 无法读取此附件：'+name+']')};
    }).filter(Boolean);
  }
  function takeoverHistory(history,branch,direct=true){
    if(!branch?.rows?.length)return;
    const map=new Map(Object.entries(branch.receipts||{}).map(([id,parent])=>[Number(id),parent]));
    const actual=history.chat_session.current_message_id;
    const selected=!direct&&branch.inline&&!branch.nativeMessages&&branch.inlineStart!=null?branch.rows.slice(0,branch.inlineStart):branch.rows;
    const local=selected.map(row=>row.status==='WIP'?{...row,status:'INCOMPLETE'}:P.copy(row));
    if(!local.length)return;
    history.chat_messages=history.chat_messages.filter(row=>!map.has(row.message_id)).map(row=>map.has(row.parent_id)?{...row,parent_id:map.get(row.parent_id)}:row);
    history.chat_messages.push(...local);
    history.chat_session.current_message_id=branch.inline?local.at(-1).message_id:map.get(actual)??actual;
  }
  function takeoverSnapshot(history){
    return {chat_session:{current_message_id:history.chat_session.current_message_id},chat_messages:history.chat_messages.map(row=>({
      message_id:row.message_id,parent_id:row.parent_id,role:row.role,status:row.status,
      ref_file_ids:P.messageFiles(row),fragments:(row.fragments||[]).filter(f=>f.type!=='THINK')
    }))};
  }
  function takeoverMessages(history,parent,request,savedFiles,localFiles){
    const rowWithFiles=(row,content,files)=>{
      const ids=files.filter(file=>file.localId).map(file=>file.localId),role=row==='USER'?'user':'assistant';
      const text=content+files.filter(file=>!file.localId).map(file=>'\n\n[附件 '+file.name+']\n'+file.text).join('');
      return {role,content:text.trim()?text:ids.length?'请参阅附件内容':'',...(ids.length?{shell_attachments:ids}:{})};
    };
    const index=new Map(history.chat_messages.map(row=>[row.message_id,row]));
    const visited=new Set(),context=[];
    while(parent!=null){
      const row=index.get(parent);
      if(!row||visited.has(parent))throw Error('无法确认当前会话上下文，请刷新后重试');
      visited.add(parent);parent=row.parent_id;
      if(row.role!=='USER'&&row.role!=='ASSISTANT')continue;
      if(row.role==='ASSISTANT'&&(row.fragments||[]).some(f=>f.type==='TEMPLATE_RESPONSE'))continue;
      const files=row.shellTakeoverOriginalFiles||takeFiles(P.messageFiles(row),scope,[row]);
      const message=rowWithFiles(row.role,P.messageText(row),files);
      if(message.content)context.unshift(message);
    }
    const files=savedFiles||[...takeFiles(request.ref_file_ids||[],scope,history.chat_messages),...localFiles];
    const current=rowWithFiles('USER',request.prompt||'',files);
    current.content||='请参阅附件内容';
    return {context,current,files};
  }
  async function streamTakeover(binding,emit,signal){
    const {branch,retry,scope:account,session}=binding;
    let {data}=binding;
    const key=account+'|'+session;
    const write=(event,value)=>emit(P.frame(event,value));
    if(binding.cached){
      const answer=binding.cached;
      write('ready',{request_message_id:answer.parent_id,response_message_id:answer.message_id,model_type:'default'});
      write('delta',{v:{response:answer}});write('finish',{});write('close',{});return;
    }
    if(localBranchBusy||takeoverRuns.has(key))throw Error('请等待当前回复结束');
    const controller=new AbortController(),abort=()=>controller.abort();
    if(signal?.aborted)abort();
    signal?.addEventListener('abort',abort,{once:true});takeoverRuns.set(key,controller);
    const guard=()=>{check(controller.signal);if(account!==scope||!branch.inline)throw Error('会话状态已改变');};
    const heartbeat=setInterval(()=>emit(KEEPALIVE),KEEPALIVE_MS);
    let answer,turn;
    try{
      guard();
      const headers=binding.headers;
      if(session&&!branch.history&&!headers)throw Error('会话历史尚未加载，请稍后重试');
      const history=branch.history?P.copy(branch.history):session?takeoverSnapshot(await readHistory(session,headers,controller.signal)):
        {chat_session:{current_message_id:null},chat_messages:[]};guard();
      const raw=history.chat_messages.slice();
      takeoverHistory(history,branch);
      let originalUser;
      if(retry){
        const latest=branch.rows?.at(-1),target=Number(data.child_message_id??data.message_id);
        originalUser=branch.rows?.find(row=>row.message_id===latest?.parent_id&&row.role==='USER');
        if(!originalUser||latest.message_id!==target||branch.offset>0&&branch.offset>=returnText(branch).length)
          throw Error('只能重试当前 API 接管对话的最新回复');
        data={...data,parent_message_id:originalUser.parent_id,prompt:P.messageText(originalUser),
          ref_file_ids:P.messageFiles(originalUser),thinking_enabled:data.thinking_enabled??latest.thinking_enabled};
      }
      // The first API turn can follow the quota response shown in this pane.
      const parent=retry?originalUser.parent_id:data.parent_message_id??history.chat_session.current_message_id??null;
      const localFiles=retry?[]:await localTakeoverFiles(branch,key,controller.signal);guard();
      const {context,current,files}=takeoverMessages(history,parent,data,originalUser?.shellTakeoverOriginalFiles,localFiles);
      await registerMemory(key,String(data.prompt||'官网对话').slice(0,32));guard();
      const plan=await window.__shellOneShotPrompt?.state(config);
      turn=await window.__shellOneShotPrompt?.begin(plan||{},key);
      const first=!retry&&parent==null&&!branch.rows?.length;
      let preset=branch.systemPreset||[];
      if((plan?.baseEnabled??config.promptEnabled??!!config.prompt)&&(first||(plan?.baseEveryMessage??config.promptEveryMessage))){
        const prompt=await host.resolvePrompt?.();
        if(prompt?.content?.trim())preset=[{name:P.seedFilename,content:prompt.content},...(prompt.files||[])];
      }
      const turnFiles=[...preset];
      for(const role of ['assistantPersona','userPersona']){
        const persona=plan?.[role];if(persona&&!persona.empty)turnFiles.push(persona.file);
      }
      for(const {persona} of turn?.roles||[])if(persona.empty)turnFiles.push(persona.file);
      if(turn?.quality)turnFiles.push(turn.files.at(-1));
      if(window.__shellSeedFiles)turnFiles.push(...await window.__shellSeedFiles(key,config.memoryEnabled===true,'api-takeover'));
      guard();
      const added=turnFiles.filter(file=>file?.name&&typeof file.content==='string'&&file.content.trim())
        .map(file=>({name:file.name,text:file.content}));
      const messages=[...added.map(file=>({role:'system',content:'【'+file.name+'】\n'+file.text})),...context,current];
      const id=Math.max(1000000000,...raw.map(m=>m.message_id),...(branch.rows||[]).map(m=>m.message_id))+1;
      const now=Date.now()/1000;
      const refs=[...(data.ref_file_ids||[]),...localFiles.map(file=>file.localId)];
      const user=originalUser||{message_id:id,parent_id:parent,role:'USER',status:'FINISHED',ref_file_ids:refs,fragments:[P.fragment('REQUEST',data.prompt||''),...(refs.length?[{type:'FILE',files:refs.map((id,i)=>({id,file_name:files.find(file=>file.localId===id)?.name||files[i]?.name||String(id),status:'SUCCESS'}))}]:[])],inserted_at:now,updated_at:now};
      const authorize=async payload=>{
        guard();
        if(!branch.approval)throw Error('请先重新启用 API 接管');
        let grant;
        try{grant=await host.continuationConsent(payload,key,branch.approval,branch.approvalKey,!!data.thinking_enabled);}
        catch(error){
          guard();
          if(error.message==='当前会话的 API 连接已经改变'){
            branch.approval=null;await persist();offerLocalBranch(session);
          }
          throw error;
        }
        guard();
        if(!grant)throw Error('API 连接不可用');
        branch.approvalKey=key;return grant;
      };
      const grant=await authorize(messages);
      answer={message_id:id+1,parent_id:user.message_id,role:'ASSISTANT',status:'WIP',thinking_enabled:!!data.thinking_enabled,fragments:[],inserted_at:now,updated_at:now};
      branch.rows||=[];
      const oldHistory=branch.history,oldPreset=branch.systemPreset,oldInlineStart=branch.inlineStart;
      if(binding.direct&&branch.inlineStart==null)branch.inlineStart=branch.rows.length;
      branch.history||=takeoverSnapshot({chat_session:history.chat_session,chat_messages:raw});
      branch.systemPreset=preset;
      if(!retry&&files.length)user.shellTakeoverOriginalFiles=files;
      // Export/return only newly introduced system material, without repeating the same snapshot on every turn.
      const previousSystem=new Map(branch.messages.flatMap(row=>row.systemFiles||[]).map(file=>[file.name,file.text]));
      const systemFiles=added.filter(file=>previousSystem.get(file.name)!==file.text);
      if(!retry){
        branch.rows.push(user);branch.messages.push({role:'user',content:data.prompt||'',...(files.length?{files:files.map(({preview,...file})=>file)}:{})});
        if(systemFiles.length)branch.messages.at(-1).systemFiles=systemFiles;
      }
      branch.rows.push(answer);
      try{await persist();}catch(error){branch.rows.splice(retry?-1:-2);if(!retry)branch.messages.pop();branch.history=oldHistory;branch.systemPreset=oldPreset;branch.inlineStart=oldInlineStart;answer=null;throw error;}
      void writeTakeoverArchive(session,account);
      if(localFiles.length){
        const draft=attachmentDrafts.get(branch),sent=new Set(localFiles.map(file=>file.localId));
        draft.files=draft.files.filter(file=>!sent.has(file.id));renderAttachmentDraft();
      }
      write('ready',{request_message_id:user.message_id,response_message_id:answer.message_id,model_type:'default'});
      write('delta',{v:{response:answer}});
      binding.accepted?.();
      const encoder=new P.SnapshotEncoder(undefined,{deferEmptyResponse:true});
      let reasoningStarted,reasoningSeconds;
      const finishReasoning=()=>{
        if(reasoningStarted==null||reasoningSeconds!=null)return;
        reasoningSeconds=Math.max(0,Math.round((performance.now()-reasoningStarted)/1000));
        answer.fragments[0].elapsed_secs=reasoningSeconds;
        write('delta',{p:'response/fragments/0/elapsed_secs',o:'SET',v:reasoningSeconds});
      };
      const decoder=new P.ApiDecoder(next=>{
        const display={...next,text:P.ToolProtocol.visible(next.text)};
        if(next.reasoning){
          reasoningStarted??=performance.now();
          if(!answer.thinking_enabled){
            answer.thinking_enabled=true;
            write('delta',{p:'response/thinking_enabled',o:'SET',v:true});
          }
        }
        answer.fragments=P.fragments(display.text,display.reasoning).filter(f=>f.type==='THINK'||f.content);
        if(reasoningSeconds!=null&&display.reasoning)answer.fragments[0].elapsed_secs=reasoningSeconds;
        for(const patch of encoder.patches(display))write('delta',patch);
        if(next.text)finishReasoning();
      });
      let streamError;
      try{
        await new Promise((resolve,reject)=>{
          let done=false;
          const finish=error=>{if(done)return;done=true;clearTimeout(timer);controller.signal.removeEventListener('abort',cancel);if(error){host.cancel(grant);reject(error);}else resolve();};
          const cancel=()=>finish(Error('已停止 API 请求'));
          const timer=setTimeout(()=>finish(Error('API 请求超时')),240000);
          controller.signal.addEventListener('abort',cancel,{once:true});
          if(controller.signal.aborted){cancel();return;}
          try{
            host.stream(grant,messages,event=>{
              if(done)return;
              try{
                if(event.type==='data')decoder.feed(event.text);
                else if(event.type==='end'){decoder.end();finishReasoning();finish();}
                else finish(Error(event.message||'API 请求未完成'));
              }catch(error){finish(error);}
            });
          }catch(error){finish(error);}
        });
        const agent=window.ShellToolsAgent;
        if(agent?.apiTurn){
          if(await agent.apiTurn({session,message:answer,decoder,messages,conversation:key,
            signal:controller.signal,save:persist,authorize,
            origin:{message_id:user.message_id,content:data.prompt||'',attachment_ids:data.ref_file_ids||[]}}))
            write('delta',{p:'response/fragments',o:'SET',v:answer.fragments});
        }
        if(!P.messageText(answer).trim())throw Error('API 未返回正文');
      }catch(error){finishReasoning();streamError=error;}
      answer.status=streamError?'INCOMPLETE':'FINISHED';
      const result=P.messageText(answer);
      if(result.trim()&&(!retry||!streamError)){
        if(retry&&branch.messages.at(-1)?.role==='assistant')branch.messages.pop();
        branch.messages.push({role:'assistant',content:result});
      }
      await saveTakeover(key);
      if(!streamError&&turn)await window.__shellOneShotPrompt?.complete(turn,config);
      if(streamError)throw streamError;
    }catch(error){
      if(answer)answer.status='INCOMPLETE';
      if(account===scope&&!signal?.aborted){write('toast',{type:'error',content:error.message});notify(error.message);}
    }finally{
      if(answer)write('delta',{p:'response/status',o:'SET',v:answer.status});
      write('finish',{});write('close',{});
      window.__shellOneShotPrompt?.release(turn);
      clearInterval(heartbeat);signal?.removeEventListener('abort',abort);takeoverRuns.delete(key);
    }
  }
  async function restoreTakeover(entry){
    if(inlineSend||localBranchBusy||takeoverRuns.size||running.size||toolRuns.size||officialTransports.size)throw Error('请先结束当前回复');
    const branch=takeoverBranch(entry.id),quota=archive.continuationQuota?.[entry.key];
    if(!branch?.inline||quota?.at&&Date.now()<quota.at)throw Error('尚未到官网额度恢复时间');
    let session=entry.id||branch.returnSession;
    const auth=resumeHeaders;
    const text=returnText(branch);
    if(text.length>(branch.offset||0)&&auth?.scope!==entry.account)throw Error('官网会话尚未就绪，请刷新后重试');
    const controller=new AbortController(),timer=setTimeout(()=>controller.abort(),240000);
    localBranchBusy=true;quotaProbe=controller;
    const guard=()=>{check(controller.signal);if(scope!==entry.account||quotaPage()!==entry.id)throw Error('账号或会话已切换');};
    const exhausted='官网额度仍未恢复，API 接管已保留';
    const current=async()=>{guard();const h=await readHistory(session,auth.headers,controller.signal);guard();return h;};
    try{
      if(!session&&text.length>(branch.offset||0)){
        const headers=new Headers(auth.headers);headers.set('content-type','application/json');
        const created=await business('/api/v0/chat_session/create',headers,controller.signal,'{}');guard();
        session=created?.chat_session?.id;
        if(typeof session!=='string'||!session)throw Error('官网未返回新会话');
        branch.returnSession=session;await saveTakeover(entry.key);
      }
      while((branch.offset||0)<text.length){
        guard();
        const limit=branch.limit||50000,offset=branch.offset||0;
        const delivery=branch.delivery||={limit,end:P.continuationChunkEnd(text.slice(offset),limit)};
        if(!delivery.file){const file=await uploadSeed(text.slice(offset,offset+delivery.end),auth.headers,controller.signal,'Shell-API-续聊.txt');guard();delivery.file=file.id;await persist();}
        let h=await current();
        const findUser=()=>h.chat_messages.find(m=>m.role==='USER'&&P.messageFiles(m).includes(delivery.file));
        if(!findUser()&&!delivery.attempted){
          const path='/api/v0/chat/completion',signed=await proof(path,auth.headers,controller.signal);
          signed.set('content-type','application/json');guard();
          delivery.attempted=true;await saveTakeover(entry.key);guard();
          const response=await nativeFetch(location.origin+path,{method:'POST',headers:signed,credentials:'same-origin',redirect:'error',signal:controller.signal,
            body:JSON.stringify({chat_session_id:session,parent_message_id:h.chat_session.current_message_id,prompt:'请参阅附件。这是 API 续聊期间的对话增量，请作为历史上下文阅读。',ref_file_ids:[delivery.file],thinking_enabled:false,search_enabled:false})});
          let quotaHit=false;
          if(response.headers.get('content-type')?.includes('text/event-stream')&&response.body){
            const reader=response.body.getReader(),decoder=new TextDecoder(),sse=new P.SseReader(e=>{
              let value;try{value=JSON.parse(e.data);}catch{value=e.data;}
              if(streamQuota(e.event,value)||quotaNotice(null,typeof value?.v==='string'?value.v:quotaTemplate(value?.v?.response)))quotaHit=true;
            });
            try{for(;;){const part=await reader.read();guard();sse.feed(decoder.decode(part.value,{stream:!part.done}));if(part.done)break;}}
            finally{await reader.cancel().catch(()=>{});}
          }else if(response.headers.get('content-type')?.includes('application/json')){
            quotaHit=quotaBlocked(await response.json().catch(()=>null));
          }
          h=await current();
          if(!findUser()&&(quotaHit||[400,401,402,403,413,422,429].includes(response.status))){
            delivery.attempted=false;await saveTakeover(entry.key);throw Error(quotaHit?exhausted:'官网暂未接受本段（HTTP '+response.status+'）');
          }
        }
        const user=findUser();
        const answer=user&&h.chat_messages.find(m=>m.parent_id===user.message_id&&m.role==='ASSISTANT');
        const errors=answer?.fragments||[];
        if(!P.completedMessage(answer)||errors.some(f=>f.type==='PARTIAL_FILE_READ'||f.type==='TEMPLATE_RESPONSE')){
          const limited=errors.some(f=>f.type==='PARTIAL_FILE_READ'||f.type==='TEMPLATE_RESPONSE'&&/阅读.{0,12}限制|超出.{0,12}阅读|read.{0,12}limit/i.test(String(f.content||'')));
          if(user&&(limited||quotaNotice(null,quotaTemplate(answer)))){
            const receipts=branch.receipts||={},head=branch.rows?.at(-1)?.message_id??user.parent_id;
            receipts[user.message_id]=head;if(answer)receipts[answer.message_id]=head;
            delete branch.delivery;
            if(limited)branch.limit=[30000,20000,10000].find(value=>value<limit)||10000;
            await saveTakeover(entry.key);
            if(!limited)throw Error(exhausted);
            if(limit===10000)throw Error('复苏失败：10 KB 分片仍超出阅读限制，API 接管已保留');
            continue;
          }
          throw Error('上次提交尚未核对到官网回复，重试会先核对历史');
        }
        const receipts=branch.receipts||={},head=branch.rows?.at(-1)?.message_id??user.parent_id;
        receipts[user.message_id]=head;receipts[answer.message_id]=head;
        branch.officialHead=answer.message_id;branch.offset=offset+delivery.end;delete branch.delivery;
        await saveTakeover(entry.key);
      }
      const next={...branch,inline:false},nextQuota={...quota,restored:true};delete next.history;delete next.returnSession;
      const targetKey=session?entry.account+'|'+session:entry.key;
      archive.continuations[targetKey]=next;archive.continuationQuota[targetKey]=nextQuota;
      if(targetKey!==entry.key){delete archive.continuations[entry.key];delete archive.continuationQuota[entry.key];}
      try{await saveTakeover(targetKey,targetKey===entry.key?[]:[entry.key]);}catch(error){
        archive.continuations[entry.key]=branch;archive.continuationQuota[entry.key]=quota;
        if(targetKey!==entry.key){delete archive.continuations[targetKey];delete archive.continuationQuota[targetKey];}
        throw error;
      }
      host.continuationEnd?.(branch.approvalKey,branch.approval).catch(()=>{});
      if(scope===entry.account&&quotaPage()===entry.id){
        offerLocalBranch(entry.id);scanQuotaBanner();notify('已回到官网账号',true,'success');
        if(targetKey!==entry.key)location.assign('/a/chat/s/'+encodeURIComponent(session));
      }
    }finally{clearTimeout(timer);if(quotaProbe===controller)quotaProbe=null;localBranchBusy=false;}
  }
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
    let output='',messageId=null,changed=false,reported=false,uncertain=false,finalized=false,toolWork=null,completion,initialized=false;
    const retention=new P.Retention();
    const reducer=new P.OfficialReducer(s=>{const before=retention.revisions.length;retention.accept(s,config.retention);if(retention.revisions.length!==before)changed=true;});
    const reader=new P.SseReader(e=>{
      if(!binding.diagnosticEvents)diagnostic('official_first_sse',{flowId:binding.flowId,phase:'first_sse'});
      binding.diagnosticEvents=(binding.diagnosticEvents||0)+1;
      if(binding.diagnosticEvents===1||binding.diagnosticEvents%50===0)diagnostic('official_sse_progress',{flowId:binding.flowId,parserEvents:binding.diagnosticEvents});
      let data;try{data=JSON.parse(e.data);}catch{
        offerAfterLimit(binding,streamQuota(e.event,e.data));
        output+=(e.event==='message'?'':'event: '+e.event+'\n')+'data: '+e.data+'\n\n';return;
      }
      offerAfterLimit(binding,streamQuota(e.event,data));
      const ended=!finalized&&(e.event==='finish'||e.event==='close');if(ended)finalized=true;
      if(ended)diagnostic('official_model_stream_end',{flowId:binding.flowId,messageId,messageStatus:reducer.root.response?.status||'UNKNOWN',parserEvents:binding.diagnosticEvents});
      if(e.event==='ready'){
        messageId=data.response_message_id;binding.toolRequestId=data.request_message_id;
        if(binding.scope&&Number.isSafeInteger(binding.toolRequestId))emptyQuotaSessions.delete(binding.scope+'|'+binding.session);
        if(binding.toolOrigin)binding.toolOrigin.message_id=data.request_message_id;
        if(binding.skillDelivery&&Number.isSafeInteger(data.request_message_id)){const pending=binding.skillDelivery;pending.item.sent=true;delete pending.item.pending;pending.resolve();save();window.ShellToolsAgent?.register(pending.record);}
        if(binding.seedKey){const record=archive.preinjections[binding.seedKey];record.userRequestId=data.request_message_id;record.userResponseId=data.response_message_id;save();}
      }
      if(e.event==='title'&&binding.scope===scope&&sessionRecord(binding.session))data.content=P.initializationTitle(sessionRecord(binding.session));
      if(ended){
        if(binding.commandRevision&&binding.scope===scope&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'})){archive.commandRevisions||={};archive.commandRevisions[binding.commandRevision.key]=binding.commandRevision.signature;persist().catch(()=>notify('工具说明状态保存失败，下轮会重新附加说明'));}
        if(binding.turn&&binding.scope===scope&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'}))
          window.__shellOneShotPrompt?.complete(binding.turn,config).catch(()=>notify('一次性提示词状态保存失败，预约已保留'));
        if(binding.memoryRevision){archive.memoryRevisions[binding.memoryRevision.key]=binding.memoryRevision.revision;persist().catch(()=>notify('记忆版本保存失败，下轮会重送记忆'));}
        if(binding.withdrawnRevision){archive.withdrawnRevisionsSent[binding.withdrawnRevision.key]=binding.withdrawnRevision.signature;persist().catch(()=>notify('撤回原文状态保存失败，下轮会重送'));}
        if(window.ShellToolsAgent&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'})){const initialRaw=P.messageText(reducer.root.response),initialParsed=P.ToolProtocol.parse(initialRaw);if(initialParsed.hasProtocol)diagnostic('visible_tool_response_complete',{phase:'visible_response',messageId,messageStatus:reducer.root.response?.status||'UNKNOWN',hasProtocol:initialParsed.hasProtocol,hasTool:initialParsed.hasTool,hasFinal:initialParsed.hasFinal,pending:initialParsed.pending,parseError:!!initialParsed.error,tagNames:diagnosticTags(initialRaw),callCount:initialParsed.calls.length,stepCount:initialParsed.steps.length});toolWork=officialToolTurn(binding,messageId,initialRaw)||null;}
        if(binding.scope===scope&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'})){
          if(scope&&!binding.quotaHit&&binding.operation==='/api/v0/chat/completion')try{host.officialAccountObservation?.('quota-cleared');}catch{}
          Promise.resolve(toolWork).catch(()=>{}).finally(()=>setTimeout(()=>warmNext(null),0));
        }
        else setTimeout(()=>window.__shellSkillHandle?.(P.messageText(reducer.root.response),'official:'+binding.session+':'+messageId),250);
      }
      if(ended&&binding.seedKey&&P.completedMessage({...reducer.root.response,role:'ASSISTANT'})){preinjection.complete(binding.seedKey).then(()=>notify('预设已发送',true),()=>notify('保存状态失败，请核对历史'));}
      if(ended&&config.retention&&!retention.revisions.length&&(reducer.root.response?.fragments||[]).some(f=>f.type==='TEMPLATE_RESPONSE'))notify('防撤回未成功：未收到可保留内容');
      if((e.event==='message'||e.event==='delta')&&data&&typeof data==='object'&&Object.hasOwn(data,'v')){
        try{reducer.apply(data);}catch{uncertain=true;output+=P.frame(e.event==='message'?'delta':e.event,data);notify('防撤回未确认：响应格式已变化');return;}
        if(!binding.quotaHit)offerAfterLimit(binding,quotaNotice(null,quotaTemplate(reducer.root.response)));
        // Our extra retention snapshots change the frontend's inherited path.
        // Explicitly resolve EVERY subsequent original top-level delta using
        // the independent server parser state to prevent cross-frame corruption.
        const raw=P.messageText(reducer.root.response);
        if(P.ToolProtocol.parse(raw).hasProtocol){
          const projected={...reducer.root.response,fragments:replaceReply(reducer.root.response?.fragments,P.ToolProtocol.visible(raw))};
          if(projected.status==='FINISHED'&&binding.operation!=='/api/v0/chat/resume_stream')projected.status='WIP';
          // The official mobile renderer rejects mid-stream response-root SET.
          if(!initialized)output+=P.frame('delta',{v:{...reducer.root,response:projected}});
          else{
            output+=P.frame('delta',{p:'response/fragments',o:'SET',v:projected.fragments});
            if(projected.status)output+=P.frame('delta',{p:'response/status',o:'SET',v:projected.status});
          }
        }else output+=P.frame('delta',{...data,p:reducer.path,o:reducer.op});
        if(reducer.root.response)initialized=true;
        if(config.retention&&retention.revisions.length){const display=retention.display(true);display.text=P.ToolProtocol.visible(display.text);if(display.text!==retention.current.text||display.reasoning!==retention.current.reasoning)output+=P.frame('delta',{p:'response/fragments',o:'SET',v:replaceText(reducer.root.response?.fragments||[],display)});}
        if(binding.scope&&binding.scope===scope&&messageId!=null&&changed){
          const key=binding.scope+'|'+binding.session+'|'+messageId,previous=archive.records[key];archive.records[key]={current:P.copy(retention.current),revisions:P.copy(retention.revisions),...(host.usage?{usageEventId:previous?.usageEventId||crypto.randomUUID(),usageQueued:!!previous?.usageQueued}:{})};
          if(!reported){reported=true;persist().then(()=>{if(binding.scope===scope&&!uncertain){notify('防撤回已生效',false,'success');reportRetention(key);}},()=>{if(binding.scope===scope)notify('防撤回保存失败，请勿清除数据');});}else save();
        }
      }else if(!toolWork||!['finish','close'].includes(e.event))output+=P.frame(e.event==='message'?'delta':e.event,data);
    });
    return {feed(text){reader.feed(text);const out=output;output='';return out;},get waiting(){return !!toolWork;},complete(){
      return completion||=(async()=>{
        const finalParsed=P.ToolProtocol.parse(P.messageText(reducer.root.response));diagnostic('official_projection_complete',{flowId:binding.flowId,hasTool:finalParsed.hasTool,hasFinal:finalParsed.hasFinal,finalLength:finalParsed.final?.length||P.messageText(reducer.root.response).length,messageId,messageStatus:reducer.root.response?.status||'UNKNOWN',durationMs:Date.now()-binding.diagnosticStarted});
        if(!toolWork){
          const raw=P.messageText(reducer.root.response),parsed=P.ToolProtocol.parse(raw);
          if(!(parsed.hasTool||(!parsed.hasFinal&&parsed.steps.length)))return '';
          const shown=P.ToolProtocol.display(raw,false);return P.frame('delta',{p:'response/fragments',o:'SET',v:[...(reducer.root.response?.fragments||[]).filter(f=>!['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),...P.fragments(shown).filter(f=>f.type==='RESPONSE')]})+P.frame('toast',{type:'error',content:'工具指令未执行；工具通道未就绪或本次请求未授权'} )+P.frame('delta',{p:'response/status',o:'SET',v:'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
        }
        const r=await toolWork;let out='';
        if(binding.scope!==scope)return P.frame('delta',{p:'response/status',o:'SET',v:'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
        const shown=r?toolDisplay(r):P.ToolProtocol.display(P.messageText(reducer.root.response),false);
        if(shown)out+=P.frame('delta',{p:'response/fragments',o:'SET',v:replaceReply(reducer.root.response?.fragments,shown)});
        const completed=!!r?.final||r?.phase==='awaiting-skill';
        if(!completed)out+=P.frame('toast',{type:'error',content:'工具处理未完成，请点 > 查看记录；未自动重试'});
        return out+P.frame('delta',{p:'response/status',o:'SET',v:completed?'FINISHED':'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
      })();
    }};
  }
  window.fetch=async function(input,init){
    const url=urlOf(input);
    if(!url||url.origin!==location.origin)return nativeFetch(input,init);
    if(uploadBlocked(url))throw Error('API 接管期间，附件通过聊天框保存在本机');
    if(!isChat(url)){
      if(url.pathname==='/api/v0/chat/stop_stream'){
        const body=init?.body??(typeof input==='object'?await input.clone().text():null);
        if(stop(body))return new Response(JSON.stringify(P.envelope({})),{headers:{'Content-Type':'application/json'}});
      }
      const headers=init?.headers||(typeof input==='object'?input.headers:undefined),signal=init?.signal||(typeof input==='object'?input.signal:undefined);
      const expectedScope=projectedPath(url)?await ensureScope(headers,signal):scope;
      let target=input;if(url.pathname==='/api/v0/chat/history_messages')target=typeof input==='object'?new Request(fullHistoryUrl(url).href,input):fullHistoryUrl(url).href;
      const response=await nativeFetch(target,init);
      if(url.pathname==='/api/v0/file/upload_file'&&response.ok&&init?.body instanceof FormData)
        response.clone().json().then(body=>cacheUploadedText(expectedScope,init.body,body)).catch(()=>{});
      if(url.pathname==='/api/v0/users/current'||projectedPath(url)){
        const text=await response.text();
        const shown=observeJson(url,text,headers,init?.body,expectedScope);
        if(response.ok&&deletionPath(url)){
          const body=init?.body??(typeof input==='object'?await input.clone().text():'');
          await rememberDeletion(url,shown,body,expectedScope).catch(error=>continuationWarning('delete',error));
        }
        return new Response(shown,{status:response.status,statusText:response.statusText,headers:responseHeaders(response.headers)});
      }
      return response;
    }
    const releaseTransport=enterOfficialTransport();
    let request,binding;
    try{request=new Request(input,init);const body=await request.clone().text();binding=await prepare(url,body,{headers:request.headers,signal:request.signal});}
    catch(error){releaseTransport();throw error;}
    if(binding.takeover){
      const ctrl=new AbortController(),abort=()=>ctrl.abort(),encoder=new TextEncoder();
      request.signal.addEventListener('abort',abort,{once:true});if(request.signal.aborted)abort();
      const stream=new ReadableStream({
        start(out){
          streamTakeover(binding,part=>{try{out.enqueue(encoder.encode(part));}catch{}},ctrl.signal)
            .then(()=>{try{out.close();}catch{}},error=>{try{out.error(error);}catch{}})
            .finally(()=>{request.signal.removeEventListener('abort',abort);releaseTransport();});
        },
        cancel(){abort();}
      });
      return new Response(stream,{headers:{'Content-Type':'text/event-stream'}});
    }
    if(binding.replay){releaseTransport();return new Response(binding.replay,{headers:{'Content-Type':'text/event-stream'}});}
    const releaseBinding=binding.release;
    binding.release=()=>{releaseTransport();releaseBinding?.();};
    const headers=new Headers(request.headers);if(binding.headers)for(const[k,v]of binding.headers)headers.set(k,v);
    // GET resume requests carry their identifiers in the URL. Supplying even
    // an empty body makes Request throw before it can reach the official site.
    const options=['GET','HEAD'].includes(request.method)?{headers}:{body:binding.body,headers};
    let response;try{check(request.signal);diagnostic('official_http_start',{flowId:binding.flowId,phase:'model_http',method:request.method,requestPath:url.pathname.split('/').at(-1)});response=await nativeFetch(new Request(request,options));diagnostic('official_http_response',{flowId:binding.flowId,phase:'model_http',httpStatus:response.status,responseContentType:response.headers.get('content-type')?.includes('text/event-stream')?'event-stream':'other',durationMs:Date.now()-binding.diagnosticStarted});}catch(error){diagnostic('official_http_error',{flowId:binding.flowId,phase:'model_http',errorType:error?.name||'Error'});binding.skillDelivery?.reject(error);binding.release?.();throw error;}
    if(binding.release&&response.body){const read=response.body.getReader();response=new Response(new ReadableStream({async pull(controller){try{const p=await read.read();if(p.done){binding.release();controller.close();}else controller.enqueue(p.value);}catch(error){binding.release();controller.error(error);}},cancel(){binding.release();return read.cancel();}}),{status:response.status,statusText:response.statusText,headers:response.headers});}else binding.release?.();
    if(!response.ok||!response.body||!response.headers.get('content-type')?.includes('text/event-stream')){diagnostic('official_stream_rejected',{flowId:binding.flowId,httpStatus:response.status,responseContentType:response.headers.get('content-type')?.includes('text/event-stream')?'event-stream':'other'});binding.skillDelivery?.reject(Error('Skill 消息发送未成功，请核对历史后重试'));if(host.continuationConsent&&binding.operation==='/api/v0/chat/completion'&&response.headers.get('content-type')?.includes('application/json'))response.clone().json().then(value=>offerAfterLimit(binding,quotaNotice(value))).catch(()=>{});return response;}
    const parser=capture(binding),decoder=new TextDecoder(),encoder=new TextEncoder();
    // Tool rounds produce no model bytes for a while; SSE comments keep the renderer's idle watchdog alive.
    let streamChunks=0;const stream=response.body.pipeThrough(new TransformStream({transform(chunk,controller){if(++streamChunks===1||streamChunks%50===0)diagnostic('official_transport_chunk',{flowId:binding.flowId,chunkCount:streamChunks,responseBytes:chunk.byteLength});controller.enqueue(encoder.encode(parser.feed(decoder.decode(chunk,{stream:true}))));},async flush(controller){controller.enqueue(encoder.encode(parser.feed(decoder.decode())));const keepalive=parser.waiting?setInterval(()=>{try{controller.enqueue(encoder.encode(KEEPALIVE));}catch{}},KEEPALIVE_MS):null;try{controller.enqueue(encoder.encode(await parser.complete()));diagnostic('official_renderer_stream_closed',{flowId:binding.flowId,chunkCount:streamChunks,durationMs:Date.now()-binding.diagnosticStarted});}finally{if(keepalive)clearInterval(keepalive);}}}));
    return new Response(stream,{status:response.status,statusText:response.statusText,headers:responseHeaders(response.headers)});
  };
  class EnhancedXHR extends EventTarget{
    constructor(){super();this.real=new NativeXHR();this.upload=this.real.upload;this.epoch=0;this.readyState=0;this.output='';this.seen=0;
      for(const type of ['readystatechange','progress','load','loadend','error','abort','timeout','loadstart'])this.real.addEventListener(type,e=>{
        this.readyState=this.real.readyState;
        if(type==='readystatechange'&&this.readyState>=2&&this.binding&&!this.httpLogged){this.httpLogged=true;diagnostic('official_http_response',{flowId:this.binding.flowId,phase:'model_http',httpStatus:this.real.status,responseContentType:this.real.getResponseHeader('content-type')?.includes('text/event-stream')?'event-stream':'other',durationMs:Date.now()-(this.binding.diagnosticStarted||Date.now())});}
        if(type==='progress'&&this.binding?.flowId){this.transportProgress=(this.transportProgress||0)+1;if(this.transportProgress===1||this.transportProgress%50===0)diagnostic('official_transport_progress',{flowId:this.binding.flowId,chunkCount:this.transportProgress,responseBytes:e.loaded||0});}
        if((type==='readystatechange'||type==='progress'||type==='load')&&this.readyState>=3)this.process();
        if(this.real.readyState===4&&this.parser?.waiting&&['readystatechange','progress','load','loadend'].includes(type)){
          this.readyState=3;
          if(!this.deferred){this.deferred=true;const epoch=this.epoch;
            const fire=t=>{const e=t==='progress'?new ProgressEvent(t,{loaded:this.output.length,lengthComputable:false}):new Event(t);this.dispatchEvent(e);this['on'+t]?.(e);};
            clearInterval(this.keepalive);this.keepalive=setInterval(()=>{if(epoch!==this.epoch||!this.deferred){clearInterval(this.keepalive);return;}this.output+=KEEPALIVE;fire('readystatechange');fire('progress');},KEEPALIVE_MS);
            this.parser.complete().then(tail=>{
            clearInterval(this.keepalive);if(epoch!==this.epoch)return;this.output+=tail;
            fire('readystatechange');fire('progress');this.readyState=4;fire('readystatechange');fire('load');fire('loadend');this.binding?.release?.();this.releaseTransport?.();
          }).catch(()=>{clearInterval(this.keepalive);if(epoch!==this.epoch)return;this.failed=true;this.readyState=4;for(const t of ['readystatechange','error','loadend']){const e=new Event(t);this.dispatchEvent(e);this['on'+t]?.(e);}this.binding?.release?.();this.releaseTransport?.();});}
          return;
        }
        const event=type==='progress'?new ProgressEvent(type,{loaded:e.loaded,total:e.total,lengthComputable:e.lengthComputable}):new Event(type);
        if(type==='loadend'&&this.binding&&!this.parser)offerAfterLimit(this.binding,quotaNotice(this.jsonOutput||this.output));
        if(type==='loadend'&&this.url?.origin===location.origin&&this.url.pathname==='/api/v0/file/upload_file'&&this.real.status===200)
          cacheUploadedText(this.uploadAccount,this.requestBody,this.response).catch(()=>{});
        if(['loadend','error','abort','timeout'].includes(type)){if(!this.binding?.skillDelivery?.item.sent)this.binding?.skillDelivery?.reject(Error('Skill 消息未确认，请核对历史后重试'));this.binding?.release?.();this.releaseTransport?.();}
        this.dispatchEvent(event);if(typeof this['on'+type]==='function')this['on'+type](event);
      });
    }
    open(method,url,async=true,user,password){this.abortController?.abort();this.binding?.release?.();this.releaseTransport?.();this.releaseTransport=null;this.epoch++;this.deferred=false;this.headers=new Headers();this.virtual=false;this.failed=false;this.httpLogged=false;this.transportProgress=0;this.jsonOutput=null;this.deletionHandled=false;this.url=urlOf(url);this.binding=null;this.parser=null;this.output='';this.seen=0;this.async=async;this.real.open(method,this.url?fullHistoryUrl(this.url).href:url,async,user,password);}
    send(body){
      const epoch=this.epoch;
      const dispatch=(body,overrides)=>{const headers=new Headers(this.headers);if(overrides)for(const[k,v]of overrides)headers.set(k,v);for(const[k,v]of headers)this.real.setRequestHeader(k,v);this.real.send(body);};
      this.requestBody=body;
      this.uploadAccount=scope;
      const fail=error=>{if(epoch!==this.epoch)return;this.releaseTransport?.();this.failed=true;this.readyState=4;diagnostic('official_transport_error',{flowId:this.binding?.flowId,errorType:error?.name||'Error'});notify(error.message);for(const type of ['readystatechange','error','loadend']){const event=new Event(type);this.dispatchEvent(event);this['on'+type]?.(event);}};
      if(uploadBlocked(this.url)){fail(Error('API 接管期间，附件通过聊天框保存在本机'));return;}
      if(!isChat(this.url)){
        if(this.url?.pathname==='/api/v0/chat/stop_stream'&&stop(body)){
          queueMicrotask(()=>{if(epoch===this.epoch)this.replay(JSON.stringify(P.envelope({})),'application/json');});return;
        }
        const send=expectedScope=>{if(epoch!==this.epoch)return;this.expectedScope=expectedScope;dispatch(body);};if(projectedPath(this.url)){this.abortController=new AbortController();ensureScope(this.headers,this.abortController.signal).then(send,fail);}else send(scope);return;
      }
      if(!this.async){throw Error('增强功能不支持同步聊天请求');}
      this.releaseTransport=enterOfficialTransport();
      this.abortController=new AbortController();
      prepare(this.url,body,{headers:this.headers,signal:this.abortController.signal}).then(binding=>{if(epoch!==this.epoch){binding.release?.();return;}this.binding=binding;if(binding.takeover){return this.replayTakeover(binding,epoch);}if(binding.replay){this.releaseTransport?.();this.replay(binding.replay);return;}dispatch(binding.body,binding.headers);}).catch(fail);
    }
    async replayTakeover(binding,epoch){
      this.virtual=true;this.virtualType='text/event-stream';
      const fire=type=>{const e=type==='progress'?new ProgressEvent(type,{loaded:this.output.length,lengthComputable:false}):new Event(type);this.dispatchEvent(e);this['on'+type]?.(e);};
      fire('loadstart');this.readyState=2;fire('readystatechange');
      await streamTakeover(binding,part=>{if(epoch===this.epoch){this.output+=part;this.readyState=3;fire('readystatechange');fire('progress');}},this.abortController.signal);
      if(epoch===this.epoch){this.releaseTransport?.();this.readyState=4;fire('readystatechange');fire('load');fire('loadend');}
    }
    replay(text,type='text/event-stream'){this.virtual=true;this.virtualType=type;const epoch=this.epoch,fire=type=>{const event=type==='progress'?new ProgressEvent(type,{loaded:this.output.length,lengthComputable:false}):new Event(type);this.dispatchEvent(event);this['on'+type]?.(event);};fire('loadstart');this.readyState=2;fire('readystatechange');if(epoch!==this.epoch)return;this.output=text;if(type==='application/json')this.jsonOutput=JSON.parse(text);this.readyState=3;fire('readystatechange');fire('progress');if(epoch!==this.epoch)return;this.readyState=4;fire('readystatechange');fire('load');fire('loadend');}
    process(){
      if(this.real.responseType==='json'&&this.readyState===4){const text=observeJson(this.url,JSON.stringify(this.real.response),this.headers,this.requestBody,this.expectedScope);this.jsonOutput=JSON.parse(text);this.finishDeletion(text);return;}
      if(this.real.responseType&&this.real.responseType!=='text')return;
      let raw;try{raw=this.real.responseText;}catch{return;}
      if(this.binding&&this.real.getResponseHeader('content-type')?.includes('text/event-stream')){
        this.parser ||= capture(this.binding);this.output+=this.parser.feed(raw.slice(this.seen));this.seen=raw.length;
      }else{
        this.output=this.readyState===4&&this.url?observeJson(this.url,raw,this.headers,this.requestBody,this.expectedScope):projectedPath(this.url)?'':raw;
        this.finishDeletion(this.output);
      }
    }
    finishDeletion(text){
      if(this.deletionHandled||this.readyState!==4||this.real.status<200||this.real.status>=300||!deletionPath(this.url))return;
      this.deletionHandled=true;void rememberDeletion(this.url,text,this.requestBody,this.expectedScope).catch(error=>continuationWarning('delete',error));
    }
    get responseText(){return this.output;}get response(){return !this.real.responseType||this.real.responseType==='text'?this.output:this.real.responseType==='json'&&this.readyState===4?this.jsonOutput:this.real.response;}
    get status(){return this.failed?0:this.virtual?200:this.real.status;}get statusText(){return this.failed?'':this.virtual?'OK':this.real.statusText;}get responseURL(){return this.virtual?this.url.href:this.real.responseURL;}get responseXML(){return this.real.responseXML;}
    get responseType(){return this.real.responseType;}set responseType(v){this.real.responseType=v;}get timeout(){return this.real.timeout;}set timeout(v){this.real.timeout=v;}
    get withCredentials(){return this.real.withCredentials;}set withCredentials(v){this.real.withCredentials=v;}
    setRequestHeader(k,v){this.headers.append(k,v);}getAllResponseHeaders(){return this.virtual?'content-type: '+this.virtualType+'\r\n':this.real.getAllResponseHeaders();}getResponseHeader(k){return this.virtual?(k.toLowerCase()==='content-type'?this.virtualType:null):this.real.getResponseHeader(k);}overrideMimeType(v){this.real.overrideMimeType(v);}
    abort(){this.epoch++;this.abortController?.abort();this.binding?.release?.();this.releaseTransport?.();this.real.abort();}
  }
  for(const [k,v] of Object.entries({UNSENT:0,OPENED:1,HEADERS_RECEIVED:2,LOADING:3,DONE:4})){EnhancedXHR[k]=v;EnhancedXHR.prototype[k]=v;}
  window.XMLHttpRequest=EnhancedXHR;
  const diagnosticStage=(phase,fn)=>async function(...args){
    const start=Date.now();diagnostic('official_stage_start',{phase});
    try{const result=await fn.apply(this,args);diagnostic('official_stage_end',{phase,durationMs:Date.now()-start});return result;}
    catch(error){diagnostic('official_stage_error',{phase,durationMs:Date.now()-start,errorType:error?.name||'Error'});throw error;}
  };
  prepare=diagnosticStage('request_prepare',prepare);
  ensureScope=diagnosticStage('account_identity',ensureScope);
  proof=diagnosticStage('proof_of_work',proof);
  business=diagnosticStage('official_http_json',business);
  uploadSeed=diagnosticStage('seed_attachment',uploadSeed);
  uploadToolFile=diagnosticStage('attachment_upload_poll',uploadToolFile);
  readHistory=diagnosticStage('read_history',readHistory);
  recoverRecord=diagnosticStage('recover_preinjection',recoverRecord);
  sendSeed=diagnosticStage('send_seed_receipt',sendSeed);
  attachChangedCommands=diagnosticStage('attach_tool_catalog',attachChangedCommands);
  attachChangedMemory=diagnosticStage('attach_memory',attachChangedMemory);
  attachWithdrawn=diagnosticStage('attach_retained_text',attachWithdrawn);
  finishPrepare=diagnosticStage('turn_attachments',finishPrepare);
  persist=diagnosticStage('local_archive_save',persist);
  window.addEventListener('pagehide',()=>{for(const value of running.values())value.controller.abort();for(const controller of toolControllers.values())controller.abort();for(const controller of takeoverRuns.values())controller.abort();inlineSend?.controller.abort();skillDispatch?.controller.abort();quotaProbe?.abort();if(saveTimer){clearTimeout(saveTimer);saveTimer=null;persist().catch(()=>{});}});
  window.addEventListener('pageshow',scheduleQuotaBanner);
  window.addEventListener('popstate',scheduleQuotaBanner);
  window.addEventListener('focus',()=>{void refreshOfficialFeatures();});
  ready.then(watchQuotaBanner);
  if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',watchQuotaBanner,{once:true});
  ready.catch(()=>notify('增强设置读取失败，未覆盖本机数据；聊天增强暂不可用'));
})();
