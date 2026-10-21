const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const P=require('../stable-src-1.1.9/assets/protocol.js'),{environment}=require('./prompt-turn-runtime.test.js');
const emit=(callback,data)=>callback({type:'data',text:'data: '+JSON.stringify(data)+'\n\n'});
const finish=cb=>{emit(cb,{choices:[{delta:{},finish_reason:'stop'}]});cb({type:'end'});};
async function flow(fail=false){const a=environment(),executed=[],requests=[];a.window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};
 a.host.localTool=async(name,args,signal,origin)=>{executed.push({name,args,origin});return fail?{ok:false,error:'用户取消，本次未执行'}:{ok:true,value:name==='calculate'?4:Date.now()};};
 a.host.stream=(call,messages,cb)=>{requests.push({call,messages:P.copy(messages)});queueMicrotask(()=>{if(!call.includes('-confirm-')&&requests.length===1){emit(cb,{choices:[{delta:{tool_calls:[{index:0,id:'local-second',function:{name:'get_time_info',arguments:'{}'}}]},finish_reason:'tool_calls'}]});cb({type:'end'});}else{emit(cb,{choices:[{delta:{content:fail?'操作取消，没有执行。':'结果是4，已核对时间。'}}]});finish(cb);}});};
 vm.runInContext(fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/skill-runtime.js'),'utf8'),a.context);
 const message={message_id:22,fragments:[]},request={session:'fixture',message,decoder:{text:'',reasoning:'fixture thinking',tools:[{id:'first',type:'function',function:{name:'calculate',arguments:'{"expression":"2+2"}'}}]},messages:[{role:'user',content:'算一下再核对时间'}],conversation:'api|fixture',save:async()=>{},origin:{message_id:21,content:'算一下再核对时间',attachment_ids:[]}};
 await a.window.ShellToolsAgent.apiTurn(request);assert.equal(message.shell_tools.phase,'done');assert.equal(executed.length,fail?1:2);assert.equal(executed[0].origin,request.origin.content);assert.equal(message.tool_exchange.filter(v=>v.role==='tool').length,fail?1:2);assert.equal(requests.length,fail?1:2);assert.equal(message.shell_tools.final,fail?'操作取消，没有执行。':'结果是4，已核对时间。');
 await a.window.ShellToolsAgent.apiTurn(request);assert.equal(executed.length,fail?1:2,'history must not replay tools');
}
async function main(){assert.equal(P.ToolProtocol.localNames.length,78);assert.equal(new Set(P.ToolProtocol.names).size,P.ToolProtocol.names.length);for(const name of P.ToolProtocol.localNames){const tag='<tool_use>\n'+JSON.stringify({tool:name,arguments:{}})+'\n</tool_use>';assert.equal(P.ToolProtocol.parse(tag).calls[0].function.name,name);assert.equal(P.ToolProtocol.visible(tag),'');assert(!P.ToolProtocol.parse('```\n'+tag+'\n```').hasTool);}
 const native=fs.readFileSync(require.resolve('../stable-module-src/com/local/deepseekshell/LocalToolCatalog.java'),'utf8');const names=[...native.matchAll(/add\("[^"]+","([^"]+)"/g)].map(m=>m[1]).filter(n=>n!=='media_');names.push(...['play','pause','next','previous','stop'].map(x=>'media_'+x));assert.deepEqual(names.sort(),[...P.ToolProtocol.localNames].sort());
 await flow();await flow(true);console.log('local tools: 78 native/tag schemas, dependent native tool rounds, rejection-to-final and no replay passed');}
main().catch(e=>{console.error(e);process.exitCode=1;});
