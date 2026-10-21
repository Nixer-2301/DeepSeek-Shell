.class Lcom/local/deepseekshell/PersonaSettings$1$1;
.super Ljava/lang/Object;
.source "PersonaSettings.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/PersonaSettings$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/PersonaSettings$1;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$items:Lorg/json/JSONArray;

.field final synthetic val$persona:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/PersonaSettings$1;Landroid/app/Activity;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 43
    iput-object p2, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$items:Lorg/json/JSONArray;

    iput-object p4, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$persona:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->this$0:Lcom/local/deepseekshell/PersonaSettings$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 47
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_0

    .line 48
    :try_start_0
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$activity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/local/deepseekshell/PersonaStore;->clear(Landroid/content/Context;)V

    goto :goto_0

    .line 50
    :cond_0
    iget-object v2, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$items:Lorg/json/JSONArray;

    sub-int/2addr p2, v1

    invoke-virtual {v2, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    .line 51
    if-eqz p2, :cond_1

    .line 52
    iget-object v2, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$activity:Landroid/app/Activity;

    const-string v3, "id"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/local/deepseekshell/PersonaStore;->select(Landroid/content/Context;Ljava/lang/String;)V

    .line 54
    :cond_1
    :goto_0
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$persona:Landroid/widget/LinearLayout;

    .line 56
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 57
    iget-object v1, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/local/deepseekshell/PersonaStore;->selectedTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    goto :goto_1

    .line 59
    :catch_0
    move-exception p1

    .line 60
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaSettings$1$1;->val$activity:Landroid/app/Activity;

    const-string p2, "\u4eba\u8bbe\u9009\u62e9\u4fdd\u5b58\u5931\u8d25\uff0c\u539f\u8bbe\u7f6e\u672a\u6539\u53d8"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 64
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 66
    :goto_1
    return-void
.end method
