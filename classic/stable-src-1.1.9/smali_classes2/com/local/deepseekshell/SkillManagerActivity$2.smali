.class Lcom/local/deepseekshell/SkillManagerActivity$2;
.super Ljava/lang/Object;
.source "SkillManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/SkillManagerActivity;->buildPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/SkillManagerActivity;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/SkillManagerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 121
    iput-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$2;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 121
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity$2;->this$0:Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-virtual {p1}, Lcom/local/deepseekshell/SkillManagerActivity;->finish()V

    return-void
.end method
