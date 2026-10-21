.class final Lcom/local/deepseekshell/LocalToolsActivity$Binding;
.super Ljava/lang/Object;
.source "LocalToolsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/LocalToolsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Binding"
.end annotation


# instance fields
.field final module:Lcom/local/deepseekshell/LocalToolModules$Module;

.field final row:Landroid/view/View;

.field final status:Landroid/widget/TextView;

.field final toggle:Landroid/widget/Switch;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/LocalToolModules$Module;Landroid/view/View;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->module:Lcom/local/deepseekshell/LocalToolModules$Module;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->row:Landroid/view/View;

    iput-object p3, p0, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->toggle:Landroid/widget/Switch;

    iput-object p4, p0, Lcom/local/deepseekshell/LocalToolsActivity$Binding;->status:Landroid/widget/TextView;

    return-void
.end method
