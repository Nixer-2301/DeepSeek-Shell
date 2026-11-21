const assert=require('assert'),fs=require('fs'),path=require('path'),cp=require('child_process'),crypto=require('crypto');
const {environment}=require('./prompt-turn-runtime.test.js');
const root=path.join(__dirname,'../stable-src-1.1.9'),P=require('../stable-src-1.1.9/assets/protocol.js');
const asset=name=>fs.readFileSync(path.join(root,'assets',name),'utf8');
const sha=bytes=>crypto.createHash('sha256').update(bytes).digest('hex').toUpperCase();
async function main(){
 for(const [name,hash]of [
  ['builtin_prompt_armor.md','08A9A25BFC27839C379DC2A6A362703B7F7E0450E2426E8136AAA5108F7C10D6'],
  ['builtin_skills/writing.md','580C4884C99EFA9386A0FD804F0AF12C0CC1B6BEDC80B22B867C65858D6433BD'],
  ['builtin_skills/mored.md','7A4BD21EC8838F4DC5318E491EA30274BD01C9A9A10D0BE1480D91358895BCB5']
 ])assert.equal(sha(fs.readFileSync(path.join(root,'assets',name))),hash,'owner-provided bytes changed: '+name);
 const registry=fs.readFileSync(path.join(root,'../stable-module-src/com/local/deepseekshell/BuiltinPromptResources.java'),'utf8');
 assert(registry.includes('第一代破甲附件+不冷漠附件（txt）'));assert(registry.includes('TITLE="新一代破甲"'));
 for(const name of ['builtin_prompt_writing.md','builtin_prompt_writing_2.md','builtin_prompt_clarity_once.txt'])assert(!fs.existsSync(path.join(root,'assets',name)));
 assert(!fs.existsSync(path.join(root,'../stable-module-src/com/local/deepseekshell/PromptMultiPicker.java')));
 const configSource=fs.readFileSync(path.join(root,'smali/com/local/deepseekshell/MainActivity.smali'),'utf8');
 assert(configSource.includes('BuiltinPromptResources;->mergeCatalog'));assert(configSource.includes('BuiltinPromptResources;->applySelection'));
 assert(!configSource.includes('const-string v3, "\\u9ad8\\u7ea7\\u8bbe\\u7f6e"'));
 for(const website of [false,true]){
  const a=environment(website);a.config.promptEnabled=true;
  const doc=asset('builtin_prompt_armor.md');a.host.resolvePrompt=async()=>({content:doc,source:'server'});
  await a.send('preset fixture');
  if(website){
   const seed=a.calls[0].body.ref_file_ids.map(id=>a.files.get(id));
   assert.deepEqual(seed.map(f=>f.file_name),P.seedFilenames);assert.equal(seed[0].content,doc);
  }else{
   assert.equal(a.calls.length,1);assert.equal(a.uploads.length,0);
   assert(a.calls[0].messages.some(m=>m.role==='system'&&m.content===doc));
  }
  a.config.promptEveryMessage=true;await a.send('next fixture',website?4:a.saved.sessions[a.s.id].current_message_id);
  assert(website?a.uploads.some(f=>f.content===doc):a.calls.at(-1).messages.some(m=>m.role==='system'&&m.content===doc));
 }
 // Website attachments stay byte-for-byte unchanged, while API prompts are system messages.
 for(const website of [false,true]){
  const a=environment(website);a.config.promptEnabled=true;
  const files=[{name:'第一代破甲.txt',content:asset('builtin_prompt_roleplay.txt')},{name:'不冷漠.txt',content:asset('builtin_prompt_cold.txt')}];
  a.host.resolvePrompt=async()=>({content:'fixture pair attachment instructions',source:'server',files});
  await a.send('pair first');assert.equal(a.uploads.length,website?5:0);
  for(const f of files)assert(website?a.uploads.some(item=>item.file_name===f.name&&item.content===f.content):
   a.calls.at(-1).messages.some(m=>m.role==='system'&&m.content.endsWith(f.content)));
  const count=a.uploads.length;a.config.promptEveryMessage=true;
  await a.send('pair each',website?4:a.saved.sessions[a.s.id].current_message_id);
  for(const f of files)assert.equal(website?a.uploads.slice(count).filter(item=>item.file_name===f.name).length:
   a.calls.at(-1).messages.filter(m=>m.role==='system'&&m.content.endsWith(f.content)).length,1);
  assert.equal(website?a.calls.at(-1).body.prompt:a.calls.at(-1).messages.at(-1).content,'pair each');
 }
 let parsed=0;
 for(const dir of [path.join(root,'assets'),path.join(root,'assets/gecko-extension')])for(const name of fs.readdirSync(dir))if(name.endsWith('.js')){cp.execFileSync(process.execPath,['--check',path.join(dir,name)],{stdio:'pipe'});parsed++;}
 console.log('builtin presets: supplied byte hashes, website TXT attachments, API system prompts and '+parsed+' JavaScript syntax checks passed');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
