(() => {
  'use strict';
  if (window.__shellOneShotPrompt) return;
  const KEY='deepseek-shell:role-attachments:v1', locks=new Set();
  const host=()=>window.ShellHost;
  const state=async config=>{
    if(typeof host()?.promptTurnState!=='function')return {baseEnabled:config.promptEnabled??!!config.prompt,baseEveryMessage:!!config.promptEveryMessage};
    const plan=await host().promptTurnState();
    // load() also applies the native consent gate. Never turn it back on here.
    plan.baseEnabled=!!plan.baseEnabled&&(config.promptEnabled??!!config.prompt);
    return plan;
  };
  async function begin(plan,conversation=''){
    const quality=plan.quality,roles=[];
    for(const role of ['assistantPersona','userPersona']){
      const persona=plan[role];if(!persona)continue;
      const key=conversation?KEY+':'+role+':'+conversation:null,previous=key?localStorage.getItem(key):null;
      if((!persona.empty||previous!==null)&&(!key||persona.everyMessage||previous!==persona.token))roles.push({persona,key});
    }
    const keys=[...(quality?['quality:'+quality.token]:[]),...roles.map(({persona,key})=>key+':'+persona.token)];
    if(keys.some(key=>locks.has(key)))throw Error('提示词正在用于另一条回答，请等待完成或停止后重试');
    keys.forEach(key=>locks.add(key));const turn={quality,keys,roles,files:[]};
    try{
      for(const {persona} of roles){if(!persona.file?.name||typeof persona.file.content!=='string'||!persona.file.content.trim())throw Error('人设附件读取失败，原消息未发送');turn.files.push(persona.file);}
      if(quality)turn.files.push({...quality,content:'【仅适用于本轮用户提问；不要求总结上下文】\n'+quality.content});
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
      for(const {persona,key} of turn.roles)if(key)localStorage.setItem(key,persona.token);
    }finally{turn.keys.forEach(key=>locks.delete(key));}
  }
  // Deliberately no global fetch/stream hooks. Only adapter/official's actual
  // user-request transaction may acquire and successfully consume a ticket.
  window.__shellOneShotPrompt={state,begin,release,complete};
})();
