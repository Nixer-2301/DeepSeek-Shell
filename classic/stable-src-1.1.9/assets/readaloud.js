/* Enables DeepSeek's own read-aloud UI without adding a separate TTS service. */
(() => {
  'use strict';
  if (window !== window.top || location.hostname !== 'chat.deepseek.com' || window.__shellReadAloud) return;

  const runtimeWindow = window;

  function install(onStatus) {
    let featureDescriptor, readerDescriptor, originalFeature, patchedFeature;
    let disposed = false, installed = false, timer = 0, runtime = null;
    let registering = false, chunkQueue = null, registration = null;
    let originalFactory = null, patchedFactory = null, featureStore = null;
    let originalReader = null, patchedReader = null, featureReader = null, originalStartDescriptor = null;
    let ttsPrototype = null, originalStart = null, patchedStart = null;
    let runtimeEnsureDescriptor = null, originalEnsure = null, patchedEnsure = null;
    let activeEngine = null;
    let apiAudio = null, apiAudioUrl = '', apiAudioButton = null, apiRequest = 0;
    let apiAudioLabel = null, apiAudioIcon = null, apiAnimationStyle = null;
    let projectedConfigs = new WeakMap();
    let status = '\u6b63\u5728\u68c0\u6d4b\u6717\u8bfb\u5165\u53e3\u2026';

    function update(next) {
      if (!disposed && next !== status) {
        status = next;
        if (typeof onStatus === 'function') onStatus(next);
      }
    }

    function enable(name, value) {
      if (disposed || name !== 'model_configs' || !Array.isArray(value)) return value;
      if (!value.length) {
        update('\u7b49\u5f85\u767b\u5f55\u53ca\u9875\u9762\u52a0\u8f7d\u3002');
        return value;
      }
      if (value.length > 100 || value.some(item => !item || typeof item !== 'object' || Array.isArray(item) || typeof item.model_type !== 'string')) {
        update('\u9875\u9762\u7ed3\u6784\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u5e94\u7528\u3002');
        return value;
      }
      if (!projectedConfigs.has(value)) {
        projectedConfigs.set(value, value.map(item => {
          if (item.tts_feature) return item;
          return Object.assign({}, item, {tts_feature: {}});
        }));
      }
      update('\u5b98\u65b9\u6717\u8bfb\u5165\u53e3\u5df2\u5f00\u542f\u3002');
      return projectedConfigs.get(value);
    }

    function removeRegistration() {
      if (!chunkQueue || !registration) return;
      const index = chunkQueue.indexOf(registration);
      if (index >= 0) chunkQueue.splice(index, 1);
    }

    function restore(owner, name, replacement, descriptor) {
      if (!owner || owner[name] !== replacement) return;
      if (descriptor) Object.defineProperty(owner, name, descriptor);
      else delete owner[name];
    }

    function showApiAnimation(playing) {
      if (!apiAnimationStyle) {
        apiAnimationStyle = document.createElement('style');
        apiAnimationStyle.textContent = '.db183363 > [data-shell-tts-animation] ~ * { display: none !important; }';
        document.head.append(apiAnimationStyle);
      }
      const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      const bars = [1, 5, 9, 13].map((x, index) => {
        const rect = (height, animation, opacity = 1) =>
          `<rect x="${x}" y="${(16 - height) / 2}" width="2" height="${height}" rx="1" fill-opacity="${opacity}">${animation}</rect>`;
        if (!playing) {
          const pulse = reducedMotion ? '' : `<animate attributeName="fill-opacity" values=".24;1;.24;.24" keyTimes="0;.125;.25;1" dur="1.5s" begin="${[0, -1.125, -.75, -.375][index]}s" repeatCount="indefinite"></animate>`;
          return rect(4, pulse, .24);
        }
        const wave = (name, values) => `<animate attributeName="${name}" values="${values}" keyTimes="0;0.5;1" calcMode="spline" keySplines=".42 0 .58 1;.42 0 .58 1" dur="1.6s" begin="${[0, -1.2, -.8, -.4][index]}s" repeatCount="indefinite"></animate>`;
        return rect(reducedMotion ? [8, 14, 10, 6][index] : 14, reducedMotion ? '' : wave('height', '14;4;14') + wave('y', '1;6;1'));
      }).join('');
      apiAudioIcon?.remove();
      apiAudioButton.insertAdjacentHTML('afterbegin', `<svg data-shell-tts-animation="${playing ? 'playing' : 'loading'}" width="16" height="16" viewBox="0 0 16 16" aria-hidden="true" style="display:block;fill:var(--dsw-alias-brand-primary,#3964fe)">${bars}</svg>`);
      apiAudioIcon = apiAudioButton.firstElementChild;
    }

    function stopPlayback() {
      ++apiRequest;
      if (apiAudioButton) {
        if (apiAudio) {
          apiAudio.pause();
          apiAudio.src = '';
        }
        apiAudio = null;
        if (apiAudioUrl) URL.revokeObjectURL(apiAudioUrl);
        apiAudioUrl = '';
        apiAudioIcon?.remove();
        apiAudioIcon = null;
        if (apiAudioLabel === null) apiAudioButton.removeAttribute('aria-label');
        else apiAudioButton.setAttribute('aria-label', apiAudioLabel);
        apiAudioButton.removeAttribute('aria-busy');
        apiAudioButton = null;
        return true;
      }
      if (!activeEngine) return false;
      try {
        if (activeEngine.getState().status === 'idle') return false;
        activeEngine.stop('voice_change');
        return true;
      } catch {
        return false;
      }
    }

    function dispose() {
      if (disposed) return;
      stopPlayback();
      disposed = true;
      apiAnimationStyle?.remove();
      if (timer) runtimeWindow.clearTimeout(timer);
      runtimeWindow.removeEventListener('load', probe);
      if (registering) Promise.resolve().then(removeRegistration);
      else removeRegistration();
      try {
        if (runtime?.m?.[7586] === patchedFactory) runtime.m[7586] = originalFactory;
        restore(featureStore, 'getLatestFeature', patchedFeature, featureDescriptor);
        restore(featureReader, 'get', patchedReader, readerDescriptor);
        restore(ttsPrototype, 'start', patchedStart, originalStartDescriptor);
        restore(runtime, 'e', patchedEnsure, runtimeEnsureDescriptor);
        if (installed) featureStore.notifyUpdate();
      } catch {}
      projectedConfigs = new WeakMap();
      activeEngine = null;
    }

    function bindApiReadAloud() {
      document.addEventListener('click', async event => {
        if (disposed) return;
        const button = event.target?.closest?.('button.db183363,[role="button"].db183363');
        if (!button) return;
        if (apiAudioButton === button) {
          event.preventDefault();
          event.stopImmediatePropagation();
          if (apiAudio) stopPlayback();
          return;
        }
        const label = [button.getAttribute('aria-label'), button.getAttribute('title'), button.textContent]
          .filter(Boolean).join(' ');
        if (!/(朗读|语音|read\s*aloud|listen)/i.test(label) || !window.ShellHost?.speechTts) return;
        const row = button.closest('[data-virtual-list-item-key]');
        const content = button.closest('.ds-assistant-message-main-content, [data-message-role="assistant"]')
          || row?.querySelector('.ds-assistant-message-main-content, [data-message-role="assistant"]');
        if (!content) return;
        const clone = content.cloneNode(true);
        clone.querySelectorAll('button,[role="button"],details,[data-shell-inline-control]').forEach(node => node.remove());
        const text = (clone.innerText || clone.textContent || '').trim();
        if (!text) return;
        event.preventDefault();
        event.stopImmediatePropagation();
        stopPlayback();
        const request = apiRequest, page = location.pathname;
        apiAudioButton = button;
        apiAudioLabel = button.getAttribute('aria-label');
        button.setAttribute('aria-label', '正在生成语音');
        button.setAttribute('aria-busy', 'true');
        const failPlayback = error => {
          if (request !== apiRequest) return;
          stopPlayback();
          window.ShellHost?.notice?.(error?.message || 'DeepSeek TTS 调用失败', 'warning');
        };
        try {
          showApiAnimation(false);
          const result = await window.ShellHost.speechTts({text, format: 'wav', filter_markdown: true});
          if (disposed || request !== apiRequest) return;
          if (page !== location.pathname || !button.isConnected) { stopPlayback(); return; }
          if (result?.ok !== true || !result.base64) throw Error(result?.error || 'TTS 未返回音频');
          const bytes = Uint8Array.from(atob(result.base64), value => value.charCodeAt(0));
          apiAudioUrl = URL.createObjectURL(new Blob([bytes], {type: result.mime || 'audio/wav'}));
          apiAudio = new Audio(apiAudioUrl);
          const audio = apiAudio;
          audio.addEventListener('playing', () => {
            if (request !== apiRequest) return;
            if (page !== location.pathname || !button.isConnected) { stopPlayback(); return; }
            button.removeAttribute('aria-busy');
            button.setAttribute('aria-label', '停止朗读');
            showApiAnimation(true);
          }, {once: true});
          audio.addEventListener('ended', () => {
            if (request === apiRequest) stopPlayback();
          }, {once: true});
          audio.addEventListener('error', () => failPlayback(audio.error), {once: true});
          await audio.play();
        } catch (error) {
          failPlayback(error);
        }
      }, true);
    }

    function hookTtsEngine() {
      if (disposed || ttsPrototype || !runtime?.m) return;
      const factory = runtime.m[6415];
      if (typeof factory !== 'function' || !/TtsEngine disposed/.test(Function.prototype.toString.call(factory))) return;
      try {
        const exported = runtime(6415);
        const prototype = exported?.TtsEngine?.prototype;
        if (!prototype || typeof prototype.start !== 'function' || typeof prototype.stop !== 'function' || typeof prototype.getState !== 'function') return;
        const descriptor = Object.getOwnPropertyDescriptor(prototype, 'start');
        if (!descriptor || typeof descriptor.value !== 'function' || !descriptor.configurable) return;
        const start = descriptor.value;
        const replacement = function(...args) {
          if (!disposed) activeEngine = this;
          return start.apply(this, args);
        };
        Object.defineProperty(prototype, 'start', Object.assign({}, descriptor, {value: replacement}));
        ttsPrototype = prototype;
        originalStartDescriptor = descriptor;
        originalStart = start;
        patchedStart = replacement;
      } catch {}
    }

    function fail() {
      update('\u672a\u68c0\u6d4b\u5230\u5b98\u65b9\u6717\u8bfb\u5165\u53e3\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u5e94\u7528\u3002');
      dispose();
    }

    function connect(candidate) {
      if (disposed || installed) return;
      const store = candidate?.iM;
      if (!store || store.reportScope !== 'model' || typeof store.getLatestFeature !== 'function' || typeof store.notifyUpdate !== 'function' || !store.reader || typeof store.reader.get !== 'function') {
        fail();
        return;
      }
      featureStore = store;
      featureReader = store.reader;
      originalFeature = store.getLatestFeature;
      originalReader = featureReader.get;
      featureDescriptor = Object.getOwnPropertyDescriptor(store, 'getLatestFeature');
      readerDescriptor = Object.getOwnPropertyDescriptor(featureReader, 'get');
      patchedFeature = function(name) { return enable(name, originalFeature.apply(this, arguments)); };
      patchedReader = function(name) { return enable(name, originalReader.apply(this, arguments)); };
      try {
        Object.defineProperty(store, 'getLatestFeature', {configurable: true, writable: true, value: patchedFeature});
        Object.defineProperty(featureReader, 'get', {configurable: true, writable: true, value: patchedReader});
        installed = true;
        if (timer) runtimeWindow.clearTimeout(timer);
        runtimeWindow.removeEventListener('load', probe);
        store.getLatestFeature('model_configs', []);
        store.notifyUpdate();
      } catch {
        fail();
      }
    }

    function probe() {
      if (disposed || installed || !runtime) return;
      try { connect(runtime(7586)); } catch { fail(); }
    }

    try {
      bindApiReadAloud();
      runtimeWindow.addEventListener('load', probe, {once: true});
      timer = runtimeWindow.setTimeout(fail, 15000);
      chunkQueue = runtimeWindow.rspackChunk_deepseek_chat ||= [];
      if (!Array.isArray(chunkQueue) || typeof chunkQueue.push !== 'function') {
        fail();
        return null;
      }
      registration = [[`shell-readaloud-${Date.now()}-${Math.random().toString(36).slice(2)}`], {}, value => {
        registering = true;
        try {
          runtime = value;
          const factory = runtime?.m?.[7586];
          if (typeof runtime !== 'function' || typeof factory !== 'function') return fail();
          const source = Function.prototype.toString.call(factory);
          if (!/scope\s*:\s*["']model["']/.test(source) || !/getLatestFeature\(["']model_configs["']/.test(source)) return fail();
          originalFactory = factory;
          patchedFactory = function(module) {
            const result = originalFactory.apply(this, arguments);
            try { connect(module.exports); } catch { fail(); }
            return result;
          };
          runtime.m[7586] = patchedFactory;
          if (runtime.m[7586] !== patchedFactory) return fail();
          hookTtsEngine();
          if (!patchedEnsure && typeof runtime.e === 'function') {
            runtimeEnsureDescriptor = Object.getOwnPropertyDescriptor(runtime, 'e');
            originalEnsure = runtime.e;
            patchedEnsure = function(chunk) {
              const pending = originalEnsure.apply(this, arguments);
              if (disposed || chunk !== 74268 || !pending || typeof pending.then !== 'function') return pending;
              return pending.then(value => { hookTtsEngine(); return value; });
            };
            try { Object.defineProperty(runtime, 'e', Object.assign({}, runtimeEnsureDescriptor || {configurable: true, writable: true}, {value: patchedEnsure})); }
            catch { patchedEnsure = null; }
          }
          if (document.readyState === 'complete') probe();
        } finally {
          registering = false;
        }
      }];
      chunkQueue.push(registration);
    } catch {
      fail();
    }

    return {dispose, getStatus: () => status, stopPlayback};
  }

  let lastStatus = '';
  const controller = install(status => { lastStatus = status; });
  if (!controller) return;
  Object.defineProperty(window, '__shellReadAloud', {
    value: {getStatus: () => lastStatus || controller.getStatus(), stop: controller.stopPlayback},
    configurable: false,
    writable: false
  });
  window.addEventListener('pagehide', controller.dispose, {once: true});
})();
