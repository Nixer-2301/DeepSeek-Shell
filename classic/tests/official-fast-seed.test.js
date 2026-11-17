const assert=require('node:assert/strict');
const {environment}=require('./prompt-turn-runtime.test.js');

async function main(){
  const app=environment(true);
  app.config.promptEnabled=true;
  app.config.allowLocalPresets=true;

  await app.send('保留的原始用户问题');

  const requests=app.calls.filter(call=>call.call==='official');
  assert.equal(requests.length,1,`official first turn should make one completion request: ${JSON.stringify(requests.map(call=>call.body.prompt))}`);
  assert.equal(requests[0].body.prompt,'保留的原始用户问题');
  assert.equal(requests[0].body.parent_message_id,null);
  assert.equal(requests[0].body.ref_file_ids.length,3);
  assert.deepEqual(
    requests[0].body.ref_file_ids.map(id=>app.files.get(id)?.file_name),
    ['Shell-预注入模板.txt','Shell-命令说明.txt','记忆.txt'],
  );
  assert.equal(app.calls.some(call=>call.call==='official'&&call.body.prompt.includes('本轮只需简短确认')),false);

  const record=Object.values(app.saved.preinjections)[0];
  assert.equal(record.phase,'done');
  assert.equal(record.identity.prompt,'保留的原始用户问题');
  assert.equal(record.userRequestId,3);
  assert.equal(record.userResponseId,4);
  console.log('official fast seed: single completion, original message and all setup attachments preserved');
}

main().catch(error=>{console.error(error);process.exitCode=1;});
