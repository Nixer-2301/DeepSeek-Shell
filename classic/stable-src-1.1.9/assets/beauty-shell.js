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
  const openBeauty=()=>api.openSettings();
  window.__shellOpenBeauty=openBeauty;
  window.__shellBeauty={api,open:openBeauty,close:()=>api.closeSettings(),state:()=>api.getState()};
})();
