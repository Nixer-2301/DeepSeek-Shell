package com.local.deepseekshell;

final class OnboardingStartPolicy {
  private OnboardingStartPolicy() {}

  static boolean shouldShow(boolean hasOfficialSession, boolean hasApiKey, boolean hasLegacyBackup) {
    return !hasOfficialSession && !hasApiKey && !hasLegacyBackup;
  }
}
