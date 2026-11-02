/* Bypass DeepSeek official website rate limiting for regenerate/edit in API mode.
 * The official frontend has built-in rate limits that make no sense in API mode.
 * This script intercepts and neutralizes those checks.
 */
(function(){
  'use strict';

  // Only run in API mode (local origins)
  if (!['127.0.0.1','localhost','appassets.androidplatform.net'].includes(location.hostname)) return;

  console.log('[Shell] Rate limit bypass active for API mode');

  // Intercept toast/alert/notification functions that might show rate limit messages
  const originalToast = window.toast;
  const rateLimitPatterns = [
    /重试次数超过限制/i,
    /消息发送过于频繁/i,
    /retry.*limit/i,
    /too.*many.*request/i,
    /rate.*limit/i,
    /请稍候重试/i
  ];

  function isRateLimitMessage(text) {
    const str = String(text || '');
    return rateLimitPatterns.some(pattern => pattern.test(str));
  }

  // Override toast if it exists
  if (typeof window.toast === 'function') {
    window.toast = function(message, ...args) {
      if (isRateLimitMessage(message)) {
        console.log('[Shell] Blocked rate limit toast:', message);
        return;
      }
      return originalToast.call(this, message, ...args);
    };
  }

  // Intercept error throws in XHR/fetch that might contain rate limit errors
  const originalFetch = window.fetch;
  if (originalFetch) {
    window.fetch = async function(...args) {
      try {
        const response = await originalFetch.apply(this, args);

        // If it's a chat API call, check for rate limit responses
        const url = typeof args[0] === 'string' ? args[0] : args[0]?.url;
        if (url && /\/(regenerate|edit_message|completion)/.test(url)) {
          // Clone response to read it
          const cloned = response.clone();
          try {
            const text = await cloned.text();
            if (isRateLimitMessage(text)) {
              console.log('[Shell] Intercepted rate limit response, allowing through');
              // Don't block it, but log it - the actual request handling is in adapter.js
            }
          } catch (e) {
            // Response wasn't text, ignore
          }
        }

        return response;
      } catch (error) {
        // If error message contains rate limit text in API mode, suppress it
        if (isRateLimitMessage(error.message)) {
          console.log('[Shell] Suppressed rate limit error:', error.message);
          throw new Error('操作已取消');
        }
        throw error;
      }
    };
  }

  // Intercept any alert/confirm dialogs with rate limit messages
  const originalAlert = window.alert;
  window.alert = function(message) {
    if (isRateLimitMessage(message)) {
      console.log('[Shell] Blocked rate limit alert:', message);
      return;
    }
    return originalAlert.call(this, message);
  };

  // Observe DOM for any rate limit notification elements being added
  const observer = new MutationObserver(mutations => {
    for (const mutation of mutations) {
      for (const node of mutation.addedNodes) {
        if (node.nodeType === 1) {
          const text = node.textContent || '';
          if (isRateLimitMessage(text)) {
            console.log('[Shell] Removing rate limit notification element');
            node.remove();
          }
        }
      }
    }
  });

  // Start observing once body is available
  if (document.body) {
    observer.observe(document.body, { childList: true, subtree: true });
  } else {
    document.addEventListener('DOMContentLoaded', () => {
      observer.observe(document.body, { childList: true, subtree: true });
    });
  }

  console.log('[Shell] Rate limit bypass installed');
})();
