.class public final Lcom/local/deepseekshell/OfflineContextThresholdWatcher;
.super Ljava/lang/Object;
.source "OfflineContextThresholdWatcher.java"
.implements Landroid/text/TextWatcher;
.field private final activity:Lcom/local/deepseekshell/MainActivity;
.field private final config:Lorg/json/JSONObject;
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflineContextThresholdWatcher;->activity:Lcom/local/deepseekshell/MainActivity;
    iput-object p2, p0, Lcom/local/deepseekshell/OfflineContextThresholdWatcher;->config:Lorg/json/JSONObject;
    return-void
.end method
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4
    :try_start
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :parse
    const/4 v0, 0x0
    goto :clamp
    :parse
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    :clamp
    const/4 v1, 0x0
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I
    move-result v0
    const/16 v1, 0x180
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I
    move-result v0
    iget-object v1, p0, Lcom/local/deepseekshell/OfflineContextThresholdWatcher;->config:Lorg/json/JSONObject;
    const-string v2, "contextThresholdK"
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :ignore
    :ignore
    return-void
.end method
.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method
.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method
