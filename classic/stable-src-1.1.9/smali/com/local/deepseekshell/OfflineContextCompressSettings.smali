.class public final Lcom/local/deepseekshell/OfflineContextCompressSettings;
.super Ljava/lang/Object;
.source "OfflineContextCompressSettings.java"

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Lcom/local/deepseekshell/MainActivity;Landroid/widget/LinearLayout;Z)V
    .locals 4

    const-string v0, "上下文压缩"

    invoke-virtual {p0, p1, v0}, Lcom/local/deepseekshell/MainActivity;->B4(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "压缩上下文"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const-string v1, "shell-context-compress"

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {v0, p2}, Lcom/local/deepseekshell/OfflineContextCompressSettings;->update(Landroid/view/View;Z)V

    new-instance v1, Lcom/local/deepseekshell/OfflineContextCompressClickListener;

    invoke-direct {v1, p0, p2}, Lcom/local/deepseekshell/OfflineContextCompressClickListener;-><init>(Lcom/local/deepseekshell/MainActivity;Z)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/16 v3, 0x30

    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MainActivity;->P1(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "仅在自接 API 模式下可用；点击后会在下一次发送前压缩并保存上下文摘要。切换模式后请先保存设置。"

    invoke-virtual {p0, p1, v1}, Lcom/local/deepseekshell/MainActivity;->A4(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method

.method public static update(Landroid/view/View;Z)V
    .locals 1

    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p1, :disabled

    const/high16 v0, 0x3f800000    # 1.0f

    goto :apply

    :disabled
    const v0, 0x3ee66666    # 0.45f

    :apply
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
