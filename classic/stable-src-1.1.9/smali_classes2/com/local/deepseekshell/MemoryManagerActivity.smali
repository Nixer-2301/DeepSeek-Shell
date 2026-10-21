.class public final Lcom/local/deepseekshell/MemoryManagerActivity;
.super Landroid/app/Activity;
.source "MemoryManagerActivity.java"


# static fields
.field private static final BACKUP_REQUEST:I = 0x1fa8

.field private static final IMPORT_REQUEST:I = 0x1fa9


# instance fields
.field private final accent:I

.field private leavingPage:Z

.field private list:Landroid/widget/LinearLayout;

.field private pageView:Landroid/view/View;

.field private selectedConversation:Ljava/lang/String;

.field private workspacePicker:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 38
    const/16 v0, 0x5f

    const/16 v1, 0xef

    const/16 v2, 0x31

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    iput v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->accent:I

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    return-void
.end method

.method private button(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 5

    .line 55
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 57
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 58
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 59
    const/4 v1, -0x1

    if-eqz p2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/16 v2, 0x2d

    const/16 v3, 0x34

    const/16 v4, 0x2a

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 60
    if-eqz p2, :cond_1

    iget v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->accent:I

    :cond_1
    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    const/16 p1, 0xe1

    const/16 p2, 0xe7

    const/16 v2, 0xde

    invoke-static {v2, p1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    :goto_1
    const/16 p2, 0x10

    invoke-direct {p0, v1, p1, p2}, Lcom/local/deepseekshell/MemoryManagerActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 61
    const/16 p1, 0x2c

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 62
    return-object v0
.end method

.method private chooseWorkspace()V
    .locals 1

    .line 246
    new-instance v0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda21;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->pickWorkspace(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private configureRetrieval()V
    .locals 10

    .line 225
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v1

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v3, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 226
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u9009\u62e9\u5411\u91cf\u6765\u6e90"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u8fd4\u56de"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 227
    const-string v2, "\u4e91\u7aef\u670d\u52a1\u5668 \u00b7 \u514d\u5bc6"

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/local/deepseekshell/MemoryManagerActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    new-instance v5, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x30

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    const-string v2, "\u81ea\u914d\u4e91\u7aef API \u00b7 OpenAI \u517c\u5bb9"

    invoke-direct {p0, v2, v3}, Lcom/local/deepseekshell/MemoryManagerActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    new-instance v5, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda3;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    const/16 v2, 0xe

    const v5, -0x777778

    const-string v7, "\u672c\u5730\u9644\u5c5e\u5305 \u00b7 \u5c1a\u672a\u5f00\u653e"

    invoke-direct {p0, v7, v2, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v7, v9, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setAlpha(F)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u5173\u95ed\u4e91\u7aef\u5411\u91cf\uff0c\u4ec5\u672c\u5730\u5173\u952e\u8bcd\u4e0e\u5b9e\u4f53"

    invoke-direct {p0, v2, v3}, Lcom/local/deepseekshell/MemoryManagerActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda4;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    :cond_0
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    invoke-static {v1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 232
    return-void
.end method

.method private configureWorkspace()V
    .locals 9

    .line 249
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 250
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->workspaces(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v3

    const/16 v6, 0xc

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 251
    const-string v3, "\u8bb0\u5fc6\u9996\u6b21\u4f5c\u4e3a\u9644\u4ef6\u53d1\u9001\uff0c\u4e4b\u540e\u53ea\u5728\u4e8b\u5b9e\u6216\u6458\u8981\u53d8\u5316\u65f6\u91cd\u53d1\u3002\n\n\u81ea\u52a8\u6574\u7406\u4f1a\u4f7f\u7528\u5f53\u524d API \u6a21\u578b\u751f\u6210\u6458\u8981\u3001\u63d0\u53d6\u4e8b\u5b9e\u53ca\u5b9e\u4f53\u5173\u7cfb\uff0c\u589e\u52a0\u8bf7\u6c42\u4e0e\u8d39\u7528\uff1b\u53ea\u5904\u7406\u8fd9\u4e2a\u5bf9\u8bdd\uff0c\u539f\u59cb\u6d88\u606f\u4fdd\u7559\u3002\u9ed8\u8ba4\u7ea6 24K \u7c97\u4f30 token \u540e\u6574\u7406\uff0c\u4fdd\u7559\u8fd1\u671f\u539f\u6587\u3002\u5b98\u7f51\u6a21\u5f0f\u4e0d\u81ea\u52a8\u8c03\u7528 API \u6574\u7406\u3002"

    const/16 v4, 0xd

    const v5, -0xbbbbbc

    invoke-direct {p0, v3, v4, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    new-instance v3, Landroid/widget/CheckBox;

    invoke-direct {v3, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v4, "\u540c\u610f\u6b64\u5bf9\u8bdd\u81ea\u52a8\u6574\u7406\u65e7\u6d88\u606f"

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const-string v4, "auto"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    const-string v4, "api"

    const-string v5, "mode"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setEnabled(Z)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    new-instance v4, Landroid/widget/CheckBox;

    invoke-direct {v4, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v5, "\u989d\u5916\u5e26\u5165\u5168\u5c40\u8bb0\u5fc6\uff08\u9ed8\u8ba4\u4e0d\u5e26\u5165\uff09"

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const-string v5, "include_global"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    const-string v5, "\u67e5\u770b / \u7f16\u8f91\u6458\u8981"

    const/4 v6, 0x0

    invoke-direct {p0, v5, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v5

    new-instance v6, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda22;

    invoke-direct {v6, p0, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda22;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x30

    invoke-direct {p0, v7}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "title"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " \u00b7 \u8bb0\u5fc6\u8bbe\u7f6e"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u4fdd\u5b58"

    new-instance v5, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;

    invoke-direct {v5, p0, v0, v3, v4}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v2, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 256
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    .line 257
    :goto_0
    return-void
.end method

.method private confirmDelete(Ljava/lang/String;)V
    .locals 3

    .line 217
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5220\u9664\u8bb0\u5fc6"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5c06\u5220\u9664\u6b64\u4e8b\u5b9e\u53ca\u5176\u5b9e\u4f53\u5173\u7cfb\uff0c\u5e76\u5728\u4e0b\u6b21\u53d1\u9001\u65b0\u7684\u5feb\u7167\u3002\u6458\u8981\u662f\u72ec\u7acb\u6587\u672c\uff0c\u82e5\u4e5f\u5305\u542b\u8fd9\u9879\u4fe1\u606f\uff0c\u8bf7\u540c\u6b65\u7f16\u8f91\u6458\u8981\u3002\u539f\u804a\u5929\u548c\u5df2\u7ecf\u53d1\u9001\u7684\u9644\u4ef6\u4e0d\u4f1a\u88ab\u64a4\u56de\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 218
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;)V

    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 221
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 222
    return-void
.end method

.method private confirmProvider(Z)V
    .locals 4

    .line 235
    const-string v0, "shell.nixer.top"

    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryVectorSettings;->current(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object v1

    iget-object v0, v1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->endpoint:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 236
    :cond_0
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u542f\u7528\u4e91\u7aef\u8bed\u4e49\u68c0\u7d22"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8c03\u7528\u8bb0\u5fc6\u68c0\u7d22\u5de5\u5177\u65f6\uff0c\u4f1a\u628a\u95ee\u9898\u4e0e\u5f53\u524d\u5141\u8bb8\u8303\u56f4\u5185\u7684\u5fc5\u8981\u8bb0\u5fc6\u7247\u6bb5\u53d1\u9001\u5230 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u751f\u6210\u5411\u91cf\u3002\u81ea\u914d\u670d\u52a1\u53ef\u80fd\u6536\u8d39\uff1b\u4ec5\u4f7f\u7528\u4f60\u5728\u6b64\u586b\u5199\u7684\u5bc6\u94a5\uff0c\u4e0d\u8bfb\u53d6\u804a\u5929\u5bc6\u94a5\u6216\u8d26\u53f7 Cookie\u3002\n\n\u6700\u591a\u7b49\u5f85 250 \u79d2\uff0c\u53ef\u505c\u6b62\u53d6\u6d88\uff1b429/503 \u6216\u5931\u8d25\u56de\u9000\u672c\u5730\uff0c\u4e0d\u81ea\u52a8\u91cd\u8bd5\u3002\u6bcf\u8f6e\u6700\u591a\u8865\u5efa 8 \u6761\u7d22\u5f15\uff0c\u6bcf\u4e2a HTTP \u6700\u591a 2 \u6761\u3002\u957f\u8bb0\u5fc6\u4ec5\u4f7f\u7528\u6709\u754c\u7247\u6bb5\uff0c\u4e0d\u4ee3\u8868\u5168\u6587\u7d22\u5f15\u3002\u6a21\u578b\u3001\u5730\u5740\u4e0e\u524d\u7f00\u4e0d\u540c\u7684\u7f13\u5b58\u9694\u79bb\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 237
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 238
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda17;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Z)V

    const-string p1, "\u540c\u610f\u5e76\u5f00\u542f"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 239
    return-void
.end method

.method private customProvider()V
    .locals 11

    .line 242
    const-string v0, "shell_memory_vector_provider_v1"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x14

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    const/16 v8, 0xc

    invoke-direct {p0, v8}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v6, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 243
    const-string v5, "endpoint"

    const-string v6, ""

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "\u5b8c\u6574 HTTPS \u63a5\u53e3\uff08\u5305\u542b /embeddings\uff09"

    invoke-direct {p0, v3, v7, v5, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    const-string v7, "model"

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "\u5411\u91cf\u6a21\u578b\u540d"

    invoke-direct {p0, v3, v8, v7, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v7

    const-string v8, "key"

    invoke-interface {v0, v8, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "API Key\uff08\u53ef\u9009\uff0c\u4ec5\u4fdd\u5b58\u5728\u672c\u673a\uff09"

    invoke-direct {p0, v3, v9, v8, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v4

    const-string v8, "dimensions"

    const/16 v9, 0x300

    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u8f93\u51fa\u7ef4\u5ea6\uff0816\uff5e4096\uff09"

    invoke-direct {p0, v3, v9, v8, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v8

    const-string v9, "query_prefix"

    invoke-interface {v0, v9, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "\u67e5\u8be2\u524d\u7f00\uff08\u6309\u6a21\u578b\u8981\u6c42\uff0c\u53ef\u7559\u7a7a\uff09"

    invoke-direct {p0, v3, v10, v9, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v9

    const-string v10, "document_prefix"

    invoke-interface {v0, v10, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "\u6587\u6863\u524d\u7f00\uff08\u53ef\u7559\u7a7a\uff0c\u652f\u6301 {topic}\uff09"

    invoke-direct {p0, v3, v6, v0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 244
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v6, "\u81ea\u914d\u4e91\u7aef\u5411\u91cf API"

    invoke-virtual {v3, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u53d6\u6d88"

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u4fdd\u5b58\u5e76\u7ee7\u7eed"

    invoke-virtual {v2, v3, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    move-object v6, v8

    move-object v8, v0

    new-instance v0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda18;

    move-object v1, p0

    move-object v3, v5

    move-object v5, v4

    move-object v4, v7

    move-object v7, v9

    invoke-direct/range {v0 .. v8}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda18;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    invoke-static {v2}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 245
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 46
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private edit(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 187
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {v4, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 189
    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {v4, p2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 190
    const/4 p2, 0x4

    invoke-virtual {v4, p2}, Landroid/widget/EditText;->setMinLines(I)V

    .line 191
    const/16 v0, 0xa

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 192
    const v0, 0x800033

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setGravity(I)V

    .line 193
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v4, v1, v3, v5, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 194
    const v1, 0x20001

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 195
    const/4 v1, 0x1

    new-array v2, v1, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v5, 0x1000

    invoke-direct {v3, v5}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v6, 0x0

    aput-object v3, v2, v6

    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 196
    const/16 v2, 0xe1

    const/16 v3, 0xe7

    const/16 v5, 0xde

    invoke-static {v5, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/4 v7, -0x1

    invoke-direct {p0, v7, v2, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 197
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 198
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v2

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, p2, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 199
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 200
    new-array v5, v1, [Ljava/lang/String;

    iget-object p2, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    aput-object p2, v5, v6

    .line 201
    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p2

    move v1, v6

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "conversation"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v6

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 202
    :cond_1
    const-string p2, "\u66f4\u6539\u6240\u5c5e\u5bf9\u8bdd"

    invoke-direct {p0, p2, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object p2

    new-instance v1, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, v5, p2}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda25;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;[Ljava/lang/String;Landroid/widget/Button;)V

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2c

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0xb4

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v1

    invoke-direct {p2, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-nez p1, :cond_2

    const-string v1, "\u6dfb\u52a0\u8bb0\u5fc6"

    goto :goto_1

    :cond_2
    const-string v1, "\u7f16\u8f91\u8bb0\u5fc6"

    :goto_1
    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 205
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u4fdd\u5b58"

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 206
    if-eqz p1, :cond_3

    new-instance v0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda26;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;)V

    const-string v1, "\u5220\u9664"

    invoke-virtual {p2, v1, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 207
    :cond_3
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 208
    new-instance v0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;[Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 212
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 213
    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x18

    invoke-direct {p0, v7, v6, p2}, Lcom/local/deepseekshell/MemoryManagerActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 214
    :cond_4
    return-void
.end method

.method private editSummary(Ljava/lang/String;)V
    .locals 4

    .line 258
    :try_start_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->workspaces(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "summary"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMinLines(I)V

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMaxLines(I)V

    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setGravity(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    const v1, 0x20001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5bf9\u8bdd\u6458\u8981"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u4fdd\u5b58"

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    new-instance v2, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0, v1, p1, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda20;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    invoke-static {v1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private exportBackup()V
    .locals 5

    .line 261
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 262
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 263
    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 264
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DeepSeek-Shell-Backup-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd-HHmm"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 265
    const/16 v1, 0x1fa8

    invoke-virtual {p0, v0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 266
    return-void
.end method

.method private field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 2

    .line 240
    const/16 v0, 0xc

    const v1, -0x777778

    invoke-direct {p0, p2, v0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    if-eqz p4, :cond_0

    const/16 p3, 0x81

    goto :goto_0

    :cond_0
    const p3, 0x80001

    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setInputType(I)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p4, 0x30

    invoke-direct {p0, p4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result p4

    const/4 v0, -0x1

    invoke-direct {p3, v0, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p2
.end method

.method private importBackup()V
    .locals 2

    .line 269
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 270
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 271
    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 272
    const/16 v1, 0x1fa9

    invoke-virtual {p0, v0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 273
    return-void
.end method

.method static synthetic lambda$pickWorkspace$0(Ljava/util/function/Consumer;Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 247
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private openSpace()V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/local/deepseekshell/MemorySpaceDialog;->show(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private pickWorkspace(Ljava/util/function/Consumer;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 247
    :try_start_0
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->workspaces(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "\u5168\u5c40\u8bb0\u5fc6\uff08\u8de8\u5bf9\u8bdd\uff09"

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "api"

    const-string v7, "mode"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v6, "API \u00b7 "

    goto :goto_1

    :cond_0
    const-string v6, "\u5b98\u7f51 \u00b7 "

    :goto_1
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "title"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u9009\u62e9\u6240\u5c5e\u5bf9\u8bdd"

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p1, v1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda7;-><init>(Ljava/util/function/Consumer;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private refresh()V
    .locals 8

    .line 136
    :try_start_0
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->workspaces(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    .line 137
    :goto_0
    if-nez v0, :cond_0

    const-string v1, ""

    iput-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    .line 138
    :cond_0
    iget-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6240\u5c5e\u8303\u56f4\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v0, :cond_1

    const-string v3, "\u5168\u5c40\u8bb0\u5fc6\uff08\u8de8\u5bf9\u8bdd\uff09"

    goto :goto_1

    :cond_1
    const-string v3, "title"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u25be"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    :cond_2
    iget-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 140
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_5

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_4

    iget-object v6, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const-string v7, "conversation"

    if-eqz v6, :cond_3

    const-string v6, "scope"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_3

    :cond_3
    iget-object v6, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    :goto_3
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 141
    :cond_5
    const/4 v2, -0x1

    if-eqz v0, :cond_6

    const-string v4, "summary"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5bf9\u8bdd\u6458\u8981\n\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x46

    const/16 v5, 0x50

    const/16 v6, 0x41

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/16 v5, 0xe

    invoke-direct {p0, v0, v5, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v5, v6, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v4, 0x14

    invoke-direct {p0, v2, v3, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v4, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    :cond_6
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 143
    const/16 v0, 0x75

    const/16 v1, 0x7e

    const/16 v3, 0x70

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const-string v1, "\u5c1a\u65e0\u8bb0\u5fc6\uff0c\u70b9\u51fb\u53f3\u4e0b\u89d2\u6dfb\u52a0"

    const/16 v3, 0xf

    invoke-direct {p0, v1, v3, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 144
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 145
    iget-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0xa0

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    return-void

    .line 148
    :cond_7
    nop

    :goto_4
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v3, v0, :cond_9

    .line 149
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 150
    if-eqz v0, :cond_8

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->row(Lorg/json/JSONObject;)V

    .line 148
    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 152
    :cond_9
    return-void
.end method

.method private restoreBackup(Lorg/json/JSONObject;)V
    .locals 12

    .line 326
    const-string v0, "id"

    const-string v1, "memory_workspaces"

    :try_start_0
    const-string v2, "memories"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MemoryStore;->importItems(Landroid/content/Context;Lorg/json/JSONArray;)I

    move-result v2

    .line 327
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/local/deepseekshell/MemoryWorkspace;->importProfiles(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 328
    :cond_0
    const-string v1, "skills"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 329
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v3, 0x64

    if-gt v1, v3, :cond_7

    .line 330
    invoke-static {p0}, Lcom/local/deepseekshell/SkillStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    .line 331
    nop

    .line 332
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_6

    .line 333
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 334
    if-eqz v6, :cond_5

    .line 335
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 336
    nop

    .line 337
    move v8, v3

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_2

    .line 338
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 339
    if-eqz v9, :cond_1

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v8, 0x1

    goto :goto_2

    .line 337
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    move v8, v3

    .line 341
    :goto_2
    if-eqz v8, :cond_3

    goto :goto_3

    .line 342
    :cond_3
    const-string v8, "[a-f0-9-]{36}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 343
    const-string v8, "name"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "content"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "source"

    const-string v11, "import"

    invoke-virtual {v6, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v7, v8, v9, v6}, Lcom/local/deepseekshell/SkillStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 344
    add-int/lit8 v5, v5, 0x1

    .line 332
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 342
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u5907\u4efd SKILL ID \u65e0\u6548"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 334
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u5907\u4efd SKILL \u683c\u5f0f\u65e0\u6548"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 346
    :cond_6
    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V

    .line 347
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u5bfc\u5165 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u6761\u8bb0\u5fc6\u3001"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u4e2a SKILL"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    .line 348
    goto :goto_4

    .line 329
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u5907\u4efd\u4e2d\u7684 SKILL \u6570\u91cf\u65e0\u6548"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 348
    :catch_0
    move-exception p1

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u5165\u4e2d\u6b62\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    .line 349
    :goto_4
    return-void
.end method

.method private row(Lorg/json/JSONObject;)V
    .locals 17

    .line 155
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 156
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 157
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 158
    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {v0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xa

    invoke-direct {v0, v8}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v4, v6, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 159
    const/16 v4, 0xe4

    const/16 v6, 0xe9

    const/16 v7, 0xe2

    invoke-static {v7, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/4 v6, -0x1

    const/16 v7, 0x10

    invoke-direct {v0, v6, v4, v7}, Lcom/local/deepseekshell/MemoryManagerActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 160
    const-string v4, "text"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v9, 0x1f

    const/16 v10, 0x25

    const/16 v11, 0x1c

    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-direct {v0, v4, v7, v9}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 161
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "subject"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, "topic"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_0

    const-string v9, ""

    goto :goto_0

    :cond_0
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " \u00b7 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_0
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 163
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    const/16 v11, 0x8

    const/4 v12, 0x0

    if-nez v9, :cond_1

    iget v9, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->accent:I

    invoke-direct {v0, v4, v5, v9}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-direct {v0, v11}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v12, v9, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    :cond_1
    const-string v4, "entities"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const-string v9, "relations"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 165
    if-eqz v4, :cond_6

    move v14, v12

    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_6

    invoke-virtual {v4, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-eqz v15, :cond_5

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->length()I

    move-result v16

    if-lez v16, :cond_2

    const-string v6, "\u3001"

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v6, "name"

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "aliases"

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-lez v15, :cond_5

    const-string v15, "\uff08"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v15, v12

    :goto_2
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v15, v10, :cond_4

    if-lez v15, :cond_3

    const-string v10, " / "

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v6, v15}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v15, v15, 0x1

    const/4 v10, -0x2

    goto :goto_2

    :cond_4
    const-string v6, "\uff09"

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    add-int/lit8 v14, v14, 0x1

    const/4 v6, -0x1

    const/4 v10, -0x2

    goto :goto_1

    .line 166
    :cond_6
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const v6, -0x777778

    if-lez v4, :cond_7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u4eba\u7269\u4e0e\u4e8b\u7269\uff1a"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v5, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-direct {v0, v11}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v10

    invoke-virtual {v4, v12, v10, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    :cond_7
    if-eqz v9, :cond_9

    move v4, v12

    :goto_3
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v4, v10, :cond_9

    invoke-virtual {v9, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "from"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " \u2192 "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "predicate"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "to"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10, v5, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, 0x4

    invoke-direct {v0, v11}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v11

    invoke-virtual {v10, v12, v11, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 168
    :cond_9
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 170
    invoke-direct {v0, v8}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v12, v6, v12, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 171
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "scope"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "conversation"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    const-string v7, "\u5bf9\u8bdd\u8bb0\u5fc6 \u00b7 "

    goto :goto_4

    :cond_a
    const-string v7, "\u5168\u5c40\u8bb0\u5fc6 \u00b7 "

    :goto_4
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy-MM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-direct {v7, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    const-string v10, "createdAt"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-direct {v9, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 172
    const/16 v7, 0x74

    const/16 v9, 0x79

    const/16 v10, 0x82

    invoke-static {v7, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    invoke-direct {v0, v6, v5, v11}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 173
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v11, v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    const-string v6, "\u7f16\u8f91"

    invoke-direct {v0, v6, v12}, Lcom/local/deepseekshell/MemoryManagerActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v6

    .line 175
    new-instance v11, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v11, v0, v2, v1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda6;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x46

    invoke-direct {v0, v11}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v11

    const/16 v12, 0x28

    invoke-direct {v0, v12}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v13

    invoke-direct {v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    const-string v2, "source"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ai"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "AI \u521b\u5efa"

    goto :goto_5

    :cond_b
    const-string v1, "\u624b\u52a8\u6dfb\u52a0"

    :goto_5
    invoke-static {v7, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {v0, v1, v5, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 178
    const v2, 0x800015

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 179
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x4a

    invoke-direct {v0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v12}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v14, -0x2

    invoke-direct {v1, v2, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 182
    invoke-direct {v0, v8}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 183
    iget-object v2, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    return-void
.end method

.method private shape(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 48
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 49
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 50
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 51
    if-eqz p2, :cond_0

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 52
    :cond_0
    return-object v0
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 65
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 66
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 68
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 71
    if-nez p1, :cond_0

    const-string p1, "\u64cd\u4f5c\u5931\u8d25"

    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 2

    .line 43
    iget-boolean v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->leavingPage:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->leavingPage:Z

    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->pageView:Landroid/view/View;

    if-nez v0, :cond_1

    invoke-super {p0}, Landroid/app/Activity;->finish()V

    invoke-static {p0}, Lcom/local/deepseekshell/UiMotion;->noSystemTransition(Landroid/app/Activity;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->pageView:Landroid/view/View;

    new-instance v1, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda8;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-static {v0, v1}, Lcom/local/deepseekshell/UiMotion;->exit(Landroid/view/View;Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$chooseWorkspace$0$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$configureRetrieval$0$com-local-deepseekshell-MemoryManagerActivity(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 227
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->confirmProvider(Z)V

    return-void
.end method

.method synthetic lambda$configureRetrieval$1$com-local-deepseekshell-MemoryManagerActivity(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 228
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->customProvider()V

    return-void
.end method

.method synthetic lambda$configureRetrieval$2$com-local-deepseekshell-MemoryManagerActivity(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 230
    const/4 p2, 0x0

    invoke-static {p0, p2}, Lcom/local/deepseekshell/MemoryRecall;->setEnabled(Landroid/content/Context;Z)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$configureWorkspace$0$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 254
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->editSummary(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$configureWorkspace$1$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 255
    :try_start_0
    new-instance p4, Lorg/json/JSONObject;

    invoke-direct {p4}, Lorg/json/JSONObject;-><init>()V

    const-string p5, "auto"

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    invoke-virtual {p4, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    const-string p4, "include_global"

    invoke-virtual {p3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p3

    invoke-virtual {p2, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MemoryWorkspace;->configure(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$confirmDelete$0$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 219
    :try_start_0
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MemoryStore;->delete(Landroid/content/Context;Ljava/lang/String;)Z

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 220
    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    .line 221
    :goto_0
    return-void
.end method

.method synthetic lambda$confirmProvider$0$com-local-deepseekshell-MemoryManagerActivity(ZLandroid/content/DialogInterface;I)V
    .locals 0

    .line 238
    if-nez p1, :cond_1

    const/4 p1, 0x0

    :try_start_0
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MemoryRecall;->setEnabled(Landroid/content/Context;Z)V

    const-string p2, "shell_memory_vector_provider_v1"

    invoke-virtual {p0, p2, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "source"

    const-string p3, "server"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u4fdd\u5b58\u5931\u8d25"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/local/deepseekshell/MemoryRecall;->setEnabled(Landroid/content/Context;Z)V

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method synthetic lambda$customProvider$0$com-local-deepseekshell-MemoryManagerActivity(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 10

    .line 244
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda28;

    move-object v2, p0

    move-object v9, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v9}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda28;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$customProvider$1$com-local-deepseekshell-MemoryManagerActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 6

    .line 244
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/MemoryVectorSettings;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/local/deepseekshell/MemoryVectorSettings;->save(Landroid/content/Context;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)V

    invoke-virtual {p7}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->confirmProvider(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$edit$0$com-local-deepseekshell-MemoryManagerActivity([Ljava/lang/String;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 202
    new-instance p3, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda19;

    invoke-direct {p3, p0, p1, p2}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda19;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;[Ljava/lang/String;Landroid/widget/Button;)V

    invoke-direct {p0, p3}, Lcom/local/deepseekshell/MemoryManagerActivity;->pickWorkspace(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$edit$1$com-local-deepseekshell-MemoryManagerActivity([Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;)V
    .locals 1

    .line 202
    const/4 v0, 0x0

    aput-object p3, p1, v0

    :try_start_0
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u5168\u5c40\u8bb0\u5fc6\uff08\u8de8\u5bf9\u8bdd\uff09"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->workspaces(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p3, "title"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    :goto_1
    return-void
.end method

.method synthetic lambda$edit$2$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 206
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->confirmDelete(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$edit$3$com-local-deepseekshell-MemoryManagerActivity(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;[Ljava/lang/String;Landroid/content/DialogInterface;)V
    .locals 6

    .line 208
    const/4 p5, -0x1

    invoke-virtual {p1, p5}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p5

    new-instance v0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda24;

    move-object v1, p0

    move-object v5, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda24;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;Landroid/widget/EditText;[Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {p5, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$edit$4$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Landroid/widget/EditText;[Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 7

    .line 209
    :try_start_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "manual"

    const/4 p2, 0x0

    aget-object p5, p3, p2

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz p5, :cond_0

    :try_start_1
    const-string p5, "global"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 210
    :catch_0
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto :goto_2

    .line 209
    :cond_0
    :try_start_2
    const-string p5, "conversation"

    :goto_0
    move-object v5, p5

    aget-object v6, p3, p2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object v1, p0

    move-object v2, p1

    :try_start_3
    invoke-static/range {v1 .. v6}, Lcom/local/deepseekshell/MemoryStore;->saveScoped(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    invoke-virtual {p4}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 210
    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    move-object v1, p0

    :goto_1
    move-object p1, v0

    :goto_2
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    .line 211
    :goto_3
    return-void
.end method

.method synthetic lambda$editSummary$0$com-local-deepseekshell-MemoryManagerActivity(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 1

    .line 258
    const/4 p4, -0x1

    invoke-virtual {p1, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$editSummary$1$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 1

    .line 258
    :try_start_0
    new-instance p4, Lorg/json/JSONObject;

    invoke-direct {p4}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "summary"

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/MemoryWorkspace;->configure(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$finish$0$com-local-deepseekshell-MemoryManagerActivity()V
    .locals 0

    .line 43
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    invoke-static {p0}, Lcom/local/deepseekshell/UiMotion;->noSystemTransition(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$0$com-local-deepseekshell-MemoryManagerActivity(Lorg/json/JSONObject;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 298
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->restoreBackup(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-local-deepseekshell-MemoryManagerActivity(Landroid/view/View;)V
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-local-deepseekshell-MemoryManagerActivity(Landroid/view/View;)V
    .locals 0

    .line 102
    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->configureRetrieval()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-local-deepseekshell-MemoryManagerActivity(Landroid/view/View;)V
    .locals 0

    .line 103
    iget-object p1, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u5148\u6253\u5f00\u5e76\u9009\u62e9\u4e00\u4e2a\u5bf9\u8bdd"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->configureWorkspace()V

    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$3$com-local-deepseekshell-MemoryManagerActivity(Landroid/view/View;)V
    .locals 3

    .line 104
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u8bb0\u5fc6"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u5bfc\u51fa\u8bb0\u5fc6\u548c SKILL"

    const-string v1, "\u8bb0\u5fc6\u7a7a\u95f4"

    const-string v2, "\u5bfc\u5165\u8bb0\u5fc6\u548c SKILL"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda5;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-local-deepseekshell-MemoryManagerActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 104
    if-nez p2, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->importBackup()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->exportBackup()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->openSpace()V

    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$5$com-local-deepseekshell-MemoryManagerActivity(Landroid/view/View;)V
    .locals 0

    .line 106
    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->chooseWorkspace()V

    return-void
.end method

.method synthetic lambda$onCreate$6$com-local-deepseekshell-MemoryManagerActivity(Landroid/view/View;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->openSpace()V

    return-void
.end method

.method synthetic lambda$onCreate$7$com-local-deepseekshell-MemoryManagerActivity(Landroid/view/View;)V
    .locals 1

    .line 121
    const/4 p1, 0x0

    const-string v0, ""

    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->edit(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$row$0$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 175
    const-string p3, "text"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/MemoryManagerActivity;->edit(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 9

    .line 276
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 277
    const/4 v0, -0x1

    if-ne p2, v0, :cond_e

    if-eqz p3, :cond_e

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_a

    .line 278
    :cond_0
    const/16 p2, 0x1fa9

    const-string v1, "skills"

    const/4 v2, 0x0

    const-string v3, "memories"

    const-string v4, "schema"

    const/4 v5, 0x1

    if-ne p1, p2, :cond_7

    .line 281
    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 282
    :try_start_1
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 283
    if-eqz p1, :cond_5

    .line 284
    const/16 p3, 0x2000

    :try_start_2
    new-array p3, p3, [B

    .line 286
    :goto_0
    invoke-virtual {p1, p3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-eq v6, v0, :cond_2

    .line 287
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v7

    add-int/2addr v7, v6

    const/high16 v8, 0x1e00000

    if-gt v7, v8, :cond_1

    .line 288
    invoke-virtual {p2, p3, v2, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 287
    :cond_1
    new-instance p3, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u5907\u4efd\u6587\u4ef6\u8d85\u8fc7 30 MB"

    invoke-direct {p3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 290
    :cond_2
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 291
    :try_start_3
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_3

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 292
    :cond_3
    new-instance p1, Lorg/json/JSONObject;

    new-instance p2, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p3, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 293
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    if-ne p2, v5, :cond_4

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 294
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 295
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p3, "\u5bfc\u5165\u5907\u4efd"

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "\u5c06\u5408\u5e76\u8bb0\u5fc6\u548c SKILL\uff1b\u73b0\u6709\u6761\u76ee\u4e0d\u4f1a\u5220\u9664\u6216\u8986\u76d6\u3002"

    .line 296
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "\u53d6\u6d88"

    .line 297
    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "\u5bfc\u5165"

    new-instance v0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda16;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;Lorg/json/JSONObject;)V

    .line 298
    invoke-virtual {p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 299
    goto :goto_4

    .line 294
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "\u4e0d\u662f\u652f\u6301\u7684 Shell \u5907\u4efd"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 281
    :catchall_0
    move-exception p3

    goto :goto_1

    .line 283
    :cond_5
    :try_start_5
    new-instance p3, Ljava/lang/IllegalStateException;

    const-string v0, "\u65e0\u6cd5\u8bfb\u53d6\u5907\u4efd"

    invoke-direct {p3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 281
    :goto_1
    :try_start_6
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_7
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_6

    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :try_start_9
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw p2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 299
    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u8bfb\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    .line 300
    :goto_4
    return-void

    .line 302
    :cond_7
    const/16 p2, 0x1fa8

    if-eq p1, p2, :cond_8

    return-void

    .line 304
    :cond_8
    :try_start_a
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 305
    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "exportedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {p2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "memory_workspaces"

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryStore;->workspaces(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {p2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    invoke-static {p0}, Lcom/local/deepseekshell/SkillStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p2

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 307
    nop

    :goto_5
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 308
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 309
    if-nez v3, :cond_9

    goto :goto_6

    .line 310
    :cond_9
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 311
    const-string v5, "content"

    const-string v6, "id"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v6, 0x40000

    invoke-static {p0, v3, v6}, Lcom/local/deepseekshell/SkillStore;->read(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 312
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 307
    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 314
    :cond_a
    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 315
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    const-string v0, "wt"

    invoke-virtual {p2, p3, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    .line 316
    if-eqz p2, :cond_c

    .line 317
    const/4 p3, 0x2

    :try_start_b
    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p1

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 318
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 319
    if-eqz p2, :cond_b

    :try_start_c
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 320
    :cond_b
    const-string p1, "\u5907\u4efd\u5df2\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    .line 321
    goto :goto_9

    .line 315
    :catchall_4
    move-exception p1

    goto :goto_7

    .line 316
    :cond_c
    :try_start_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p3, "\u65e0\u6cd5\u5199\u5165\u5907\u4efd\u6587\u4ef6"

    invoke-direct {p1, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 315
    :goto_7
    if-eqz p2, :cond_d

    :try_start_e
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception p2

    :try_start_f
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_8
    throw p1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_1

    .line 321
    :catch_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->toast(Ljava/lang/String;)V

    .line 322
    :goto_9
    return-void

    .line 277
    :cond_e
    :goto_a
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    .line 74
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 75
    const-string v1, "shell_memory_view_v1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "active"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->selectedConversation:Ljava/lang/String;

    .line 76
    const-string v1, "\u8bb0\u5fc6"

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MemoryManagerActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 77
    nop

    .line 78
    invoke-virtual {v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v5, 0xf5

    const/16 v6, 0xf6

    const/16 v7, 0xf8

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 79
    invoke-virtual {v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 81
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 82
    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 83
    new-instance v5, Lcom/local/deepseekshell/MemoryManagerActivity$1;

    invoke-direct {v5, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$1;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 89
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 92
    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 93
    const/16 v9, 0xc

    invoke-direct {v0, v9}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v10

    const/16 v11, 0xa

    invoke-direct {v0, v11}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v13

    const/16 v14, 0x8

    invoke-direct {v0, v14}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v14

    invoke-virtual {v7, v10, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 94
    const-string v10, "back"

    const-string v12, "\u8fd4\u56de\u8bbe\u7f6e"

    invoke-static {v0, v10, v12}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v10

    .line 95
    const/4 v12, -0x1

    invoke-static {v10, v12, v8}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 96
    new-instance v13, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda9;

    invoke-direct {v13, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda9;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v10, v13}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x2e

    invoke-direct {v0, v14}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    const/16 v10, 0x1c

    const/16 v13, 0x22

    const/16 v14, 0x19

    invoke-static {v14, v10, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    const/16 v13, 0x13

    invoke-direct {v0, v1, v13, v10}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 99
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v10, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 100
    invoke-direct {v0, v9}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v10

    invoke-virtual {v1, v10, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 101
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    const-string v1, "vector"

    const-string v10, "\u5411\u91cf API"

    invoke-static {v0, v1, v10}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v1

    new-instance v10, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v10, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda10;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v1, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x2c

    invoke-direct {v0, v15}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v14

    invoke-direct {v10, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    const-string v1, "settings"

    const-string v10, "\u5bf9\u8bdd\u6458\u8981\u4e0e\u8bbe\u7f6e"

    invoke-static {v0, v1, v10}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v1

    new-instance v10, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda11;

    invoke-direct {v10, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda11;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v1, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v14

    invoke-direct {v10, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    const-string v1, "more"

    const-string v10, "\u8bb0\u5fc6\u66f4\u591a\u64cd\u4f5c"

    invoke-static {v0, v1, v10}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v1

    new-instance v10, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda12;

    invoke-direct {v10, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda12;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v1, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v14

    invoke-direct {v10, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x42

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    const/16 v1, 0xe

    iget v7, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->accent:I

    invoke-direct {v0, v4, v1, v7}, Lcom/local/deepseekshell/MemoryManagerActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    iget-object v1, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    const/16 v4, 0x12

    invoke-direct {v0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v9}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v1, v7, v10, v11, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    const/16 v7, 0x30

    invoke-direct {v0, v7}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object v1, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    invoke-static {v1, v12, v8}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    iget-object v1, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    new-instance v7, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda13;

    invoke-direct {v7, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda13;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->workspacePicker:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    const-string v1, "\u63a2\u7d22\u8bb0\u5fc6\u7a7a\u95f4"

    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/MarketUi;->action(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    const-string v7, "\u6253\u5f00\u8bb0\u5fc6\u661f\u56fe\u4e0e\u6587\u5b57\u7a7a\u95f4"

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v7, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda14;

    invoke-direct {v7, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda14;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v9

    invoke-direct {v7, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 109
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    .line 110
    iget-object v7, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 111
    iget-object v7, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v9

    const/4 v10, 0x4

    invoke-direct {v0, v10}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v8

    const/16 v11, 0x58

    invoke-direct {v0, v11}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v11

    invoke-virtual {v7, v9, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    iget-object v7, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v12, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    const-string v1, "+"

    invoke-direct {v0, v1, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    .line 116
    const/high16 v5, 0x41f00000    # 30.0f

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 117
    const/16 v5, 0x11

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setGravity(I)V

    .line 118
    iget v5, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->accent:I

    const/16 v6, 0x20

    invoke-direct {v0, v5, v2, v6}, Lcom/local/deepseekshell/MemoryManagerActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    const-string v2, "\u624b\u52a8\u6dfb\u52a0\u8bb0\u5fc6"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 120
    const/16 v2, 0xa

    invoke-direct {v0, v2}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setElevation(F)V

    .line 121
    new-instance v2, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0}, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda15;-><init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x3c

    invoke-direct {v0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    const v7, 0x800055

    invoke-direct {v2, v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 123
    invoke-direct {v0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 124
    invoke-direct {v0, v4}, Lcom/local/deepseekshell/MemoryManagerActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 125
    invoke-virtual {v3, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    invoke-virtual {v0, v3}, Lcom/local/deepseekshell/MemoryManagerActivity;->setContentView(Landroid/view/View;)V

    .line 127
    iput-object v3, v0, Lcom/local/deepseekshell/MemoryManagerActivity;->pageView:Landroid/view/View;

    invoke-static {v0, v3}, Lcom/local/deepseekshell/UiMotion;->enterPage(Landroid/app/Activity;Landroid/view/View;)V

    .line 128
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->requestApplyInsets()V

    .line 129
    invoke-direct {v0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V

    .line 130
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->pageView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->pageView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 132
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity;->list:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/MemoryManagerActivity;->refresh()V

    :cond_0
    return-void
.end method
