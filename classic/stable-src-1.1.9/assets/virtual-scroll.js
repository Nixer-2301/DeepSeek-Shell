/* Virtual scrolling optimization for long conversation lists.
 * Reduces DOM nodes and improves rendering performance for conversations with many messages.
 */
(function(){
  'use strict';

  // Only run in API mode
  if (!['127.0.0.1','localhost','appassets.androidplatform.net'].includes(location.hostname)) return;

  console.log('[Shell] Virtual scroll optimization active');

  const VIEWPORT_BUFFER = 5; // Number of messages to render above/below viewport
  const MIN_MESSAGES_FOR_VIRTUALIZATION = 50; // Only virtualize if more than this
  const RENDER_BATCH_SIZE = 10; // Render this many messages per frame

  // Track virtualized containers
  const virtualizedContainers = new WeakMap();

  // Debounce helper
  function debounce(func, wait) {
    let timeout;
    return function(...args) {
      clearTimeout(timeout);
      timeout = setTimeout(() => func.apply(this, args), wait);
    };
  }

  // Calculate visible range based on scroll position
  function calculateVisibleRange(container, allItems) {
    if (!container || !allItems.length) return { start: 0, end: allItems.length };

    const scrollTop = container.scrollTop;
    const clientHeight = container.clientHeight;
    const scrollBottom = scrollTop + clientHeight;

    let start = 0;
    let end = allItems.length;
    let currentTop = 0;

    // Find first visible item
    for (let i = 0; i < allItems.length; i++) {
      const itemHeight = allItems[i]._cachedHeight || 200; // Default height estimate
      if (currentTop + itemHeight > scrollTop - (VIEWPORT_BUFFER * 200)) {
        start = Math.max(0, i - VIEWPORT_BUFFER);
        break;
      }
      currentTop += itemHeight;
    }

    // Find last visible item
    currentTop = 0;
    for (let i = 0; i < allItems.length; i++) {
      const itemHeight = allItems[i]._cachedHeight || 200;
      currentTop += itemHeight;
      if (currentTop > scrollBottom + (VIEWPORT_BUFFER * 200)) {
        end = Math.min(allItems.length, i + VIEWPORT_BUFFER + 1);
        break;
      }
    }

    return { start, end };
  }

  // Render visible items in batches
  function renderVisibleItems(container, allItems, start, end) {
    const fragment = document.createDocumentFragment();
    let rendered = 0;

    function renderBatch() {
      const batchEnd = Math.min(start + rendered + RENDER_BATCH_SIZE, end);

      for (let i = start + rendered; i < batchEnd; i++) {
        const item = allItems[i];
        if (!item._rendered) {
          // Cache height before rendering
          if (!item._cachedHeight && item.offsetHeight) {
            item._cachedHeight = item.offsetHeight;
          }

          fragment.appendChild(item);
          item._rendered = true;
          item.style.display = '';
        }
      }

      rendered = batchEnd - start;

      if (rendered < end - start) {
        // More to render, schedule next batch
        requestAnimationFrame(renderBatch);
      } else {
        // Done rendering
        if (fragment.childNodes.length > 0) {
          container.appendChild(fragment);
        }
      }
    }

    renderBatch();
  }

  // Hide items outside visible range
  function hideInvisibleItems(allItems, start, end) {
    for (let i = 0; i < allItems.length; i++) {
      if (i < start || i >= end) {
        if (allItems[i]._rendered) {
          allItems[i].style.display = 'none';
          // Don't remove from DOM, just hide to preserve scroll position
        }
      }
    }
  }

  // Update virtual scroll
  function updateVirtualScroll(container) {
    const data = virtualizedContainers.get(container);
    if (!data) return;

    const { allItems } = data;
    if (allItems.length < MIN_MESSAGES_FOR_VIRTUALIZATION) return;

    const { start, end } = calculateVisibleRange(container, allItems);

    // Hide items outside range
    hideInvisibleItems(allItems, start, end);

    // Render items in range
    renderVisibleItems(container, allItems, start, end);

    console.log(`[Shell] Virtual scroll: rendering ${start}-${end} of ${allItems.length}`);
  }

  // Initialize virtual scrolling for a container
  function initVirtualScroll(container) {
    if (!container || virtualizedContainers.has(container)) return;

    // Find all message items
    const messageSelector = '.ds-message, [class*="message"]';
    const allItems = Array.from(container.querySelectorAll(messageSelector));

    if (allItems.length < MIN_MESSAGES_FOR_VIRTUALIZATION) {
      console.log(`[Shell] Container has ${allItems.length} messages, skipping virtualization`);
      return;
    }

    console.log(`[Shell] Initializing virtual scroll for ${allItems.length} messages`);

    // Cache item heights
    allItems.forEach(item => {
      if (item.offsetHeight) {
        item._cachedHeight = item.offsetHeight;
      }
      item._rendered = true; // Initially all are rendered
    });

    // Store data
    virtualizedContainers.set(container, { allItems });

    // Set up scroll handler
    const debouncedUpdate = debounce(() => updateVirtualScroll(container), 100);
    container.addEventListener('scroll', debouncedUpdate, { passive: true });

    // Initial update
    updateVirtualScroll(container);
  }

  // Observe DOM for conversation containers
  function observeConversationContainers() {
    const observer = new MutationObserver(mutations => {
      for (const mutation of mutations) {
        for (const node of mutation.addedNodes) {
          if (node.nodeType === 1) {
            // Look for conversation containers
            const containers = node.querySelectorAll('[class*="conversation"], [class*="chat-content"], [class*="message-list"]');
            containers.forEach(container => {
              if (container.scrollHeight > container.clientHeight * 2) {
                // Container has significant scroll, consider virtualizing
                setTimeout(() => initVirtualScroll(container), 500);
              }
            });

            // Check the node itself
            if (node.classList && (
              node.className.includes('conversation') ||
              node.className.includes('chat-content') ||
              node.className.includes('message-list')
            )) {
              if (node.scrollHeight > node.clientHeight * 2) {
                setTimeout(() => initVirtualScroll(node), 500);
              }
            }
          }
        }
      }
    });

    if (document.body) {
      observer.observe(document.body, { childList: true, subtree: true });
    } else {
      document.addEventListener('DOMContentLoaded', () => {
        observer.observe(document.body, { childList: true, subtree: true });
      });
    }

    // Check existing containers
    setTimeout(() => {
      const existingContainers = document.querySelectorAll('[class*="conversation"], [class*="chat-content"], [class*="message-list"]');
      existingContainers.forEach(container => {
        if (container.scrollHeight > container.clientHeight * 2) {
          initVirtualScroll(container);
        }
      });
    }, 2000);
  }

  // Performance monitoring
  let frameCount = 0;
  let lastTime = performance.now();

  function monitorPerformance() {
    frameCount++;
    const now = performance.now();

    if (now - lastTime >= 1000) {
      const fps = Math.round(frameCount * 1000 / (now - lastTime));
      if (fps < 30) {
        console.warn(`[Shell] Low FPS detected: ${fps}`);
      }
      frameCount = 0;
      lastTime = now;
    }

    requestAnimationFrame(monitorPerformance);
  }

  // Start observing
  observeConversationContainers();

  // Start performance monitoring
  requestAnimationFrame(monitorPerformance);

  // Expose API for manual triggering
  window.__shellVirtualScroll = {
    enable: initVirtualScroll,
    stats: () => ({
      virtualizedContainers: virtualizedContainers.size || 0,
      minMessages: MIN_MESSAGES_FOR_VIRTUALIZATION
    })
  };

  console.log('[Shell] Virtual scroll optimization installed');
})();
