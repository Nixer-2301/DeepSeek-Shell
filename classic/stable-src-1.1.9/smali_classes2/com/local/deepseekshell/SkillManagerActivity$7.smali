.class Lcom/local/deepseekshell/SkillManagerActivity$7;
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

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 273
    iput-object p2, p0, Lcom/local/deepseekshell/SkillManagerActivity$7;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/SkillManagerActivity$7;->val$name:Ljava/lang/String;

    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$7;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 273
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$7;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity$7;->val$id:Ljava/lang/String;

    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity$7;->val$name:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->access$600(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
