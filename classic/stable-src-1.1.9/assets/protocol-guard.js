/* Fail-closed presentation guard for sessions where the optional agent runtime
 * is not installed. It never calls a tool or reads native data. */
(() => {
  'use strict';
  if (window.__shellProtocolGuard) return;
  window.__shellProtocolGuard = true;
  const unavailable = '工具指令未执行：本机工具通道未就绪，指令已隐藏。';
  const protocolPrefix = /<\/?(?:tool_use|tool_call|tool_step|final[_ -]answer)\b/i;
  const fallback = raw => {
    let text = String(raw || ''), hasTool = false;
    text = text.replace(/<(tool_use|tool_call)\b[^>]*>[\s\S]*?(?:<\/\1>|$)/gi, () => { hasTool = true; return ''; });
    text = text.replace(/<tool_step\b[^>]*>[\s\S]*?(?:<\/tool_step>|$)/gi, () => { hasTool = true; return ''; });
    text = text.replace(/<final[_ -]answer\b[^>]*>([\s\S]*?)(?:<\/final[_ -]answer>|$)/gi, '$1');
    if (protocolPrefix.test(String(raw || '')) && !/<\/final[_ -]answer\s*>/i.test(String(raw || ''))) hasTool = true;
    return [text.trim(), hasTool ? unavailable : ''].filter(Boolean).join('\n\n');
  };
  const sanitize = raw => {
    const text = String(raw || ''), protocol = window.ShellProtocol?.ToolProtocol;
    if (protocol) {
      try {
        const parsed = protocol.parse(text), needsTool = parsed.hasTool || (!parsed.hasFinal && parsed.steps?.length);
        if (!parsed.hasProtocol && !parsed.pending) return text;
        return [parsed.visible || '', needsTool ? unavailable : ''].filter(Boolean).join('\n\n');
      } catch (_) {
        return fallback(text);
      }
    }
    return fallback(text);
  };
  const selector = '.ds-assistant-message-main-content', dirty = new Set();
  let guardObserver, all = false;
  const scan = () => {
    if (window.ShellToolsAgent) { guardObserver?.disconnect?.(); guardObserver = null; return; }
    const roots = all ? document.querySelectorAll(selector) : dirty;
    for (const root of roots) {
      if (root.isConnected === false) continue;
      const raw = root.textContent || '';
      if (!protocolPrefix.test(raw)) continue;
      const safe = sanitize(raw);
      if (safe !== raw) root.replaceChildren(document.createTextNode(safe));
    }
    dirty.clear();
    all = false;
  };
  let timer;
  let pending = false;
  const schedule = changes => {
    if (window.ShellToolsAgent) { guardObserver?.disconnect?.(); guardObserver = null; return; }
    if (!changes) all = true;
    if (!all) for (const change of changes) {
      const el = change.target.nodeType === 1 ? change.target : change.target.parentElement;
      const bubble = el?.closest?.(selector);
      if (bubble) dirty.add(bubble);
      for (const node of change.addedNodes) if (node.nodeType === 1) {
        if (node.matches(selector)) dirty.add(node);
        node.querySelectorAll(selector).forEach(root => dirty.add(root));
      }
    }
    if (pending || (!all && !dirty.size)) return;
    pending = true;
    timer = setTimeout(() => { pending = false; timer = null; scan(); }, 40);
  };
  const start = () => {
    if (!document.documentElement || window.ShellToolsAgent) return;
    guardObserver = new MutationObserver(schedule);
    guardObserver.observe(document.documentElement, {childList: true, subtree: true, characterData: true});
    schedule();
  };
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start, {once: true});
  else start();
})();
