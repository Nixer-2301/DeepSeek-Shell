package com.local.deepseekshell;

import java.util.Locale;

/** Decides whether a read-only account probe is sufficient to finish onboarding. */
final class OnboardingLoginEligibility {
  enum State { WAITING, MUTED, READY }

  private OnboardingLoginEligibility() {}

  static State evaluate(boolean hasCredential, boolean hasUsableCookie, boolean requestSucceeded,
      boolean accountIdentified, boolean muted, String accountAndPageText) {
    if (muted || isMutedNotice(accountAndPageText)) return State.MUTED;
    if (!hasCredential || !hasUsableCookie || !requestSucceeded || !accountIdentified) return State.WAITING;
    return State.READY;
  }

  static boolean isMutedNotice(String text) {
    String value = text == null ? "" : text.toLowerCase(Locale.ROOT);
    return value.contains("您已被禁言") || value.contains("账号被禁言") || value.contains("账户被禁言")
        || value.contains("当前账号无法发言") || value.contains("当前账户无法发言")
        || value.contains("无法发言") || value.contains("禁止发言") || value.contains("限制发言")
        || value.contains("账号已封禁") || value.contains("账户已封禁")
        || value.contains("you are muted") || value.contains("account is muted")
        || value.contains("unable to send messages") || value.contains("account suspended")
        || value.contains("account is banned");
  }
}
