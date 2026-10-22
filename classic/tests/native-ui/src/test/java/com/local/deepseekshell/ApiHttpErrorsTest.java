package com.local.deepseekshell;

import org.junit.Test;
import static org.junit.Assert.*;

public class ApiHttpErrorsTest {
    @Test public void commonProvider4xxStatusesHaveActionableMessages() {
        assertTrue(ApiHttpErrors.message(400).contains("参数无效"));
        assertTrue(ApiHttpErrors.message(401).contains("API Key"));
        assertTrue(ApiHttpErrors.message(402).contains("余额不足"));
        assertTrue(ApiHttpErrors.message(403).contains("权限"));
        assertTrue(ApiHttpErrors.message(404).contains("不存在"));
        assertTrue(ApiHttpErrors.message(413).contains("内容过大"));
        assertTrue(ApiHttpErrors.message(422).contains("消息结构无效"));
        assertTrue(ApiHttpErrors.message(429).contains("过于频繁"));
    }
    @Test public void serverAndUnknownStatusesRemainSafeAndDoNotEchoResponseContent() {
        assertTrue(ApiHttpErrors.message(500).contains("服务内部错误"));
        assertTrue(ApiHttpErrors.message(503).contains("暂时不可用"));
        assertEquals("API 返回 HTTP 418，请求未完成",ApiHttpErrors.message(418));
        assertFalse(ApiHttpErrors.message(422).contains("Bearer"));
    }
}
