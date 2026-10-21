/* Shell presentation entry; native supplies the bundled stylesheet as data. */
(()=>{
  'use strict';
  if(window.__shellBeauty||!window.__dscCompanionInstall)return;
  const api=window.__dscCompanionInstall({
    cssText:/*SHELL_BEAUTY_CSS*/null,
    inlinePanels:true,
    autoCollapse:false,
    antiRecall:false,
    networkCapture:false,
    promptInjection:false,
    promptSelectedIds:[],
    readAloudExperimental:false
  });
  if(!api)return;
  const openBeauty=()=>{
    api.openSettings();
    const enter=()=>{
      const button=document.querySelector('[data-dsc-settings-entry="beauty"]');
      if(button){button.click();return true;}
      return false;
    };
    if(!enter())requestAnimationFrame(()=>{if(!enter())setTimeout(enter,80);});
  };
  window.__shellOpenBeauty=openBeauty;
  window.__shellBeauty={api,open:openBeauty,close:()=>api.closeSettings(),state:()=>api.getState()};
})();
