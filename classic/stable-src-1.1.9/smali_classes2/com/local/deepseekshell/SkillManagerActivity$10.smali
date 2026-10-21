.class Lcom/local/deepseekshell/SkillManagerActivity$10;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity;->githubDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/SkillManagerActivity;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;)V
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

    .line 352
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$10;->val$dialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/local/deepseekshell/SkillManagerActivity$10;->val$input:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$10;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 3

    .line 353
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$10;->val$dialog:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/local/deepseekshell/SkillManagerActivity$10$1;

    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$10;->val$input:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity$10;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {v0, p0, v1, v2}, Lcom/local/deepseekshell/SkillManagerActivity$10$1;-><init>(Lcom/local/deepseekshell/SkillManagerActivity$10;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 358
    return-void
.end method
