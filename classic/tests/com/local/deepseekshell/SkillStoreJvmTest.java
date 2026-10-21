package com.local.deepseekshell;

import java.io.ByteArrayInputStream;
import java.nio.charset.StandardCharsets;

public final class SkillStoreJvmTest {
    public static void main(String[] args) throws Exception {
        byte[] valid = "# Example\ncontent".getBytes(StandardCharsets.UTF_8);
        String value = SkillStore.readUtf8(new ByteArrayInputStream(valid), valid.length);
        if (!"# Example\ncontent".equals(value)) throw new AssertionError("UTF-8 content changed");

        boolean rejected = false;
        try {
            SkillStore.readUtf8(new ByteArrayInputStream(valid), valid.length - 1);
        } catch (IllegalArgumentException expected) {
            rejected = true;
        }
        if (!rejected) throw new AssertionError("Oversized SKILL input was accepted");
        System.out.println("skill-store: UTF-8 and byte limit checks passed");
    }
}
