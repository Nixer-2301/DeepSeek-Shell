.class Lcom/local/deepseekshell/SkillManagerActivity$11$1;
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

.field final synthetic val$savedName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity$11;Ljava/lang/String;)V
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

    .line 378
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$1;->val$savedName:Ljava/lang/String;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 378
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$11;

    iget-object v0, v0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/SkillManagerActivity;->access$700(Lcom/local/deepseekshell/SkillManagerActivity;)V

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$11;

    iget-object v0, v0, Lcom/local/deepseekshell/SkillManagerActivity$11;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u6dfb\u52a0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity$11$1;->val$savedName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$500(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    return-void
.end method
