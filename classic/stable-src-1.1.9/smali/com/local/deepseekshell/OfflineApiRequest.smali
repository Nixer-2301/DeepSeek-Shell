.class public final Lcom/local/deepseekshell/OfflineApiRequest;
.super Ljava/lang/Object;
.source "OfflineApiRequest.java"

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static effort(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    if-eqz p0, :none
    const-string v0, "-medium-"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :none
    const-string p0, "medium"
    return-object p0
    :none
    const-string p0, "none"
    return-object p0
.end method

.method public static mode(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    :configured
    const-string p1, "apiRequestMode"
    const-string v0, "chat_completions"
    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string p1, "responses"
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    const-string p1, "anthropic_messages"
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done
    return-object v0
    :done
    return-object p1
.end method

.method public static isAnthropic(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 1
    invoke-static {p0, p1}, Lcom/local/deepseekshell/OfflineApiRequest;->mode(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string p1, "anthropic_messages"
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static body(Lorg/json/JSONObject;Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 8
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    const-string v1, "model"
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "stream"
    const/4 v2, 0x1
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V
    const-string v1, "level"
    const-string v2, "low"
    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "safety_check"
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-static {p0, p2}, Lcom/local/deepseekshell/OfflineApiRequest;->mode(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v3, "responses"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :check_anthropic
    const-string v1, "input"
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    const-string v3, "effort"
    invoke-static {p2}, Lcom/local/deepseekshell/OfflineApiRequest;->effort(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v3, "reasoning"
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :responses_store
    const-string p0, "store"
    const/4 p1, 0x0
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    return-object v0

    :check_anthropic
    const-string v3, "anthropic_messages"
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :chat
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const/4 v4, 0x0
    :anthropic_loop
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I
    move-result v5
    if-ge v4, v5, :anthropic_done
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "role"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v7, "system"
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :anthropic_message
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I
    move-result v6
    if-lez v6, :anthropic_system_content
    const-string v6, "\n\n"
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :anthropic_system_content
    const-string v6, "content"
    const-string v7, ""
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :anthropic_next
    :anthropic_message
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :anthropic_next
    add-int/lit8 v4, v4, 0x1
    goto :anthropic_loop
    :anthropic_done
    const-string p0, "messages"
    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I
    move-result p0
    if-lez p0, :anthropic_tokens
    const-string p0, "system"
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :anthropic_tokens
    const-string p0, "max_tokens"
    const/16 p1, 0x2000
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    invoke-static {p2}, Lcom/local/deepseekshell/OfflineApiRequest;->effort(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string p1, "medium"
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :anthropic_return
    new-instance p0, Lorg/json/JSONObject;
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    const-string p1, "type"
    const-string p2, "enabled"
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string p1, "budget_tokens"
    const/16 p2, 0x1000
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    const-string p1, "thinking"
    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :anthropic_return
    return-object v0

    :chat
    const-string v1, "messages"
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "reasoning_effort"
    invoke-static {p2}, Lcom/local/deepseekshell/OfflineApiRequest;->effort(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    new-instance p0, Lorg/json/JSONObject;
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    const-string p1, "include_usage"
    const/4 p2, 0x1
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    const-string p1, "stream_options"
    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    return-object v0
.end method

.method public static url(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    invoke-static {p0, p1}, Lcom/local/deepseekshell/OfflineApiRequest;->mode(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "endpoint"
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static {p0}, Lcom/local/deepseekshell/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string p1, "responses"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_anthropic_url
    invoke-static {p0}, Lcom/local/deepseekshell/ApiModelEndpoint;->responses(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
    :check_anthropic_url
    const-string p1, "anthropic_messages"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :done
    const-string p1, "/chat/completions$"
    const-string v0, "/messages"
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    :done
    return-object p0
.end method

