package com.local.deepseekshell;

/** Monotonic-time manual refresh throttle; server cooldown can only extend it. */
final class MarketRefreshGate {
  static final long COOLDOWN_MS = 5000;
  private long availableAt;
  boolean begin(long now, boolean busy) {
    if (busy || remaining(now) > 0) return false;
    availableAt = now + COOLDOWN_MS;
    return true;
  }
  long remaining(long now) { return Math.max(0, availableAt - now); }
  void rateLimited(long now, int seconds) {
    availableAt = Math.max(availableAt, now + Math.max(1, Math.min(86400, seconds)) * 1000L);
  }
}
