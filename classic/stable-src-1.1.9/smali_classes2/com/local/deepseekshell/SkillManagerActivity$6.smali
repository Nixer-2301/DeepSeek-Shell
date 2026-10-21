.class Lcom/local/deepseekshell/SkillManagerActivity$6;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity;->addRow(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/SkillManagerActivity;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$item:Lorg/json/JSONObject;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 268
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->val$item:Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 269
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->val$id:Ljava/lang/String;

    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    iget-object v3, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->val$id:Ljava/lang/String;

    const/high16 v4, 0x40000

    invoke-static {v2, v3, v4}, Lcom/local/deepseekshell/SkillStore;->read(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->val$item:Lorg/json/JSONObject;

    const-string v4, "source"

    const-string v5, "local"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v0, v1, v2, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->access$100(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 270
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$6;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$500(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    .line 271
    :goto_0
    return-void
.end method
