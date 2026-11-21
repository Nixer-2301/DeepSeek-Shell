const assert=require('node:assert/strict');
const fs=require('node:fs');
const path=require('node:path');

const source=fs.readFileSync(path.join(__dirname,'../stable-module-src/com/local/deepseekshell/AgentApiRequest.java'),'utf8');
const modelSelector=fs.readFileSync(path.join(__dirname,'../stable-module-src/com/local/deepseekshell/ApiModelSelector.java'),'utf8');
const modelSettings=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/smali/com/local/deepseekshell/OfflineApiFeatureSettings.smali'),'utf8');
const adapter=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/adapter.js'),'utf8');
const official=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/official.js'),'utf8');
const picker=fs.readFileSync(path.join(__dirname,'../stable-module-src/com/local/deepseekshell/AttachmentPicker.java'),'utf8');
const apiHtml=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/assets/api.html'),'utf8');
for(const [,asset] of apiHtml.matchAll(/<script\s+src="\/([^"?#]+)"/g))
  assert(fs.existsSync(path.join(__dirname,'../stable-src-1.1.9/assets',asset)),`API HTML references missing asset: ${asset}`);
assert(modelSelector.includes('ApiModelEndpoint.models(endpoint,mode)')&&modelSelector.includes('setInstanceFollowRedirects(false)'));
assert(modelSelector.includes('setRequestProperty("x-api-key",key)')&&modelSelector.includes('setRequestProperty("Authorization","Bearer "+key)'));
assert(modelSelector.includes('config.put("model",model)')&&modelSettings.includes('ApiModelSelector;->add'));
assert(modelSelector.includes('add(android.app.Activity activity')&&modelSettings.includes('->add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V'));
assert(modelSelector.includes('new PopupWindow(')&&modelSelector.includes('showAsDropDown(anchor')&&modelSelector.includes('setStroke('),'API models must use the rounded dropdown control');
for(const source of [adapter,official])assert(source.includes('assertAttachmentCapacity')&&!/ref_file_ids\|\|\[\]\)\.length>=5/.test(source),'automatic attachments must validate references without a count cap');
const conversion=source.indexOf('convertMessages(base,mode,messages);');
const guard=source.indexOf('if(call==null||!call.startsWith("api-agent-"))return base;');
assert(conversion>=0&&guard>=0&&conversion<guard,
  'Responses/Anthropic conversion must run before the api-agent-only early return');
assert(source.includes('static JSONObject convertMessages(JSONObject base,String mode,JSONArray messages) throws Exception {'));
assert(source.includes('if("responses".equals(mode))base.put("input",responses(messages));'));
assert(source.includes('else if("anthropic_messages".equals(mode)){'));
assert(source.includes('String system=anthropicSystem(messages);')&&source.includes('base.put("system",system);'));
assert(source.includes('if(deepSeek)base.put("safety_check"'),'DeepSeek extensions must not leak to other providers');
const statusSource=fs.readFileSync(path.join(__dirname,'../stable-module-src/com/local/deepseekshell/ApiHttpErrors.java'),'utf8');
for(const status of [400,401,402,403,404,408,409,413,422,429,500,502,503,504])
  assert(statusSource.includes(`case ${status}:`),`HTTP ${status} needs a user-facing mapping`);
const smali=fs.readFileSync(path.join(__dirname,'../stable-src-1.1.9/smali/com/local/deepseekshell/MainActivity.smali'),'utf8');
assert(smali.includes('ApiHttpErrors;->message(I)Ljava/lang/String;'), 'HTTP errors must use the safe status mapper');
assert(!picker.includes('MAX_ATTACHMENTS')&&!picker.includes('static Uri[] limit('));
assert(smali.includes('AttachmentPicker;->parseResult(Landroid/app/Activity;ILandroid/content/Intent;)[Landroid/net/Uri;'),'the native picker must use the shared result parser');
console.log('api request shape: regular Responses/Anthropic turns use provider-native input before Agent guard');
