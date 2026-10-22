const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');

const source=fs.readFileSync(path.join(__dirname,'../stable-module-src/com/local/deepseekshell/AgentApiRequest.java'),'utf8');
const conversion=source.indexOf('convertMessages(base,mode,messages);');
const guard=source.indexOf('if(call==null||!call.startsWith("api-agent-"))return base;');
assert(conversion>=0&&guard>=0&&conversion<guard,
  'Responses/Anthropic conversion must run before the api-agent-only early return');
assert(source.includes('static JSONObject convertMessages(JSONObject base,String mode,JSONArray messages) throws Exception {'));
assert(source.includes('if("responses".equals(mode))base.put("input",responses(messages));'));
assert(source.includes('else if("anthropic_messages".equals(mode))base.put("messages",anthropic(messages));'));
assert(source.includes('// The regular API turn also needs provider-native message items.'));
const statusSource=fs.readFileSync(path.join(__dirname,'../stable-module-src/com/local/deepseekshell/ApiHttpErrors.java'),'utf8');
for(const status of [400,401,402,403,404,408,409,413,422,429,500,502,503,504])
  assert(statusSource.includes(`case ${status}:`),`HTTP ${status} needs a user-facing mapping`);
const smali=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/smali/com/local/deepseekshell/MainActivity.smali'),'utf8');
assert(smali.includes('ApiHttpErrors;->message(I)Ljava/lang/String;'), 'HTTP errors must use the safe status mapper');
console.log('api request shape: regular Responses/Anthropic turns use provider-native input before Agent guard');
