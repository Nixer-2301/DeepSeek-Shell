const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path');

const main=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/smali/com/local/deepseekshell/MainActivity.smali'),'utf8');
const method=main.match(/\.method public y4\(\)V[\s\S]*?\.end method/);
assert(method,'pre-injection settings entry must exist');
const lines=method[0].split(/\r?\n/);

// Resolve the argument actually passed by smali, including register copies.
// A layout measurement or other runtime value cannot identify a dialog button.
function integer(register,before){
 for(let i=before-1;i>=0;i--){
  const instruction=lines[i].trim();
  const write=instruction.match(new RegExp('^([\\w/-]+)\\s+'+register+'(?:,|$)'));
  if(!write||/^(?:if-|return|throw|invoke|[ais]put|monitor|packed-switch|sparse-switch|fill-array-data)/.test(write[1]))continue;
  const literal=instruction.match(/^const(?:\/4|\/16)?\s+v\d+,\s+(-?0x[\da-f]+|-?\d+)(?:\s|$)/i);
  if(literal)return Number.parseInt(literal[1]);
  const copy=instruction.match(/^move(?:\/from16|\/16)?\s+v\d+,\s+(v\d+)$/);
  assert(copy,'dialog button ID depends on a runtime value: '+instruction);
  return integer(copy[1],i);
 }
 assert.fail('dialog button ID is not initialized: '+register);
}

let lookups=0;
for(let i=0;i<lines.length;i++){
 const lookup=lines[i].match(/invoke-virtual\s+\{v\d+,\s*(v\d+)\},.*;->getButton\(I\)Landroid\/widget\/Button;/);
 if(!lookup)continue;
 lookups++;
 assert.equal(integer(lookup[1],i),-1,'pre-injection save action must address BUTTON_POSITIVE');
}
assert.equal(lookups,1,'pre-injection dialog must bind its save action');
console.log('prompt dialog: save button uses BUTTON_POSITIVE independently of layout dimensions');
