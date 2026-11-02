/* Preinjection cache layer to reduce redundant file uploads and template preparation.
 * Caches seed files (commands, memory) to avoid re-reading on every message.
 */
(function(){
  'use strict';

  // Only run in API mode
  if (!['127.0.0.1','localhost','appassets.androidplatform.net'].includes(location.hostname)) return;

  console.log('[Shell] Preinjection cache active');

  // Cache for seed files content (commands and memory snapshots)
  const seedCache = {
    commands: { content: null, timestamp: 0, ttl: 30000 }, // 30s cache for commands
    memory: new Map() // Per-conversation memory cache
  };

  // Cache for uploaded file IDs
  const fileIdCache = new Map(); // Map<content_hash, {id, timestamp}>
  const FILE_CACHE_TTL = 300000; // 5 minutes

  // Simple hash function for content
  function hashContent(content) {
    let hash = 0;
    for (let i = 0; i < content.length; i++) {
      const char = content.charCodeAt(i);
      hash = ((hash << 5) - hash) + char;
      hash = hash & hash; // Convert to 32-bit integer
    }
    return hash.toString(36);
  }

  // Wrap the original seedFiles function
  if (typeof window.__shellSeedFiles === 'function') {
    const originalSeedFiles = window.__shellSeedFiles;

    window.__shellSeedFiles = async function(conversation) {
      const now = Date.now();

      try {
        // Try to get commands from cache
        let commands = null;
        if (seedCache.commands.content && (now - seedCache.commands.timestamp) < seedCache.commands.ttl) {
          commands = seedCache.commands.content;
          console.log('[Shell] Using cached commands');
        } else {
          // Fetch fresh commands
          const commandsContent = String(await window.ShellSkills.prompt() || '').trim();
          if (!commandsContent) throw Error('SKILL 命令说明读取失败，原消息未发送');

          // Update cache
          seedCache.commands.content = commandsContent;
          seedCache.commands.timestamp = now;
          commands = commandsContent;
          console.log('[Shell] Cached fresh commands');
        }

        // Try to get memory from cache
        let memoryResult = null;
        const memoryCacheKey = conversation || '__default__';
        const cachedMemory = seedCache.memory.get(memoryCacheKey);

        if (cachedMemory && (now - cachedMemory.timestamp) < 10000) { // 10s cache for memory
          memoryResult = cachedMemory.data;
          console.log('[Shell] Using cached memory');
        } else {
          // Fetch fresh memory
          const snapshot = JSON.parse(await (conversation
            ? window.ShellMemory.workspace(JSON.stringify({operation:'snapshot',conversation}))
            : window.ShellMemory.snapshot()) || '{}');

          if (snapshot.ok === false) throw Error(snapshot.error || '对话记忆未读取');
          if (typeof snapshot.text !== 'string') throw Error('记忆文件读取失败，原消息未发送');

          memoryResult = { text: snapshot.text, revision: Number(snapshot.revision) || 0 };

          // Update cache
          seedCache.memory.set(memoryCacheKey, { data: memoryResult, timestamp: now });
          console.log('[Shell] Cached fresh memory');

          // Limit cache size
          if (seedCache.memory.size > 20) {
            const firstKey = seedCache.memory.keys().next().value;
            seedCache.memory.delete(firstKey);
          }
        }

        return [
          { name: 'Shell-命令说明.txt', content: commands },
          { name: '记忆.txt', content: memoryResult.text, revision: memoryResult.revision }
        ];
      } catch (error) {
        // On error, fall back to original implementation
        console.log('[Shell] Cache error, falling back:', error.message);
        return originalSeedFiles(conversation);
      }
    };
  }

  // Wrap file import to cache uploaded file IDs
  if (window.ShellHost?.importAttachment) {
    const originalImport = window.ShellHost.importAttachment;

    window.ShellHost.importAttachment = async function(file) {
      // For text files, try to use cached file ID
      if (file.type === 'text/plain' && file.size < 100000) {
        try {
          const content = await file.text();
          const hash = hashContent(content);
          const cached = fileIdCache.get(hash);

          if (cached && (Date.now() - cached.timestamp) < FILE_CACHE_TTL) {
            console.log('[Shell] Using cached file ID for:', file.name);
            return { id: cached.id, name: file.name, size: file.size, type: file.type };
          }

          // Upload and cache
          const result = await originalImport.call(this, file);
          if (result?.id) {
            fileIdCache.set(hash, { id: result.id, timestamp: Date.now() });
            console.log('[Shell] Cached new file ID for:', file.name);

            // Limit cache size
            if (fileIdCache.size > 50) {
              const firstKey = fileIdCache.keys().next().value;
              fileIdCache.delete(firstKey);
            }
          }
          return result;
        } catch (error) {
          console.log('[Shell] File cache error:', error.message);
          return originalImport.call(this, file);
        }
      }

      // For other files, use original implementation
      return originalImport.call(this, file);
    };
  }

  // Clean up old cache entries periodically
  setInterval(() => {
    const now = Date.now();

    // Clean up file ID cache
    for (const [hash, entry] of fileIdCache.entries()) {
      if (now - entry.timestamp > FILE_CACHE_TTL) {
        fileIdCache.delete(hash);
      }
    }

    // Clean up memory cache
    for (const [key, entry] of seedCache.memory.entries()) {
      if (now - entry.timestamp > 30000) {
        seedCache.memory.delete(key);
      }
    }
  }, 60000); // Clean every minute

  // Expose cache stats for debugging
  window.__shellCacheStats = () => ({
    commands: seedCache.commands.content ? 'cached' : 'empty',
    commandsAge: seedCache.commands.timestamp ? Date.now() - seedCache.commands.timestamp : null,
    memoryConversations: seedCache.memory.size,
    cachedFileIds: fileIdCache.size
  });

  console.log('[Shell] Preinjection cache installed');
})();
