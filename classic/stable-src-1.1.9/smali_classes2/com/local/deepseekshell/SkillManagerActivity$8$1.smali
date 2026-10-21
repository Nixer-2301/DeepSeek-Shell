.class Lcom/local/deepseekshell/SkillManagerActivity$8$1;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity$8;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/local/deepseekshell/SkillManagerActivity$8;

.field final synthetic val$content:Landroid/widget/EditText;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$source:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity$8;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;)V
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

    .line 296
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$name:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$content:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$source:Ljava/lang/String;

    iput-object p6, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$dialog:Landroid/app/AlertDialog;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 297
    :try_start_0
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$8;

    iget-object p1, p1, Lcom/local/deepseekshell/SkillManagerActivity$8;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$id:Ljava/lang/String;

    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$name:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$content:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$source:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/local/deepseekshell/SkillStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$8;

    iget-object p1, p1, Lcom/local/deepseekshell/SkillManagerActivity$8;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$700(Lcom/local/deepseekshell/SkillManagerActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 298
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$8$1;->this$1:Lcom/local/deepseekshell/SkillManagerActivity$8;

    iget-object v0, v0, Lcom/local/deepseekshell/SkillManagerActivity$8;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$500(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    .line 299
    :goto_0
    return-void
.end method
