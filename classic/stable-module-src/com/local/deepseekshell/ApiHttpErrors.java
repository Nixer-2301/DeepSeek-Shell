package com.local.deepseekshell;

/** User-facing explanations for provider HTTP failures. Never includes response bodies or credentials. */
public final class ApiHttpErrors {
    private ApiHttpErrors() {}

    public static String message(int status) {
        switch (status) {
            case 400: return "API 请求参数无效（HTTP 400），请检查模型、消息或工具参数";
            case 401: return "API Key 无效或已失效（HTTP 401），请检查连接配置";
            case 402: return "API 账户余额不足（HTTP 402），请检查账户余额或套餐";
            case 403: return "API 请求被拒绝（HTTP 403），当前账号或模型可能没有权限";
            case 404: return "API 地址或模型不存在（HTTP 404），请检查端点和模型名称";
            case 408: return "API 请求超时（HTTP 408），请稍后重试";
            case 409: return "API 请求发生冲突（HTTP 409），请稍后重试";
            case 413: return "API 请求内容过大（HTTP 413），请减少上下文或附件";
            case 422: return "API 请求格式或工具消息结构无效（HTTP 422），请检查请求模式、消息顺序和工具参数";
            case 429: return "API 请求过于频繁（HTTP 429），请稍后重试";
            case 500: return "API 服务内部错误（HTTP 500），请稍后重试";
            case 502: return "API 网关错误（HTTP 502），请稍后重试";
            case 503: return "API 服务暂时不可用（HTTP 503），请稍后重试";
            case 504: return "API 服务响应超时（HTTP 504），请稍后重试";
            default: return "API 返回 HTTP " + status + "，请求未完成";
        }
    }
}
