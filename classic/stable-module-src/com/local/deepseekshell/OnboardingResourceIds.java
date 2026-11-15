package com.local.deepseekshell;

import android.content.Context;
import java.lang.reflect.Field;

/** Resolves the library's generated R fields against the host APK resource table. */
final class OnboardingResourceIds {
  private static boolean initialized;

  private OnboardingResourceIds() {}

  static synchronized void initialize(Context context) {
    if (initialized) return;
    try {
      Class<?> root = Class.forName("temp.shell.nixer.R");
      for (Class<?> group : root.getDeclaredClasses()) {
        String type = group.getSimpleName().toLowerCase(java.util.Locale.ROOT);
        for (Field field : group.getDeclaredFields()) {
          if (field.getType() != int.class || !field.getName().startsWith("ob_")) continue;
          int id = context.getResources().getIdentifier(field.getName(), type, context.getPackageName());
          if (id == 0) throw new IllegalStateException("Missing onboarding resource: " + type + "/" + field.getName());
          field.setAccessible(true);
          field.setInt(null, id);
        }
      }
      initialized = true;
    } catch (RuntimeException error) {
      throw error;
    } catch (Exception error) {
      throw new IllegalStateException("Unable to initialize onboarding resources", error);
    }
  }
}
