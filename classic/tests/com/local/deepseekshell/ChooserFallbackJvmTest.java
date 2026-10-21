package com.local.deepseekshell;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public final class ChooserFallbackJvmTest {
    public static void main(String[] args) {
        List<String> normal = new ArrayList<>();
        ChooserFallback.launch(normal::add);
        if (!normal.equals(Arrays.asList(ChooserFallback.OPEN_DOCUMENT)))
            throw new AssertionError("normal document picker path failed: " + normal);

        List<String> fallback = new ArrayList<>();
        ChooserFallback.launch(action -> {
            fallback.add(action);
            if (ChooserFallback.OPEN_DOCUMENT.equals(action))
                throw new IllegalStateException("no document provider");
        });
        if (!fallback.equals(Arrays.asList(ChooserFallback.OPEN_DOCUMENT, ChooserFallback.GET_CONTENT)))
            throw new AssertionError("content-provider fallback failed: " + fallback);
        System.out.println("chooser fallback: normal and missing-document-provider paths passed");
    }
}
