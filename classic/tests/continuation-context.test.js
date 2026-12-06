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
console.log('continuation context: current branch only, no reasoning, UTF-8 offsets and four limits passed');
