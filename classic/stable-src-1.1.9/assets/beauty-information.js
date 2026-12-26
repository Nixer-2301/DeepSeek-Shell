/* Native information settings are the common identity source for all beauty modes. */
(()=>{
  'use strict';
  if(window.__shellBeautyInformation||!window.__shellBeauty?.api)return;window.__shellBeautyInformation=true;
  const api=window.__shellBeauty.api,modes=['douyin','wechat','qq','post','dark_sms','ios_sms','claude','chatgpt'];
  const fallback=role=>'data:image/svg+xml,'+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 96 96"><rect width="96" height="96" rx="28" fill="'+(role==='user'?'#e9efff':'#edf1f6')+'"/><g fill="none" stroke="'+(role==='user'?'#5977bf':'#627187')+'" stroke-width="5" stroke-linecap="round"><circle cx="48" cy="34" r="13"/><path d="M24 75c0-14 10-23 24-23s24 9 24 23"/></g></svg>');
  let last='',busy=false,stopped=false;
  function officialAvatar(){
    if(location.hostname!=='chat.deepseek.com')return '';
    const selectors=['[data-testid*="avatar" i] img','[aria-label*="账号"] img','[aria-label*="账户"] img','[aria-label*="个人"] img','[class*="sidebar" i] [class*="avatar" i] img','.b8812f16 [class*="avatar" i] img'];
    for(const selector of selectors)for(const img of document.querySelectorAll(selector)){if(img.closest('[data-dsc-companion-owned]'))continue;try{const url=new URL(img.currentSrc||img.src,location.href);if(url.protocol==='https:'&&/(^|\.)deepseek\.(com|ai)$/.test(url.hostname))return url.href;}catch{}}return '';
  }
  async function refresh(){
    if(busy||stopped||document.hidden||typeof window.ShellHost?.informationState!=='function')return;busy=true;
    try{const state=await window.ShellHost.informationState(),avatar=state.userAvatar?'':officialAvatar(),signature=JSON.stringify(state)+avatar;
      const runtime=window.__dscCompanionRuntime;if(!runtime)return;runtime.beautyAvatarUrls||={};const profiles=api.getState().beautyProfiles||{},configuredModes=modes.filter(mode=>profiles[mode]);
      const userAvatar=state.userAvatar||avatar||fallback('user'),assistantAvatar=state.assistantAvatar||fallback('assistant');
      if(signature===last&&configuredModes.every(mode=>runtime.beautyAvatarUrls[mode+':user']===userAvatar&&runtime.beautyAvatarUrls[mode+':assistant']===assistantAvatar))return;
      for(const mode of configuredModes){const value={name:state.assistantName||'DeepSeek',assistantName:state.assistantName||'DeepSeek',userName:state.userName||'我',authorName:state.assistantName||'DeepSeek'};
        runtime.beautyAvatarUrls[mode+':user']=userAvatar;runtime.beautyAvatarUrls[mode+':assistant']=assistantAvatar;api.setBeautyProfile(mode,value);
      }last=signature;
    }catch{}finally{busy=false;}
  }
  // Identity changes are rare and settings/focus events already trigger a
  // refresh. Keep a low-frequency safety refresh instead of crossing the
  // native bridge every two seconds while the user is simply chatting.
  window.__shellRefreshInformation=refresh;window.addEventListener('focus',refresh);document.addEventListener('visibilitychange',refresh);const timer=setInterval(refresh,30000);window.addEventListener('pagehide',()=>{stopped=true;clearInterval(timer);},{once:true});refresh();
})();
