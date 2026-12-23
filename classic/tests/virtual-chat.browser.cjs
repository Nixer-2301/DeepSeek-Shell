// Network-free synthetic virtual list; no model, Android or personal history.
const assert=require('node:assert/strict'),path=require('node:path');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
module.exports.run=async page=>{
  await page.route('**/*',route=>route.fulfill({contentType:'text/html',body:'<!doctype html><main id="root"></main>'}));
  await page.goto('http://localhost/api.html');
  await page.evaluate(()=>{
    const root=document.querySelector('main');
    window.makeRow=id=>{
      const row=document.createElement('section');
      row.dataset.virtualListItemKey=id;
      row.innerHTML='<div class="ds-assistant-message-main-content"><p>Answer '+id+'</p>'+'<div>paragraph</div>'.repeat(10)+'</div>'+
        '<div><button role="button" class="ds-button db183363"><svg><path d="M6.14929 4.02032"></path></svg></button></div>';
      return row;
    };
    for(let i=1;i<=40;i++)root.append(makeRow(i));
    const answer={message_id:40,role:'ASSISTANT',parent_id:null,fragments:[{type:'RESPONSE',content:'Answer 40'}],
      shell_tools:{key:'fixture|40',messageId:40,session:'fixture',phase:'done',raw:'',calls:[],results:[],final:'Answer 40'},
      search_data:{schema:1,provider:'deepseek',query:'fixture',results:[{title:'test',url:'https://example.org/'}]}};
    const session={id:'fixture',connection:'api',current_message_id:40,messages:[answer]};
    window.ShellSkills={};
    window.ShellHost={load:async()=>({backgroundEnabled:true,connection:'api',data:{schema:1,counter:40,sessions:{fixture:session}}})};
    localStorage.setItem('dsc_companion_settings:v1',JSON.stringify({beautyMode:'chatgpt'}));
  });
  for(const file of ['protocol','skill-runtime','adapter','protocol-guard','appearance','beauty-bootstrap'])
    await page.addScriptTag({path:path.join(assets,file+'.js')});
  await page.evaluate(async()=>{
    __dscCompanionInstall({cssText:''});
    await (await fetch('/api/v0/chat/history_messages?chat_session_id=fixture')).json();
  });
  const last=page.locator('main > section').last();
  await last.locator('[data-shell-tool-actions]').waitFor({state:'attached'});
  await last.locator('[data-shell-search-actions]').waitFor({state:'attached'});
  await page.waitForTimeout(250);
  const result=await page.evaluate(async()=>{
    const root=document.querySelector('main'),answer=root.lastChild.firstChild;
    const before=answer.textContent;
    let scans=0,layouts=0;
    const query=document.querySelectorAll,rect=Element.prototype.getBoundingClientRect;
    document.querySelectorAll=function(...args){scans++;return query.apply(this,args);};
    Element.prototype.getBoundingClientRect=function(...args){layouts++;return rect.apply(this,args);};
    try{
      for(let i=0;i<12;i++){
        window.visualViewport.dispatchEvent(new Event('scroll'));
        root.firstChild.remove();
        root.insertBefore(makeRow(100+i),root.lastChild);
        answer.append(document.createTextNode('新'));
        await new Promise(resolve=>requestAnimationFrame(resolve));
      }
      await new Promise(resolve=>setTimeout(resolve,250));
      return {scans,layouts,text:answer.textContent===before+'新'.repeat(12),
        rows:root.querySelectorAll('[data-shell-beauty-bubble][data-shell-assistant]').length,
        icons:root.querySelectorAll('[data-shell-beauty-icon="copy"]').length};
    }finally{document.querySelectorAll=query;Element.prototype.getBoundingClientRect=rect;}
  });
  assert.deepEqual(result,{scans:0,layouts:0,text:true,rows:40,icons:40});
  for(const id of ['90','40']){
    await last.evaluate((row,id)=>{row.dataset.virtualListItemKey=id;},id);
    for(const type of ['tool','search'])await last.locator('[data-shell-'+type+'-actions]').waitFor({state:id==='40'?'attached':'detached'});
  }
  await page.evaluate(()=>__shellMessageBeautyApi.setBeautyMode(''));
  await page.waitForFunction(()=>!document.querySelector('[data-shell-beauty-bubble],[data-shell-beauty-icon]'));
  return result;
};
