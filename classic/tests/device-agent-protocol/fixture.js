;(async()=>{
  const checks=[],T=ShellProtocol.ToolProtocol,check=(name,value)=>{if(!value)throw Error(name);checks.push(name);};
  const block=name=>'<tool_use>\n'+JSON.stringify({tool:name,arguments:{}},null,2)+'\n</tool_use>';
  check('packaged protocol v2',T.instructions.includes('v2'));
  check('multiline JSON',T.parse(block('skill_list')).calls.length===1);
  check('multiple tool blocks',T.parse(block('skill_list')+'\n'+block('skill_list')).calls.length===2);
  check('six tools rejected atomically',T.parse(Array(6).fill(block('skill_list')).join('\n')).calls.length===0);
  check('mixed final and tool rejected',!!T.parse(block('skill_list')+'<final_answer>错误</final_answer>').error);
  check('partial tags hidden',T.visible('<tool_st')==='');
  check('quoted code stays inert',!T.parse('```xml\n'+block('skill_list')+'\n```').hasProtocol);
  let tools=0,requests=0;const outbound=[];
  ShellSkills.list=async()=>{tools++;return '[]';};
  ShellHost.stream=(id,messages,cb)=>{outbound.push(messages);const n=++requests;queueMicrotask(()=>{
    const delta=n===1?{content:'<tool_step>继续核对技能。</tool_step>',tool_calls:[{index:0,id:'native-real-webview',type:'function',function:{name:'skill_list',arguments:'{}'}}]}:n===2?{content:block('skill_list')+'\n'+block('skill_list')}:n===3?{content:'<tool_step>汇总真实返回的结果。</tool_step>'}:{content:'<final_answer>已完成当前用户任务。</final_answer>'};
    cb({type:'data',text:'data: '+JSON.stringify({choices:[{delta,finish_reason:delta.tool_calls?'tool_calls':'stop'}]})+'\n\n'});cb({type:'end'});
  });};
  const message={message_id:22,fragments:[]};
  await ShellToolsAgent.apiTurn({session:'isolated-probe',message,decoder:{text:'<tool_step>开始核对。</tool_step>'+block('skill_list'),tools:[]},messages:[{role:'user',content:'当前用户任务'}],conversation:'isolated|probe',save:async()=>{},origin:{message_id:21,content:'当前用户任务',attachment_ids:[]}});
  check('four executed tools',tools===4);check('four continuation requests',requests===4);check('three progress steps',message.shell_tools.steps.length===3);
  check('final phase complete',message.shell_tools.phase==='done');check('only final body',ShellProtocol.messageText(message)==='已完成当前用户任务。');
  check('tool result context retained',message.tool_exchange.filter(m=>m.role==='tool').length===4);
  check('origin anchored',outbound.every(rows=>rows.at(-1).content.includes('target_user_message')));
  ShellToolsAgent.openPanel(message.shell_tools);
  const panel=document.getElementById('shell-tool-panel');check('progress visible in real DOM',panel.textContent.includes('汇总真实返回的结果。'));
  check('final visible in real DOM',panel.textContent.includes('已完成当前用户任务。'));panel.remove();
  Probe.finish(JSON.stringify({ok:true,checks,tools,requests,final:message.shell_tools.final}));
})().catch(error=>Probe.finish(JSON.stringify({ok:false,error:error.stack||String(error)})));
