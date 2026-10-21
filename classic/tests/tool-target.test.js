const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
async function main(){
 const longOrigin={message_id:42,content:'含引号"与换行\n'+('原文'.repeat(6000)),attachment_ids:['fixture-file']};
 const encoded=P.ToolProtocol.continuation(longOrigin,[{ok:true,value:'工具结果'}]);
 assert.deepEqual(JSON.parse(encoded.split('\n\n[Shell工具结果续接数据]\n')[1]).target_user_message,{role:'user',...longOrigin});
 assert.throws(()=>P.ToolProtocol.continuation({content:'不可猜测目标'}),/用户消息未确认/);
 const a=environment(),requests=[];let turns=0;
 a.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};
 a.window.ShellMemory={snapshot:async()=>JSON.stringify({revision:0,text:'# 记忆'}),search:async()=>JSON.stringify({ok:true,items:[]}),addScoped:async raw=>JSON.stringify({ok:true,item:{id:'m1',text:JSON.parse(raw).value}})};
 const text='请记住我喜欢蓝色，然后告诉我你记住了什么。';
 a.host.stream=(id,messages,cb)=>{
  requests.push({id,messages:P.copy(messages)});
  queueMicrotask(()=>{
   let delta;
   if(id.includes('-local-')||id.includes('-confirm-'))delta={content:'已记住你喜欢蓝色。'};
   else if(++turns===1)delta={content:'上一轮问题已回答。'};
   else delta={tool_calls:[{index:0,id:'target-call',type:'function',function:{name:'memory_add',arguments:'{"value":"用户喜欢蓝色"}'}}]};
   cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta,finish_reason:delta.tool_calls?'tool_calls':'stop'}]})+'\n\n'});cb({type:'end'});
  });
 };
 vm.runInContext(fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 await a.send('上一轮只问天气');
 await a.send(text,a.saved.sessions[a.s.id].current_message_id);
 const final=requests.find(r=>r.id.includes('-local-')),policy=final.messages.filter(m=>m.role==='system').map(m=>m.content).join('\n');
 const conflict=policy.includes('自动请求仅确认回执'),anchored=policy.includes('target_user_message');
 const latest=final.messages.filter(m=>m.role==='user').at(-1);
 const data={runId:process.env.SHELL_TARGET_BEFORE==='1'?'before':'post-fix',conflictingReceiptPolicy:conflict,explicitTarget:anchored,latestUserStillPresent:latest.content===text};
 await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'shell142-tool-target-anchor-b3dd9d',hypothesisId:'H1,H2,H3',msg:'outbound-tool-result-target',data})}).catch(()=>{});
 if(process.env.SHELL_TARGET_BEFORE==='1'){assert(conflict);assert(!anchored);}else{
  assert(!conflict);assert(anchored);const instruction=final.messages.at(-1).content;
  const target=JSON.parse(instruction.split('\n\n[Shell工具结果续接数据]\n')[1]).target_user_message;
  assert.equal(target.content,text);assert.equal(target.message_id,a.saved.sessions[a.s.id].messages.at(-2).message_id);
  assert(instruction.includes('本次回复尚未完成'));assert(instruction.includes('没有明确问题'));
 }
 assert.equal(latest.content,text);console.log('tool-target:',JSON.stringify(data));
}
main().catch(error=>{console.error(error);process.exitCode=1;});
