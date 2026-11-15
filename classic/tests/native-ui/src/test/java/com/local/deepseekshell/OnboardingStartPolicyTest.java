package com.local.deepseekshell;

import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class OnboardingStartPolicyTest {
  @Test public void onlyBlankInstallWithoutBackupShowsOnboarding() {
    for (int flags = 0; flags < 8; flags++) {
      boolean hasOfficial = (flags & 1) != 0;
      boolean hasApiKey = (flags & 2) != 0;
      boolean hasBackup = (flags & 4) != 0;
      assertEquals(flags == 0, OnboardingStartPolicy.shouldShow(hasOfficial, hasApiKey, hasBackup));
    }
  }
}
