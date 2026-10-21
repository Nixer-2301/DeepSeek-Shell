package com.local.deepseekshell;

import java.nio.ByteBuffer;
import java.security.MessageDigest;
import org.json.JSONObject;

/** Implements the documented ALTCHA proof; the server remains responsible for verification. */
final class MarketChallenge {
  static String solve(JSONObject challenge) throws Exception {
    JSONObject p = challenge.optJSONObject("parameters");
    if (p == null
        || !"SHA-256".equals(p.optString("algorithm"))
        || challenge.optString("signature").isEmpty())
      throw new IllegalArgumentException("人机验证格式不兼容，请稍后重试");
    int cost = p.optInt("cost", 1), length = p.optInt("keyLength", 32);
    String prefix = p.optString("keyPrefix").toLowerCase(java.util.Locale.ROOT);
    if (cost < 1 || cost > 100 || length < prefix.length() || length > 64 || !prefix.matches("[a-f0-9]{1,4}"))
      throw new IllegalArgumentException("人机验证参数超出支持范围");
    byte[] salt = hex(p.optString("salt")), nonce = hex(p.optString("nonce"));
    MessageDigest sha = MessageDigest.getInstance("SHA-256");
    long deadline = System.nanoTime() + 8000000000L;
    for (int counter = 0; counter < 1000000; counter++) {
      if (Thread.currentThread().isInterrupted()
          || p.optLong("expiresAt", 0) < System.currentTimeMillis() / 1000)
        throw new IllegalArgumentException("人机验证已过期，请重新验证");
      if (System.nanoTime() > deadline)
        throw new IllegalArgumentException("安全验证超时，请稍后重试");
      byte[] value =
          ByteBuffer.allocate(salt.length + nonce.length + 4)
              .put(salt)
              .put(nonce)
              .putInt(counter)
              .array();
      for (int i = 0; i < cost; i++) value = sha.digest(value);
      char[] out = new char[64];
      final String digits = "0123456789abcdef";
      for (int i = 0; i < value.length; i++) {
        out[i * 2] = digits.charAt((value[i] & 255) >>> 4);
        out[i * 2 + 1] = digits.charAt(value[i] & 15);
      }
      String derived = new String(out, 0, length);
      if (derived.startsWith(prefix))
        return new JSONObject()
            .put("challenge", challenge)
            .put("solution", new JSONObject().put("counter", counter).put("derivedKey", derived))
            .toString();
    }
    throw new IllegalArgumentException("人机验证暂未完成，请重试");
  }

  private static byte[] hex(String value) {
    if (!value.matches("[a-fA-F0-9]{2,256}") || value.length() % 2 != 0)
      throw new IllegalArgumentException("无效的验证挑战");
    byte[] result = new byte[value.length() / 2];
    for (int i = 0; i < result.length; i++)
      result[i] = (byte) Integer.parseInt(value.substring(i * 2, i * 2 + 2), 16);
    return result;
  }
}
