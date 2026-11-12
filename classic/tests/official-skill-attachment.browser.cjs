// Local browser fixture: real DOM events and both product scripts, no account or model traffic.
const assert=require('node:assert/strict'),fs=require('node:fs/promises'),path=require('node:path');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{id,content,command,step}=require('./official-skill-attachment.test.js');
const assets=path.resolve(__dirname,'../stable-src-1.1.9/assets');
const inventory=['pending request: step text and compact button only','click sends the complete unchanged Skill plus exact phrase','double-click cannot resend','draft preserved','history reload does not execute','320px and 390px, light/dark, pending/sent'];
async function setup(page){
 const requests=[],uploads=[],history=[];
 await page.route('https://chat.deepseek.com/**',async route=>{
  const request=route.request(),url=new URL(request.url()),json=value=>route.fulfill({contentType:'application/json',body:JSON.stringify(P.envelope(value))});
  if(!url.pathname.startsWith('/api/'))return route.fulfill({contentType:'text/html',body:`<!doctype html><html lang="zh"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><style>
  *{box-sizing:border-box}body{margin:0;background:#fff;color:#262626;font:15px/1.7 system-ui}html[data-shell-dark] body{background:#181818;color:#ddd}main{padding:28px 20px}header{font-size:17px;margin-bottom:28px}.ds-assistant-message-main-content{margin:22px 0 8px;white-space:pre-wrap}.toolbar{display:flex;align-items:center;gap:10px;color:#888}.toolbar>[role=button]{width:28px;height:28px}#composer{position:fixed;bottom:22px;left:4%;width:92%;border:1px solid #8885;border-radius:22px;display:flex;align-items:center;padding:8px 12px;background:inherit;gap:10px}textarea{flex:1;min-width:0;border:0;background:transparent;color:inherit;resize:none;font:14px system-ui;outline:0}.ds-button--primary{border:0;background:#4d6bfe;color:white;border-radius:50%;width:32px;height:32px}button{cursor:pointer}svg{width:16px;height:16px}
  </style><body><main><header>DeepSeek · Skill 附件</header><div id="messages"></div></main><div id="composer"><textarea placeholder="输入内容"></textarea><button type="submit" aria-label="发送" class="ds-button--primary ds-button--circle" disabled>↑</button></div></body></html>`});
  if(url.pathname==='/api/v0/users/current')return json({user:{id:'fixture-account'}});
  if(url.pathname==='/api/v0/chat/create_pow_challenge')return json({challenge:{expire_at:Date.now()+60000,expire_after:60}});
  if(url.pathname==='/api/v0/file/upload_file'){
   const form=await new Request(request.url(),{method:'POST',headers:request.headers(),body:request.postDataBuffer()}).formData(),file=form.get('file');
   const item={id:'fixture-file-'+uploads.length,file_name:file.name,status:'SUCCESS',content:await file.text()};uploads.push(item);return json(item);
  }
  if(url.pathname==='/api/v0/file/fetch_files')return json({files:[uploads.find(file=>file.id===url.searchParams.get('file_ids'))]});
  if(url.pathname==='/api/v0/chat/history_messages')return json({chat_session:{id:'fixture',current_message_id:history.at(-1)?.message_id||2},chat_messages:history});
  if(url.pathname==='/api/v0/chat/completion'){
   const body=request.postDataJSON();requests.push(body);const n=requests.length,messageId=2+n*2,text=n===1?command:'已根据附件继续完成当前请求。';
   const answer={message_id:messageId,parent_id:messageId-1,role:'ASSISTANT',status:'FINISHED',fragments:P.fragments(text)};
   history.push({message_id:messageId-1,parent_id:body.parent_message_id,role:'USER',ref_file_ids:body.ref_file_ids,fragments:P.fragments(body.prompt)},answer);
   return route.fulfill({contentType:'text/event-stream',body:P.frame('ready',{request_message_id:messageId-1,response_message_id:messageId})+P.frame('delta',{v:{response:answer}})+P.frame('finish',{})+P.frame('close',{})});
  }
  throw Error('Unexpected browser fixture URL '+url.pathname);
 });
 await page.goto('https://chat.deepseek.com/a/chat/s/fixture');
 await page.evaluate(({id,content})=>{
  window.fixture={reads:0,notices:[],text:'',parent:2};
  window.ShellHost={load:async()=>({promptEnabled:false,data:JSON.parse(sessionStorage.getItem('skill-data')||'{"schema":1,"records":{},"prompts":{},"preinjections":{}}')}),save:async data=>sessionStorage.setItem('skill-data',JSON.stringify(data)),notice:text=>fixture.notices.push(text),authorize:async()=>{}};
  window.ShellSkills={prompt:async()=>'fixture instructions',list:async()=>JSON.stringify([{id,name:'写作文笔'}]),read:async(skillId,likes)=>{fixture.reads++;if(skillId!==id||likes!==2)throw Error('must read full selected skill');return JSON.stringify({ok:true,id,name:'写作文笔',content,truncated:false});}};
 },{id,content});
 for(const name of ['protocol.js','official.js','skill-runtime.js'])await page.addScriptTag({content:await fs.readFile(path.join(assets,name),'utf8')});
 await page.evaluate(()=>{
  window.rspackChunk_deepseek_chat[0][2](()=>({gx:async()=>({challengeResponse:{answer:1}}),Bx:()=>['x-fixture','1']}));
  const editor=document.querySelector('textarea'),send=document.querySelector('[aria-label="发送"]');
  editor.addEventListener('input',()=>{fixture.text=editor.value;send.disabled=!fixture.text;});
  send.addEventListener('click',async()=>{
   const text=fixture.text;fixture.text='';editor.value='';send.disabled=true;
   try{const response=await fetch('/api/v0/chat/completion',{method:'POST',headers:{authorization:'fixture-only'},body:JSON.stringify({chat_session_id:'fixture',parent_message_id:fixture.parent,prompt:text,ref_file_ids:[]})});
    const reducer=new ShellProtocol.OfficialReducer(),reader=new ShellProtocol.SseReader(event=>{const value=JSON.parse(event.data);if(event.event==='ready')fixture.parent=value.response_message_id;if(['message','delta'].includes(event.event))reducer.apply(value);});reader.feed(await response.text());
    const row=document.createElement('section');row.setAttribute('data-virtual-list-item-key','message-'+fixture.parent);const body=document.createElement('div');body.className='ds-assistant-message-main-content';body.textContent=ShellProtocol.messageText(reducer.root.response);row.append(body);const toolbar=document.createElement('div');toolbar.className='toolbar';toolbar.innerHTML='<span role="button" class="db183363" aria-label="复制"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><rect x="7" y="7" width="12" height="14" rx="2"/><path d="M16 7V3H3v14h4"/></svg></span>';row.append(toolbar);document.getElementById('messages').append(row);
   }catch(error){fixture.error=error.message;}finally{send.disabled=!editor.value;}
  });
 });
 return {requests,uploads,history};
}
async function run(page,out){
 await fs.mkdir(out,{recursive:true});const state=await setup(page);
 await page.locator('textarea').fill('请参阅写作文笔完成当前任务');await page.getByRole('button',{name:'发送',exact:true}).click();
 const button=page.getByRole('button',{name:'发送 写作文笔 Skill 附件',exact:true});await button.waitFor();
 assert.equal(state.requests.length,1);assert.equal(await page.evaluate(()=>fixture.reads),0);assert.equal(await page.locator('.ds-assistant-message-main-content').first().innerText(),step);
 const report=[];
 for(const width of [390,320])for(const dark of [false,true]){
  await page.setViewportSize({width,height:760});await page.evaluate(dark=>document.documentElement.toggleAttribute('data-shell-dark',dark),dark);
  const box=await button.boundingBox();assert(box.width<130&&box.height<=32);assert(box.x>=0&&box.x+box.width<=width);assert(await button.isVisible());
  await page.screenshot({path:path.join(out,`skill-pending-${width}-${dark?'dark':'light'}.png`),scale:'css'});report.push({width,dark,button:box});
 }
 await page.locator('textarea').fill('不要覆盖这条草稿');await button.click();await page.waitForFunction(()=>fixture.notices.some(text=>text.includes('草稿')));assert.equal(await page.locator('textarea').inputValue(),'不要覆盖这条草稿');assert.equal(state.requests.length,1);
 await page.locator('textarea').fill('');await button.dblclick();await page.getByRole('button',{name:'已发送 写作文笔 Skill 附件',exact:true}).waitFor();
 assert.equal(state.requests.length,2);assert.equal(await page.evaluate(()=>fixture.reads),1);const file=state.uploads.find(file=>file.file_name==='写作文笔.md');assert.equal(file.content,content);assert.equal(state.requests[1].prompt,'请参阅附件内容');assert.deepEqual(state.requests[1].ref_file_ids,[file.id]);
 await page.getByText('已根据附件继续完成当前请求。',{exact:true}).waitFor();await page.screenshot({path:path.join(out,'skill-sent-dark-320.png'),scale:'css'});
 await page.evaluate(async()=>{for(let n=0;n<2;n++)await (await fetch('/api/v0/chat/history_messages?chat_session_id=fixture',{headers:{authorization:'fixture-only'}})).text();});assert.equal(state.requests.length,2);assert.equal(await page.evaluate(()=>fixture.reads),1);
 await fs.writeFile(path.join(out,'browser-report.json'),JSON.stringify({inventory,report,fullAttachment:true,doubleClickSendsOnce:true,draftRetained:true,historyDoesNotReplay:true,accountOrDeviceTest:false},null,2));
 return {inventory,report,requests:state.requests.length,fullAttachment:true};
}
module.exports={inventory,setup,run};
