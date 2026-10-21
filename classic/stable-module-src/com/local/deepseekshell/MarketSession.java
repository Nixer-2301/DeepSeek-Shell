package com.local.deepseekshell;

import android.content.Context;
import android.content.SharedPreferences;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import android.util.Base64;
import java.net.HttpCookie;
import java.security.KeyStore;
import java.util.List;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

/** Only mk_sess is retained, encrypted with an app-private Android Keystore key. */
final class MarketSession implements MarketApi.Session {
  private final SharedPreferences prefs;
  private final MarketCookies cookies = new MarketCookies();
  private static final String URL = MarketApi.ORIGIN + "/market/";
  private static final String ALIAS = "shell-market-session-v1";

  MarketSession(Context context) {
    prefs = context.getSharedPreferences("shell_market_auth_v1", Context.MODE_PRIVATE);
    try {
      String stored = prefs.getString("encryptedSession", "");
      if (!stored.isEmpty()) {
        String[] pieces = stored.split(":", 2);
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(
            Cipher.DECRYPT_MODE,
            key(),
            new GCMParameterSpec(128, Base64.decode(pieces[0], Base64.NO_WRAP)));
        String value =
            new String(cipher.doFinal(Base64.decode(pieces[1], Base64.NO_WRAP)), "UTF-8");
        cookies.accept(
            URL,
            java.util.Collections.singletonList(
                "mk_sess=" + value + "; Path=/market/; Secure; HttpOnly; SameSite=Lax"));
      } else {
        // Optional one-time migration from the previous client. Missing WebView is harmless.
        try {
          String legacy = android.webkit.CookieManager.getInstance().getCookie(URL);
          if (legacy != null)
            for (String part : legacy.split(";"))
              if (part.trim().startsWith("mk_sess="))
                accept(
                    URL,
                    java.util.Collections.singletonList(
                        part.trim() + "; Path=/market/; Secure; HttpOnly"));
        } catch (Exception ignored) {
        }
      }
    } catch (Exception ignored) {
      prefs.edit().remove("encryptedSession").apply();
    }
  }

  @Override
  public String cookies(String url) {
    return url.startsWith(MarketApi.ORIGIN + "/market/") ? cookies.cookies(url) : "";
  }

  @Override
  public void accept(String url, List<String> values) {
    if (values == null) return;
    for (String header : values) {
      cookies.accept(url, java.util.Collections.singletonList(header));
      try {
        for (HttpCookie cookie : HttpCookie.parse(header))
          if (cookie.getName().equals("mk_sess")) {
            if (cookie.getValue().isEmpty() || cookie.getMaxAge() == 0) {
              forget();
              continue;
            }
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(Cipher.ENCRYPT_MODE, key());
            String value =
                Base64.encodeToString(cipher.getIV(), Base64.NO_WRAP)
                    + ":"
                    + Base64.encodeToString(
                        cipher.doFinal(cookie.getValue().getBytes("UTF-8")), Base64.NO_WRAP);
            prefs.edit().putString("encryptedSession", value).apply();
          }
      } catch (Exception ignored) {
        /* A locked keystore must not break a live session. */
      }
    }
  }

  void forget() {
    prefs.edit().remove("encryptedSession").apply();
    cookies.forget();
  }

  private SecretKey key() throws Exception {
    KeyStore store = KeyStore.getInstance("AndroidKeyStore");
    store.load(null);
    if (store.containsAlias(ALIAS)) return (SecretKey) store.getKey(ALIAS, null);
    KeyGenerator generator =
        KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore");
    generator.init(
        new KeyGenParameterSpec.Builder(
                ALIAS, KeyProperties.PURPOSE_ENCRYPT | KeyProperties.PURPOSE_DECRYPT)
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .build());
    return generator.generateKey();
  }
}
