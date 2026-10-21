package com.local.deepseekshell;

import android.view.View;
import android.widget.AdapterView;
import android.widget.RadioButton;
import android.widget.Spinner;
import android.widget.Switch;
import org.json.JSONObject;

/** A real selection enables its active source; initial Spinner callbacks do not. */
public final class PromptSelectionBinding {
  private PromptSelectionBinding() {}
  public static boolean hasSelection(boolean local, String builtin, String preset) {
    return !(local ? preset : builtin).isEmpty();
  }
  public static void bind(Spinner builtin, Spinner preset, Switch enabled,
                          RadioButton local, JSONObject draft) {
    watch(builtin, false, enabled, local, draft);
    watch(preset, true, enabled, local, draft);
    PromptMultiPicker.bind(builtin, enabled, local, draft);
  }
  private static void watch(Spinner spinner, boolean isLocal, Switch enabled,
                             RadioButton local, JSONObject draft) {
    final int[] previous = {spinner.getSelectedItemPosition()};
    final AdapterView.OnItemSelectedListener existing = spinner.getOnItemSelectedListener();
    spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
      public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
        boolean changed = position != previous[0]; previous[0] = position;
        if (changed && local.isChecked() == isLocal) {
          enabled.setChecked(position > 0);
          try { draft.put("promptSelectionChanged", true); } catch (Exception ignored) {}
        }
        if (existing != null) existing.onItemSelected(parent, view, position, id);
      }
      public void onNothingSelected(AdapterView<?> parent) {
        if (existing != null) existing.onNothingSelected(parent);
      }
    });
  }
}
