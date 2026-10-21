.class public final Lcom/local/deepseekshell/OfflinePromptTextWatcher;
.super Ljava/lang/Object;
.source "OfflinePromptTextWatcher.java"

.implements Landroid/text/TextWatcher;

.field private final config:Lorg/json/JSONObject;

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflinePromptTextWatcher;->config:Lorg/json/JSONObject;
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 2
    iget-object v0, p0, Lcom/local/deepseekshell/OfflinePromptTextWatcher;->config:Lorg/json/JSONObject;
    const-string v1, "customPrompt"
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    return-void
.end method
