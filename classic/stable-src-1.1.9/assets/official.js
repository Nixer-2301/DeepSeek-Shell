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
  window.__shellOfficialBusy=()=>running.size>0||toolRuns.size>0||localBranchBusy||officialTransports.size>0||!!quotaProbe;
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
  function setScope(next){if(scope!==next){host.localToolContext?.('').catch(()=>{});for(const value of running.values())value.controller.abort();for(const controller of toolControllers.values())controller.abort();skillDispatch?.controller.abort();quotaProbe?.abort();resumeHeaders=null;clearPending();for(const entry of warmed.values())entry.controller.abort();warmed.clear();}scope=next;if(next)scheduleQuotaBanner();}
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
      const plan=await window.__shellOneShotPrompt?.state(c),files=[];
      if((plan?.baseEnabled??c.promptEnabled??!!c.prompt)&&host.resolvePrompt){const resolved=await host.resolvePrompt();if(typeof resolved?.content==='string')files.push({name:P.seedFilename,content:resolved.content},...(Array.isArray(resolved.files)?resolved.files:[]));}
      if(session&&typeof window.__shellSeedFiles==='function')files.push(...await window.__shellSeedFiles(scope+'|'+session));
      else if(typeof window.__shellOfficialSkillPrompt==='function')files.push({name:'Shell-命令说明.txt',content:String(await window.__shellOfficialSkillPrompt()||'')});
      prewarm(files);
    })().catch(()=>{}).finally(()=>{warming=null;});
  }
  async function uploadSeed(text,headers,signal,name=P.seedFilename){
    const account=scope;
    const file=await takeWarm(name,text,headers,signal)||await uploadToolFile(new File([text],name,{type:'text/plain'}),headers,signal);
    if(host.continuationConsent&&account&&scope===account&&!persistenceError&&!name.startsWith('Shell-API-续聊'))
      rememberContinuationFile(account,file,{name,text});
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
    if(!(attached instanceof File)||attached.size>200000||!/\.(?:txt|md|json|csv|log)$/i.test(attached.name))return;
    const result=typeof body==='string'?JSON.parse(body):body;
    if(result?.code!==0||result?.data?.biz_code!==0)return;
    const text=new TextDecoder('utf-8',{fatal:true}).decode(await attached.arrayBuffer());
    if(scope===account)rememberContinuationFile(account,result.data.biz_data,{name:attached.name.slice(0,120),text});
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
  function stop(body){try{const data=JSON.parse(body);for(const value of running.values())if(value.session===data.chat_session_id)value.controller.abort();toolControllers.get(scope+'|'+data.chat_session_id)?.abort();}catch{}}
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
    if(!scope||!window.__shellMemorySnapshot||data.parent_message_id===null)return;
    const key=scope+'|'+data.chat_session_id,snapshot=await window.__shellMemorySnapshot(key);
    const last=archive.memoryRevisions[key]??archive.preinjections[key]?.memoryRevision??0;
    if(snapshot.revision===last)return;
    P.assertAttachmentCapacity(data.ref_file_ids||[],1,'记忆文件');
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
    P.assertAttachmentCapacity(data.ref_file_ids||[],1,'撤回原文');
    const file=await uploadSeed(content,transport.headers,transport.signal,'Shell-撤回原文.txt');
    data.ref_file_ids=[...(data.ref_file_ids||[]),file.id];binding.withdrawnRevision={key:prefix,signature};binding.body=JSON.stringify(data);
  }
  async function prepare(url,body,transport={}){
    const pendingSkill=skillDispatch?.queued?skillDispatch:null;
    const c=await ready;
    if(!isChat(url)||typeof body!=='string')return {body};
    if(host.authorize)await host.authorize();
    let data;try{data=body?JSON.parse(body):{};}catch{return {body};}
    P.assertAttachmentCapacity(data.ref_file_ids||[],0,'本条消息');
    if(url.pathname==='/api/v0/chat/resume_stream'&&!data.chat_session_id)
      data.chat_session_id=url.searchParams.get('chat_session_id');
    if(typeof data.chat_session_id!=='string')return {body};
    const turnPlan=await window.__shellOneShotPrompt?.state(c);
    const promptEnabled=turnPlan?.baseEnabled??c.promptEnabled??!!c.prompt;
    if(new Headers(transport.headers||{}).has('authorization'))await ensureScope(transport.headers,transport.signal);
    if(scope&&new Headers(transport.headers||{}).has('authorization'))resumeHeaders={scope,headers:privateHeaders(transport.headers)};
    if(scope)await window.ShellConversationMemory?.register(scope+'|'+data.chat_session_id,undefined,'official');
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
            requiredFiles:P.seedFilenames.slice(1),
            extraFiles:()=>{if(typeof window.__shellSeedFiles!=='function')throw Error('SKILL 与记忆初始化尚未就绪，原消息未发送');return window.__shellSeedFiles(scope+'|'+data.chat_session_id);},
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
  const projectedPath=url=>url&&/^\/api\/v0\/(chat\/history_messages|chat_session\/(fetch_page|get|create|update|update_title))$/.test(url.pathname);
  function sessionRecord(id){return scope&&archive.preinjections[scope+'|'+id];}
  function refreshToolView(session){window.ShellToolsAgent?.setView(session,Object.values(archive.toolTraces||{}).filter(r=>r.account===scope&&r.session===session).map(r=>({message_id:r.messageId,shell_tools:r})),scope+'|'+session);}
  function toolProjection(session,messages,meta){
    const agent=window.ShellToolsAgent,hidden=new Set(),parents=new Map(),finals=new Map(),handled=new Set();
    for(const r of Object.values(archive.toolTraces||{}))if(r.account===scope&&r.session===session){handled.add(r.messageId);if(agent&&(r.final||r.phase==='failed'||r.skillRequests))finals.set(r.messageId,agent.displayText(r));for(const id of r.hiddenIds||[]){hidden.add(id);parents.set(id,r.messageId);}}
    for(const r of Object.values(archive.toolTraces||{}))if(r.account===scope&&r.session===session)diagnostic('history_tool_projection',{phase:r.phase||'unknown',messageId:r.messageId,currentMessageId:meta?.current_message_id??0,hiddenCount:(r.hiddenIds||[]).length,historyCount:messages.length,hasFinal:!!r.final,finalLength:r.final?.length||0,visibleMessagePresent:messages.some(message=>message.message_id===r.messageId)});
    if(meta&&hidden.has(meta.current_message_id)){const previous=meta.current_message_id;meta.current_message_id=parents.get(previous);diagnostic('history_current_remapped',{currentMessageId:previous,parentMessageId:meta.current_message_id,historyCount:messages.length});}
    const shown=messages.filter(m=>!hidden.has(m.message_id)).map(m=>{
      const copy=P.copy(m);if(parents.has(copy.parent_id))copy.parent_id=parents.get(copy.parent_id);
      if(copy.role==='ASSISTANT'&&!finals.has(copy.message_id)){
        for(const f of copy.fragments||[])if(['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type))f.content=P.ToolProtocol.display(f.content,!!agent&&handled.has(copy.message_id));
      }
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
    const traceId=diagnosticId(),parsed=P.ToolProtocol.parse(raw),r=agent.record(binding.session,messageId,raw,parsed.calls);r.account=scope;r.hiddenIds=[];archive.toolTraces[key]=r;refreshToolView(binding.session);
    diagnostic('official_tool_turn_started',{traceId,phase:'first_response',messageId,hasProtocol:parsed.hasProtocol,hasTool:parsed.hasTool,hasFinal:parsed.hasFinal,pending:parsed.pending,parseError:!!parsed.error,tagNames:diagnosticTags(raw),callCount:parsed.calls.length,stepCount:parsed.steps.length});
    const controller=new AbortController();toolControllers.set(runKey,controller);
    // Only stop_stream, account/scope changes and pagehide cancel tools. The renderer may drop or
    // resume its transport (watchdog, background, visibility) while tools are legitimately running.
    const progress=parsed.calls.some(call=>call.function.name==='skill_read')?null:host.toolRunStart?.(()=>controller.abort());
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
        }else if(calls.length){rounds++;r.round=rounds;await progress?.update('executing',calls.map(c=>c.function.name));await agent.execute(batch,scope+'|'+binding.session,controller.signal,persist,r);}
        check(controller.signal);if(scope!==r.account)throw Error('账号已切换');r.phase='confirming';await persist();agent.register(r);
        diagnostic('tool_round_results',{traceId,phase:'tool_results',round,rounds,resultCount:batch.results.length,successCount:batch.results.filter(item=>item.ok).length,failedCount:batch.results.filter(item=>!item.ok).length});
        const files=[];for(const result of batch.results){const id=result.ok&&result.result?.screenshot?.image_id;if(!id)continue;if(!host.toolImage)throw Error('截图附件通道未就绪');const image=await host.toolImage(id);check(controller.signal);const bytes=Uint8Array.from(atob(image.base64),c=>c.charCodeAt(0));files.push(await uploadToolFile(new File([bytes],image.name||'工具截图.jpg',{type:image.mime||'image/jpeg'}),binding.toolHeaders,controller.signal));}
        await progress?.update('thinking');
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
        currentRaw=answer;parent=nextId;r.head=nextId;diagnostic('continuation_answer_classified',{traceId,phase:'answer_classification',round,rounds,...(()=>{const result=P.ToolProtocol.parse(answer);return {hasProtocol:result.hasProtocol,hasTool:result.hasTool,hasFinal:result.hasFinal,pending:result.pending,parseError:!!result.error,tagNames:diagnosticTags(answer),finalLength:result.final?.length||0};})()});await persist();
        }
      }catch(error){r.phase='failed';r.error=error.message||'工具结果未确认，未自动重试';diagnostic('official_tool_turn_failed',{traceId,phase:r.phase,rounds:r.round||0,errorType:error?.name||'Error',hiddenCount:r.hiddenIds.length,hasFinal:!!r.final});}
      finally{if(reader)await reader.cancel().catch(()=>{});await persist().catch(()=>{});diagnostic('official_tool_turn_finished',{traceId,phase:r.phase,rounds:r.round||0,hiddenCount:r.hiddenIds.length,hasFinal:!!r.final,finalLength:r.final?.length||0});agent.register(r);toolControllers.delete(runKey);await progress?.finish();}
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
        const fresh=scope!==next;identityHeader=currentHeader;setScope(next);if(fresh&&next)setTimeout(()=>warmNext(null),1500);
      }
      if(scope&&headers&&new Headers(headers).has('authorization'))resumeHeaders={scope,headers:privateHeaders(headers)};
      if(scope&&url.pathname==='/api/v0/chat_session/create'&&business?.chat_session?.id){refreshToolView(business.chat_session.id);warmNext(business.chat_session.id);}
      if(url.pathname==='/api/v0/chat/history_messages'&&scope&&business?.chat_session&&Array.isArray(business.chat_messages)){
        const id=business.chat_session.id,rawHead=business.chat_session.current_message_id;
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
        const key=scope+'|'+id;
        if(!archive.continuationQuota?.[key]){
          const last=raw.find(row=>row.message_id===rawHead);
          const notice=last?.role==='ASSISTANT'?quotaNotice(null,quotaTemplate(last)):'';
          const user=notice&&raw.find(row=>row.message_id===last.parent_id&&row.role==='USER');
          if(user)recordQuota(id,{draft:P.messageText(user),parent:user.parent_id??null,files:P.messageFiles(user)},notice);
        }
        if(archive.continuations?.[key]||archive.continuationQuota?.[key])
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

  let localBranchPanel,localBranchEntry,localBranchBusy=false,quotaPrompt,quotaProbe;
  const quotaEvents=new Set(['error','failed','toast']);
  function currentChat(){
    try{return decodeURIComponent(/^\/a\/chat\/s\/([^/]+)\/?$/.exec(location.pathname)?.[1]||'');}catch{return '';}
  }
  const quotaPage=()=>currentChat()||(/^\/(?:a\/chat\/?)?$/.test(location.pathname)?'':null);
  let bannerTimer,bannerObserver,bannerPath;
  function scheduleQuotaBanner(){
    if(!host.continuationConsent||bannerTimer!=null)return;
    bannerTimer=setTimeout(()=>{bannerTimer=null;scanQuotaBanner();},80);
  }
  function scanQuotaBanner(){
    const id=quotaPage();
    bannerPath=location.pathname;
    if(!scope||id===null||!document.body||!document.createTreeWalker||persistenceError)return;
    const key=scope+'|'+id;
    if(archive.continuations?.[key]||archive.continuationQuota?.[key])offerLocalBranch(id);
    const root=document.getElementById('root')||document.body;
    const walker=document.createTreeWalker(root,4); // SHOW_TEXT
    for(let node; (node=walker.nextNode());){
      if(!/服务器|使用|额度/.test(node.nodeValue||''))continue;
      const el=node.parentElement;
      if(!el||!el.getClientRects().length||el.closest('script,style,textarea,[contenteditable],dialog,.ds-markdown,.ds-message,[data-message-id],[data-message-role],[data-virtual-list-item-key],[aria-hidden="true"]')||
        (typeof getComputedStyle==='function'&&getComputedStyle(el).visibility==='hidden'))continue;
      for(let card=el,depth=0;card&&depth<3&&card!==root;card=card.parentElement,depth++){
        if(card.childElementCount>8)break;
        const notice=String(card.textContent||'').replace(/\s+/g,'');
        if(notice.length>180)break;
        if(!/^服务器繁忙[，,]使用额度已达上限[，,]将于.{1,48}恢复[。.]?$/.test(notice))continue;
        const previous=archive.continuationQuota?.[key],at=P.quotaResetAt(notice,Date.now(),false);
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
    bannerObserver=new MutationObserver(records=>{
      if(bannerPath!==location.pathname||records.some(row=>row.type==='characterData'
        ?/服务器|使用|额度|将于/.test(row.target.parentElement?.textContent||'')
        :Array.from(row.addedNodes||[]).some(node=>/服务器|使用额度|额度已达|将于/.test(node.textContent||''))))scheduleQuotaBanner();
    });
    bannerObserver.observe(document.getElementById('root')||document.body,{childList:true,subtree:true,characterData:true});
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
  function recordQuota(id,pending,notice,at=P.quotaResetAt(notice)){
    const account=scope,key=account+'|'+id;
    const quotas=archive.continuationQuota||={};
    const previous=quotas[key];
    quotas[key]={at,pending,...(previous?.enabled?{enabled:true}:{})};
    const checkpoint=archive.quotaProbeByAccount?.[account];
    if(checkpoint?.at>=at)delete checkpoint.verified;
    save();
    offerLocalBranch(id,pending);
    // The site sometimes changes the SPA route only after the last stream frame.
    setTimeout(()=>{if(account===scope)offerLocalBranch(id,quotas[key]?.pending);},300);
  }
  function offerLocalBranch(id,pending=null){
    if(!host.continuationConsent||!scope||quotaPage()!==id||!document.body)return;
    const key=scope+'|'+id;
    const quota=archive.continuationQuota?.[key];
    pending=quota?.pending||pending;
    const label=(pending||quota)&&!archive.continuations?.[key]?'用当前配置的 API 继续聊天':'查看 API 续聊';
    if(localBranchEntry?.key===key){
      if(pending)localBranchEntry.pending=pending;
      localBranchEntry.button.textContent=label;
      return;
    }
    if(localBranchEntry){
      localBranchEntry.button.remove();
      quotaProbe?.abort();quotaPrompt?.close();localBranchPanel?.close();
    }
    const button=document.createElement('button');
    button.type='button';button.textContent=label;
    button.style.cssText='position:fixed;left:14px;top:calc(env(safe-area-inset-top,0px) + 58px);z-index:2147483500;border:0;background:#315fef;color:white;padding:8px 12px;border-radius:16px;font:13px system-ui';
    const entry={id,key,account:scope,button,pending};localBranchEntry=entry;
    button.onclick=async()=>{
      if(button.disabled)return;
      button.disabled=true;
      try{await openLocalBranch(entry);}catch(error){notify(error.message);}
      finally{button.disabled=false;}
    };
    document.body.append(button);
    function track(){
      if(localBranchEntry!==entry)return;
      if(entry.account!==scope||quotaPage()!==id){button.remove();localBranchEntry=null;quotaProbe?.abort();quotaPrompt?.close();localBranchPanel?.close();return;}
      maybeCheckQuota(entry);
      setTimeout(track,5000);
    }
    setTimeout(track,1000);
  }
  async function openLocalBranch(entry){
    if(localBranchPanel?.open)return;
    const current=()=>{if(scope!==entry.account||quotaPage()!==entry.id)throw Error('请回到原账号和会话');};
    const headers=()=>{current();if(resumeHeaders?.scope!==scope||!resumeHeaders?.headers)throw Error('官网账号尚未就绪，请刷新');return new Headers(resumeHeaders.headers);};
    await ready;current();
    if(persistenceError)throw Error('本机存档尚未就绪，请重启后重试');
    archive.continuations||={};
    let branch=archive.continuations[entry.key];
    if(!branch||(entry.pending&&branch.messages.length&&!branch.delivery&&(branch.offset||0)>=returnText(branch).length)){
      const history=entry.id?await readHistory(entry.id,headers()):{chat_session:{current_message_id:null},chat_messages:[]};current();
      const meta=P.copy(history.chat_session);
      const activeToolIds=new Set(Object.values(archive.toolTraces||{}).filter(r=>r.account===scope&&r.session===entry.id).flatMap(r=>r.hiddenIds||[]));
      const chain=new Map(history.chat_messages.map(row=>[row.message_id,row])),seen=new Set(),files=new Set();
      const pending=entry.pending;
      let cursor=pending?pending.parent:history.chat_session.current_message_id;
      meta.current_message_id=cursor;
      while(cursor!=null){
        const row=chain.get(cursor);if(!row||seen.has(cursor))throw Error('无法确认原会话分支');
        seen.add(cursor);
        if(row.role==='USER'&&!activeToolIds.has(cursor))for(const ref of P.messageFiles(row))files.add(ref);
        cursor=row.parent_id;
      }
      const historical=new Set(files);
      for(const ref of pending?.files||[])files.add(ref);
      const known=[],missing=[];
      for(const id of files){
        const file=archive.continuationFiles?.[scope]?.[id];
        if(file)known.push(historical.has(id)?file:{...file,localOnly:true});else missing.push(id);
      }
      const record=sessionRecord(entry.id);
      const visible=toolProjection(entry.id,P.projectInitialization(history.chat_messages,record),meta);
      const visibleIds=new Set(visible.map(row=>row.message_id));
      if(meta.current_message_id!=null&&!visibleIds.has(meta.current_message_id))
        meta.current_message_id=[...seen].find(id=>visibleIds.has(id))??null;
      const previous=branch;
      branch=archive.continuations[entry.key]={base:P.continuationContext(visible,meta.current_message_id),messages:[],files:known,missing,offset:0,draft:pending?.draft||'',draftHasFiles:!!pending?.files.length};
      try{await persist();}catch(error){
        if(previous)archive.continuations[entry.key]=previous;else delete archive.continuations[entry.key];
        throw error;
      }
      current();
      entry.pending=null;
      if(archive.continuationQuota?.[entry.key]?.pending){
        delete archive.continuationQuota[entry.key].pending;
        save();
      }
    }
    if(localBranchPanel?.open)return;
    const dialog=document.createElement('dialog');localBranchPanel=dialog;
    dialog.setAttribute('aria-label','本地 API 续聊');
    const dark=document.documentElement.hasAttribute('data-shell-dark')||matchMedia('(prefers-color-scheme:dark)').matches;
    dialog.style.cssText='box-sizing:border-box;width:min(92vw,680px);height:min(88dvh,760px);max-height:92dvh;padding:16px;border:0;border-radius:24px;box-shadow:0 8px 36px #0005;font:14px/1.55 system-ui;background:'+(dark?'#202124;color:#f1f1f4':'#fff;color:#23272f');
    const box=document.createElement('div');box.style.cssText='height:100%;display:flex;flex-direction:column;gap:9px;min-height:0';dialog.append(box);
    const action=(text,click)=>{const b=document.createElement('button');b.type='button';b.textContent=text;b.style.cssText='border:0;border-radius:13px;padding:8px 12px;font:inherit;background:#315fef;color:#fff';b.onclick=click;return b;};
    const title=document.createElement('strong');title.textContent='本地 API 续聊　';
    const status=document.createElement('div');status.setAttribute('role','status');
    const thread=document.createElement('div');thread.style.cssText='flex:1;overflow:auto;min-height:0;overflow-wrap:anywhere';
    const input=document.createElement('textarea');input.placeholder='输入消息';input.value=branch.draft??entry.pending?.draft??'';
    input.style.cssText='box-sizing:border-box;min-height:56px;width:100%;background:transparent;color:inherit;border:1px solid #8888;border-radius:14px;padding:10px;font:inherit';
    const fileInput=document.createElement('input');fileInput.type='file';fileInput.accept='.txt,.md,.json,.csv,.log,text/*';fileInput.multiple=true;fileInput.hidden=true;
    const actions=document.createElement('div');actions.style.cssText='display:flex;gap:8px;flex-wrap:wrap';
    const showRow=(role,text)=>{const row=document.createElement('div');row.style.cssText='padding:9px 12px;margin:6px 0;border-radius:14px;white-space:pre-wrap;background:'+(role==='user'?'#315fef18':'#8881');row.textContent=(role==='user'?'你':'API 回复')+'\n'+text;thread.append(row);thread.scrollTop=thread.scrollHeight;return row;};
    const draw=()=>{thread.replaceChildren();for(const row of branch.messages)showRow(row.role,row.content);};
    const files=()=>branch.files||[];
    const describe=()=>branch.base.length+' 条官网正文，'+files().length+' 个文本附件。'+(branch.missing?.length?'另有 '+branch.missing.length+' 个附件没有可读取的本机文本；可手动补充。':'')+' 续聊记录保存在本机。'+(!entry.id?' 此处是新对话，没有可带回的原官网会话。':'');
    let cancel;
    const close=action('关闭',()=>{cancel?.();dialog.close();});title.append(close);
    const attach=action('补充文本附件',()=>fileInput.click());
    fileInput.onchange=async()=>{
      if(localBranchBusy||!dialog.open)return;
      try{
        const selected=[...fileInput.files],added=[];
        if(selected.reduce((n,f)=>n+f.size,0)>1024*1024)throw Error('一次最多补充 1 MiB 文本附件');
        for(const f of selected){
          const text=new TextDecoder('utf-8',{fatal:true}).decode(await f.arrayBuffer());
          if(text.trim())added.push({name:f.name.slice(0,120),text,localOnly:true});
        }
        current();if(!dialog.open)return;
        branch.files=[...files(),...added];status.textContent=describe();
      }catch(error){status.textContent=error.message;}
      finally{fileInput.value='';}
    };
    const send=action('发送至 API',async()=>{
      const text=input.value.trim()?input.value:'请参阅附件内容';
      if((!input.value.trim()&&!(branch.draftHasFiles&&files().length&&!branch.messages.length))||localBranchBusy||quotaProbe||branch.delivery)return;
      localBranchBusy=true;send.disabled=restore.disabled=attach.disabled=true;
      try{
        current();if(running.size||toolRuns.size||officialTransports.size)throw Error('请先结束官网正在进行的回复');
        const attachments=files().filter(f=>f.text.trim()).map(f=>({role:'user',content:'[附件 '+f.name+']\n'+f.text}));
        const messages=[...branch.base,...attachments,...branch.messages.map(({role,content})=>({role,content})),{role:'user',content:text}];
        branch.draft=text;await persist();current();if(!dialog.open)return;
        const grant=await host.continuationConsent(messages);
        current();if(!grant||!dialog.open)return;
        showRow('user',text);const bubble=showRow('assistant','等待回复…');
        const decoder=new P.ApiDecoder(next=>{bubble.textContent='API 回复\n'+next.text;thread.scrollTop=thread.scrollHeight;});
        await new Promise((resolve,reject)=>{
          let done=false;
          const end=error=>{if(done)return;done=true;cancel=null;clearTimeout(timer);if(error){try{host.cancel(grant);}catch{}reject(error);}else resolve();};
          const timer=setTimeout(()=>end(Error('请求超过等待时间，未自动重试')),240000);
          cancel=()=>end(Error('已停止 API 请求'));
          try{host.stream(grant,messages,event=>{
            if(done)return;
            try{
              if(event.type==='data'){decoder.feed(event.text);return;}
              if(event.type==='end'){decoder.end();if(!decoder.text.trim())throw Error('API 未返回正文');end();}
              else if(event.type==='error'||event.type==='cancel')end(Error(event.message||'API 请求未完成'));
            }catch(error){end(error);}
          });}catch(error){end(error);}
        });
        current();
        const previous=branch.messages;
        const attached=files().filter(f=>f.localOnly&&f.text.trim()&&!previous.some(row=>row.files?.some(file=>file.name===f.name&&file.text===f.text))).map(({name,text})=>({name,text}));
        branch.messages=[...previous,{role:'user',content:text,...(attached.length?{files:attached}:{})},{role:'assistant',content:decoder.text}];
        delete branch.draft;
        try{await persist();}catch(error){branch.messages=previous;branch.draft=text;throw error;}
        input.value='';entry.pending=null;entry.button.textContent='查看 API 续聊';status.textContent=describe();draw();
      }catch(error){draw();status.textContent=error.message;}
      finally{localBranchBusy=false;sync();}
    });
    const restore=action('额度恢复后带回官网',()=>previewRestore(branch,entry,headers,dialog,status,sync).catch(error=>{status.textContent=error.message;}));
    entry.openRestore=restore.onclick;
    const sync=()=>{send.disabled=localBranchBusy||!!branch.delivery;attach.disabled=localBranchBusy;restore.disabled=localBranchBusy||returnText(branch).length<=(branch.offset||0);};
    const quota=archive.continuationQuota?.[entry.key];
    if(quota&&entry.id){
      const label=quota.enabled?'关闭自动探活':'开启自动探活（会新建测试对话）';
      const probe=action(label,async()=>{
        if(localBranchBusy||quotaProbe)return;
        probe.disabled=true;
        try{
          current();
          const currentQuota=archive.continuationQuota[entry.key];
          currentQuota.enabled=!currentQuota.enabled;
          try{await persist();}catch(error){currentQuota.enabled=!currentQuota.enabled;throw error;}
          const enabled=currentQuota.enabled;
          probe.textContent=enabled?'关闭自动探活':'开启自动探活（会新建测试对话）';
          status.textContent=enabled?'到预计恢复时间后，在此官网对话打开时自动检查。测试会另开一条官网对话，不发送你的聊天记录。':describe();
          maybeCheckQuota(entry);
        }catch(error){status.textContent=error.message;}
        finally{probe.disabled=false;}
      });
      probe.title='到预计恢复时间后，用单独的官网测试对话发送一条消息和固定小附件，可能占用额度。';
      box.append(probe);
    }
    actions.append(attach,send);if(entry.id)actions.append(restore);
    box.append(title,status,thread,input,fileInput,actions);
    dialog.addEventListener('close',()=>{cancel?.();dialog.remove();if(localBranchPanel===dialog)localBranchPanel=null;},{once:true});
    status.textContent=describe();draw();sync();document.body.append(dialog);dialog.showModal();
  }
  const returnText=branch=>branch.messages.map(row=>(row.role==='user'?'用户\n':'助手\n')+row.content+'\n\n'
    +(row.files||[]).map(file=>'[附件 '+file.name+']\n'+file.text+'\n\n').join('')).join('');
  async function maybeCheckQuota(entry){
    if(!entry.id)return;
    const quota=archive.continuationQuota?.[entry.key],branch=archive.continuations?.[entry.key];
    if(!quota||!branch||returnText(branch).length<=(branch.offset||0)||document.hidden||quotaPrompt?.open)return;
    if(entry.account!==scope||entry.id!==currentChat()||localBranchBusy||officialTransports.size||running.size||toolRuns.size)return;
    const checkpoint=archive.quotaProbeByAccount?.[entry.account];
    const verified=checkpoint?.at===quota.at&&checkpoint.verified;
    if(quota.enabled&&verified&&!quota.dismissed){
      const dialog=document.createElement('dialog');quotaPrompt=dialog;
      dialog.setAttribute('aria-label','官网额度已恢复');
      const dark=document.documentElement.hasAttribute('data-shell-dark')||matchMedia('(prefers-color-scheme:dark)').matches;
      dialog.style.cssText='width:min(82vw,420px);border:0;border-radius:22px;padding:18px;font:14px/1.5 system-ui;background:'+(dark?'#202124;color:#f1f1f4':'#fff;color:#23272f');
      const text=document.createElement('p');text.textContent='官网已成功读取测试附件并回复。要把 API 续聊内容带回原对话吗？';
      const dismiss=()=>{quota.dismissed=true;save();dialog.close();};
      const action=(label,fn)=>{const b=document.createElement('button');b.type='button';b.textContent=label;b.style.cssText='border:0;border-radius:12px;padding:8px 12px;margin:4px;background:#315fef;color:white';b.onclick=fn;return b;};
      dialog.append(text,action('继续用 API',dismiss),action('回到官网',async()=>{
        dismiss();
        if(!localBranchPanel?.open)await entry.button.onclick();
        if(entry.account===scope&&entry.id===currentChat()&&localBranchPanel?.open)await entry.openRestore?.();
      }));
      dialog.addEventListener('cancel',event=>{event.preventDefault();dismiss();});
      dialog.addEventListener('close',()=>{dialog.remove();if(quotaPrompt===dialog)quotaPrompt=null;},{once:true});
      document.body.append(dialog);dialog.showModal();
      return;
    }
    if(!quota.enabled||checkpoint?.at>=quota.at||Date.now()<quota.at||quotaProbe||!officialRuntime||resumeHeaders?.scope!==scope||persistenceError)return;
    const ctrl=new AbortController();quotaProbe=ctrl;
    const timer=setTimeout(()=>ctrl.abort(),120000);
    const expectedHeaders=resumeHeaders,epoch=identityEpoch;
    const guard=()=>{
      check(ctrl.signal);
      if(entry.account!==scope||entry.id!==currentChat()||epoch!==identityEpoch||archive.continuationQuota?.[entry.key]!==quota||!quota.enabled||document.hidden||officialTransports.size)throw Error('自动探活已停止');
    };
    try{
      const probes=archive.quotaProbeByAccount||={};
      const attempt={at:quota.at};probes[entry.account]=attempt;
      try{await persist();}catch(error){if(checkpoint)probes[entry.account]=checkpoint;else delete probes[entry.account];throw error;}
      guard();
      const auth=new Headers(expectedHeaders.headers),headers=new Headers(auth);headers.set('content-type','application/json');
      const test=await business('/api/v0/chat_session/create',headers,ctrl.signal,'{}');guard();
      const session=test?.chat_session?.id;
      if(typeof session!=='string'||!session||session===entry.id)throw Error('官网未建立独立测试会话');
      const marker='SHELL-PROBE-'+crypto.randomUUID();
      const file=await uploadToolFile(new File([marker],'Shell-额度探活.txt',{type:'text/plain'}),auth,ctrl.signal);guard();
      const path='/api/v0/chat/completion',signed=await proof(path,auth,ctrl.signal);guard();
      const response=await nativeFetch(location.origin+path,{method:'POST',headers:signed,credentials:'same-origin',redirect:'error',signal:ctrl.signal,
        body:JSON.stringify({chat_session_id:session,parent_message_id:null,prompt:'请只回复附件中的一行文字。',ref_file_ids:[file.id],thinking_enabled:false,search_enabled:false})});
      if(!response.ok||!response.body||!response.headers.get('content-type')?.includes('text/event-stream'))return;
      const reducer=new P.OfficialReducer();let stopped=false,blocked=false;
      const parser=new P.SseReader(e=>{
        let value;try{value=JSON.parse(e.data);}catch{value=e.data;}
        if(streamQuota(e.event,value))blocked=true;
        if(e.event==='finish'||e.event==='close')stopped=true;
        if((e.event==='message'||e.event==='delta')&&value&&typeof value==='object'&&Object.hasOwn(value,'v'))reducer.apply(value);
      });
      const reader=response.body.getReader(),decoder=new TextDecoder();
      try{for(;;){const part=await reader.read();guard();parser.feed(decoder.decode(part.value,{stream:!part.done}));if(part.done)break;}}
      finally{await reader.cancel().catch(()=>{});}
      const answer=reducer.root.response;
      if(!blocked&&stopped&&answer?.status==='FINISHED'&&!answer.fragments?.some(f=>['TEMPLATE_RESPONSE','PARTIAL_FILE_READ'].includes(f.type))&&P.messageText(answer).trim()===marker){
        attempt.verified=true;
        try{await persist();}catch(error){delete attempt.verified;throw error;}
        try{host.officialAccountObservation?.('quota-cleared');}catch{}
      }
    }catch{/* No repeat on ambiguous or failed probes; the manual return stays available. */}
    finally{clearTimeout(timer);if(quotaProbe===ctrl)quotaProbe=null;}
    if(archive.quotaProbeByAccount?.[entry.account]?.verified)maybeCheckQuota(entry);
  }
  async function previewRestore(branch,entry,headers,dialog,status,sync){
    if(localBranchBusy||quotaProbe)return;
    const limit=branch.delivery?.limit||branch.limit||50000;
    const text=returnText(branch).slice(branch.offset||0);
    if(!text)return;
    const encoder=new TextEncoder(),size=encoder.encode(text).length;
    const end=branch.delivery?.end||P.continuationChunkEnd(text,limit),bytes=encoder.encode(text.slice(0,end)).length;
    const content=text.slice(0,end);
    const preview=document.createElement('dialog');
    preview.style.cssText=dialog.style.cssText+';height:auto;max-height:78dvh';
    const heading=document.createElement('p');heading.textContent='仅发送 API 续聊的下一段 · '+bytes+' / '+size+' 字节';
    const body=document.createElement('pre');body.style.cssText='white-space:pre-wrap;overflow-wrap:anywhere;max-height:46dvh;overflow:auto';body.textContent=content;
    const back=document.createElement('button');back.textContent='返回';back.onclick=()=>preview.close();
    const send=document.createElement('button');send.textContent=branch.delivery?.attempted?'核对上次提交':'确认发送本段';
    for(const b of [back,send]){b.type='button';b.style.cssText='border:0;border-radius:12px;background:#315fef;color:#fff;padding:8px 12px;margin-right:8px';}
    const smaller=document.createElement('button');smaller.type='button';smaller.textContent='缩小分片';
    smaller.disabled=!!branch.delivery?.attempted||limit===10000;
    smaller.onclick=async()=>{
      branch.limit=[30000,20000,10000].find(value=>value<limit)||10000;delete branch.delivery;
      try{await persist();preview.close();sync();}
      catch{status.textContent='无法保存分片设置，未发送';preview.close();}
    };
    send.onclick=async()=>{
      if(localBranchBusy||quotaProbe)return;
      localBranchBusy=true;send.disabled=back.disabled=smaller.disabled=true;sync();
      const ctrl=new AbortController(),timer=setTimeout(()=>ctrl.abort(),210000);
      try{
        const auth=headers();
        if(running.size||toolRuns.size||officialTransports.size)throw Error('请先结束官网正在进行的回复');
        const delivery=branch.delivery||={limit,end};
        const inspect=async()=>{
          headers();const h=await readHistory(entry.id,auth,ctrl.signal);headers();
          const user=h.chat_messages.find(m=>m.role==='USER'&&m.ref_file_ids?.includes(delivery.file));
          const answer=user&&h.chat_messages.find(m=>m.parent_id===user.message_id&&m.role==='ASSISTANT'&&m.status==='FINISHED'&&m.fragments?.some(f=>f.type==='RESPONSE'&&String(f.content||'').trim())&&!m.fragments?.some(f=>f.type==='TEMPLATE_RESPONSE'||f.type==='PARTIAL_FILE_READ'));
          return {h,user,answer};
        };
        if(!delivery.attempted){
          if(!delivery.file){const f=await uploadSeed(content,auth,ctrl.signal,'Shell-API-续聊.txt');headers();delivery.file=f.id;await persist();}
          const {h}=await inspect(),parent=h.chat_session.current_message_id;
          if(parent!=null&&!Number.isSafeInteger(parent))throw Error('官网会话位置发生变化');
          const path='/api/v0/chat/completion',signed=await proof(path,auth,ctrl.signal);headers();
          delivery.attempted=true;await persist();headers();
          const result=await nativeFetch(location.origin+path,{method:'POST',headers:signed,credentials:'same-origin',redirect:'error',signal:ctrl.signal,
            body:JSON.stringify({chat_session_id:entry.id,parent_message_id:parent,prompt:'请参阅附件。这是 API 续聊期间的对话增量，请作为历史上下文阅读。',ref_file_ids:[delivery.file],thinking_enabled:false,search_enabled:false})});
          if(!result.ok||!result.body||!result.headers.get('content-type')?.includes('text/event-stream')){
            const failure=result.headers.get('content-type')?.includes('application/json')?await result.json().catch(()=>null):null;
            if(quotaBlocked(failure)){delivery.attempted=false;await persist();throw Error('官网额度仍未恢复。本段已保留，请等额度恢复后再发送。');}
            if([400,401,402,403,413,422,429].includes(result.status)){delivery.attempted=false;await persist();}
            throw Error('官网未确认接受这一段（HTTP '+result.status+'），未自动重试。');
          }
          let quota=false,accepted=false;
          const reducer=new P.OfficialReducer();
          const reader=result.body.getReader(),decoder=new TextDecoder(),parser=new P.SseReader(e=>{
            let value;try{value=JSON.parse(e.data);}catch{value=e.data;}
            if(e.event==='ready')accepted=true;
            if(streamQuota(e.event,value))quota=true;
            if((e.event==='message'||e.event==='delta')&&value&&typeof value==='object'&&Object.hasOwn(value,'v')){
              reducer.apply(value);
              if(quotaNotice(null,quotaTemplate(reducer.root.response)))quota=true;
            }
          });
          try{for(;;){const part=await reader.read();headers();parser.feed(decoder.decode(part.value,{stream:!part.done}));if(part.done)break;}}
          finally{await reader.cancel().catch(()=>{});}
          if(quota&&!accepted&&!(await inspect()).user){delivery.attempted=false;await persist();throw Error('官网额度仍未恢复。本段已保留，请等额度恢复后再发送。');}
        }
        const {user,answer,h}=await inspect();
        if(!answer){
          const limited=user&&h.chat_messages.some(m=>m.parent_id===user.message_id&&m.role==='ASSISTANT'&&m.fragments?.some(f=>f.type==='PARTIAL_FILE_READ'||f.type==='TEMPLATE_RESPONSE'&&/阅读.{0,12}限制|超出.{0,12}阅读|read.{0,12}limit/i.test(String(f.content||''))));
          if(limited){delete branch.delivery;branch.limit=[30000,20000,10000].find(value=>value<limit)||10000;await persist();
            throw Error(limit===10000?'复苏失败：10 KB 分片仍超出阅读限制。记录已保留。':'该段未完整读取。已缩小下一次分片，请重新预览。');}
          throw Error('未在官网历史中核对到完整回复；请检查官网后再核对，不会重复发送。');
        }
        const previousOffset=branch.offset||0;
        branch.offset=previousOffset+delivery.end;delete branch.delivery;
        try{await persist();}catch(error){branch.offset=previousOffset;branch.delivery=delivery;throw error;}
        status.textContent=returnText(branch).length>branch.offset?'本段已确认，下一段可继续预览。':'所有新增对话已带回官网；关闭后刷新会话即可查看。';
      }catch(error){status.textContent=error.message;}
      finally{clearTimeout(timer);localBranchBusy=false;preview.close();sync();}
    };
    preview.addEventListener('cancel',e=>{if(localBranchBusy)e.preventDefault();});
    preview.addEventListener('close',()=>preview.remove(),{once:true});
    preview.append(heading,body,back,send,smaller);document.body.append(preview);preview.showModal();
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
    let output='',messageId=null,changed=false,reported=false,uncertain=false,finalized=false,toolWork=null,completion;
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
      if(e.event==='ready'){messageId=data.response_message_id;binding.toolRequestId=data.request_message_id;if(binding.toolOrigin)binding.toolOrigin.message_id=data.request_message_id;if(binding.skillDelivery&&Number.isSafeInteger(data.request_message_id)){const pending=binding.skillDelivery;pending.item.sent=true;delete pending.item.pending;pending.resolve();save();window.ShellToolsAgent?.register(pending.record);}if(binding.seedKey){const record=archive.preinjections[binding.seedKey];record.userRequestId=data.request_message_id;record.userResponseId=data.response_message_id;save();}}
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
        const finalParsed=P.ToolProtocol.parse(P.messageText(reducer.root.response));diagnostic('official_projection_complete',{flowId:binding.flowId,hasTool:finalParsed.hasTool,hasFinal:finalParsed.hasFinal,finalLength:finalParsed.final?.length||P.messageText(reducer.root.response).length,messageId,messageStatus:reducer.root.response?.status||'UNKNOWN',durationMs:Date.now()-binding.diagnosticStarted});
        if(!toolWork){
          const raw=P.messageText(reducer.root.response),parsed=P.ToolProtocol.parse(raw);
          if(!(parsed.hasTool||(!parsed.hasFinal&&parsed.steps.length)))return '';
          const shown=P.ToolProtocol.display(raw,false);return P.frame('delta',{p:'response/fragments',o:'SET',v:[...(reducer.root.response?.fragments||[]).filter(f=>!['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),...P.fragments(shown).filter(f=>f.type==='RESPONSE')]})+P.frame('toast',{type:'error',content:'工具指令未执行；工具通道未就绪或本次请求未授权'} )+P.frame('delta',{p:'response/status',o:'SET',v:'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
        }
        const r=await toolWork;await host.toolDiagnosticsFlush?.();let out='';
        if(binding.scope!==scope)return P.frame('delta',{p:'response/status',o:'SET',v:'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
        const shown=r?window.ShellToolsAgent.displayText(r):P.ToolProtocol.display(P.messageText(reducer.root.response),false);
        if(shown)out+=P.frame('delta',{p:'response/fragments',o:'SET',v:[...(reducer.root.response?.fragments||[]).filter(f=>!['RESPONSE','TEMPLATE_RESPONSE'].includes(f.type)),...P.fragments(shown).filter(f=>f.type==='RESPONSE')]});
        const completed=!!r?.final||r?.phase==='awaiting-skill';
        if(!completed)out+=P.frame('toast',{type:'error',content:'工具处理未完成，请点 > 查看记录；未自动重试'});
        return out+P.frame('delta',{p:'response/status',o:'SET',v:completed?'FINISHED':'INCOMPLETE'})+P.frame('finish',{})+P.frame('close',{});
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
      if(url.pathname==='/api/v0/file/upload_file'&&response.ok&&init?.body instanceof FormData)
        response.clone().json().then(body=>cacheUploadedText(expectedScope,init.body,body)).catch(()=>{});
      if(url.pathname==='/api/v0/users/current'||projectedPath(url)){
        const text=await response.text();
        return new Response(observeJson(url,text,headers,init?.body,expectedScope),{status:response.status,statusText:response.statusText,headers:responseHeaders(response.headers)});
      }
      return response;
    }
    const releaseTransport=enterOfficialTransport();
    let request,binding;
    try{request=new Request(input,init);const body=await request.clone().text();binding=await prepare(url,body,{headers:request.headers,signal:request.signal});}
    catch(error){releaseTransport();throw error;}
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
    open(method,url,async=true,user,password){this.abortController?.abort();this.binding?.release?.();this.releaseTransport?.();this.releaseTransport=null;this.epoch++;this.deferred=false;this.headers=new Headers();this.virtual=false;this.failed=false;this.httpLogged=false;this.transportProgress=0;this.jsonOutput=null;this.url=urlOf(url);this.binding=null;this.parser=null;this.output='';this.seen=0;this.async=async;this.real.open(method,this.url?fullHistoryUrl(this.url).href:url,async,user,password);}
    send(body){
      const epoch=this.epoch;
      const dispatch=(body,overrides)=>{const headers=new Headers(this.headers);if(overrides)for(const[k,v]of overrides)headers.set(k,v);for(const[k,v]of headers)this.real.setRequestHeader(k,v);this.real.send(body);};
      this.requestBody=body;
      this.uploadAccount=scope;
      const fail=error=>{if(epoch!==this.epoch)return;this.releaseTransport?.();this.failed=true;this.readyState=4;diagnostic('official_transport_error',{flowId:this.binding?.flowId,errorType:error?.name||'Error'});notify(error.message);for(const type of ['readystatechange','error','loadend']){const event=new Event(type);this.dispatchEvent(event);this['on'+type]?.(event);}};
      if(!isChat(this.url)){if(this.url?.pathname==='/api/v0/chat/stop_stream')stop(body);const send=expectedScope=>{if(epoch!==this.epoch)return;this.expectedScope=expectedScope;dispatch(body);};if(projectedPath(this.url)){this.abortController=new AbortController();ensureScope(this.headers,this.abortController.signal).then(send,fail);}else send(scope);return;}
      if(!this.async){throw Error('增强功能不支持同步聊天请求');}
      this.releaseTransport=enterOfficialTransport();
      this.abortController=new AbortController();
      prepare(this.url,body,{headers:this.headers,signal:this.abortController.signal}).then(binding=>{if(epoch!==this.epoch){binding.release?.();return;}this.binding=binding;if(binding.replay){this.releaseTransport?.();this.replay(binding.replay);return;}dispatch(binding.body,binding.headers);}).catch(fail);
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
  window.addEventListener('pagehide',()=>{for(const value of running.values())value.controller.abort();for(const controller of toolControllers.values())controller.abort();skillDispatch?.controller.abort();quotaProbe?.abort();if(saveTimer){clearTimeout(saveTimer);saveTimer=null;persist().catch(()=>{});}});
  window.addEventListener('pageshow',scheduleQuotaBanner);
  window.addEventListener('popstate',scheduleQuotaBanner);
  ready.then(watchQuotaBanner);
  if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',watchQuotaBanner,{once:true});
  ready.catch(()=>notify('增强设置读取失败，未覆盖本机数据；聊天增强暂不可用'));
})();
