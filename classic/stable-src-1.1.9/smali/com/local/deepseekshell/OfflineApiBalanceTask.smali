.class public final Lcom/local/deepseekshell/OfflineApiBalanceTask;
.super Ljava/lang/Object;
.source "OfflineApiBalanceTask.java"

.implements Ljava/lang/Runnable;

.field private final activity:Lcom/local/deepseekshell/MainActivity;
.field private final endpoint:Ljava/lang/String;
.field private final key:Ljava/lang/String;
.field private final button:Landroid/widget/Button;
.field private final status:Landroid/widget/TextView;

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->activity:Lcom/local/deepseekshell/MainActivity;
    iput-object p2, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->endpoint:Ljava/lang/String;
    iput-object p3, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->key:Ljava/lang/String;
    iput-object p4, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->button:Landroid/widget/Button;
    iput-object p5, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->status:Landroid/widget/TextView;
    return-void
.end method

.method private deliver(Ljava/lang/String;)V
    .locals 4
    iget-object v0, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->activity:Lcom/local/deepseekshell/MainActivity;
    new-instance v1, Lcom/local/deepseekshell/OfflineApiBalanceResult;
    iget-object v2, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->button:Landroid/widget/Button;
    iget-object v3, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->status:Landroid/widget/TextView;
    invoke-direct {v1, v0, v2, v3, p1}, Lcom/local/deepseekshell/OfflineApiBalanceResult;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/widget/Button;Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public run()V
    .locals 12
    const/4 v0, 0x0
    :try_start_0
    iget-object v1, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->key:Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :cond_key_ok
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "\u8bf7\u5148\u586b\u5199 API Key"
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1

    :cond_key_ok
    new-instance v2, Ljava/net/URI;
    iget-object v3, p0, Lcom/local/deepseekshell/OfflineApiBalanceTask;->endpoint:Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-direct {v2, v3}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;
    move-result-object v2
    const-string v3, "api.deepseek.com"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :cond_host_ok
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "\u4f59\u989d\u67e5\u8be2\u4ec5\u652f\u6301 api.deepseek.com"
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1

    :cond_host_ok
    new-instance v2, Ljava/net/URL;
    const-string v3, "https://api.deepseek.com/user/balance"
    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v2
    check-cast v2, Ljava/net/HttpURLConnection;
    move-object v0, v2
    const/16 v3, 0x2710
    invoke-virtual {v2, v3}, Ljava/net/URLConnection;->setConnectTimeout(I)V
    invoke-virtual {v2, v3}, Ljava/net/URLConnection;->setReadTimeout(I)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V
    const-string v4, "GET"
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    const-string v4, "Accept"
    const-string v5, "application/json"
    invoke-virtual {v2, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v4, "Authorization"
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Bearer "
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v2, v4, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v1
    const/16 v4, 0xc8
    if-ne v1, v4, :cond_http_error

    new-instance v1, Ljava/io/BufferedReader;
    new-instance v4, Ljava/io/InputStreamReader;
    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v5
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    invoke-direct {v1, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    :goto_read
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :cond_read_done
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I
    move-result v5
    const/high16 v6, 0x20000
    if-gt v5, v6, :cond_too_large
    goto :goto_read

    :cond_too_large
    new-instance v4, Ljava/io/IOException;
    const-string v5, "\u4f59\u989d\u54cd\u5e94\u8fc7\u5927"
    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v4

    :cond_read_done
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    new-instance v1, Lorg/json/JSONObject;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-direct {v1, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "\u4f59\u989d\u53ef\u7528\uff1a"
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v5, "is_available"
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :cond_unavailable
    const-string v5, "\u662f"
    goto :goto_available
    :cond_unavailable
    const-string v5, "\u5426"
    :goto_available
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v5, "balance_infos"
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
    if-eqz v1, :cond_format_done
    move v5, v3
    :goto_balance
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I
    move-result v6
    if-ge v5, v6, :cond_format_done
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v6
    if-eqz v6, :cond_next
    const-string v7, "currency"
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const-string v8, "total_balance"
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v9, "granted_balance"
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    const-string v10, "topped_up_balance"
    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v10, "\n"
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "\uff1a"
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "\uff08\u8d60\u91d1 "
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "\uff0c\u5145\u503c "
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, "\uff09"
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :cond_next
    add-int/lit8 v5, v5, 0x1
    goto :goto_balance

    :cond_format_done
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/OfflineApiBalanceTask;->deliver(Ljava/lang/String;)V
    goto :goto_finally

    :cond_http_error
    new-instance v2, Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "DeepSeek \u4f59\u989d\u67e5\u8be2\u5931\u8d25\uff08HTTP "
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, "\uff09"
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "\u4f59\u989d\u67e5\u8be2\u5931\u8d25\uff1a"
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/OfflineApiBalanceTask;->deliver(Ljava/lang/String;)V

    :goto_finally
    if-eqz v0, :cond_return
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :cond_return
    return-void
.end method
