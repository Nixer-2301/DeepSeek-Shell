const assert = require('assert');
const P = require('../stable-src-1.1.9/assets/protocol.js');

const oldScope = 'a'.repeat(64);
const newScope = 'b'.repeat(64);
const sessions = new P.Sessions({schema: 1, counter: 0, sessions: {}});
const old = sessions.create(oldScope);
const run = sessions.begin(old.id, oldScope, '超过一万字的人设仍应保留在旧会话', null, '', []);
run.answer.status = 'FINISHED';
assert.strictEqual(sessions.list(newScope).length, 1, 'API scope change must not hide local sessions');
const continued = sessions.begin(old.id, newScope, '后续消息', run.assistantId, '', []);
assert.strictEqual(continued.session.id, old.id);
assert.ok(sessions.context(continued).some(item => item.content.includes('超过一万字')));
assert.strictEqual(sessions.list('official').length, 0, 'official scope must not mix API sessions');
console.log('connection migration: SHA-256 API sessions remain visible after settings changes');
