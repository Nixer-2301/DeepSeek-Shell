.class public final Lcom/local/deepseekshell/OfflinePromptToggle;
.super Ljava/lang/Object;
.source "OfflinePromptToggle.java"

.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private final config:Lorg/json/JSONObject;

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflinePromptToggle;->config:Lorg/json/JSONObject;
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2
    iget-object v0, p0, Lcom/local/deepseekshell/OfflinePromptToggle;->config:Lorg/json/JSONObject;
    const-string v1, "promptEveryMessage"
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    return-void
.end method
