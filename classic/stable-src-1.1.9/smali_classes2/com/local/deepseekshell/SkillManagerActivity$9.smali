.class Lcom/local/deepseekshell/SkillManagerActivity$9;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity;->confirmDelete(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/SkillManagerActivity;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 307
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$9;->val$id:Ljava/lang/String;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$9;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 308
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$9;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    iget-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$9;->val$id:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/local/deepseekshell/SkillStore;->delete(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$9;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$700(Lcom/local/deepseekshell/SkillManagerActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 309
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$9;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$500(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    .line 310
    :goto_0
    return-void
.end method
