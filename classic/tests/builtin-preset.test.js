const assert=require('assert'),fs=require('fs'),path=require('path'),cp=require('child_process'),crypto=require('crypto');
const {environment}=require('./prompt-turn-runtime.test.js');
const root=path.join(__dirname,'../stable-src-1.1.9'),P=require('../stable-src-1.1.9/assets/protocol.js');
async function main(){
 const doc=fs.readFileSync(path.join(root,'assets/builtin_prompt_armor.md'),'utf8');
 const provided=path.join(root,'../../files-form-user/26.10.20/prompts/pojia.md');
 if(fs.existsSync(provided))assert.equal(doc.replace(/\r\n/g,'\n').trimEnd(),fs.readFileSync(provided,'utf8').replace(/\r\n/g,'\n').trimEnd(),'supplied Markdown changed');
 const native=fs.readFileSync(path.join(root,'smali/com/local/deepseekshell/Offline.smali'),'utf8');
 const line=native.split('\n').find(l=>l.includes('{\\"prompts\\"'));
 const catalog=JSON.parse(JSON.parse(line.match(/const-string v1, (".*")/)[1]));
 const registry=fs.readFileSync(path.join(root,'../stable-module-src/com/local/deepseekshell/BuiltinPromptResources.java'),'utf8');assert(registry.includes('新一代破甲提示词'));assert(registry.includes('模型文笔提升'));assert(!fs.existsSync(path.join(root,'assets/builtin_prompt_constitution.md')));
 const entry=[{id:'7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b16'}];
 for(const [original,bundled]of [['wenbi.md','builtin_prompt_writing.md'],['wenbi-2.md','builtin_prompt_writing_2.md']])assert.equal(fs.readFileSync(path.join(root,'../../files-form-user/26.10.20/prompts',original),'utf8'),fs.readFileSync(path.join(root,'assets',bundled),'utf8'));
 const configSource=fs.readFileSync(path.join(root,'smali/com/local/deepseekshell/MainActivity.smali'),'utf8');
 assert(configSource.includes('BuiltinPromptResources;->mergeCatalog'));assert(configSource.includes('BuiltinPromptResources;->applySelection'));
 const a=environment();assert.equal(a.config.promptEnabled,false);a.config.promptEnabled=true;a.config.managedPromptsOnly=true;a.config.allowLocalPresets=true;
 a.host.resolvePrompt=async()=>({content:doc,source:'server',deliveryId:entry[0].id,revision:crypto.createHash('sha256').update(doc).digest('hex')});
 await a.send('preset fixture');
 const files=a.calls[0].messages.flatMap(m=>m.shell_attachments||[]).map(id=>a.files.get(id));
 assert.deepEqual(files.map(f=>f.file_name),P.seedFilenames);assert.equal(files[0].content,doc);assert.equal(a.calls[1].messages.at(-1).content,'preset fixture');
 a.config.promptEveryMessage=true;await a.send('next fixture',a.saved.sessions[a.s.id].current_message_id);
 assert.equal(a.uploads.at(-1).content,doc);
 let parsed=0;
 for(const dir of [path.join(root,'assets'),path.join(root,'assets/gecko-extension')])for(const name of fs.readdirSync(dir))if(name.endsWith('.js')){cp.execFileSync(process.execPath,['--check',path.join(dir,name)],{stdio:'pipe'});parsed++;}
 console.log('builtin preset: original Markdown preserved, catalog/name/ID, first-turn and per-message attachments, '+parsed+' JavaScript files syntax checked');
}
main().catch(e=>{console.error(e);process.exitCode=1;});
