.class public final Lcom/local/deepseekshell/OfflineAbout;
.super Ljava/lang/Object;
.source "OfflineAbout.java"
.implements Landroid/view/View$OnClickListener;
.field private final activity:Lcom/local/deepseekshell/MainActivity;
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflineAbout;->activity:Lcom/local/deepseekshell/MainActivity;
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 0
    iget-object p1, p0, Lcom/local/deepseekshell/OfflineAbout;->activity:Lcom/local/deepseekshell/MainActivity;
    invoke-static {p1}, Lcom/local/deepseekshell/OfflineAbout;->show(Lcom/local/deepseekshell/MainActivity;)V
    return-void
.end method
.method public static show(Lcom/local/deepseekshell/MainActivity;)V
    .locals 4
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-static {p0}, Lcom/local/deepseekshell/AboutContent;->view(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "关于 DeepSeek Shell Free"
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    const-string v0, "检查更新"
    new-instance v2, Lcom/local/deepseekshell/UpdateCheckListener;
    invoke-direct {v2, p0}, Lcom/local/deepseekshell/UpdateCheckListener;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v0, "关闭"
    const/4 v2, 0x0
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    move-result-object v3
    invoke-static {v3}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V
    return-void
.end method
