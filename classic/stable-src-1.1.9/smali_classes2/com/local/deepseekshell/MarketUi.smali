.class final Lcom/local/deepseekshell/MarketUi;
.super Ljava/lang/Object;
.source "MarketUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MarketUi$Icon;
    }
.end annotation


# static fields
.field static final ACCENT:I

.field static final BACKGROUND:I

.field static final BORDER:I

.field static final MUTED:I

.field static final SOFT:I

.field static final SURFACE:I = -0x1

.field static final TEXT:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    const/16 v0, 0xf6

    const/16 v1, 0xf8

    const/16 v2, 0xf5

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/MarketUi;->BACKGROUND:I

    .line 25
    const/16 v0, 0x27

    const/16 v1, 0x2f

    const/16 v2, 0x23

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    const/16 v0, 0x6f

    const/16 v1, 0x7b

    const/16 v2, 0x69

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    .line 26
    const/16 v0, 0x5f

    const/16 v1, 0xef

    const/16 v2, 0x31

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    .line 27
    const/16 v0, 0xf1

    const/16 v1, 0xff

    const/16 v2, 0xec

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    .line 28
    const/16 v0, 0xe2

    const/16 v1, 0xe5

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/MarketUi;->BORDER:I

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static action(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    .line 62
    if-eqz p2, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    sget v0, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    :goto_0
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, p1, v1, v0}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 63
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 64
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 65
    const/16 v0, 0x30

    invoke-static {p0, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 66
    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v0}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, v1, v3, v0, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 67
    if-eqz p2, :cond_1

    sget p0, Lcom/local/deepseekshell/MarketUi;->ACCENT:I

    goto :goto_1

    :cond_1
    sget p0, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    :goto_1
    const/16 p2, 0x10

    invoke-static {p1, p0, p2}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 68
    return-object p1
.end method

.method static clickable(Landroid/view/View;II)V
    .locals 4

    .line 42
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    .line 44
    const v1, 0x18315fef

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    .line 45
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1, p2}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 46
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v2, v3, p2}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-direct {v0, v1, p1, p2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 42
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 47
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 48
    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusable(Z)V

    .line 49
    return-void
.end method

.method static dp(Landroid/content/Context;I)I
    .locals 0

    .line 31
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;
    .locals 5

    .line 73
    new-instance v0, Landroid/widget/ImageButton;

    invoke-direct {v0, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 74
    const/16 v1, 0x30

    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setMinimumWidth(I)V

    .line 75
    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setMinimumHeight(I)V

    .line 76
    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 77
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 78
    new-instance v1, Lcom/local/deepseekshell/MarketUi$Icon;

    invoke-direct {v1, p0, p1}, Lcom/local/deepseekshell/MarketUi$Icon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 79
    invoke-virtual {v0, p2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 80
    sget p0, Lcom/local/deepseekshell/MarketUi;->SOFT:I

    const-string p2, "refresh"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x18

    goto :goto_0

    :cond_0
    const/16 p1, 0x10

    :goto_0
    invoke-static {v0, p0, p1}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 81
    return-object v0
.end method

.method static quickRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/LinearLayout;
    .locals 7

    .line 164
    invoke-static {p0}, Lcom/local/deepseekshell/MarketUi;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 165
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 166
    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x8

    invoke-static {p0, v4}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v4}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 167
    const/4 v3, -0x1

    invoke-static {v0, v3, v2}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 168
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 170
    sget v1, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-static {p0, p1, p3, v1}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 171
    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 172
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    new-instance p1, Landroid/widget/ImageView;

    invoke-direct {p1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 174
    new-instance v1, Lcom/local/deepseekshell/MarketUi$Icon;

    const-string v4, "forward"

    invoke-direct {v1, p0, v4}, Lcom/local/deepseekshell/MarketUi$Icon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 175
    sget v1, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 176
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    .line 177
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x12

    invoke-static {p0, v5}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 178
    const/4 v4, 0x6

    invoke-static {p0, v4}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 179
    invoke-virtual {v2, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    const/high16 p1, 0x40400000    # 3.0f

    sub-float/2addr p3, p1

    const/high16 p1, 0x41300000    # 11.0f

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sget p3, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-static {p0, p2, p1, p3}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 182
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 183
    const/4 p3, 0x4

    invoke-static {p0, p3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 184
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    return-object v0
.end method

.method static row(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/LinearLayout;
    .locals 5

    .line 143
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 144
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 145
    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xc

    invoke-static {p0, v3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 146
    const/16 v1, 0xf8

    const/16 v2, 0xfa

    const/16 v3, 0xf7

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    const/16 v2, 0x12

    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 147
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 148
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    sget v3, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-static {p0, p1, p3, v3}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 150
    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 151
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    const/high16 p1, 0x40400000    # 3.0f

    sub-float/2addr p3, p1

    const/high16 p1, 0x41300000    # 11.0f

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sget p3, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    invoke-static {p0, p2, p1, p3}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 153
    const/4 p2, 0x5

    invoke-static {p0, p2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p2

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2, p3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 154
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {p1, p3, v2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    const/high16 p1, 0x41c00000    # 24.0f

    sget p2, Lcom/local/deepseekshell/MarketUi;->MUTED:I

    const-string p3, "\u203a"

    invoke-static {p0, p3, p1, p2}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 157
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 158
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x18

    invoke-static {p0, p3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p2, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    return-object v0
.end method

.method static shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 35
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 36
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 37
    invoke-static {p0, p2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 38
    return-object v0
.end method

.method static spaced(Landroid/content/Context;II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 195
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 196
    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    :goto_0
    const/4 v1, -0x1

    invoke-direct {v0, v1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 197
    invoke-static {p0, p2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 198
    return-object v0
.end method

.method static text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 52
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 55
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 56
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 57
    const/4 p1, 0x2

    invoke-static {p0, p1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 58
    return-object v0
.end method

.method static vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 189
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 190
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 191
    return-object v0
.end method
