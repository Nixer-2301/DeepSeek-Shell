.class Lcom/local/deepseekshell/SkillManagerActivity$11$2;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/local/deepseekshell/SkillManagerActivity$11;

.field final synthetic val$error:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity$11;Ljava/lang/Exception;)V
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

    .line 380
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$2;->val$error:Ljava/lang/Exception;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$2;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 380
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$2;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$11;

    iget-object v0, v0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$2;->val$error:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$500(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    return-void
.end method
