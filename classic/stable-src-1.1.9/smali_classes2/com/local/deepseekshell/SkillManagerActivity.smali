.class public final Lcom/local/deepseekshell/SkillManagerActivity;
.super Landroid/app/Activity;
.source "SkillManagerActivity.java"


# static fields
.field private static final IMPORT_REQUEST:I = 0x1fa7


# instance fields
.field private accent:I

.field private actionMenu:Landroid/widget/LinearLayout;

.field private fab:Landroid/widget/Button;

.field private leavingPage:Z

.field private list:Landroid/widget/LinearLayout;

.field private menuOpen:Z

.field private menuScrim:Landroid/view/View;

.field private pageRoot:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 44
    const/16 v0, 0x5f

    const/16 v1, 0xef

    const/16 v2, 0x31

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    iput v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->accent:I

    return-void
.end method

.method static synthetic access$000(Lcom/local/deepseekshell/SkillManagerActivity;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->closeMenu()V

    return-void
.end method

.method static synthetic access$100(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/SkillManagerActivity;->edit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/net/URL;I)Ljava/net/HttpURLConnection;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/SkillManagerActivity;->open(Ljava/net/URL;I)Ljava/net/HttpURLConnection;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/local/deepseekshell/SkillManagerActivity;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->githubDialog()V

    return-void
.end method

.method static synthetic access$300(Lcom/local/deepseekshell/SkillManagerActivity;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->importFile()V

    return-void
.end method

.method static synthetic access$400(Lcom/local/deepseekshell/SkillManagerActivity;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->toggleMenu()V

    return-void
.end method

.method static synthetic access$500(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/SkillManagerActivity;->confirmDelete(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/local/deepseekshell/SkillManagerActivity;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->refresh()V

    return-void
.end method

.method static synthetic access$800(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->fetchGithub(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)Ljava/net/URL;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->normalizeGithub(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p0

    return-object p0
.end method

.method private addRow(Lorg/json/JSONObject;)V
    .locals 12

    .line 247
    if-nez p1, :cond_0

    return-void

    .line 248
    :cond_0
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name"

    const-string v2, "SKILL"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 249
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 250
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 251
    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v4, v5, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 252
    const/16 v4, 0xe4

    const/16 v5, 0xe9

    const/16 v7, 0xe2

    invoke-static {v7, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {p0, v5, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 253
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    const/16 v7, 0x1f

    const/16 v8, 0x25

    const/16 v9, 0x1c

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 256
    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 257
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 258
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 260
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "  \u00b7  "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "size"

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " bytes"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    const/16 v4, 0x79

    const/16 v8, 0x82

    const/16 v9, 0x74

    invoke-static {v9, v4, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 262
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 263
    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    const/16 v8, 0x8

    invoke-direct {p0, v8}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {v3, v10, v4, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 264
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 266
    const v4, 0x800005

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 267
    const-string v4, "\u7f16\u8f91"

    invoke-direct {p0, v4, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v4

    const-string v9, "\u5220\u9664"

    invoke-direct {p0, v9, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v9

    .line 268
    new-instance v10, Lcom/local/deepseekshell/SkillManagerActivity$6;

    invoke-direct {v10, p0, v0, v1, p1}, Lcom/local/deepseekshell/SkillManagerActivity$6;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v4, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    const/16 p1, 0xbe

    const/16 v10, 0x30

    invoke-static {p1, v10, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {v9, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 273
    new-instance p1, Lcom/local/deepseekshell/SkillManagerActivity$7;

    invoke-direct {p1, p0, v0, v1}, Lcom/local/deepseekshell/SkillManagerActivity$7;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x52

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    const/16 v10, 0x2a

    invoke-direct {p0, v10}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v11

    invoke-direct {p1, v1, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v10}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    invoke-direct {p1, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v8}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 276
    invoke-virtual {v3, v9, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 279
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    return-void
.end method

.method private background(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 60
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 61
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 62
    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 63
    if-eqz p2, :cond_0

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 64
    :cond_0
    return-object v0
.end method

.method private buildFloatingActions()V
    .locals 9

    .line 147
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    .line 148
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    const/high16 v1, 0x22000000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 149
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 150
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 151
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    new-instance v3, Lcom/local/deepseekshell/SkillManagerActivity$3;

    invoke-direct {v3, p0}, Lcom/local/deepseekshell/SkillManagerActivity$3;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    .line 155
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 156
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v3, v4, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 157
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    const/16 v3, 0xe6

    const/16 v4, 0xeb

    const/16 v6, 0xe4

    invoke-static {v6, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x16

    invoke-direct {p0, v5, v3, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 158
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 159
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 160
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 161
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 162
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 163
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 164
    const-string v0, "\u4ece GitHub \u83b7\u53d6"

    const-string v1, "\u5bfc\u5165 .md \u6587\u4ef6"

    const-string v2, "\u65b0\u5efa\u7a7a SKILL"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 165
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v4, 0x10

    const/4 v6, 0x3

    if-ge v2, v6, :cond_1

    .line 166
    nop

    .line 167
    aget-object v6, v0, v2

    invoke-direct {p0, v6, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v6

    .line 168
    const v7, 0x800013

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setGravity(I)V

    .line 169
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setTextSize(F)V

    .line 170
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v8

    invoke-virtual {v6, v7, v1, v8, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 171
    invoke-direct {p0, v5, v1, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    new-instance v4, Lcom/local/deepseekshell/SkillManagerActivity$4;

    invoke-direct {v4, p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity$4;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;I)V

    invoke-virtual {v6, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 178
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0xd6

    invoke-direct {p0, v7}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x32

    invoke-direct {p0, v8}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v8

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 179
    if-lez v2, :cond_0

    const/4 v7, 0x4

    invoke-direct {p0, v7}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 180
    :cond_0
    iget-object v7, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 182
    :cond_1
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const v3, 0x800055

    invoke-direct {v0, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 183
    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 184
    const/16 v2, 0x58

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 185
    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    const-string v0, "+"

    iget v2, p0, Lcom/local/deepseekshell/SkillManagerActivity;->accent:I

    invoke-direct {p0, v0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    .line 188
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 189
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setGravity(I)V

    .line 190
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v1, v1, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 191
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    const-string v2, "\u65b0\u5efa\u6216\u5bfc\u5165 SKILL"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 192
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    iget v2, p0, Lcom/local/deepseekshell/SkillManagerActivity;->accent:I

    const/16 v4, 0x20

    invoke-direct {p0, v2, v1, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 193
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setElevation(F)V

    .line 194
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    new-instance v1, Lcom/local/deepseekshell/SkillManagerActivity$5;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/SkillManagerActivity$5;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x3c

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    invoke-direct {v0, v2, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 196
    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 197
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 198
    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    return-void
.end method

.method private buildPage()V
    .locals 11

    .line 101
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    .line 102
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    const/16 v1, 0xf6

    const/16 v2, 0xf8

    const/16 v3, 0xf5

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 103
    nop

    .line 104
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/local/deepseekshell/SkillManagerActivity$1;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/SkillManagerActivity$1;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 112
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 114
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 116
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 117
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 118
    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xa

    invoke-direct {p0, v7}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x8

    invoke-direct {p0, v9}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v6, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    const-string v6, "back"

    const-string v7, "\u8fd4\u56de\u8bbe\u7f6e"

    invoke-static {p0, v6, v7}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v6

    .line 120
    const/4 v7, -0x1

    invoke-static {v6, v7, v4}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 121
    new-instance v8, Lcom/local/deepseekshell/SkillManagerActivity$2;

    invoke-direct {v8, p0}, Lcom/local/deepseekshell/SkillManagerActivity$2;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2e

    invoke-direct {p0, v9}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 124
    const-string v8, "SKILL \u6280\u80fd"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    const/16 v8, 0x1c

    const/16 v9, 0x22

    const/16 v10, 0x19

    invoke-static {v10, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 127
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 128
    invoke-direct {p0, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v5

    invoke-virtual {v6, v5, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 129
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x42

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 134
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/local/deepseekshell/SkillManagerActivity;->list:Landroid/widget/LinearLayout;

    .line 135
    iget-object v5, p0, Lcom/local/deepseekshell/SkillManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x4

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    const/16 v10, 0x18

    invoke-direct {p0, v10}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v10

    invoke-virtual {v1, v5, v6, v4, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 137
    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->list:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->buildFloatingActions()V

    .line 141
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/SkillManagerActivity;->setContentView(Landroid/view/View;)V

    .line 142
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestApplyInsets()V

    .line 143
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->refresh()V

    .line 144
    return-void
.end method

.method private button(Ljava/lang/String;I)Landroid/widget/Button;
    .locals 5

    .line 68
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 70
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 71
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 72
    iget v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->accent:I

    const/4 v2, -0x1

    if-ne p2, v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/16 v1, 0x2d

    const/16 v3, 0x34

    const/16 v4, 0x2a

    invoke-static {v4, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 73
    iget v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->accent:I

    if-ne p2, v1, :cond_1

    iget v2, p0, Lcom/local/deepseekshell/SkillManagerActivity;->accent:I

    :cond_1
    iget v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->accent:I

    if-ne p2, v1, :cond_2

    goto :goto_1

    :cond_2
    const/16 p1, 0xe1

    const/16 p2, 0xe7

    const/16 v1, 0xde

    invoke-static {v1, p1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    :goto_1
    invoke-direct {p0, v2, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 74
    const/16 p1, 0x2c

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 75
    return-object v0
.end method

.method private closeMenu()V
    .locals 5

    .line 222
    iget-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuOpen:Z

    if-nez v0, :cond_0

    return-void

    .line 223
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuOpen:Z

    .line 224
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 225
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 226
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 227
    invoke-static {}, Lcom/local/deepseekshell/UiMotion;->enabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xa0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v4, Lcom/local/deepseekshell/SkillManagerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/local/deepseekshell/SkillManagerActivity$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;)V

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setRotation(F)V

    .line 228
    :goto_0
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/local/deepseekshell/SkillManagerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/SkillManagerActivity$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;)V

    invoke-static {v0, v1}, Lcom/local/deepseekshell/UiMotion;->exit(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 229
    return-void
.end method

.method private confirmDelete(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 306
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5220\u9664 SKILL"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u786e\u5b9a\u5220\u9664\u201c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\u201d\uff1f"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 307
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/local/deepseekshell/SkillManagerActivity$9;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity$9;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    const-string p1, "\u5220\u9664"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 310
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 311
    return-void
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    .line 336
    nop

    .line 338
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v0, "_display_name"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    :try_start_1
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 339
    if-eqz v1, :cond_1

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 340
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 339
    :cond_0
    return-object p1

    .line 340
    :cond_1
    if-eqz v1, :cond_3

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_2
    throw p1

    :catch_1
    move-exception v0

    move-object v3, p1

    :goto_0
    if-eqz v1, :cond_3

    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 341
    :cond_3
    invoke-virtual {v3}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    const-string p1, "SKILL.md"

    :cond_4
    return-object p1
.end method

.method private dp(I)I
    .locals 1

    .line 57
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private edit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 283
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 284
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 285
    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x4

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v3

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 286
    const-string v3, "SKILL \u540d\u79f0"

    const/4 v7, 0x0

    invoke-direct {p0, v3, v7}, Lcom/local/deepseekshell/SkillManagerActivity;->editor(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v4

    .line 287
    invoke-virtual {v4, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    new-array v3, v2, [Landroid/text/InputFilter;

    new-instance v5, Landroid/text/InputFilter$LengthFilter;

    const/16 v8, 0x50

    invoke-direct {v5, v8}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v5, v3, v7

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 288
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x34

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v5

    const/4 v8, -0x1

    invoke-direct {v3, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    const-string v3, "SKILL.md \u5185\u5bb9"

    invoke-direct {p0, v3, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->editor(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    .line 290
    invoke-virtual {v5, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setMinLines(I)V

    const/16 v3, 0x10

    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 291
    new-array v2, v2, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/high16 v6, 0x40000

    invoke-direct {v3, v6}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v2, v7

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 292
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x10e

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-nez p1, :cond_0

    const-string v3, "\u65b0\u5efa SKILL"

    goto :goto_0

    :cond_0
    const-string v3, "\u7f16\u8f91 SKILL"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 294
    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u4fdd\u5b58"

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 295
    new-instance v0, Lcom/local/deepseekshell/SkillManagerActivity$8;

    move-object v1, p0

    move-object v3, p1

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/local/deepseekshell/SkillManagerActivity$8;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 301
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 302
    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x18

    invoke-direct {p0, v8, v7, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 303
    :cond_1
    return-void
.end method

.method private editor(Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 5

    .line 87
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 88
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 89
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 90
    const/16 p1, 0x26

    const/16 v1, 0x2c

    const/16 v2, 0x23

    invoke-static {v2, p1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 91
    const/16 p1, 0x95

    const/16 v1, 0x9d

    const/16 v2, 0x91

    invoke-static {v2, p1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 92
    xor-int/lit8 p1, p2, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 93
    const/16 p1, 0x10

    if-eqz p2, :cond_0

    const v1, 0x800033

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setGravity(I)V

    .line 94
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 95
    const/16 v1, 0xe1

    const/16 v2, 0xe7

    const/16 v3, 0xde

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p0, v2, v1, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 96
    if-eqz p2, :cond_1

    const p1, 0xa0001

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 97
    :cond_1
    return-object v0
.end method

.method private fetchGithub(Ljava/lang/String;)V
    .locals 2

    .line 364
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u8bf7\u8f93\u5165 GitHub \u6587\u4ef6\u5730\u5740"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 365
    :cond_0
    const-string v0, "\u6b63\u5728\u83b7\u53d6 SKILL.md\u2026"

    invoke-direct {p0, v0}, Lcom/local/deepseekshell/SkillManagerActivity;->toast(Ljava/lang/String;)V

    .line 366
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/local/deepseekshell/SkillManagerActivity$11;

    invoke-direct {v1, p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity$11;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;Ljava/lang/String;)V

    const-string p1, "shell-skill-github"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 381
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 382
    return-void
.end method

.method private githubDialog()V
    .locals 6

    .line 345
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 346
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 347
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v1

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 348
    const-string v1, "https://github.com/.../blob/.../SKILL.md"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->editor(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v1

    .line 349
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 350
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x36

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u4ece GitHub \u83b7\u53d6"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u53d6\u6d88"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u83b7\u53d6"

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 352
    new-instance v3, Lcom/local/deepseekshell/SkillManagerActivity$10;

    invoke-direct {v3, p0, v0, v1}, Lcom/local/deepseekshell/SkillManagerActivity$10;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;)V

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 359
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 360
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x18

    invoke-direct {p0, v5, v2, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 361
    :cond_0
    return-void
.end method

.method private importFile()V
    .locals 4

    .line 314
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 315
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 316
    const-string v1, "text/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 317
    const-string v1, "text/plain"

    const-string v2, "application/octet-stream"

    const-string v3, "text/markdown"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 318
    const/16 v1, 0x1fa7

    invoke-virtual {p0, v0, v1}, Lcom/local/deepseekshell/SkillManagerActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 319
    return-void
.end method

.method private normalizeGithub(Ljava/lang/String;)Ljava/net/URL;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 385
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 386
    const-string p1, "https"

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 387
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 388
    const-string v2, "github.com"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 389
    const-string p1, "/"

    const/4 v0, 0x6

    invoke-virtual {v1, p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 390
    array-length v2, v1

    if-lt v2, v0, :cond_0

    const/4 v0, 0x3

    aget-object v0, v1, v0

    const-string v2, "blob"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 391
    new-instance v0, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://raw.githubusercontent.com/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x2

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x4

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 392
    goto :goto_0

    .line 390
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u8bf7\u4f7f\u7528 GitHub \u6587\u4ef6\u7684 blob \u5730\u5740"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 392
    :cond_1
    const-string v1, "raw.githubusercontent.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 393
    :goto_0
    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ".md"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 394
    return-object v0

    .line 393
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u94fe\u63a5\u5fc5\u987b\u6307\u5411 .md \u6587\u4ef6"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 392
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u4ec5\u652f\u6301 github.com \u6216 raw.githubusercontent.com"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 386
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u4ec5\u652f\u6301 HTTPS GitHub \u5730\u5740"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private open(Ljava/net/URL;I)Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 398
    const/4 v0, 0x4

    if-gt p2, v0, :cond_4

    .line 399
    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 400
    const-string v1, "https"

    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "github.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "raw.githubusercontent.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 401
    :cond_0
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 402
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v1, 0x2ee0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 403
    const-string v1, "Accept"

    const-string v2, "text/plain, text/markdown;q=0.9"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "User-Agent"

    const-string v2, "DeepSeek-Shell/1.1.8"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 405
    const/16 v2, 0x12c

    if-lt v1, v2, :cond_2

    const/16 v2, 0x190

    if-ge v1, v2, :cond_2

    .line 406
    const-string v1, "Location"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 407
    if-eqz v1, :cond_1

    .line 408
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1, v1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    invoke-direct {p0, v0, p2}, Lcom/local/deepseekshell/SkillManagerActivity;->open(Ljava/net/URL;I)Ljava/net/HttpURLConnection;

    move-result-object p1

    return-object p1

    .line 407
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "GitHub \u91cd\u5b9a\u5411\u65e0\u6548"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 410
    :cond_2
    return-object v0

    .line 400
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "\u91cd\u5b9a\u5411\u76ee\u6807\u4e0d\u5b89\u5168"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 398
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "GitHub \u91cd\u5b9a\u5411\u8fc7\u591a"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private openMenu()V
    .locals 5

    .line 211
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuOpen:Z

    .line 212
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 213
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 214
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 215
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 216
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 217
    invoke-static {}, Lcom/local/deepseekshell/UiMotion;->enabled()Z

    move-result v0

    const/high16 v1, 0x42340000    # 45.0f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setRotation(F)V

    .line 218
    :goto_0
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/local/deepseekshell/UiMotion;->enter(Landroid/view/View;)V

    .line 219
    return-void
.end method

.method private refresh()V
    .locals 5

    .line 232
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 233
    invoke-static {p0}, Lcom/local/deepseekshell/SkillStore;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    .line 234
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    .line 235
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 236
    const-string v1, "\u5c1a\u672a\u6dfb\u52a0 SKILL"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    const/16 v1, 0x75

    const/16 v2, 0x7e

    const/16 v3, 0x70

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 239
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 240
    iget-object v1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->list:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xa0

    invoke-direct {p0, v3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    return-void

    .line 243
    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/local/deepseekshell/SkillManagerActivity;->addRow(Lorg/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 244
    :cond_1
    return-void
.end method

.method private rounded(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 79
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 80
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 81
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 82
    if-eqz p2, :cond_0

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 83
    :cond_0
    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 413
    if-nez p1, :cond_0

    const-string p1, "\u64cd\u4f5c\u5931\u8d25"

    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private toggleMenu()V
    .locals 1

    .line 201
    iget-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuOpen:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->closeMenu()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->openMenu()V

    :goto_0
    return-void
.end method


# virtual methods
.method public finish()V
    .locals 2

    .line 202
    iget-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->leavingPage:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->leavingPage:Z

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    invoke-super {p0}, Landroid/app/Activity;->finish()V

    invoke-static {p0}, Lcom/local/deepseekshell/UiMotion;->noSystemTransition(Landroid/app/Activity;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/local/deepseekshell/SkillManagerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/SkillManagerActivity$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/SkillManagerActivity;)V

    invoke-static {v0, v1}, Lcom/local/deepseekshell/UiMotion;->exit(Landroid/view/View;Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$closeMenu$0$com-local-deepseekshell-SkillManagerActivity()V
    .locals 2

    .line 227
    iget-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuOpen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$closeMenu$1$com-local-deepseekshell-SkillManagerActivity()V
    .locals 2

    .line 228
    iget-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuOpen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$finish$0$com-local-deepseekshell-SkillManagerActivity()V
    .locals 0

    .line 202
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    invoke-static {p0}, Lcom/local/deepseekshell/UiMotion;->noSystemTransition(Landroid/app/Activity;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 322
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 323
    const/16 v0, 0x1fa7

    if-ne p1, v0, :cond_5

    const/4 p1, -0x1

    if-ne p2, p1, :cond_5

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 324
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 325
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 326
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p3

    const-string v0, ".md"

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    const-string p1, "\u8bf7\u9009\u62e9 .md \u6587\u4ef6"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 327
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 328
    if-eqz p1, :cond_2

    .line 329
    const/high16 p3, 0x40000

    :try_start_1
    invoke-static {p1, p3}, Lcom/local/deepseekshell/SkillStore;->readUtf8(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object p3

    .line 330
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "import"

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, p3, v1}, Lcom/local/deepseekshell/SkillStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 331
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->refresh()V

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u5bfc\u5165 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/SkillManagerActivity;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 332
    if-eqz p1, :cond_4

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 327
    :catchall_0
    move-exception p2

    goto :goto_0

    .line 328
    :cond_2
    :try_start_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string p3, "\u65e0\u6cd5\u8bfb\u53d6\u6587\u4ef6"

    invoke-direct {p2, p3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 327
    :goto_0
    if-eqz p1, :cond_3

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 332
    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->toast(Ljava/lang/String;)V

    .line 333
    :cond_4
    :goto_2
    return-void

    .line 323
    :cond_5
    :goto_3
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 206
    iget-boolean v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuOpen:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->closeMenu()V

    goto :goto_0

    .line 207
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 208
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 47
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    const-string p1, "SKILL \u6280\u80fd"

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/SkillManagerActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 49
    nop

    .line 50
    invoke-virtual {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0xf5

    const/16 v1, 0xf6

    const/16 v2, 0xf8

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 51
    invoke-virtual {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 53
    invoke-direct {p0}, Lcom/local/deepseekshell/SkillManagerActivity;->buildPage()V

    .line 54
    iget-object p1, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    invoke-static {p0, p1}, Lcom/local/deepseekshell/UiMotion;->enterPage(Landroid/app/Activity;Landroid/view/View;)V

    .line 55
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->pageRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->actionMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->menuScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_2
    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/local/deepseekshell/SkillManagerActivity;->fab:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_3
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
