const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const {environment}=require('./prompt-turn-runtime.test.js');
const asset=name=>fs.readFileSync(require.resolve('../stable-src-1.1.9/assets/'+name),'utf8');
async function delivery(official){
 const e=environment(official);let persona={token:'empty',empty:true,file:{name:'shell-用户人设.md',content:'用户人设已清空'}};
 e.host.promptTurnState=async()=>({baseEnabled:false,baseEveryMessage:false,userPersona:persona});
 const parent=()=>official?4:e.saved?.sessions[e.s.id]?.current_message_id;
 const sent=()=>e.calls.at(-1),ids=()=>official?sent().body.ref_file_ids:sent().messages.at(-1).shell_attachments||[];
 const names=()=>ids().map(id=>e.files.get(id).file_name);
 const hasPersona=()=>official?names().includes('shell-用户人设.md'):
  sent().messages.some(message=>message.role==='system'&&message.content===persona.file.content);
 const assertNoApiPersonaAttachment=()=>{if(!official)assert(!names().includes('shell-用户人设.md'));};
 await e.send('no persona',official?2:null);assert(!hasPersona());
 persona={token:'one',file:{name:'shell-用户人设.md',content:'用户角色第一版'}};
 await e.send('user original',parent());assert(hasPersona());assertNoApiPersonaAttachment();
 assert.equal(official?sent().body.prompt:sent().messages.at(-1).content,'user original');
 await e.send('unchanged',parent());assert.equal(hasPersona(),!official);
 persona={token:'two',file:{name:'shell-用户人设.md',content:'用户角色第二版'}};
 e.result=official?'cancel':'error';await e.send('failed update',parent());
 e.result='end';await e.send('retry',parent());assert(hasPersona(),'failure must not consume updated persona');
 persona={token:'empty',empty:true,file:{name:'shell-用户人设.md',content:'用户人设已清空'}};
 await e.send('clear persona',parent());assert(hasPersona());assertNoApiPersonaAttachment();
 await e.send('already cleared',parent());assert(!hasPersona());
}
async function beauty(){
 let timer,changed=0;const state={userName:'我的名字',assistantName:'助手名',userAvatar:'data:image/jpeg;base64,eA==',assistantAvatar:''};
 const modes=['douyin','wechat','qq','post','dark_sms','ios_sms'];const profiles=Object.fromEntries(modes.map(m=>[m,{}]));
 const window={ShellHost:{informationState:async()=>state},__dscCompanionRuntime:{beautyAvatarUrls:{}},__shellBeauty:{api:{getState:()=>({beautyProfiles:profiles}),setBeautyProfile(m,p){profiles[m]=p;changed++;}}},addEventListener(){}};
 const document={hidden:false,querySelectorAll:()=>[],addEventListener(){}};
 vm.runInNewContext(asset('beauty-information.js'),{window,document,location:new URL('http://localhost/api.html'),URL,setInterval:f=>(timer=f,1),clearInterval(){}});
 await new Promise(r=>setImmediate(r));assert.equal(changed,6);
 assert.equal(profiles.wechat.userName,'我的名字');assert.equal(profiles.wechat.assistantName,'助手名');
 const map=window.__dscCompanionRuntime.beautyAvatarUrls;assert.equal(map['wechat:user'],state.userAvatar);assert(map['wechat:assistant'].startsWith('data:image/svg+xml,'));
 await timer();assert.equal(changed,6,'unchanged profile must not rerender');
 map['wechat:user']='old-async-cache';await timer();assert.equal(map['wechat:user'],state.userAvatar);assert.equal(changed,12);
}
async function officialAvatar(){
 let timer;const state={userName:'',assistantName:'',userAvatar:'',assistantAvatar:''},profiles={wechat:{}};
 const sample=(src,owned=false)=>({src,currentSrc:src,closest:()=>owned?{}:null});
 let avatars=[sample('https://third-party.example/avatar.jpg'),sample('https://deepseek.com.attacker.example/avatar.jpg'),sample('https://cdn.deepseek.com/owned.jpg',true),sample('https://cdn.deepseek.com/account.jpg')];
 const runtime={beautyAvatarUrls:{}},window={ShellHost:{informationState:async()=>state},__dscCompanionRuntime:runtime,__shellBeauty:{api:{getState:()=>({beautyProfiles:profiles}),setBeautyProfile(m,p){profiles[m]=p;}}},addEventListener(){}};
 const document={hidden:false,querySelectorAll:()=>avatars,addEventListener(){}};
 vm.runInNewContext(asset('beauty-information.js'),{window,document,location:new URL('https://chat.deepseek.com/'),URL,setInterval:f=>(timer=f,1),clearInterval(){}});
 await new Promise(r=>setImmediate(r));assert.equal(runtime.beautyAvatarUrls['wechat:user'],'https://cdn.deepseek.com/account.jpg');
 state.userAvatar='data:image/jpeg;base64,custom';await timer();assert.equal(runtime.beautyAvatarUrls['wechat:user'],state.userAvatar,'local avatar takes precedence');
 state.userAvatar='';avatars=[];await timer();assert(runtime.beautyAvatarUrls['wechat:user'].startsWith('data:image/svg+xml,'),'missing official account avatar falls back instead of keeping a stale avatar');
}
(async()=>{await delivery(false);await delivery(true);await beauty();await officialAvatar();console.log('information: API system persona, website attachment, failed retry, names, avatars and async cache recovery passed');})().catch(e=>{console.error(e);process.exitCode=1;});
