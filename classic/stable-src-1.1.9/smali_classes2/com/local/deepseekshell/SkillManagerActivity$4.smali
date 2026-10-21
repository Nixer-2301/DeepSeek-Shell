.class Lcom/local/deepseekshell/SkillManagerActivity$4;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity;->buildFloatingActions()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/SkillManagerActivity;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;I)V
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

    .line 172
    iput p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->val$which:I

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 173
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$000(Lcom/local/deepseekshell/SkillManagerActivity;)V

    .line 174
    iget p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->val$which:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    const/4 v0, 0x0

    const-string v1, "local"

    const-string v2, ""

    invoke-static {p1, v0, v2, v2, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$100(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 175
    :cond_0
    iget p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->val$which:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$200(Lcom/local/deepseekshell/SkillManagerActivity;)V

    goto :goto_0

    .line 176
    :cond_1
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$4;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$300(Lcom/local/deepseekshell/SkillManagerActivity;)V

    .line 177
    :goto_0
    return-void
.end method
