.class Lcom/local/deepseekshell/SkillManagerActivity$10$1;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity$10;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/local/deepseekshell/SkillManagerActivity$10;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity$10;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 353
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;->val$dialog:Landroid/app/AlertDialog;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 354
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 355
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;->val$input:Landroid/widget/EditText;

    const-string v0, "\u8bf7\u8f93\u5165 GitHub \u6587\u4ef6\u5730\u5740"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 356
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$10;

    iget-object v0, v0, Lcom/local/deepseekshell/SkillManagerActivity$10;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-static {v0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$800(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    .line 357
    return-void
.end method
