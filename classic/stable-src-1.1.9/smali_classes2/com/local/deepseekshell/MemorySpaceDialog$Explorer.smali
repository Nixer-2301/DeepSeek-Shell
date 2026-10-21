.class final Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;
.super Ljava/lang/Object;
.source "MemorySpaceDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemorySpaceDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Explorer"
.end annotation


# instance fields
.field final bounds:Lcom/local/deepseekshell/UiMotion$DialogBounds;

.field final caption:Landroid/widget/TextView;

.field closed:Z

.field final conversation:Ljava/lang/String;

.field final dialog:Landroid/app/Dialog;

.field full:Z

.field generation:I

.field final main:Landroid/os/Handler;

.field model:Lcom/local/deepseekshell/MemorySpaceModel;

.field final owner:Landroid/app/Activity;

.field final poll:Ljava/lang/Runnable;

.field revision:J

.field final stage:Landroid/widget/FrameLayout;

.field final stars:Landroid/widget/TextView;

.field task:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field text:Z

.field view:Lcom/local/deepseekshell/MemorySpaceView;

.field final words:Landroid/widget/TextView;

.field final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 9

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->main:Landroid/os/Handler;

    .line 19
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->text:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->revision:J

    .line 31
    new-instance v1, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    iput-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->poll:Ljava/lang/Runnable;

    .line 20
    iput-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    iput-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->conversation:Ljava/lang/String;

    new-instance p2, Landroid/app/Dialog;

    invoke-direct {p2, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    new-instance p2, Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    invoke-direct {p2, v1, p1}, Lcom/local/deepseekshell/UiMotion$DialogBounds;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    iput-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->bounds:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iget-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-static {p1}, Lcom/local/deepseekshell/MarketUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p2

    const v1, -0xefe8dd

    const/16 v2, 0x18

    invoke-static {p1, v1, v2}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 21
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v6

    const/4 v7, 0x4

    invoke-virtual {p0, v7}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v4, "back"

    const-string v5, "\u8fd4\u56de\u8bb0\u5fc6"

    invoke-virtual {p0, v4, v5}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v4

    new-instance v5, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2c

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v7

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x13

    const v5, -0x120d04

    const-string v7, "\u8bb0\u5fc6\u7a7a\u95f4"

    invoke-virtual {p0, v7, v4, v5}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "space"

    const-string v4, "\u653e\u5927\u6216\u8fd8\u539f\u8bb0\u5fc6\u7a7a\u95f4"

    invoke-virtual {p0, v0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v0

    new-instance v4, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda3;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v7

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 22
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v1

    const/4 v4, 0x6

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v6

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v7

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v6, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v1, "\u661f\u56fe"

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    const-string v1, "\u6587\u5b57"

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->words:Landroid/widget/TextView;

    const-string v1, "\u53ef\u8bfb\u5217\u8868"

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x28

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v7

    invoke-direct {v4, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->words:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v7

    invoke-direct {v4, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v4

    invoke-direct {v2, v5, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    new-instance v4, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda4;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->words:Landroid/widget/TextView;

    new-instance v4, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda5;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda6;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 23
    const/16 v0, 0xb

    const v1, -0x645641

    const-string v2, "\u6b63\u5728\u6574\u7406\u672c\u673a\u89c6\u56fe\u2026"

    invoke-virtual {p0, v2, v0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->caption:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->caption:Landroid/widget/TextView;

    const/16 v1, 0x12

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v2

    const/4 v4, 0x5

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->caption:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stage:Landroid/widget/FrameLayout;

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stage:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p1, 0xc

    const v0, -0x473618

    const-string v1, "\u91cd\u7f6e\u89c6\u89d2"

    invoke-virtual {p0, v1, p1, v0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p0, v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    const-string v0, "\u91cd\u7f6e\u8bb0\u5fc6\u7a7a\u95f4\u89c6\u89d2"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda7;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 24
    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    new-instance p2, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda8;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 25
    return-void
.end method


# virtual methods
.method chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 28
    const/16 v0, 0xd

    const v1, -0x5a4626

    invoke-virtual {p0, p1, v0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, -0xe6dcca

    const/16 v1, 0xe

    invoke-static {p1, v0, v1}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    return-object p1
.end method

.method detail(I)V
    .locals 7

    .line 35
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    if-eqz v0, :cond_5

    if-ltz p1, :cond_5

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v0, v0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v0, v0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    const-string v2, "text"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    const-string v2, "relations"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    const-string v2, "\n\n\u660e\u786e\u5173\u7cfb\uff08\u4f9d\u636e\u8fd9\u6761\u8bb0\u5fc6\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "from"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u2192 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "predicate"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "to"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p1, Lcom/local/deepseekshell/MemorySpaceModel$Node;->ai:Z

    if-eqz v2, :cond_3

    const-string v2, "AI \u4fdd\u5b58"

    goto :goto_1

    :cond_3
    const-string v2, "\u624b\u52a8\u4fdd\u5b58"

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p1, Lcom/local/deepseekshell/MemorySpaceModel$Node;->indexed:Z

    if-eqz v2, :cond_4

    const-string v2, " \u00b7 \u5df2\u6709\u672c\u673a\u5411\u91cf\u7d22\u5f15"

    goto :goto_2

    :cond_4
    const-string v2, " \u00b7 \u5c1a\u672a\u7d22\u5f15"

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41600000    # 14.0f

    sget v3, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-static {v1, v0, v2, v3}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-virtual {p0, v3}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p1, Lcom/local/deepseekshell/MemorySpaceModel$Node;->label:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u8fd4\u56de\u7a7a\u95f4"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    :cond_5
    :goto_3
    return-void
.end method

.method dp(I)I
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method icon(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v0, p1, p2}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object p1

    const p2, -0x2c1f09

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setColorFilter(I)V

    const p2, -0xefe8dd

    const/16 v0, 0x10

    invoke-static {p1, p2, v0}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    return-object p1
.end method

.method label(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    int-to-float p2, p2

    invoke-static {v0, p1, p2, p3}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$list$0$com-local-deepseekshell-MemorySpaceDialog$Explorer(ILandroid/view/View;)V
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->detail(I)V

    return-void
.end method

.method synthetic lambda$load$0$com-local-deepseekshell-MemorySpaceDialog$Explorer(I)V
    .locals 7

    .line 32
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v0}, Lcom/local/deepseekshell/MemoryStore;->revision(Landroid/content/Context;)J

    move-result-wide v4

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v0}, Lcom/local/deepseekshell/MemoryStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->conversation:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/local/deepseekshell/MemorySpaceModel;->scoped(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/local/deepseekshell/MemoryRecall;->cachedVectors(Landroid/content/Context;Lorg/json/JSONArray;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/local/deepseekshell/MemorySpaceModel;->build(Lorg/json/JSONArray;Ljava/util/Map;)Lcom/local/deepseekshell/MemorySpaceModel;

    move-result-object v6

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v0}, Lcom/local/deepseekshell/MemoryStore;->revision(Landroid/content/Context;)J

    move-result-wide v0

    cmp-long v0, v4, v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->main:Landroid/os/Handler;

    new-instance v1, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object v2, p0

    move v3, p1

    :try_start_1
    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;IJLcom/local/deepseekshell/MemorySpaceModel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v2, p0

    :goto_0
    iget-object p1, v2, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->main:Landroid/os/Handler;

    new-instance v0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda11;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method synthetic lambda$load$1$com-local-deepseekshell-MemorySpaceDialog$Explorer(IJLcom/local/deepseekshell/MemorySpaceModel;)V
    .locals 2

    .line 32
    iget-boolean v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->closed:Z

    if-nez v0, :cond_6

    iget v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->generation:I

    if-ne p1, v0, :cond_6

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_4

    :cond_0
    iput-wide p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->revision:J

    iput-object p4, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    new-instance p1, Lcom/local/deepseekshell/MemorySpaceView;

    iget-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-direct {p1, p2, p4}, Lcom/local/deepseekshell/MemorySpaceView;-><init>(Landroid/content/Context;Lcom/local/deepseekshell/MemorySpaceModel;)V

    iget-boolean p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->text:Z

    iput-boolean p2, p1, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    new-instance p2, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V

    iput-object p2, p1, Lcom/local/deepseekshell/MemorySpaceView;->onSelect:Ljava/util/function/Consumer;

    iput-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->view:Lcom/local/deepseekshell/MemorySpaceView;

    iget-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stage:Landroid/widget/FrameLayout;

    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p3, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    iget p3, p4, Lcom/local/deepseekshell/MemorySpaceModel;->indexed:I

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-lt p3, v1, :cond_1

    move p3, v0

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    iget p3, p4, Lcom/local/deepseekshell/MemorySpaceModel;->indexed:I

    if-lt p3, v1, :cond_2

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const p3, 0x3ecccccd    # 0.4f

    :goto_1
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setAlpha(F)V

    iget-object p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    iget p3, p4, Lcom/local/deepseekshell/MemorySpaceModel;->indexed:I

    if-lt p3, v1, :cond_3

    const-string p3, "\u5207\u6362\u8bb0\u5fc6\u661f\u56fe"

    goto :goto_2

    :cond_3
    const-string p3, "\u661f\u56fe\u9700\u81f3\u5c11\u4e24\u6761\u771f\u5b9e\u5411\u91cf\u7d22\u5f15\uff1b\u6587\u5b57\u548c\u5217\u8868\u59cb\u7ec8\u53ef\u7528"

    :goto_2
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget p2, p4, Lcom/local/deepseekshell/MemorySpaceModel;->indexed:I

    if-ge p2, v1, :cond_4

    iput-boolean v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->text:Z

    iput-boolean v0, p1, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    :cond_4
    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->caption:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p4, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u6761\u8bb0\u5fc6 \u00b7 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p4, Lcom/local/deepseekshell/MemorySpaceModel;->indexed:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u6761\u5df2\u7d22\u5f15"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p4, Lcom/local/deepseekshell/MemorySpaceModel;->indexed:I

    if-ge p3, v1, :cond_5

    const-string p3, "\n\u5148\u901a\u8fc7\u8bb0\u5fc6\u68c0\u7d22\u5efa\u7acb\u5411\u91cf\uff0c\u518d\u5f00\u542f\u661f\u56fe"

    goto :goto_3

    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " \u00b7 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object p4, p4, Lcom/local/deepseekshell/MemorySpaceModel;->clusters:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " \u4e2a\u8fd1\u4f3c\u4e3b\u9898\n\u8bed\u4e49\u964d\u7ef4\u4ec5\u4f5c\u793a\u610f\uff0c\u8fde\u7ebf\u6765\u81ea\u660e\u786e\u5173\u7cfb\uff1b\u5927\u5c0f\u6309\u5173\u8054\u6570\u91cf"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_3
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->modeColors()V

    :cond_6
    :goto_4
    return-void
.end method

.method synthetic lambda$load$2$com-local-deepseekshell-MemorySpaceDialog$Explorer(Ljava/lang/Integer;)V
    .locals 0

    .line 32
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->detail(I)V

    return-void
.end method

.method synthetic lambda$load$3$com-local-deepseekshell-MemorySpaceDialog$Explorer()V
    .locals 2

    .line 32
    iget-boolean v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->caption:Landroid/widget/TextView;

    const-string v1, "\u5f53\u524d\u7a7a\u95f4\u6682\u4e0d\u53ef\u7528\uff0c\u8bb0\u5fc6\u539f\u6587\u672a\u6539\u53d8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$com-local-deepseekshell-MemorySpaceDialog$Explorer(Landroid/view/View;)V
    .locals 0

    .line 21
    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$new$1$com-local-deepseekshell-MemorySpaceDialog$Explorer(Landroid/view/View;)V
    .locals 0

    .line 21
    iget-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->full:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->full:Z

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->size()V

    return-void
.end method

.method synthetic lambda$new$2$com-local-deepseekshell-MemorySpaceDialog$Explorer(Landroid/view/View;)V
    .locals 1

    .line 22
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->text:Z

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->view:Lcom/local/deepseekshell/MemorySpaceView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->view:Lcom/local/deepseekshell/MemorySpaceView;

    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/MemorySpaceView;->mode(Z)V

    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->modeColors()V

    return-void
.end method

.method synthetic lambda$new$3$com-local-deepseekshell-MemorySpaceDialog$Explorer(Landroid/view/View;)V
    .locals 1

    .line 22
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->text:Z

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->view:Lcom/local/deepseekshell/MemorySpaceView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->view:Lcom/local/deepseekshell/MemorySpaceView;

    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/MemorySpaceView;->mode(Z)V

    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->modeColors()V

    return-void
.end method

.method synthetic lambda$new$4$com-local-deepseekshell-MemorySpaceDialog$Explorer(Landroid/view/View;)V
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->list()V

    return-void
.end method

.method synthetic lambda$new$5$com-local-deepseekshell-MemorySpaceDialog$Explorer(Landroid/view/View;)V
    .locals 0

    .line 23
    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->view:Lcom/local/deepseekshell/MemorySpaceView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->view:Lcom/local/deepseekshell/MemorySpaceView;

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemorySpaceView;->reset()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$6$com-local-deepseekshell-MemorySpaceDialog$Explorer(Landroid/content/DialogInterface;)V
    .locals 2

    .line 24
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->closed:Z

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->bounds:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    invoke-virtual {v0}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->close()V

    iget v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->generation:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->generation:I

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->task:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->task:Ljava/util/concurrent/Future;

    invoke-interface {v0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_0
    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method list()V
    .locals 8

    .line 34
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v1}, Lcom/local/deepseekshell/MarketUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x10

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v4, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    const-string v5, "text"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v5, 0x41600000    # 14.0f

    sget v6, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-static {v4, v3, v5, v6}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0xc

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v5

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v6

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v7

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dp(I)I

    move-result v4

    invoke-virtual {v3, v5, v6, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v4, 0xe

    const/4 v5, -0x1

    invoke-static {v3, v5, v4}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    new-instance v4, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v2}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bb0\u5fc6\u5217\u8868 \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u8fd4\u56de"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method load()V
    .locals 3

    .line 32
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->task:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->task:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->generation:I

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda9;-><init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->task:Ljava/util/concurrent/Future;

    return-void
.end method

.method modeColors()V
    .locals 4

    .line 33
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->stars:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->text:Z

    const v2, -0x120c01

    const v3, -0x6e5b3e

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->words:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->text:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method show()V
    .locals 4

    .line 29
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const v2, 0x3eb33333    # 0.35f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->bounds:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->size(ZZ)V

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->dialog:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/local/deepseekshell/UiMotion;->dialog(Landroid/app/Dialog;)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->load()V

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x640

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method size()V
    .locals 3

    .line 30
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->bounds:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iget-boolean v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->full:Z

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->size(ZZ)V

    return-void
.end method
