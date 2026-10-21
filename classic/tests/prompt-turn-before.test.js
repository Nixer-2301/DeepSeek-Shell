const fs=require('fs'),vm=require('vm'),assert=require('assert');
async function log(h,msg,data){await fetch('http://localhost:8787/log',{method:'POST',body:JSON.stringify({sessionId:'shell-prompts-transient-stream-567612',hypothesisId:h,msg,data:{runId:'before',...data}})});}
(async()=>{
 const values=new Map(),storage={getItem:k=>values.get(k)||null,setItem:(k,v)=>values.set(k,v),removeItem:k=>values.delete(k)};
 let messages,callback,body;
 const window={ShellHost:{notice(){},stream:(c,m,e)=>{messages=m;callback=e;}},fetch:async(i,o)=>{body=JSON.parse(o.body);return new Response('event: finish\ndata: {}\n\n');}};
 const context={window,localStorage:storage,sessionStorage:storage,location:{origin:'https://chat.deepseek.com'},Request,Response,setInterval:()=>1,clearInterval(){}};
 const apk=process.env.BASELINE_APK;
 if(!apk)throw Error('Set BASELINE_APK to the unmodified repair2 APK for before evidence.');
 const source=require('child_process').execFileSync('tar',['-xOf',apk,'assets/oneshot-prompt.js'],{encoding:'utf8',maxBuffer:4e6});
 vm.runInNewContext(source,context);
 window.__shellArmOneShot();window.ShellHost.stream('seed-1',[],()=>{});callback({type:'end'});
 await log('H2','initialization-consumes-one-shot',{armedAfterSeed:window.__shellOneShotPrompt.armed(),seedReceivedExtraSystem:messages.length===1});
 assert.equal(window.__shellOneShotPrompt.armed(),false);
 window.__shellArmOneShot();await window.fetch('/api/v0/chat/completion',{body:JSON.stringify({prompt:'fixture user text'})});
 await log('H2','official-user-body-mutated',{userBodyUnchanged:body.prompt==='fixture user text',attachments:body.ref_file_ids?.length||0});
 assert.notEqual(body.prompt,'fixture user text');
 console.log('Before: seed consumed reservation; official prompt was prefixed in user text.');
})().catch(e=>{console.error(e);process.exitCode=1;});
