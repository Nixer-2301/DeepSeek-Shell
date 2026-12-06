const assert = require('assert');
const P = require('../stable-src-1.1.9/assets/protocol.js');

function stream(decoder, chunks) {
  for (const chunk of chunks) decoder.feed(chunk);
  decoder.end();
  return decoder;
}

function testApiFormats() {
  let snapshots = 0;
  assert.throws(()=>new P.ApiDecoder(()=>{}).end(),/回复传输中断.*先查看.*决定是否重试/);
  const chat = stream(new P.ApiDecoder(() => snapshots++), [
    'data: {"choices":[{"delta":{"content":"hel"}}]}\n\n',
    'data: {"choices":[{"delta":{"content":"lo","reasoning_content":"r"},"finish_reason":"stop"}]}\n\n',
  ]);
  assert.strictEqual(chat.text, 'hello');
  assert.strictEqual(chat.reasoning, 'r');
  assert.strictEqual(chat.finished, true);
  assert.ok(snapshots >= 2);

  const responses = stream(new P.ApiDecoder(() => {}), [
    'event: response.output_text.delta\ndata: {"type":"response.output_text.delta","delta":"one"}\n\n',
    'event: response.output_text.delta\ndata: {"type":"response.output_text.delta","delta":"two"}\n\n',
    'event: response.completed\ndata: {"type":"response.completed","response":{"usage":{"input_tokens":12,"output_tokens":3,"total_tokens":15}}}\n\n',
  ]);
  assert.strictEqual(responses.text, 'onetwo');
  assert.strictEqual(responses.usage.prompt_tokens, 12);
  assert.strictEqual(responses.finished, true);

  const anthropic = stream(new P.ApiDecoder(() => {}), [
    'event: message_start\ndata: {"type":"message_start","message":{"usage":{"input_tokens":9}}}\n\n',
    'event: content_block_delta\ndata: {"type":"content_block_delta","delta":{"type":"text_delta","text":"ok"}}\n\n',
    'event: message_delta\ndata: {"type":"message_delta","usage":{"output_tokens":4},"delta":{"stop_reason":"end_turn"}}\n\n',
    'event: message_stop\ndata: {"type":"message_stop"}\n\n',
  ]);
  assert.strictEqual(anthropic.text, 'ok');
  assert.strictEqual(anthropic.usage.prompt_tokens, 9);
  assert.strictEqual(anthropic.usage.completion_tokens, 4);
  assert.strictEqual(anthropic.finished, true);
}

function testSseBoundaries() {
  const events = [];
  const reader = new P.SseReader(event => events.push(event));
  reader.feed('event: response.output_text.delta\r\ndata: {"delta":"a"}\r');
  reader.feed('\ndata: {"delta":"b"}\r\n\r\n');
  assert.strictEqual(events.length, 1);
  assert.strictEqual(events[0].event, 'response.output_text.delta');
  assert.strictEqual(events[0].data, '{"delta":"a"}\n{"delta":"b"}');
}

function testSingleReplyPreservesBody(){
  for(const text of ['文章第一段。\n\n文章第二段。','第一段\n\n---\n\n第二段','```html\n<reply>literal</reply>\n```','<reply>你好。</reply>\n<reply>再见。</reply>','<reply>未闭合的普通文本']){
    assert.strictEqual(P.ToolProtocol.display(text),text);
    assert.strictEqual(P.ToolProtocol.visible(text),text);
  }
  assert.strictEqual(P.ToolProtocol.display('<tool_step>查询</tool_step><final_answer>完成\n\n第二段</final_answer>'),'完成\n\n第二段');
  assert.strictEqual(P.ReplyProtocol,undefined);
  assert(!P.ToolProtocol.instructions.includes('<reply>'));
}

function testSessionsAndSnapshots() {
  const sessions = new P.Sessions({schema: 1, counter: 0, sessions: {}});
  const session = sessions.create('api');
  const manyAttachments=Array.from({length:1601},(_,i)=>`${String(i).padStart(8,'0')}-0000-4000-8000-${String(i).padStart(12,'0')}`);
  assert.equal(P.assertAttachmentCapacity(manyAttachments),1601);
  assert.equal(P.assertAttachmentCapacity(manyAttachments,2),1603);
  assert.throws(()=>P.assertAttachmentCapacity({},1),/附件引用无效/);
  assert.throws(()=>P.assertAttachmentCapacity([],NaN),/附件数量无效/);
  assert.throws(()=>P.assertAttachmentCapacity([],-1),/附件数量无效/);
  const attached=sessions.begin(session.id,'api','attachment boundary',null,'',manyAttachments);
  assert.strictEqual(attached.session.messages.at(-2).ref_file_ids.length,1601);
  attached.answer.status='FINISHED';
  const extra=sessions.begin(session.id,'api','more attachments',attached.assistantId,'',manyAttachments.concat('00001602-0000-4000-8000-000000001602'));extra.answer.status='FINISHED';
  assert.equal(extra.session.messages.at(-2).ref_file_ids.length,1602);
  const first = sessions.begin(session.id, 'api', 'first', null, 'system', []);
  first.answer.status = 'FINISHED';
  const second = sessions.begin(session.id, 'api', 'second', first.assistantId, '', []);
  assert.throws(() => sessions.context({session, userId: 999}), /会话历史不完整/);
  second.answer.status = 'FINISHED';
  const encoder = new P.SnapshotEncoder();
  assert.deepStrictEqual(encoder.patches({text: 'a', reasoning: ''}), [{p: 'response/fragments/0/content', o: 'APPEND', v: 'a'}]);
  assert.deepStrictEqual(encoder.patches({text: 'ab', reasoning: ''}), [{p: 'response/fragments/0/content', o: 'APPEND', v: 'b'}]);
  assert.ok(new P.Retention().accept({text: 'a', reasoning: ''}, true));
}

