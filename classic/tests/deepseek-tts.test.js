const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const root = path.join(__dirname, '..');
const bridge = fs.readFileSync(path.join(root, 'stable-module-src/com/local/deepseekshell/SpeechApiBridge.java'), 'utf8');
const page = fs.readFileSync(path.join(root, 'stable-src-1.1.9/assets/readaloud.js'), 'utf8');
const hostBridge = fs.readFileSync(path.join(root, 'stable-src-1.1.9/assets/bridge.js'), 'utf8');
const settings = fs.readFileSync(path.join(root, 'stable-module-src/com/local/deepseekshell/ApiTtsSettings.java'), 'utf8');
const settingsSmali = fs.readFileSync(path.join(root, 'stable-src-1.1.9/smali/com/local/deepseekshell/OfflineApiFeatureSettings.smali'), 'utf8');

assert.match(bridge, /https:\/\/api\.deepseek\.com\/v1\/tools\/tts/);
assert.match(bridge, /DeepSeekWebSearch\.official\(result\)/);
assert.match(bridge, /billedCharacters\(text\)>10000/);
assert.match(bridge, /payload\.length>64\*1024/);
assert.match(bridge, /"stella"\.equals\(voice\).*"tide"\.equals\(voice\)/s);
assert.match(page, /button\.db183363/);
assert.match(page, /ShellHost\.speechTts\(\{text, format: 'wav', filter_markdown: true\}\)/);
assert.match(page, /URL\.createObjectURL\(new Blob\(\[bytes\]/);
assert.match(hostBridge, /'continuation-consent','speech-tts'\]\.includes\(action\)\?120000:15000/);
assert.match(settings, /"ttsVoiceId"/);
assert.match(settings, /"Stella"/);
assert.match(settings, /"Tide"/);
assert.match(settingsSmali, /ApiTtsSettings;->add/);

console.log('DeepSeek TTS integration checks passed');
