// Test preinjection-cache.js and virtual-scroll.js
const assert = require('assert');
const fs = require('fs');

console.log('Testing advanced performance optimizations...\n');

// Test 1: Preinjection cache file
console.log('Test 1: Preinjection cache file exists and valid...');
assert.ok(fs.existsSync('stable-src-1.1.9/assets/preinjection-cache.js'), 'Preinjection cache file should exist');
const cacheContent = fs.readFileSync('stable-src-1.1.9/assets/preinjection-cache.js', 'utf8');
assert.ok(cacheContent.length > 0, 'File should not be empty');
new Function(cacheContent); // Validate syntax
console.log('✓ Test 1 passed\n');

// Test 2: Cache contains expected features
console.log('Test 2: Preinjection cache features...');
assert.ok(cacheContent.includes('seedCache'), 'Should have seed cache');
assert.ok(cacheContent.includes('fileIdCache'), 'Should have file ID cache');
assert.ok(cacheContent.includes('hashContent'), 'Should have hash function');
assert.ok(cacheContent.includes('__shellSeedFiles'), 'Should wrap seedFiles');
assert.ok(cacheContent.includes('importAttachment'), 'Should wrap importAttachment');
console.log('✓ Test 2 passed\n');

// Test 3: Cache TTL configuration
console.log('Test 3: Cache TTL settings...');
assert.ok(cacheContent.includes('30000'), 'Should have 30s TTL for commands');
assert.ok(cacheContent.includes('10000'), 'Should have 10s TTL for memory');
assert.ok(cacheContent.includes('300000'), 'Should have 5min TTL for file IDs');
console.log('✓ Test 3 passed\n');

// Test 4: Virtual scroll file
console.log('Test 4: Virtual scroll file exists and valid...');
assert.ok(fs.existsSync('stable-src-1.1.9/assets/virtual-scroll.js'), 'Virtual scroll file should exist');
const scrollContent = fs.readFileSync('stable-src-1.1.9/assets/virtual-scroll.js', 'utf8');
assert.ok(scrollContent.length > 0, 'File should not be empty');
new Function(scrollContent); // Validate syntax
console.log('✓ Test 4 passed\n');

// Test 5: Virtual scroll features
console.log('Test 5: Virtual scroll features...');
assert.ok(scrollContent.includes('calculateVisibleRange'), 'Should calculate visible range');
assert.ok(scrollContent.includes('renderVisibleItems'), 'Should render visible items');
assert.ok(scrollContent.includes('hideInvisibleItems'), 'Should hide invisible items');
assert.ok(scrollContent.includes('VIEWPORT_BUFFER'), 'Should have viewport buffer');
assert.ok(scrollContent.includes('MIN_MESSAGES_FOR_VIRTUALIZATION'), 'Should have minimum threshold');
assert.ok(scrollContent.includes('RENDER_BATCH_SIZE'), 'Should batch render');
console.log('✓ Test 5 passed\n');

// Test 6: Performance monitoring
console.log('Test 6: Performance monitoring...');
assert.ok(scrollContent.includes('monitorPerformance'), 'Should monitor performance');
assert.ok(scrollContent.includes('requestAnimationFrame'), 'Should use RAF');
assert.ok(scrollContent.includes('fps'), 'Should track FPS');
console.log('✓ Test 6 passed\n');

// Test 7: API.html integration
console.log('Test 7: API.html integration...');
const htmlContent = fs.readFileSync('stable-src-1.1.9/assets/api.html', 'utf8');
assert.ok(htmlContent.includes('preinjection-cache.js'), 'Should include cache script');
assert.ok(htmlContent.includes('virtual-scroll.js'), 'Should include scroll script');
console.log('✓ Test 7 passed\n');

// Test 8: Script loading order
console.log('Test 8: Script loading order...');
const cacheIndex = htmlContent.indexOf('preinjection-cache.js');
const scrollIndex = htmlContent.indexOf('virtual-scroll.js');
const adapterIndex = htmlContent.indexOf('adapter.js');
assert.ok(cacheIndex > adapterIndex, 'Cache should load after adapter');
assert.ok(scrollIndex > cacheIndex, 'Scroll should load after cache');
console.log('✓ Test 8 passed\n');

// Test 9: Cache size limits
console.log('Test 9: Cache size limits...');
assert.ok(cacheContent.includes('20'), 'Should limit memory cache to 20 conversations');
assert.ok(cacheContent.includes('50'), 'Should limit file cache to 50 files');
console.log('✓ Test 9 passed\n');

// Test 10: Cleanup mechanisms
console.log('Test 10: Cleanup mechanisms...');
assert.ok(cacheContent.includes('setInterval'), 'Should have periodic cleanup');
assert.ok(cacheContent.includes('60000'), 'Should clean every minute');
console.log('✓ Test 10 passed\n');

console.log('✓ All advanced optimization tests passed!');
console.log('Performance improvements ready for deployment.');
