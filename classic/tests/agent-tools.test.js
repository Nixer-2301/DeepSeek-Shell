const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const T=P.ToolProtocol;
const builtInPrompt=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/builtin_skill_system.txt'),'utf8');
assert(builtInPrompt.includes('无需调用工具的问题必须直接正常回答，不要输出 <final_answer> 标签'));
assert(builtInPrompt.includes('仅当本次请求确实需要并已调用工具时'));
const emit=(callback,data)=>callback({type:'data',text:'data: '+JSON.stringify(data)+'\n\n'});
const done=callback=>{emit(callback,{choices:[{delta:{},finish_reason:'stop'}]});callback({type:'end'});};
async function main(){
 const tag='可见正文\n<tool_use>\n[skill:list]\n---\n[memory:add:{"value":"喜欢红茶","scope":"conversation"}]\n</tool_use>\n不应显示';
 assert.equal(T.parse(tag).calls.length,2);assert.equal(T.visible(tag),'可见正文');
 assert.equal(T.parse('```txt\n'+tag+'\n```').calls.length,0);assert(!T.parse('`<tool_use>`').hasTool);assert(!T.parse('> <tool_use>').hasTool);
 assert(!T.parse('x <').hasTool);assert(T.parse('正文<tool_use').pending);assert(T.parse('<tool_use>\nnot-json\n</tool_use>').error);
 assert.equal(T.parse('<final answer>最终结果</final_answer>').visible,'最终结果');
 assert.equal(T.parse('<final_answer>最终结果</final-answer>').visible,'最终结果');
 assert.equal(T.parse('{"name":"skill_list"}</tool_use>').calls.length,0);

}
async function decoderChecks(){
 const d=new P.ApiDecoder(()=>{});d.feed('data: '+JSON.stringify({choices:[{delta:{tool_calls:[{index:0,id:'c1',type:'function',function:{name:'memory_add',arguments:'{"value":'}}]}}]})+'\n\n');
 d.feed('data: '+JSON.stringify({choices:[{delta:{tool_calls:[{index:0,function:{arguments:'"tea"}'}}]},finish_reason:'tool_calls'}]})+'\n\n');d.end();assert.equal(JSON.parse(d.tools[0].function.arguments).value,'tea');
 const r=new P.ApiDecoder(()=>{});for(const v of [{type:'response.output_item.added',item:{id:'i1',call_id:'c2',type:'function_call',name:'skill_list',arguments:''}},{type:'response.function_call_arguments.delta',item_id:'i1',delta:'{}'},{type:'response.completed'}])r.accept({data:JSON.stringify(v)});r.end();assert.equal(r.tools[0].function.name,'skill_list');
 const a=new P.ApiDecoder(()=>{});for(const v of [{type:'content_block_start',index:0,content_block:{type:'tool_use',id:'c3',name:'skill_list',input:{}}},{type:'message_stop'}])a.accept({data:JSON.stringify(v)});a.end();assert.equal(a.tools[0].function.arguments,'{}');
}
async function integration(){
 const a=environment(),memories=[],requests=[];let primary=0;
 a.window.ShellSkills={prompt:async()=>fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/builtin_skill_system.txt'),'utf8'),list:async()=>JSON.stringify([{id:'fixture-skill',name:'Fixture',size:10}]),read:async()=>JSON.stringify({ok:true,content:'fixture skill'})};
 a.window.ShellMemory={snapshot:async()=>JSON.stringify({revision:0,text:'# 记忆'}),search:async()=>JSON.stringify({ok:true,items:[{id:'recall-1',text:'已存的当前偏好'}]}),addScoped:async raw=>{const request=JSON.parse(raw),item={...request,text:request.value,id:'memory-1'};memories.push(item);return JSON.stringify({ok:true,item});}};
 a.host.stream=(call,messages,callback)=>{
  requests.push({call,messages:P.copy(messages)});queueMicrotask(()=>{
   if(call.includes('-local-')||call.includes('-confirm-')){emit(callback,{choices:[{delta:{content:'已保存红茶偏好。\n\n---\n\n本机技能列表如下：Fixture。'},finish_reason:'stop'}],usage:{prompt_tokens:20,completion_tokens:12,total_tokens:32}});done(callback);return;}
   primary++;
   if(primary===1)emit(callback,{choices:[{delta:{content:'好的。',tool_calls:[{index:0,id:'c1',type:'function',function:{name:'memory_add',arguments:'{"value":"喜欢红茶"}'}},{index:1,id:'c2',type:'function',function:{name:'skill_list',arguments:'{}'}}]},finish_reason:'tool_calls'}]});
   else emit(callback,{choices:[{delta:{content:'后续正常回答'},finish_reason:'stop'}],usage:{prompt_tokens:20,completion_tokens:12,total_tokens:32}});
   done(callback);
  });
 };
 vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const seeded=await a.window.__shellSeedFiles('api|fixture');
 assert(seeded.find(file=>file.name==='Shell-命令说明.txt').content.includes('无需调用工具的问题必须直接正常回答'),'the injected tool prompt must reserve final_answer for actual tool turns');
 const wire=await a.send('记住红茶偏好，并列出技能。');
 assert.equal(memories.length,1);assert.equal(memories[0].scope,'conversation');assert.equal(memories[0].conversation,'api|'+a.s.id);
 assert.equal(requests.length,2);assert(requests[1].messages.at(-1).content.includes('完整回答用户'));assert(wire.includes('已保存红茶偏好'));
 const answer=a.saved.sessions[a.s.id].messages.at(-1);assert.equal(answer.shell_tools.phase,'done');assert.equal(answer.shell_tools.results.length,2);assert.equal(answer.tool_exchange.filter(m=>m.role==='tool').length,2);
 assert.equal(P.messageText(answer),answer.shell_tools.final);assert.equal(answer.shell_tools.final,'已保存红茶偏好。\n\n---\n\n本机技能列表如下：Fixture。');assert.equal(answer.shell_replies,undefined);assert.equal(answer.shell_tools.replies,undefined);
 assert(!requests[1].messages.some(m=>m.role==='system'&&m.content.includes('<reply>')),'the agent prompt must not request multiple replies');
 const history=await a.window.fetch(new Request('http://localhost/api/v0/chat/history_messages?chat_session_id='+a.s.id));
 assert.equal(P.messageText((await history.json()).data.biz_data.chat_messages.at(-1)),answer.shell_tools.final);
 const resume=await a.window.fetch(new Request('http://localhost/api/v0/chat/resume_stream?chat_session_id='+a.s.id+'&response_message_id='+answer.message_id));
 const resumeProjection=new P.OfficialReducer();new P.SseReader(e=>{const value=JSON.parse(e.data);if(Object.hasOwn(value,'v'))resumeProjection.apply(value);}).feed(await resume.text());assert.equal(P.messageText(resumeProjection.root.response),answer.shell_tools.final);assert.equal(requests.length,2,'history/resume must not repeat tools or final answer calls');
 await a.send('下一条普通问题',answer.message_id);assert.equal(memories.length,1);assert(requests[2].messages.some(m=>m.role==='tool'&&m.tool_call_id==='c1'));assert.equal(requests[2].messages.at(-1).content,'下一条普通问题');
 a.config.promptEnabled=true;a.config.promptEveryMessage=true;
 await a.send('持续附带提示词',a.saved.sessions[a.s.id].current_message_id);
 assert(requests.at(-1).messages.some(m=>m.role==='system'&&m.content.includes('Shell 客户端工具')),'per-turn prompt refresh must retain tool policy');
 assert(!requests.at(-1).messages.some(m=>m.role==='system'&&m.content.includes('已存的当前偏好')),'retrieval now belongs to explicit tools, not a remote job on every send');
 console.log('agent: parallel batch, scoped memory, final answer in original reply/history/resume, next-turn context and no replay passed');
}
async function failureAndCancel(){
 for(const mode of ['confirmation-tool','cancel','invalid-arguments','empty-final','network-error','missing-origin']){
  const a=environment();let writes=0,confirms=0;
  a.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};
  a.window.ShellMemory={addScoped:async()=>{writes++;return JSON.stringify({ok:true,item:{text:'fixture',id:'m1',scope:'conversation'}});}};
  const controller=new AbortController();
  a.host.stream=(id,messages,cb)=>{confirms++;queueMicrotask(()=>{if(mode==='cancel'){controller.abort();return;}if(mode==='empty-final'){done(cb);return;}if(mode==='network-error'){cb({type:'error',message:'fixture interrupted'});return;}emit(cb,{choices:[{delta:{tool_calls:[{id:'bad-ack',index:0,function:{name:'skill_list',arguments:'{}'}}]},finish_reason:'tool_calls'}]});cb({type:'end'});});};
  vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
  const message={message_id:100};
  const decoder={text:'',reasoning:'',tools:[{id:'c1',type:'function',function:{name:'memory_add',arguments:mode==='invalid-arguments'?'[]':'{"value":"fixture"}'}}]};
  const request={session:'fixture',message,decoder,messages:[],conversation:'api|fixture',signal:controller.signal,save:async()=>{},origin:mode==='missing-origin'?null:{message_id:99,content:'请记住测试事实',attachment_ids:[]}};
  await a.window.ShellToolsAgent.apiTurn(request);
  const rejected=['invalid-arguments','missing-origin'].includes(mode);
  const expected=rejected?0:mode==='confirmation-tool'?2:1;
  assert.equal(message.shell_tools.phase,'failed');assert.equal(writes,rejected?0:1);assert.equal(confirms,expected);
  assert(a.window.ShellToolsAgent.displayText(message.shell_tools).includes('未自动重试'));
  await a.window.ShellToolsAgent.apiTurn(request);assert.equal(writes,rejected?0:1);assert.equal(confirms,expected);
 }
 const d=new P.ApiDecoder(()=>{});for(let i=0;i<5;i++)d.tool(i,'c'+i,'skill_list','{}');assert.throws(()=>d.tool(5,'sixth','skill_list','{}'),/超过 5/);
 console.log('agent failure: invalid arguments, forbidden follow-up tool, cancellation, bounded batch and failed-turn no replay passed');
}
// All transports here are synthetic; no public model/API calls.
main().then(decoderChecks).then(integration).then(failureAndCancel).catch(error=>{console.error(error);process.exitCode=1;});
