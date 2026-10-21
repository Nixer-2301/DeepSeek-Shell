(() => {
  'use strict';
  if (window.__shellOneShotPrompt) return;
  const KEY='deepseek-shell:one-shot-clarity:v1', locks=new Set();
  const host=()=>window.ShellHost;
  const armed=()=>!!localStorage.getItem(KEY);
  const arm=()=>{localStorage.setItem(KEY,crypto.randomUUID());host()?.notice?.('已预约：下一次回答理清思维','success');return true;};
  const clear=()=>localStorage.removeItem(KEY);
  const state=async config=>{
    if(typeof host()?.promptTurnState!=='function')return {baseEnabled:config.promptEnabled??!!config.prompt,baseEveryMessage:!!config.promptEveryMessage};
    const plan=await host().promptTurnState();
    // load() also applies the native consent gate. Never turn it back on here.
    plan.baseEnabled=!!plan.baseEnabled&&(config.promptEnabled??!!config.prompt);
    return plan;
  };
  async function begin(plan,conversation=''){
    const token=localStorage.getItem(KEY),quality=plan.quality,writing=plan.writing,userPersona=plan.userPersona;
    const userPersonaKey=userPersona&&conversation?KEY+':user-persona:'+conversation:null;
    const previousUserPersona=userPersonaKey?localStorage.getItem(userPersonaKey):null;
    const sendUserPersona=!!userPersona&&(!userPersona.empty||previousUserPersona!==null)&&(!userPersonaKey||userPersona.everyMessage||previousUserPersona!==userPersona.token);
    const writingKey=writing&&conversation?KEY+':writing:'+conversation:null;
    const sendWriting=!!writing&&(!writingKey||writing.everyMessage||localStorage.getItem(writingKey)!==writing.token);
    const keys=[...(token?['clarity:'+token]:[]),...(quality?['quality:'+quality.token]:[]),...(sendWriting?['writing:'+conversation+':'+writing.token]:[]),...(sendUserPersona?['user-persona:'+conversation+':'+userPersona.token]:[])];
    if(keys.some(key=>locks.has(key)))throw Error('一次性提示词正在用于另一条回答，请等待完成或停止后重试');
    keys.forEach(key=>locks.add(key));const turn={token,quality,keys,writing:sendWriting?writing:null,writingKey,userPersona:sendUserPersona?userPersona:null,userPersonaKey,files:[]};
    try{
      if(sendUserPersona){if(!userPersona.file?.name||typeof userPersona.file.content!=='string'||!userPersona.file.content.trim())throw Error('用户人设附件读取失败，原消息未发送');turn.files.push(userPersona.file);}
      if(sendWriting){if(!Array.isArray(writing.files)||writing.files.length!==2||writing.files.some(f=>!f.name||typeof f.content!=='string'||!f.content.trim()))throw Error('文笔提升附件读取失败，原消息未发送');turn.files.push(...writing.files);}
      if(quality)turn.files.push({...quality,content:'【仅适用于本轮用户提问；不要求总结上下文】\n'+quality.content});
      if(token){
        if(typeof host()?.promptClarity!=='function')throw Error('一次性思维附件通道未就绪，原消息未发送');
        const file=await host().promptClarity();
        if(!file?.name||typeof file.content!=='string'||!file.content.trim())throw Error('理清思维附件读取失败，原消息未发送');
        turn.files.push(file);
      }
      return turn;
    }catch(error){release(turn);throw error;}
  }
  function release(turn){if(turn&&!turn.completing)turn.keys.forEach(key=>locks.delete(key));}
  async function complete(turn,config){
    if(!turn||turn.completing)return;turn.completing=true;
    try{
      if(turn.quality){
        const next=await host().promptTurnComplete(turn.quality.token);
        Object.assign(config,next.settings||{});
        if(!config.promptEnabled)config.prompt='';
      }
      if(turn.token&&localStorage.getItem(KEY)===turn.token)clear();
      if(turn.writing&&turn.writingKey)localStorage.setItem(turn.writingKey,turn.writing.token);
      if(turn.userPersona&&turn.userPersonaKey)localStorage.setItem(turn.userPersonaKey,turn.userPersona.token);
    }finally{turn.keys.forEach(key=>locks.delete(key));}
  }
  // Deliberately no global fetch/stream hooks. Only adapter/official's actual
  // user-request transaction may acquire and successfully consume a ticket.
  window.__shellOneShotPrompt={arm,armed,clear,state,begin,release,complete};
  window.__shellArmOneShot=arm;
})();
