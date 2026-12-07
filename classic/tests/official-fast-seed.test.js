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
  const locked=environment(true);
  locked.config.promptEnabled=true;
  locked.config.data.prompts['fixture-account|fixture']='archived prompt must stay paused';
  let promptsPaused=true,toolCatalogReads=0,turns=0;
  const timings=[];
  locked.host.officialLatencyObservation=samples=>timings.push(...samples);
  locked.host.featureState=async()=>({memoryEnabled:false,healthToolsPaused:true,healthPromptsPaused:promptsPaused});
  locked.window.ShellSkills={prompt:()=>{toolCatalogReads++;throw Error('tool catalog must stay paused');}};
  locked.window.ShellToolsAgent={setView(){},record(){turns++;throw Error('tool turn must stay paused');}};
  await locked.send('强预警时仍可发送普通消息');
  const plain=locked.calls.find(call=>call.call==='official');
  assert.equal(plain.body.prompt,'强预警时仍可发送普通消息');
  assert.equal(plain.body.ref_file_ids.length,0);
  assert.equal(locked.uploads.length,0);
  assert.equal(toolCatalogReads,0);
  assert.equal(turns,0);
  assert.equal(timings.length,1);
  assert(Number.isInteger(timings[0])&&timings[0]>0);

  promptsPaused=false;
  await locked.send('仅恢复提示词');
  const promptOnly=locked.calls.filter(call=>call.call==='official').at(-1);
  assert.equal(promptOnly.body.prompt,'仅恢复提示词');
  assert.deepEqual(promptOnly.body.ref_file_ids.map(id=>locked.files.get(id)?.file_name),['Shell-预注入模板.txt']);
  assert.equal(toolCatalogReads,0);
  console.log('official fast seed: single completion, original message and all setup attachments preserved');
}

main().catch(error=>{console.error(error);process.exitCode=1;});
