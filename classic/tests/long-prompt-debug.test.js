// #region debug
const P = require('../stable-src-1.1.9/assets/protocol.js');
const sessionId = 'shell-long-prompt-debug-859954';
async function debugLog(msg, data, hypothesisId, runId) {
  try {
    await fetch('http://localhost:8787/log', {method: 'POST', body: JSON.stringify({sessionId, msg, data, hypothesisId, runId})});
  } catch (_) {}
}

async function attempt(length, runId) {
  const journal = {};
  const preinjection = new P.Preinjection(journal, async () => {});
  const text = '甲'.repeat(length);
  const original = {chat_session_id: 'long-' + length, parent_message_id: null, prompt: '用户消息', ref_file_ids: []};
  let uploaded = false;
  await debugLog('prepare entry', {length}, 'H2', runId);
  try {
    await preinjection.prepare(original.chat_session_id, original, {
      resolve: async () => {
        await debugLog('resolved', {length: text.length}, 'H2', runId);
        return {content: text};
      },
      upload: async content => {
        uploaded = true;
        await debugLog('upload entered', {length: content.length}, 'H2,H5', runId);
        return {id: 'prompt-file'};
      },
      seed: async () => ({requestId: 1, parent: 2}),
    });
    await debugLog('prepare result', {length, uploaded, storedLength: journal[original.chat_session_id]?.template?.length || 0, outcome: 'ok'}, 'H2,H5', runId);
    return {outcome: 'ok', uploaded};
  } catch (error) {
    await debugLog('prepare result', {length, uploaded, storedLength: journal[original.chat_session_id]?.template?.length || 0, outcome: error.message}, 'H2,H5', runId);
    return {outcome: error.message, uploaded};
  }
}

async function main() {
  const runId = process.argv[2] || 'before';
  for (const length of [5000, 16000, 16001, 50000, 200000, 200001]) {
    const result = await attempt(length, runId);
    process.stdout.write(`${length}: ${result.outcome}, upload=${result.uploaded}\n`);
  }
}
main().catch(error => { console.error(error); process.exitCode = 1; });
// #endregion
