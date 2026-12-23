const assert=require('node:assert/strict');
const P=require('../stable-src-1.1.9/assets/protocol');
const msg=(id,parent,role,fragments,status='FINISHED')=>({message_id:id,parent_id:parent,role,fragments,status});
const rows=[
  msg(1,null,'USER',[P.fragment('REQUEST','问题')]),
  msg(2,1,'ASSISTANT',[P.fragment('THINK','私有过程'),P.fragment('RESPONSE','旧分支')]),
  msg(3,1,'ASSISTANT',[P.fragment('THINK','私有过程'),P.fragment('RESPONSE','当前分支')]),
  msg(4,3,'USER',[P.fragment('REQUEST','续问')]),
  msg(5,4,'ASSISTANT',[P.fragment('TEMPLATE_RESPONSE','额度用尽')],'FAILED')
];
assert.deepEqual(P.continuationContext(rows,5),[
  {role:'user',content:'问题'},{role:'assistant',content:'当前分支'},{role:'user',content:'续问'}
]);
assert.throws(()=>P.continuationContext([msg(1,1,'USER',[])],1),/无法确认当前对话记录.*从对话列表重新打开原对话/);
assert.throws(()=>P.continuationContext(rows,6),/无法确认当前对话记录.*从对话列表重新打开原对话/);
const source='汉字😀x'.repeat(20000);
for(const limit of [50000,30000,20000,10000]){
  let rest=source,result='';
  while(rest){
    const end=P.continuationChunkEnd(rest,limit),part=rest.slice(0,end);
    assert(end>0&&Buffer.byteLength(part)<=limit);
    assert(!/[\uD800-\uDBFF]$/.test(part));
    result+=part;rest=rest.slice(end);
  }
  assert.equal(result,source);
}
// The first prompt, current user task and subsequent synthetic tool responses
// form a single mandatory group. Older turns can only be dropped as a whole.
const policy={role:'system',content:'policy'},task={role:'user',content:'latest',shell_attachments:['fixture']};
const tail=[task,{role:'assistant',content:'tool'},{role:'user',content:'result'}];
const old=[{role:'user',content:'older'},{role:'assistant',content:'中文😀/"\n'.repeat(170000)}];
const recent=[{role:'user',content:'earlier'},{role:'assistant',content:'earlier answer'}];
const oversized=[policy,...old,...recent,...tail];
const kept=P.continuationWindow(oversized,5);
assert.deepEqual(kept,[policy,...recent,...tail]);
assert.equal(oversized.length,8);
assert(Buffer.byteLength(JSON.stringify(kept).replaceAll('/','\\/'))<=2*1024*1024);
const long=Array.from({length:12000},(_,i)=>({role:i%2?'assistant':'user',content:'x'+i}));
const bounded=P.continuationWindow([policy,...long,task]);
assert.equal(bounded.length,10000);
assert.equal(bounded[1].role,'user');assert.equal(bounded.at(-1),task);
assert.throws(()=>P.continuationWindow([policy,task,{role:'user',content:'/'.repeat(1100000)}],1),/上限/);
assert.throws(()=>P.continuationWindow([{role:'user',content:'汉'.repeat(710000)}]),/上限/);
assert.equal(P.continuationWindow(tail,0),tail);
console.log('continuation context: current branch only, no reasoning, UTF-8 offsets and four limits passed');
