.class Lcom/local/deepseekshell/SkillManagerActivity$8;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity;->edit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/SkillManagerActivity;

.field final synthetic val$content:Landroid/widget/EditText;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$source:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 295
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$dialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$id:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$name:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$content:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$source:Ljava/lang/String;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 7

    .line 296
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$dialog:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;

    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$id:Ljava/lang/String;

    iget-object v3, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$name:Landroid/widget/EditText;

    iget-object v4, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$content:Landroid/widget/EditText;

    iget-object v5, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$source:Ljava/lang/String;

    iget-object v6, p0, Lcom/local/deepseekshell/SkillManagerActivity$8;->val$dialog:Landroid/app/AlertDialog;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/local/deepseekshell/SkillManagerActivity$8$1;-><init>(Lcom/local/deepseekshell/SkillManagerActivity$8;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    return-void
.end method
