const assert=require('node:assert/strict');
const {setTimeout:delay}=require('node:timers/promises');
const P=require('../stable-src-1.1.9/assets/protocol.js');
const {environment}=require('./prompt-turn-runtime.test.js');
const origin='https://chat.deepseek.com';
const current='/api/v0/users/current',settings='/api/v0/users/settings';
const json=(body,status=200)=>new Response(JSON.stringify(body),{status,headers:{'Content-Type':'application/json'}});

(async()=>{
  const events=[],requests=[];
  let answer=P.envelope({user:{id:'fixture-private-account',email:'private@example.test'}});
  let currentStatus=200,training=true,deliverLate,deliverLateSettings,reply;
  const env=environment(true,{fetch:async(input,init)=>{
    const url=new URL(input instanceof Request?input.url:input,origin);
    requests.push([url.pathname,init?.method||'GET']);
    if(url.pathname===settings){
      if(training==='defer')return new Promise(resolve=>{deliverLateSettings=resolve;});
      return json(P.envelope({training_allowed:training}));
    }
    if(url.pathname===current){
      if(answer==='defer')return new Promise(resolve=>{deliverLate=resolve;});
      return json(answer,currentStatus);
    }
    if(url.pathname==='/api/v0/chat/completion')return reply;
    return null;
  }});
  env.host.officialHealthObservation=(kind,key)=>events.push({kind,key});
  const auth={authorization:'fixture-private-header'};
  const get=(path,authenticated=true)=>env.window.fetch(origin+path,{headers:authenticated?auth:{}});
  const xhr=(path,authenticated)=>new Promise((resolve,reject)=>{
    const request=new env.window.XMLHttpRequest();
    request.open('GET',origin+path);
    if(authenticated)request.setRequestHeader('authorization',auth.authorization);
    request.onload=()=>resolve(JSON.parse(request.responseText));
    request.onerror=()=>reject(Error('XHR fixture failed'));
    request.send();
  });
  async function waitFor(count){
    for(let i=0;i<50&&events.length<count;i++)await delay(10);
    assert.equal(events.length,count);
  }

  await get(current);
  await waitFor(1);
  const account=events[0].key;
  assert.match(account,/^[a-f0-9]{64}$/);
  assert.equal(events[0].kind,'signed-in');
  await get(settings);
  await waitFor(2);
  training='defer';
  const lateSettings=get(settings);
  training=false;
  assert.equal((await (await get(settings)).json()).data.biz_data.training_allowed,false);
  await waitFor(3);
  deliverLateSettings(json(P.envelope({training_allowed:true})));
  assert.equal((await (await lateSettings).json()).data.biz_data.training_allowed,true);
  await delay(40);
  assert.equal(events.length,3,'a settings response older than the last accepted read must not replace it');

  answer={code:40002};
  await get(current);
  answer={code:40003};
  currentStatus=429;
  await get(current);
  await delay(40);
  assert.equal(events.length,3);
  currentStatus=200;
  assert.equal((await (await get(current,false)).json()).code,40003);
  await delay(40);
  assert.equal(events.length,3,'a guest Fetch is not evidence of session expiry');
  await get(current);
  await waitFor(4);

  answer='defer';
  const late=get(current);
  await delay(1);
  answer=P.envelope({user:{id:'second-fixture-account',chat:{is_muted:true}}});
  await get(current);
  await waitFor(5);
  deliverLate(json({code:40003}));
  await late;
  await delay(40);
  assert.deepEqual(events.map(e=>e.kind),['signed-in','training-on','training-off','expired','restricted']);
  assert.equal(events[3].key,account);
  assert.notEqual(events[4].key,account);
  assert(requests.every(([,method])=>method==='GET'));
  assert(!JSON.stringify(events).includes('private'));
  reply=json({code:'quota_exhausted'},429);
  assert.equal(JSON.parse(await env.send('fixture message',2)).code,'quota_exhausted');
  await waitFor(6);
  assert.deepEqual(events[5],{kind:'quota',key:events[4].key});

  reply=new Response(P.frame('ready',{request_message_id:3,response_message_id:4})+
    P.frame('delta',{v:{response:{status:'CONTENT_FILTERED',fragments:[]}}})+
    P.frame('finish',{finish_reason:'content_filter'}),{headers:{'Content-Type':'text/event-stream'}});
  await env.send('fixture message',2);
  await waitFor(7);
  assert.deepEqual(events[6],{kind:'moderation',key:events[4].key});

  training=true;
  assert.equal((await xhr(settings,true)).data.biz_data.training_allowed,true);
  await waitFor(8);
  assert.deepEqual(events[7],{kind:'training-on',key:events[4].key});
  answer={code:40003};
  assert.equal((await xhr(current,false)).code,40003);
  await delay(40);
  assert.equal(events.length,8,'a guest XHR is not evidence of session expiry');
  assert.equal((await xhr(current,true)).code,40003);
  await waitFor(9);
  assert.deepEqual(events[8],{kind:'expired',key:events[4].key});
  answer=P.envelope({user:{id:'second-fixture-account'}});
  await get(current);
  await waitFor(10);
  env.config.retention=true;
  const retainedReply=()=>new Response(
    P.frame('ready',{request_message_id:3,response_message_id:4})+
    P.frame('delta',{v:{response:{status:'WIP',fragments:P.fragments('原始正文')}}})+
    P.frame('delta',{p:'response/fragments',o:'SET',v:P.fragments('第一次替换')})+
    P.frame('delta',{p:'response/fragments',o:'SET',v:P.fragments('第二次替换')})+
    P.frame('finish',{}),{headers:{'Content-Type':'text/event-stream'}});
  reply=retainedReply();
  await env.send('保留测试',2);
  await waitFor(11);
  assert.deepEqual(events[10],{kind:'retention',key:events[4].key});
  reply=retainedReply();
  await env.send('同一条回复重放不重复扣分',2);
  await delay(40);
  assert.equal(events.length,11);

  console.log('Official account health: passive settings, login, quota and moderation observations passed');

  // Same-origin training control: dynamic runtime headers, fallback to userToken, no hardcoded device id, disable + verify.
  {
    const ctrlEvents = [], ctrlCalls = [];
    let trainingAllowed = true, updateStatus = 200, updateCode = 0, currentAccount = 'acct-a';
    const ctrlEnv = environment(true, {fetch: async (input, init) => {
      const url = new URL(input instanceof Request ? input.url : input, origin);
      const headers = new Headers(init?.headers || (input instanceof Request ? input.headers : {}));
      const bodyText = init?.body ? String(init.body) : '';
      ctrlCalls.push({path: url.pathname, method: init?.method || 'GET', headers, body: bodyText});
      if (url.pathname === current) {
        return json(P.envelope({user: {id: currentAccount}}));
      }
      if (url.pathname === settings) {
        return json(P.envelope({training_allowed: trainingAllowed}));
      }
      if (url.pathname === '/api/v0/users/update_settings') {
        if (updateStatus !== 200) return json({code: 429}, updateStatus);
        if (updateCode !== 0) return json({code: updateCode, data: {biz_code: updateCode}});
        const parsed = JSON.parse(bodyText);
        assert.equal(headers.get('content-type'), 'application/json');
        trainingAllowed = parsed.training_allowed;
        return json(P.envelope(null));
      }
      return null;
    }});
    ctrlEnv.host.officialHealthObservation = (kind, key) => ctrlEvents.push({kind, key});

    // Fallback: no captured page headers yet, uses localStorage userToken and sends NO hardcoded x-device-id/x-app-version.
    ctrlEnv.window.localStorage.setItem('userToken', JSON.stringify({value: 'tok-account-a'}));
    const firstRead = await ctrlEnv.window.__shellOfficialTrainingControl({action: 'read'});
    assert.deepEqual({...firstRead}, {state: 'ok', training: 'on'});
    assert.equal(ctrlCalls.length, 2); // current + settings
    assert.equal(ctrlCalls[0].headers.get('authorization'), 'Bearer tok-account-a');
    assert.equal(ctrlCalls[0].headers.get('x-device-id'), null);
    assert.equal(ctrlCalls[0].headers.get('x-app-version'), null);
    assert.equal(ctrlCalls[1].path, settings);
    assert.equal(ctrlCalls[1].method, 'GET');

    // Now simulate a real page request carrying dynamic runtime x-* headers for this account.
    await ctrlEnv.window.fetch(origin + current, {headers: {
      authorization: 'Bearer tok-account-a',
      'x-client-platform': 'web',
      'x-app-version': '2026-dynamic',
      'x-device-id': 'runtime-dev-a',
      'x-ignored-header': 'nope'
    }});
    ctrlCalls.length = 0;

    // Disable action: POST update_settings + GET settings verification, carrying only dynamic captured headers.
    const disabled = await ctrlEnv.window.__shellOfficialTrainingControl({action: 'disable'});
    assert.deepEqual({...disabled}, {state: 'ok', training: 'off'});
    assert.equal(ctrlCalls.length, 2);
    assert.equal(ctrlCalls[0].path, '/api/v0/users/update_settings');
    assert.equal(ctrlCalls[0].method, 'POST');
    assert.equal(ctrlCalls[0].body, JSON.stringify({training_allowed: false}));
    assert.equal(ctrlCalls[0].headers.get('authorization'), 'Bearer tok-account-a');
    assert.equal(ctrlCalls[0].headers.get('x-client-platform'), 'web');
    assert.equal(ctrlCalls[0].headers.get('x-app-version'), '2026-dynamic');
    assert.equal(ctrlCalls[0].headers.get('x-device-id'), 'runtime-dev-a');
    assert.equal(ctrlCalls[0].headers.get('x-ignored-header'), null);
    assert.equal(ctrlCalls[1].path, settings);
    assert.equal(ctrlCalls[1].method, 'GET');

    // Account switches (localStorage userToken changes): must NOT reuse account A's x-device-id!
    ctrlEnv.window.localStorage.setItem('userToken', JSON.stringify({value: 'tok-account-b'}));
    ctrlCalls.length = 0;
    const secondRead = await ctrlEnv.window.__shellOfficialTrainingControl({action: 'read'});
    assert.deepEqual({...secondRead}, {state: 'ok', training: 'off'});
    assert.equal(ctrlCalls.length, 1);
    assert.equal(ctrlCalls[0].headers.get('authorization'), 'Bearer tok-account-b');
    assert.equal(ctrlCalls[0].headers.get('x-device-id'), null);
    assert.equal(ctrlCalls[0].headers.get('x-app-version'), null);

    // Rate-limited write fails cleanly without retry.
    trainingAllowed = true;
    updateStatus = 429;
    ctrlCalls.length = 0;
    const limited = await ctrlEnv.window.__shellOfficialTrainingControl({action: 'disable'});
    assert.deepEqual({...limited}, {state: 'rate-limited'});
    assert.equal(ctrlCalls.length, 1);

    // Invalid action rejected with zero network traffic.
    ctrlCalls.length = 0;
    const bad = await ctrlEnv.window.__shellOfficialTrainingControl({action: 'enable'});
    assert.deepEqual({...bad}, {state: 'invalid'});
    assert.equal(ctrlCalls.length, 0);

    // No credentials -> not-logged-in with zero network traffic.
    ctrlEnv.window.localStorage.removeItem('userToken');
    updateStatus = 200;
    // Trigger expired to clear captured headers
    await ctrlEnv.window.fetch(origin + current, {headers: {authorization: 'Bearer tok-account-a'}});
    // Use fresh env without token to assert clean not-logged-in
    const guestEnv = environment(true, {fetch: async () => { throw new Error('must not fetch'); }});
    const guestRes = await guestEnv.window.__shellOfficialTrainingControl({action: 'read'});
    assert.deepEqual({...guestRes}, {state: 'not-logged-in'});
    console.log('Official account health: dynamic training read/disable control passed');
  }
})().catch(error=>{console.error(error);process.exitCode=1;});
