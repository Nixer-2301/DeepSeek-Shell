.class public final Lcom/local/deepseekshell/OfflineApiBalanceSettings;
.super Ljava/lang/Object;
.source "OfflineApiBalanceSettings.java"

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 6

    const-string v0, "DeepSeek \u4f59\u989d"
    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    new-instance v0, Landroid/widget/Button;
    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v1, "\u67e5\u8be2 DeepSeek \u4f59\u989d"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/4 v3, -0x2
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u4ec5\u652f\u6301 api.deepseek.com\uff1bAPI Key \u53ea\u4f1a\u53d1\u9001\u7ed9 DeepSeek\u3002"
    invoke-virtual {p0, p1, v1}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v4

    move-object v5, v4
    move-object v1, p0
    move-object v2, p2
    move-object v3, p3
    move-object v4, v0
    new-instance v0, Lcom/local/deepseekshell/OfflineApiBalanceClick;
    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/OfflineApiBalanceClick;-><init>(Lcom/local/deepseekshell/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;)V
    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method
