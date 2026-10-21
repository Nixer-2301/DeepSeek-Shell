package com.local.deepseekshell;

import java.net.CookieManager;
import java.net.CookiePolicy;
import java.net.URI;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** Dedicated native HTTP cookie jar, independent of the installed Android WebView provider. */
final class MarketCookies implements MarketApi.Session {
  private final CookieManager manager =
      new CookieManager(null, CookiePolicy.ACCEPT_ORIGINAL_SERVER);

  @Override
  public synchronized String cookies(String url) {
    try {
      StringBuilder result = new StringBuilder();
      for (Map.Entry<String, List<String>> entry :
          manager.get(new URI(url), Collections.emptyMap()).entrySet())
        if ("Cookie".equalsIgnoreCase(entry.getKey()))
          for (String value : entry.getValue()) {
            if (result.length() > 0) result.append("; ");
            result.append(value);
          }
      return result.toString();
    } catch (Exception ignored) {
      return "";
    }
  }

  @Override
  public synchronized void accept(String url, List<String> values) {
    try {
      manager.put(new URI(url), Collections.singletonMap("Set-Cookie", values));
    } catch (Exception ignored) {
    }
  }

  synchronized void forget() {
    manager.getCookieStore().removeAll();
  }
}
