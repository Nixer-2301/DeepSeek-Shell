const assert = require('assert');
const P = require('../stable-src-1.1.9/assets/protocol.js');

function stream(decoder, chunks) {
  for (const chunk of chunks) decoder.feed(chunk);
  decoder.end();
  return decoder;
}

function testApiFormats() {
  let snapshots = 0;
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

function testSessionsAndSnapshots() {
  const sessions = new P.Sessions({schema: 1, counter: 0, sessions: {}});
  const session = sessions.create('api');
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
  let uploaded = 0, sentIds;
  const prepared = await preinjection.prepare('s1', original, {
    resolve: async () => ({content: '提示词'}),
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
}

testApiFormats();
testSseBoundaries();
testSessionsAndSnapshots();
testThreeFileInitialization().then(() =>
  console.log('protocol: API formats, sessions, and three-file initialization passed')
).catch(error => { console.error(error); process.exitCode = 1; });
