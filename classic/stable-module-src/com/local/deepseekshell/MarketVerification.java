package com.local.deepseekshell;

/** A proof belongs to one live form and one submit attempt; credentials are never stored here. */
final class MarketVerification {
  private String proof = "";
  private long expiresAt;
  private int generation;
  private boolean solving;

  int begin() { generation++; solving = true; proof = ""; expiresAt = 0; return generation; }
  boolean complete(int ticket, String value, long expiry) {
    if (ticket != generation || !solving || value == null || value.isEmpty()) return false;
    proof = value; expiresAt = expiry; solving = false; return true;
  }
  boolean fail(int ticket) {
    if (ticket != generation) return false;
    solving = false; proof = ""; expiresAt = 0; return true;
  }
  boolean solving() { return solving; }
  boolean ready(long now) { return !proof.isEmpty() && now + 15000 < expiresAt; }
  boolean expired(long now) { return !proof.isEmpty() && !ready(now); }
  String take(long now) {
    if (!ready(now)) return "";
    String result = proof; proof = ""; expiresAt = 0; return result;
  }
}
