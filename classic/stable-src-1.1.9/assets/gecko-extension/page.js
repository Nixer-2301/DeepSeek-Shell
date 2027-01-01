/* Page-world transport. No native API keys or account credentials are injected. */
(() => {
  'use strict';
  if (window !== window.top || window.ShellNative) return;
  const origin = location.origin, send = window.postMessage.bind(window);
  const disconnectedMessage = '聊天页面与 App 的连接已断开。先复制当前内容，再点悬浮球里的「刷新页面」。菜单打不开或刷新无效时，从手机最近任务划掉 DeepSeek Shell，再点图标打开。';
  let connected = true;
  const native = {onmessage: null, ondisconnect: null, get connected() { return connected; }, postMessage(payload) {
    if (!connected) throw Error(disconnectedMessage);
    if (typeof payload !== 'string' || payload.length > 16000000) throw Error('本机请求过大');
    send({channel: 'shell-page-v1', type: 'request', payload}, origin);
  }};
  Object.defineProperty(window, 'ShellNative', {value: native, configurable: false, writable: false});
  window.addEventListener('message', async event => {
    if (!connected || event.source !== window || event.origin !== origin || event.data?.channel !== 'shell-native-v1') return;
    const value = event.data;
    if (value.type === 'reply') { native.onmessage?.({data: value.payload}); return; }
    if (value.type === 'disconnected') {
      connected = false;
      native.ondisconnect?.(Error(disconnectedMessage));
      return;
    }
    if (value.type !== 'control' || typeof value.id !== 'string') return;
    let result = null;
    // Fixed operations only: the native UI never exposes a page-code execution API.
    if (value.command === 'busy') result = Boolean(window.__shellAdapter?.status().active || window.__shellOfficialBusy?.());
    else if (value.command === 'appearance') window.__shellAppearance?.(value.value);
    else if (value.command === 'beauty-open') window.__shellOpenBeauty?.();
    else if (value.command === 'context-compress-status' || value.command === 'context-compress-arm') {
      if (/^http:\/\/127\.0\.0\.1:[1-9]\d{0,4}$/.test(origin)) {
        try {
          const {state, tokens, threshold} = window.__shellCompactStatus();
          const armed = value.command === 'context-compress-arm' && state === 'ready' &&
            threshold === 200000 && Number.isSafeInteger(tokens) && tokens >= threshold &&
            window.__shellArmContextCompact?.() === true;
          result = {state, tokens, threshold, armed};
        } catch (_) { result = null; }
      }
    }
    else if (value.command === 'takeover-settings' && origin === 'https://chat.deepseek.com') result = window.__shellOfficialTakeoverSettings?.(value.value) ?? null;
    else if (value.command === 'account-health-training' && origin === 'https://chat.deepseek.com') {
      result = window.__shellOfficialTrainingControl ? await window.__shellOfficialTrainingControl(value.value) : null;
    }
    else if (value.command === 'onboarding-login-status' && origin === 'https://chat.deepseek.com') {
      result = await onboardingLoginStatus();
    }
    else if (value.command === 'status') {
      const rect = node => { if (!node) return null; const r = node.getBoundingClientRect(); return [r.x, r.y, r.width, r.height]; };
      const file = document.querySelector('input[type=file]'), previous = file?.previousElementSibling;
      result = {bridge: Boolean(window.ShellHost), official: Boolean(window.__shellOfficial), adapter: window.__shellAdapter?.status() || null, ready: document.readyState,
        rendered: [...document.querySelectorAll('#root textarea,#root input,#root button,#root [role=button]')].some(node => { const r = node.getBoundingClientRect(); return r.width > 0 && r.height > 0 && getComputedStyle(node).visibility !== 'hidden'; }),
        viewportWidth: innerWidth, composer: rect(document.querySelector('textarea')),
        send: rect(document.querySelector('[role=button].ds-button--primary.ds-button--circle:not(.ds-button--disabled)')),
        attach: rect(previous?.matches('[role=button]') ? previous : previous?.querySelector('[role=button]') || previous)};
    }
    else return;
    send({channel: 'shell-page-v1', type: 'control-result', id: value.id, payload: JSON.stringify(result)}, origin);
  });

  async function onboardingLoginStatus() {
    const abort = new AbortController();
    const timeout = setTimeout(() => abort.abort(), 3500);
    try {
      const raw = localStorage.getItem('userToken');
      let stored = raw;
      try { stored = JSON.parse(raw); } catch (_) {}
      const token = typeof stored === 'string' ? stored : stored?.value || stored?.token || stored?.access_token;
      if (typeof token !== 'string' || !token.trim()) return {state: 'waiting'};
      const response = await fetch('/api/v0/users/current', {
        method: 'GET', credentials: 'same-origin', cache: 'no-store', redirect: 'error',
        headers: {authorization: /^Bearer /i.test(token) ? token : 'Bearer ' + token}, signal: abort.signal,
      });
      if (response.status === 401) return {state: 'waiting'};
      const body = await response.json();
      const data = body?.data?.biz_data;
      const account = data?.user || data?.account || data;
      const chat = account?.chat;
      function restricted(value) {
        if (!value || typeof value !== 'object') return false;
        return Object.entries(value).some(([key, field]) => {
          if (['is_muted', 'is_banned', 'is_suspended', 'is_disabled'].includes(key)) return field === true;
          if (['can_send_message', 'can_send', 'can_chat', 'can_speak'].includes(key)) return field === false;
          if (key === 'status' && typeof field === 'string') return /muted|banned|suspend|禁言|封禁|限制发言/i.test(field);
          return restricted(field);
        });
      }
      let muteUntil = Number(chat?.mute_until || account?.mute_until || 0);
      if (muteUntil && muteUntil < 1e12) muteUntil *= 1000;
      const alerts = Array.from(document.querySelectorAll('[role=alert],[role=status],[aria-live=assertive],[role=dialog],[class*=toast],[class*=notice],[class*=ban],[class*=mute]'))
        .filter(element => element.getClientRects().length)
        .map(element => (element.innerText || element.textContent || '').slice(0, 512));
      const notice = [body?.msg, body?.data?.biz_msg, ...alerts].filter(Boolean).join(' ').slice(0, 4000);
      const username = [account?.display_name, account?.nickname, account?.username, account?.name]
        .find(value => typeof value === 'string' && value.trim());
      return {
        state: response.ok ? 'checked' : 'unavailable',
        authenticated: response.ok && body?.code === 0 && body?.data?.biz_code === 0 && Boolean(account?.id || account?.user_id),
        muted: restricted(account) || muteUntil > Date.now(), notice,
        username: username?.trim().slice(0, 160) || 'DeepSeek 用户',
      };
    } catch (_) {
      return {state: 'unavailable'};
    } finally {
      clearTimeout(timeout);
    }
  }
})();
