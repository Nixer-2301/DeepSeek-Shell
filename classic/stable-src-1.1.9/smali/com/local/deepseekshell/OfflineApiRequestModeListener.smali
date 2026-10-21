.class public final Lcom/local/deepseekshell/OfflineApiRequestModeListener;
.super Ljava/lang/Object;
.source "OfflineApiRequestModeListener.java"
.implements Landroid/widget/AdapterView$OnItemSelectedListener;

.field private final activity:Lcom/local/deepseekshell/MainActivity;
.field private final config:Lorg/json/JSONObject;

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflineApiRequestModeListener;->activity:Lcom/local/deepseekshell/MainActivity;
    iput-object p2, p0, Lcom/local/deepseekshell/OfflineApiRequestModeListener;->config:Lorg/json/JSONObject;
    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    :try_start
    const/4 p1, 0x1
    if-ne p3, p1, :check_anthropic
    const-string p1, "responses"
    goto :save
    :check_anthropic
    const/4 p1, 0x2
    if-ne p3, p1, :chat
    const-string p1, "anthropic_messages"
    goto :save
    :chat
    const-string p1, "chat_completions"
    :save
    iget-object p2, p0, Lcom/local/deepseekshell/OfflineApiRequestModeListener;->config:Lorg/json/JSONObject;
    const-string p3, "apiRequestMode"
    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    iget-object p0, p0, Lcom/local/deepseekshell/OfflineApiRequestModeListener;->activity:Lcom/local/deepseekshell/MainActivity;
    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/MainActivity;->v4(Lorg/json/JSONObject;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :ignore
    :ignore
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    return-void
.end method
