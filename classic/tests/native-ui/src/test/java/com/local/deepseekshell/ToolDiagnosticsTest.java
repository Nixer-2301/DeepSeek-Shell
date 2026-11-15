package com.local.deepseekshell;

import org.json.JSONArray;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class ToolDiagnosticsTest {
    @Test public void onlyTheExplicitDebugVersionEnablesDiagnostics() {
        assertTrue(ToolDiagnostics.isEnabledIdentity("com.test.dss", "1"));
        assertFalse(ToolDiagnostics.isEnabledIdentity("com.nixer.deepseekshell.dev", "1"));
        assertFalse(ToolDiagnostics.isEnabledIdentity("com.test.dss", "1.2.0-dev-5-debug"));
        assertTrue(ToolDiagnostics.isEnabledVersion("1"));
        assertFalse(ToolDiagnostics.isEnabledVersion("1.2.0-dev-5"));
        assertFalse(ToolDiagnostics.isEnabledVersion("1.2.0-debug-extra"));
        assertFalse(ToolDiagnostics.isEnabledVersion(null));
    }

    @Test public void diagnosticAllowlistDropsMessageBodiesCredentialsAndArguments() throws Exception {
        JSONObject input = new JSONObject()
                .put("traceId", "123e4567-e89b-12d3-a456-426614174000")
                .put("phase", "answer_classification")
                .put("elapsedMs", 1432)
                .put("inputKind", "textarea")
                .put("messageId", 42)
                .put("hasFinal", false)
                .put("tagNames", new JSONArray().put("final answer").put("tool_use").put("authorization"))
                .put("toolNames", new JSONArray().put("memory_search").put("private-key-from-args"))
                .put("content", "private chat body")
                .put("prompt", "private API key");
        JSONObject safe = ToolDiagnostics.sanitizeData(input);
        String serialized = safe.toString();
        assertTrue(serialized.contains("final answer"));
        assertTrue(serialized.contains("tool_use"));
        assertTrue(serialized.contains("memory_search"));
        assertTrue(serialized.contains("1432"));
        assertTrue(serialized.contains("textarea"));
        assertFalse(serialized.contains("authorization"));
        assertFalse(serialized.contains("private chat body"));
        assertFalse(serialized.contains("private API key"));
        assertFalse(serialized.contains("private-key-from-args"));
    }
}