async function testThreeFileInitialization() {
  const journal = {};
  const preinjection = new P.Preinjection(journal, async () => {});
  const original = {chat_session_id: 's1', parent_message_id: null, prompt: '用户消息', ref_file_ids: []};
  let uploaded = 0, sentIds, authorizeCalls = 0;
  const prepared = await preinjection.prepare('s1', original, {
    resolve: async () => ({content: '提示词'}),
    authorize: async () => { authorizeCalls++; },
    upload: async () => ({id: 'prompt-file'}),
    extraFiles: () => [
      {name: 'Shell-命令说明.txt', content: '命令'},
      {name: '记忆.txt', content: '记忆', revision: 3},
    ],
    requiredFiles: P.seedFilenames.slice(1),
    uploadExtra: async () => ({id: 'extra-' + (++uploaded)}),
    seed: async (file, template, signal, headers, onReady, files) => {
      sentIds = files.map(item => item.id);
      await onReady({requestId: 1, parent: 2});
      return {requestId: 1, parent: 2};
    },
  });
  assert.deepStrictEqual(sentIds, ['prompt-file', 'extra-1', 'extra-2']);
  assert.strictEqual(authorizeCalls, 1, 'one pre-injection only authorizes once');
  assert.strictEqual(prepared.record.memoryRevision, 3);
  assert.strictEqual(prepared.request.prompt, original.prompt);
  const history = [
    {role: 'USER', message_id: 1, parent_id: null, ref_file_ids: sentIds,
      fragments: [{type: 'REQUEST', content: P.seedInstruction}]},
    {role: 'ASSISTANT', message_id: 2, parent_id: 1, status: 'FINISHED',
      fragments: [{type: 'RESPONSE', content: '已阅读'}]},
  ];
  assert.strictEqual(P.initializationReceipt(history, prepared.record).complete, true);
  assert.strictEqual(P.projectInitialization(history, prepared.record).length, 0);

  const missing = new P.Preinjection({}, async () => {});
  await assert.rejects(() => missing.prepare('s2', {...original, chat_session_id: 's2'}, {
    resolve: async () => ({content: '提示词'}),
    upload: async () => ({id: 'only-prompt'}),
    extraFiles: () => [],
    requiredFiles: P.seedFilenames.slice(1),
    uploadExtra: async () => ({id: 'unexpected'}),
    seed: async () => { throw Error('incomplete settings must never be sent'); },
  }), /SKILL 命令说明或记忆文件未就绪/);

  const many=Array.from({length:1601},(_,i)=>`${String(i).padStart(8,'0')}-0000-4000-8000-${String(i).padStart(12,'0')}`),sent=[];
  const large=await new P.Preinjection({},async()=>{}).prepare('s3',{...original,chat_session_id:'s3',ref_file_ids:many},{
    resolve:async()=>({content:'提示词'}),upload:async()=>({id:'prompt'}),extraFiles:()=>[],
    seed:async(file,template,signal,headers,onReady,files)=>{sent.push(...files);await onReady({requestId:1,parent:2});return {requestId:1,parent:2};},
  });
  assert.equal(large.request.ref_file_ids.length,1601);
  assert.equal(sent.length,1,'existing message attachments remain references and are not duplicated into the seed upload');
}

async function testFastInitialization() {
  const journal = {}, preinjection = new P.Preinjection(journal, async () => {});
  let seedCalls = 0;
  const result = await preinjection.prepare('fast', {chat_session_id:'fast',parent_message_id:null,prompt:'用户问题',ref_file_ids:[]}, {
    fastSeed:true, resolve:async()=>({content:'AI 人设正文'}), authorize:async()=>{}, upload:async()=>({id:'prompt-file'}),
    extraFiles:()=>[{name:'Shell-命令说明.txt',content:'命令'},{name:'记忆.txt',content:'记忆'}],
    requiredFiles:P.seedFilenames.slice(1), uploadExtra:async extra=>({id:extra.name}), seed:async()=>{seedCalls++;}
  });
  assert.equal(seedCalls,0,'fast API initialization must not issue a confirmation model request');
  assert.equal(result.fast,true);assert.equal(result.request.parent_message_id,null);
  assert.deepEqual(result.request.ref_file_ids,['prompt-file','Shell-命令说明.txt','记忆.txt']);
  assert.equal(result.record.phase,'ready');
}

testApiFormats();
testSseBoundaries();
testSingleReplyPreservesBody();
testSessionsAndSnapshots();
testThreeFileInitialization().then(testFastInitialization).then(() =>
  console.log('protocol: API formats, sessions, and three-file initialization passed')
).catch(error => { console.error(error); process.exitCode = 1; });
