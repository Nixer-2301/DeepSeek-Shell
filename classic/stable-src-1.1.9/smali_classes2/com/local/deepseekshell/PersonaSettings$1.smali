.class Lcom/local/deepseekshell/PersonaSettings$1;
.super Ljava/lang/Object;
.source "PersonaSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/PersonaSettings;->add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$persona:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    iput-object p1, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$persona:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onClick$0(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 71
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$onClick$1(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 75
    invoke-static {p0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 29
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/local/deepseekshell/PersonaStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p1

    .line 30
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 31
    const-string v1, "\u672a\u9009\u62e9"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 32
    nop

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_1

    .line 33
    add-int/lit8 v1, v2, 0x1

    .line 34
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "\u672a\u547d\u540d\u4eba\u8bbe"

    if-nez v3, :cond_0

    .line 35
    goto :goto_1

    .line 36
    :cond_0
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_1
    aput-object v4, v0, v1

    .line 32
    move v2, v1

    goto :goto_0

    .line 37
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 39
    const-string v2, "\u4eba\u8bbe\u9879"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$activity:Landroid/app/Activity;

    .line 42
    invoke-static {v2}, Lcom/local/deepseekshell/PersonaStore;->selectedId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/local/deepseekshell/PersonaSettings;->access$000(Lorg/json/JSONArray;Ljava/lang/String;)I

    move-result v2

    new-instance v3, Lcom/local/deepseekshell/PersonaSettings$1$1;

    iget-object v4, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$activity:Landroid/app/Activity;

    iget-object v5, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$persona:Landroid/widget/LinearLayout;

    invoke-direct {v3, p0, v4, p1, v5}, Lcom/local/deepseekshell/PersonaSettings$1$1;-><init>(Lcom/local/deepseekshell/PersonaSettings$1;Landroid/app/Activity;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    .line 40
    invoke-virtual {v1, v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaSettings$1;->val$activity:Landroid/app/Activity;

    new-instance v1, Lcom/local/deepseekshell/PersonaSettings$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/PersonaSettings$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    .line 68
    const-string v0, "\u7ba1\u7406\u4eba\u8bbe"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 73
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 74
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 75
    new-instance v0, Lcom/local/deepseekshell/PersonaSettings$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/local/deepseekshell/PersonaSettings$1$$ExternalSyntheticLambda1;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 76
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 77
    return-void
.end method
