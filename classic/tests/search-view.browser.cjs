// Local browser harness: real pinned renderer + synthetic Search/model, never API keys.
module.exports.install=async function(context,{available=true,sessionId=''}={}){
 await context.route('http://127.0.0.1:8766/a/**',async route=>route.fulfill({contentType:'text/html',body:require('node:fs').readFileSync(require('node:path').join(__dirname,'../stable-src-1.1.9/assets/api.html'))}));
 await context.addInitScript(({available,sessionId})=>{
  window.__qa={available,accepted:false,consents:0,searches:0,calls:0,empty:false};
  const trace=(msg,data,hypothesisId)=>{if(sessionId)window.__qaTrace?.({msg,data,hypothesisId}).catch(()=>{});};
  window.ShellNative={postMessage(){}};
  window.ShellHost={
   load:async()=>({connection:'api',promptEnabled:false,promptEveryMessage:false,data:JSON.parse(sessionStorage.getItem('qa-search-data')||'null')}),
   save:async d=>sessionStorage.setItem('qa-search-data',JSON.stringify(d)),authorize:async()=>{},notice:()=>{},
   personaState:async()=>({enabled:false}),promptTurnState:async()=>({baseEnabled:false,baseEveryMessage:false}),
   searchCapabilities:async()=>{trace('capability',{available},'H1');return {available};},
   searchConsent:async()=>{window.__qa.consents++;trace('consent',{accepted:window.__qa.accepted},'H2');return {accepted:window.__qa.accepted};},
   webSearch:async()=>{window.__qa.searches++;trace('search-start',{calls:window.__qa.searches},'H3');await new Promise(r=>setTimeout(r,650));return {ok:true,results:window.__qa.empty?[]:[{title:'DeepSeek 搜索文档',url:'https://api-docs.deepseek.com/zh-cn/guides/search/',summary:'这里是本地模拟的搜索摘要，不是付费 API 结果。',content:'<script>仅文本显示，不执行</script>\n正文摘录 '.repeat(24),site_name:'DeepSeek API Docs'}]};},
   webFetch:async url=>{await new Promise(r=>setTimeout(r,1600));return {ok:true,url,title:'DeepSeek 官方原始文档',content:'用于验证多轮浏览的本地模拟原文'};},
   stream:(id,messages,emit)=>{const round=window.__qa.calls++%4;trace('model-start',{round,toolResults:messages.filter(m=>m.role==='tool').length},'H3');
     const thoughts=['用户需要最新信息，我先检索一手资料。','已经获得来源，现在浏览原文核实内容。','原文已读，还需另一组检索交叉验证。','证据已齐，接下来回答用户本次问题。'];
     const timer=setTimeout(()=>{emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta:{reasoning_content:thoughts[round]}}]})+'\n\n'});
       setTimeout(()=>{const name=round===1?'fetch':'search',args=name==='fetch'?{url:'https://api-docs.deepseek.com/zh-cn/guides/search/'}:{query:round===0?'DeepSeek 搜索接口':'DeepSeek Fetch 网页浏览 官方'};
         const delta=round===3?{content:'这是模拟回答。资料经过搜索、原文浏览和再次检索。来源见 [1](https://api-docs.deepseek.com/zh-cn/guides/search/)。'}:{tool_calls:[{index:0,id:'qa-'+window.__qa.calls,type:'function',function:{name,arguments:JSON.stringify(args)}}]};
         emit({type:'data',text:'data: '+JSON.stringify({choices:[{delta,finish_reason:round===3?'stop':'tool_calls'}]})+'\n\n'});emit({type:'end'});
       },900);
     },100);},cancel(){},settings(){}
  };
  window.ShellSkills={prompt:async()=>'',list:async()=>'[]'};window.ShellMemory={search:async()=>'{}',snapshot:async()=>JSON.stringify({revision:0,text:'# 记忆\n（暂无记忆）'})};
  document.addEventListener('click',event=>{const el=event.target.closest('button,[role="button"]');if(el&&/搜索/.test(el.textContent))trace('click-capture',{text:el.textContent,role:el.getAttribute('role')},'H1,H2');},true);
 },{available,sessionId});
};
