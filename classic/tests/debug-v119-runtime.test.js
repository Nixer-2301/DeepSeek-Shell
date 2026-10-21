const fs = require('fs');
const http = require('http');
const P = require('../stable-src-1.1.9/assets/protocol.js');
const session = process.env.DEBUG_SESSION_ID;
function log(msg, data, hypothesisId) {
  if (!session) return;
  const body = JSON.stringify({sessionId: session, msg, data, hypothesisId, loc: 'tests/debug-v119-runtime.test.js'});
  const request = http.request({hostname:'localhost', port:8787, path:'/log', method:'POST', headers:{'Content-Type':'application/json','Content-Length':Buffer.byteLength(body)}}, res => res.resume());
  request.on('error', () => {}); request.end(body);
}
const longText='四人设定：'+('角色动作、关系、服装、性格与剧情约束。'.repeat(1200));
const sessions = new P.Sessions({schema:1,counter:0,sessions:{}});
const s=sessions.create('api','提示词');
let run;
try {
  run=sessions.begin(s.id,'api',longText,null,'提示词',[]);
  const context=sessions.context(run);
  log('long prompt accepted', {chars:longText.length, jsonBytes:Buffer.byteLength(JSON.stringify(context)), messages:context.length}, 'H1');
} catch (error) { log('long prompt rejected', {chars:longText.length,error:String(error)}, 'H1'); throw error; }
const scope='https://api.deepseek.com\ndeepseek-chat\nkey-placeholder';
const crypto=require('crypto'); const hash=crypto.createHash('sha256').update(scope).digest('hex');
log('scope length and backup-key shape', {scopeHashLength:hash.length, expectedBackupKey:'api-sessions-'+hash}, 'H2');
if (hash.length !== 64) throw new Error('scope hash length regression');
const revisions=P.withdrawnText([{text:'第一版原文',reasoning:''},{text:'第二版原文',reasoning:'思考段'}]);
log('withdrawn attachment formatter', {chars:revisions.length,hasFirst:revisions.includes('第一版原文'),hasSecond:revisions.includes('第二版原文')}, 'H3');
if (!revisions.includes('第一版原文')||!revisions.includes('第二版原文')) throw new Error('withdrawn formatter regression');
console.log('debug-v119-runtime: hypotheses logged');
