// Simple validation test for rate-limit-bypass.js
const assert = require('assert');
const fs = require('fs');

console.log('Testing rate-limit-bypass.js...');

// Test 1: File exists and is readable
console.log('\nTest 1: File exists...');
assert.ok(fs.existsSync('stable-src-1.1.9/assets/rate-limit-bypass.js'), 'File should exist');
console.log('✓ Test 1 passed');

// Test 2: File is valid JavaScript
console.log('\nTest 2: Valid JavaScript syntax...');
const scriptContent = fs.readFileSync('stable-src-1.1.9/assets/rate-limit-bypass.js', 'utf8');
assert.ok(scriptContent.length > 0, 'File should not be empty');
// Try to parse it (this will throw if syntax is invalid)
new Function(scriptContent);
console.log('✓ Test 2 passed');

// Test 3: Contains expected patterns
console.log('\nTest 3: Contains rate limit patterns...');
assert.ok(scriptContent.includes('重试次数超过限制'), 'Should check for retry limit message');
assert.ok(scriptContent.includes('消息发送过于频繁'), 'Should check for frequency limit message');
assert.ok(scriptContent.includes('127.0.0.1'), 'Should check for localhost');
console.log('✓ Test 3 passed');

// Test 4: Contains interception logic
console.log('\nTest 4: Contains interception logic...');
assert.ok(scriptContent.includes('window.alert'), 'Should override alert');
assert.ok(scriptContent.includes('window.toast'), 'Should override toast');
assert.ok(scriptContent.includes('MutationObserver'), 'Should use MutationObserver');
console.log('✓ Test 4 passed');

// Test 5: Wraps in IIFE
console.log('\nTest 5: Properly wrapped...');
assert.ok(scriptContent.trim().startsWith('/*'), 'Should start with comment');
assert.ok(scriptContent.includes('(function()'), 'Should be wrapped in IIFE');
console.log('✓ Test 5 passed');

console.log('\n✓ All validation tests passed!');
console.log('Rate limit bypass script is ready for deployment.');
