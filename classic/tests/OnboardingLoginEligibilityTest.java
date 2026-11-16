package com.local.deepseekshell;

public final class OnboardingLoginEligibilityTest {
  public static void main(String[] args) {
    check(OnboardingLoginEligibility.evaluate(false, true, true, true, false, "")
        == OnboardingLoginEligibility.State.WAITING, "credential is required");
    check(OnboardingLoginEligibility.evaluate(true, false, true, true, false, "")
        == OnboardingLoginEligibility.State.WAITING, "a usable cookie is required");
    check(OnboardingLoginEligibility.evaluate(true, true, false, true, false, "")
        == OnboardingLoginEligibility.State.WAITING, "read-only session validation is required");
    check(OnboardingLoginEligibility.evaluate(true, true, true, false, false, "")
        == OnboardingLoginEligibility.State.WAITING, "a real account identity is required");
    check(OnboardingLoginEligibility.evaluate(true, true, true, true, true, "")
        == OnboardingLoginEligibility.State.MUTED, "muted account cannot complete onboarding");
    check(OnboardingLoginEligibility.evaluate(true, false, false, false, false, "您已被禁言")
        == OnboardingLoginEligibility.State.MUTED, "mute notice is detected without sending");
    check(OnboardingLoginEligibility.evaluate(true, true, true, true, false, "正常账户")
        == OnboardingLoginEligibility.State.READY, "verified speakable account can complete onboarding");
    System.out.println("onboarding login eligibility: session, account, mute and no-send gates passed");
  }

  private static void check(boolean condition, String label) {
    if (!condition) throw new AssertionError(label);
  }
}
