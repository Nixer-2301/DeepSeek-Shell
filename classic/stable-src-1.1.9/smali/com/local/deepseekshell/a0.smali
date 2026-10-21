.class final Lcom/local/deepseekshell/a0;
.super Landroid/widget/FrameLayout;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/a0$a;
    }
.end annotation


# instance fields
.field final c:Landroid/widget/ImageButton;

.field final j:Landroid/widget/TextView;

.field private k:F

.field private l:F

.field private m:F

.field private n:F

.field private o:F

.field private p:F

.field private q:Z

.field private r:Z

.field private s:I

.field private final t:I

.field private final u:I

.field private v:J

.field private w:I

.field private x:J

.field private final y:Ljava/lang/Runnable;

.field private final z:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;Lcom/local/deepseekshell/a0$a;)V
    .locals 5

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    const/high16 v0, 0x3f800000    # 1.0f

    .line 5
    .line 6
    iput v0, p0, Lcom/local/deepseekshell/a0;->k:F

    .line 7
    .line 8
    const v0, 0x3e8f5c29    # 0.28f

    .line 9
    .line 10
    .line 11
    iput v0, p0, Lcom/local/deepseekshell/a0;->l:F

    .line 12
    .line 13
    new-instance v0, Lcom/local/deepseekshell/x;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/x;-><init>(Lcom/local/deepseekshell/a0;I)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lcom/local/deepseekshell/a0;->y:Ljava/lang/Runnable;

    .line 20
    .line 21
    new-instance v0, Lcom/local/deepseekshell/x;

    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/x;-><init>(Lcom/local/deepseekshell/a0;I)V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Lcom/local/deepseekshell/a0;->z:Ljava/lang/Runnable;

    .line 28
    .line 29
    const/4 v0, 0x4

    .line 30
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    iput v0, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 35
    .line 36
    const/16 v0, 0x30

    .line 37
    .line 38
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    iput v0, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 43
    .line 44
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    iput v0, p0, Lcom/local/deepseekshell/a0;->u:I

    .line 53
    .line 54
    new-instance v0, Landroid/widget/ImageButton;

    .line 55
    .line 56
    invoke-direct {v0, p1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 57
    .line 58
    .line 59
    iput-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 60
    .line 61
    const-string v1, "\u8bbe\u7f6e\u60ac\u6d6e\u7403"

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 64
    .line 65
    .line 66
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 69
    .line 70
    .line 71
    const/4 v1, 0x2

    .line 72
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    int-to-float v2, v2

    .line 77
    invoke-virtual {v0, v2}, Landroid/view/View;->setElevation(F)V

    .line 78
    .line 79
    .line 80
    const v2, 0x3f6b851f    # 0.92f

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 84
    .line 85
    .line 86
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 87
    .line 88
    iget v3, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 89
    .line 90
    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    .line 95
    .line 96
    const/4 v2, 0x0

    .line 97
    invoke-virtual {p0, v2}, Lcom/local/deepseekshell/a0;->t(Landroid/graphics/Bitmap;)V

    .line 98
    .line 99
    .line 100
    new-instance v2, Lcom/local/deepseekshell/y;

    .line 101
    .line 102
    const/4 v3, 0x0

    .line 103
    invoke-direct {v2, p2, v3}, Lcom/local/deepseekshell/y;-><init>(Ljava/lang/Object;I)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    .line 108
    .line 109
    new-instance p2, Landroid/widget/TextView;

    .line 110
    .line 111
    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 112
    .line 113
    .line 114
    iput-object p2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 115
    .line 116
    const/high16 p1, 0x41400000    # 12.0f

    .line 117
    .line 118
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    .line 120
    .line 121
    const/16 p1, 0xa

    .line 122
    .line 123
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    const/4 v3, 0x7

    .line 128
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 137
    .line 138
    .line 139
    move-result v3

    .line 140
    invoke-virtual {p2, v2, v4, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 141
    .line 142
    .line 143
    const/4 v1, 0x3

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 144
    .line 145
    .line 146
    const/4 p1, 0x0

    .line 147
    .line 148
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 149
    .line 150
    .line 151
    const/16 p1, 0xc8

    .line 152
    .line 153
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 154
    .line 155
    .line 156
    move-result p1

    .line 157
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 158
    .line 159
    .line 160
    const/4 p1, 0x3

    .line 161
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 162
    .line 163
    .line 164
    move-result p1

    .line 165
    int-to-float p1, p1

    .line 166
    invoke-virtual {p2, p1}, Landroid/view/View;->setElevation(F)V

    .line 167
    .line 168
    .line 169
    const/16 p1, 0x8

    .line 170
    .line 171
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 172
    .line 173
    .line 174
    const/4 p1, 0x1

    .line 175
    invoke-virtual {p2, p1}, Landroid/view/View;->setAccessibilityLiveRegion(I)V

    const/4 p1, 0x0
    invoke-virtual {p2, p1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {p2, p1}, Landroid/view/View;->setFocusable(Z)V
    invoke-virtual {p2, p1}, Landroid/view/View;->setLongClickable(Z)V

    .line 176
    .line 177
    .line 178
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 179
    .line 180
    const/4 v1, -0x2

    .line 181
    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p0, p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    .line 186
    .line 187
    new-instance p1, Lcom/local/deepseekshell/z;

    .line 188
    .line 189
    invoke-direct {p1, p0, p3}, Lcom/local/deepseekshell/z;-><init>(Lcom/local/deepseekshell/a0;Lcom/local/deepseekshell/a0$a;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 193
    .line 194
    .line 195
    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/a0;J)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/a0;->n(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-static {p1, p0}, Lcom/local/deepseekshell/a0;->o(Ljava/lang/Runnable;Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lcom/local/deepseekshell/a0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->j()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d(Lcom/local/deepseekshell/a0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->m()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lcom/local/deepseekshell/a0;Lcom/local/deepseekshell/a0$a;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/local/deepseekshell/a0;->p(Lcom/local/deepseekshell/a0$a;Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private static f(FFF)F
    .locals 1

    .line 1
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    .line 8
    .line 9
    .line 10
    move-result p2

    .line 11
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :cond_0
    return p1
.end method

.method private h()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 11
    .line 12
    const/16 v1, 0x8

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 18
    .line 19
    const/high16 v1, 0x3f800000    # 1.0f

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 32
    .line 33
    .line 34
    const-wide/16 v0, 0x0

    .line 35
    .line 36
    iput-wide v0, p0, Lcom/local/deepseekshell/a0;->v:J

    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lcom/local/deepseekshell/a0;->w:I

    .line 40
    .line 41
    return-void
.end method

.method private j()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/local/deepseekshell/a0;->r:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-object p0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    const v0, 0x3f47ae14    # 0.78f

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Lcom/local/deepseekshell/k1;->k()Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    const-wide/16 v0, 0x140

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const-wide/16 v0, 0x0

    .line 34
    .line 35
    :goto_0
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 40
    .line 41
    .line 42
    :cond_1
    return-void
.end method

.method private k(I)I
    .locals 0

    .line 1
    int-to-float p1, p1

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 11
    .line 12
    mul-float/2addr p1, p0

    .line 13
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method private m()V
    .locals 5

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/a0;->x:J

    .line 2
    .line 3
    invoke-static {}, Lcom/local/deepseekshell/k1;->k()Z

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    if-nez v2, :cond_0

    .line 8
    .line 9
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->h()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 14
    .line 15
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 20
    .line 21
    .line 22
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 23
    .line 24
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    const/4 v3, 0x0

    .line 29
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    const v3, 0x3f6b851f    # 0.92f

    .line 34
    .line 35
    .line 36
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    const-wide/16 v3, 0xa0

    .line 45
    .line 46
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    new-instance v3, Lcom/local/deepseekshell/w;

    .line 51
    .line 52
    invoke-direct {v3, p0, v0, v1}, Lcom/local/deepseekshell/w;-><init>(Lcom/local/deepseekshell/a0;J)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 60
    .line 61
    .line 62
    return-void
.end method

.method private synthetic n(J)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/a0;->x:J

    .line 2
    .line 3
    cmp-long p1, p1, v0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->h()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method private static synthetic o(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic p(Lcom/local/deepseekshell/a0$a;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const/high16 v4, 0x3f800000    # 1.0f

    .line 9
    .line 10
    const/4 v5, 0x1

    .line 11
    if-eqz v0, :cond_7

    .line 12
    .line 13
    const/4 v6, 0x2

    .line 14
    if-eq v0, v5, :cond_5

    .line 15
    .line 16
    if-eq v0, v6, :cond_1

    .line 17
    .line 18
    const/4 p1, 0x3

    .line 19
    if-eq v0, p1, :cond_0

    .line 20
    .line 21
    return v3

    .line 22
    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/a0;->s()V

    .line 23
    .line 24
    .line 25
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->u()V

    .line 26
    .line 27
    .line 28
    return v5

    .line 29
    :cond_1
    iget-boolean p1, p0, Lcom/local/deepseekshell/a0;->q:Z

    .line 30
    .line 31
    if-nez p1, :cond_3

    .line 32
    .line 33
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawX()F

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    iget p2, p0, Lcom/local/deepseekshell/a0;->m:F

    .line 38
    .line 39
    sub-float/2addr p1, p2

    .line 40
    float-to-double p1, p1

    .line 41
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawY()F

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    iget v3, p0, Lcom/local/deepseekshell/a0;->n:F

    .line 46
    .line 47
    sub-float/2addr v0, v3

    .line 48
    float-to-double v3, v0

    .line 49
    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    .line 50
    .line 51
    .line 52
    move-result-wide p1

    .line 53
    iget v0, p0, Lcom/local/deepseekshell/a0;->u:I

    .line 54
    .line 55
    int-to-double v3, v0

    .line 56
    cmpl-double p1, p1, v3

    .line 57
    .line 58
    if-lez p1, :cond_3

    .line 59
    .line 60
    iput-boolean v5, p0, Lcom/local/deepseekshell/a0;->q:Z

    .line 61
    .line 62
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 63
    .line 64
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    const p2, 0x3f851eb8    # 1.04f

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    const/16 p2, 0x8

    .line 80
    .line 81
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 82
    .line 83
    .line 84
    move-result p2

    .line 85
    int-to-float p2, p2

    .line 86
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    invoke-static {}, Lcom/local/deepseekshell/k1;->k()Z

    .line 91
    .line 92
    .line 93
    move-result p2

    .line 94
    if-eqz p2, :cond_2

    .line 95
    .line 96
    const-wide/16 v1, 0x82

    .line 97
    .line 98
    :cond_2
    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 103
    .line 104
    .line 105
    :cond_3
    iget-boolean p1, p0, Lcom/local/deepseekshell/a0;->q:Z

    .line 106
    .line 107
    if-eqz p1, :cond_4

    .line 108
    .line 109
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 110
    .line 111
    iget p2, p0, Lcom/local/deepseekshell/a0;->o:F

    .line 112
    .line 113
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawX()F

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    add-float/2addr v0, p2

    .line 118
    iget p2, p0, Lcom/local/deepseekshell/a0;->m:F

    .line 119
    .line 120
    sub-float/2addr v0, p2

    .line 121
    iget p2, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 122
    .line 123
    int-to-float p2, p2

    .line 124
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 125
    .line 126
    .line 127
    move-result v1

    .line 128
    iget v2, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 129
    .line 130
    sub-int/2addr v1, v2

    .line 131
    iget v2, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 132
    .line 133
    sub-int/2addr v1, v2

    .line 134
    int-to-float v1, v1

    .line 135
    invoke-static {v0, p2, v1}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 136
    .line 137
    .line 138
    move-result p2

    .line 139
    invoke-virtual {p1, p2}, Landroid/view/View;->setX(F)V

    .line 140
    .line 141
    .line 142
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 143
    .line 144
    iget p2, p0, Lcom/local/deepseekshell/a0;->p:F

    .line 145
    .line 146
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawY()F

    .line 147
    .line 148
    .line 149
    move-result p3

    .line 150
    add-float/2addr p3, p2

    .line 151
    iget p2, p0, Lcom/local/deepseekshell/a0;->n:F

    .line 152
    .line 153
    sub-float/2addr p3, p2

    .line 154
    iget p2, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 155
    .line 156
    int-to-float p2, p2

    .line 157
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 158
    .line 159
    .line 160
    move-result v0

    .line 161
    iget v1, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 162
    .line 163
    sub-int/2addr v0, v1

    .line 164
    iget v1, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 165
    .line 166
    sub-int/2addr v0, v1

    .line 167
    int-to-float v0, v0

    .line 168
    invoke-static {p3, p2, v0}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 169
    .line 170
    .line 171
    move-result p2

    .line 172
    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    .line 173
    .line 174
    .line 175
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->r()V

    .line 176
    .line 177
    .line 178
    :cond_4
    return v5

    .line 179
    :cond_5
    iget-boolean p3, p0, Lcom/local/deepseekshell/a0;->q:Z

    .line 180
    .line 181
    if-eqz p3, :cond_6

    .line 182
    .line 183
    iget-object p2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 184
    .line 185
    invoke-virtual {p2}, Landroid/view/View;->getX()F

    .line 186
    .line 187
    .line 188
    move-result p2

    .line 189
    iget p3, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 190
    .line 191
    int-to-float p3, p3

    .line 192
    sub-float/2addr p2, p3

    .line 193
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 194
    .line 195
    .line 196
    move-result p3

    .line 197
    iget v0, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 198
    .line 199
    sub-int/2addr p3, v0

    .line 200
    iget v0, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 201
    .line 202
    mul-int/2addr v0, v6

    .line 203
    sub-int/2addr p3, v0

    .line 204
    invoke-static {v5, p3}, Ljava/lang/Math;->max(II)I

    .line 205
    .line 206
    .line 207
    move-result p3

    .line 208
    int-to-float p3, p3

    .line 209
    div-float/2addr p2, p3

    .line 210
    const/4 p3, 0x0

    .line 211
    invoke-static {p2, p3, v4}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 212
    .line 213
    .line 214
    move-result p2

    .line 215
    iput p2, p0, Lcom/local/deepseekshell/a0;->k:F

    .line 216
    .line 217
    iget-object p2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 218
    .line 219
    invoke-virtual {p2}, Landroid/view/View;->getY()F

    .line 220
    .line 221
    .line 222
    move-result p2

    .line 223
    iget v0, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 224
    .line 225
    int-to-float v0, v0

    .line 226
    sub-float/2addr p2, v0

    .line 227
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 228
    .line 229
    .line 230
    move-result v0

    .line 231
    iget v1, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 232
    .line 233
    sub-int/2addr v0, v1

    .line 234
    iget v1, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 235
    .line 236
    mul-int/2addr v1, v6

    .line 237
    sub-int/2addr v0, v1

    .line 238
    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    .line 239
    .line 240
    .line 241
    move-result v0

    .line 242
    int-to-float v0, v0

    .line 243
    div-float/2addr p2, v0

    .line 244
    invoke-static {p2, p3, v4}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 245
    .line 246
    .line 247
    move-result p2

    .line 248
    iput p2, p0, Lcom/local/deepseekshell/a0;->l:F

    .line 249
    .line 250
    iget p3, p0, Lcom/local/deepseekshell/a0;->k:F

    .line 251
    .line 252
    invoke-interface {p1, p3, p2}, Lcom/local/deepseekshell/a0$a;->b(FF)V

    .line 253
    .line 254
    .line 255
    goto :goto_0

    .line 256
    :cond_6
    invoke-virtual {p2}, Landroid/view/View;->performClick()Z

    .line 257
    .line 258
    .line 259
    :goto_0
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->u()V

    .line 260
    .line 261
    .line 262
    return v5

    .line 263
    :cond_7
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawX()F

    .line 264
    .line 265
    .line 266
    move-result p1

    .line 267
    iput p1, p0, Lcom/local/deepseekshell/a0;->m:F

    .line 268
    .line 269
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getRawY()F

    .line 270
    .line 271
    .line 272
    move-result p1

    .line 273
    iput p1, p0, Lcom/local/deepseekshell/a0;->n:F

    .line 274
    .line 275
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 276
    .line 277
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    .line 278
    .line 279
    .line 280
    move-result p1

    .line 281
    iput p1, p0, Lcom/local/deepseekshell/a0;->o:F

    .line 282
    .line 283
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 284
    .line 285
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    .line 286
    .line 287
    .line 288
    move-result p1

    .line 289
    iput p1, p0, Lcom/local/deepseekshell/a0;->p:F

    .line 290
    .line 291
    iput-boolean v3, p0, Lcom/local/deepseekshell/a0;->q:Z

    .line 292
    .line 293
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->y:Ljava/lang/Runnable;

    .line 294
    .line 295
    invoke-virtual {p0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 296
    .line 297
    .line 298
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 299
    .line 300
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 301
    .line 302
    .line 303
    move-result-object p1

    .line 304
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 305
    .line 306
    .line 307
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 308
    .line 309
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 310
    .line 311
    .line 312
    move-result-object p1

    .line 313
    invoke-virtual {p1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    .line 314
    .line 315
    .line 316
    move-result-object p1

    .line 317
    const p2, 0x3f6b851f    # 0.92f

    .line 318
    .line 319
    .line 320
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    .line 321
    .line 322
    .line 323
    move-result-object p1

    .line 324
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    .line 325
    .line 326
    .line 327
    move-result-object p1

    .line 328
    const/4 p2, 0x5

    .line 329
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 330
    .line 331
    .line 332
    move-result p0

    .line 333
    int-to-float p0, p0

    .line 334
    invoke-virtual {p1, p0}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    .line 335
    .line 336
    .line 337
    move-result-object p0

    .line 338
    invoke-static {}, Lcom/local/deepseekshell/k1;->k()Z

    .line 339
    .line 340
    .line 341
    move-result p1

    .line 342
    if-eqz p1, :cond_8

    .line 343
    .line 344
    const-wide/16 v1, 0x64

    .line 345
    .line 346
    :cond_8
    invoke-virtual {p0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 347
    .line 348
    .line 349
    move-result-object p0

    .line 350
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 351
    .line 352
    .line 353
    return v5
.end method

.method private r()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    goto/16 :goto_0

    .line 12
    .line 13
    :cond_0
    const/16 v0, 0x50

    .line 14
    .line 15
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    const/16 v1, 0xc8

    .line 20
    .line 21
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    iget v3, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 30
    .line 31
    mul-int/lit8 v3, v3, 0x2

    .line 32
    .line 33
    sub-int/2addr v2, v3

    .line 34
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    iget-object v1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 43
    .line 44
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 45
    .line 46
    .line 47
    iget-object v1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 48
    .line 49
    const/high16 v2, -0x80000000

    .line 50
    .line 51
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    const/16 v3, 0x48

    .line 56
    .line 57
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    invoke-virtual {v1, v0, v2}, Landroid/view/View;->measure(II)V

    .line 66
    .line 67
    .line 68
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 69
    .line 70
    invoke-virtual {v0}, Landroid/view/View;->getX()F

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    iget v1, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 75
    .line 76
    int-to-float v1, v1

    .line 77
    add-float/2addr v0, v1

    .line 78
    const/16 v1, 0x8

    .line 79
    .line 80
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    int-to-float v2, v2

    .line 85
    add-float/2addr v0, v2

    .line 86
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 87
    .line 88
    invoke-virtual {v2}, Landroid/view/View;->getY()F

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    iget v3, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 93
    .line 94
    iget-object v4, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 95
    .line 96
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    .line 97
    .line 98
    .line 99
    move-result v4

    .line 100
    sub-int/2addr v3, v4

    .line 101
    int-to-float v3, v3

    .line 102
    const/high16 v4, 0x40000000    # 2.0f

    .line 103
    .line 104
    div-float/2addr v3, v4

    .line 105
    add-float/2addr v3, v2

    .line 106
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 107
    .line 108
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    .line 109
    .line 110
    .line 111
    move-result v2

    .line 112
    int-to-float v2, v2

    .line 113
    add-float/2addr v2, v0

    .line 114
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    iget v6, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 119
    .line 120
    sub-int/2addr v5, v6

    .line 121
    int-to-float v5, v5

    .line 122
    cmpl-float v2, v2, v5

    .line 123
    .line 124
    if-lez v2, :cond_1

    .line 125
    .line 126
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 127
    .line 128
    invoke-virtual {v0}, Landroid/view/View;->getX()F

    .line 129
    .line 130
    .line 131
    move-result v0

    .line 132
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 133
    .line 134
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    .line 135
    .line 136
    .line 137
    move-result v2

    .line 138
    int-to-float v2, v2

    .line 139
    sub-float/2addr v0, v2

    .line 140
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    int-to-float v2, v2

    .line 145
    sub-float/2addr v0, v2

    .line 146
    :cond_1
    iget v2, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 147
    .line 148
    int-to-float v2, v2

    .line 149
    cmpg-float v2, v0, v2

    .line 150
    .line 151
    if-gez v2, :cond_2

    .line 152
    .line 153
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 154
    .line 155
    invoke-virtual {v0}, Landroid/view/View;->getX()F

    .line 156
    .line 157
    .line 158
    move-result v0

    .line 159
    iget v2, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 160
    .line 161
    iget-object v3, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 162
    .line 163
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    .line 164
    .line 165
    .line 166
    move-result v3

    .line 167
    sub-int/2addr v2, v3

    .line 168
    int-to-float v2, v2

    .line 169
    div-float/2addr v2, v4

    .line 170
    add-float/2addr v0, v2

    .line 171
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 172
    .line 173
    invoke-virtual {v2}, Landroid/view/View;->getY()F

    .line 174
    .line 175
    .line 176
    move-result v2

    .line 177
    iget-object v3, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 178
    .line 179
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    .line 180
    .line 181
    .line 182
    move-result v3

    .line 183
    int-to-float v3, v3

    .line 184
    sub-float/2addr v2, v3

    .line 185
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 186
    .line 187
    .line 188
    move-result v3

    .line 189
    int-to-float v3, v3

    .line 190
    sub-float v3, v2, v3

    .line 191
    .line 192
    iget v2, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 193
    .line 194
    int-to-float v2, v2

    .line 195
    cmpg-float v2, v3, v2

    .line 196
    .line 197
    if-gez v2, :cond_2

    .line 198
    .line 199
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 200
    .line 201
    invoke-virtual {v2}, Landroid/view/View;->getY()F

    .line 202
    .line 203
    .line 204
    move-result v2

    .line 205
    iget v3, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 206
    .line 207
    int-to-float v3, v3

    .line 208
    add-float/2addr v2, v3

    .line 209
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 210
    .line 211
    .line 212
    move-result v1

    .line 213
    int-to-float v1, v1

    .line 214
    add-float v3, v2, v1

    .line 215
    .line 216
    :cond_2
    iget-object v1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 217
    .line 218
    iget v2, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 219
    .line 220
    int-to-float v2, v2

    .line 221
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 222
    .line 223
    .line 224
    move-result v4

    .line 225
    iget-object v5, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 226
    .line 227
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    .line 228
    .line 229
    .line 230
    move-result v5

    .line 231
    sub-int/2addr v4, v5

    .line 232
    iget v5, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 233
    .line 234
    sub-int/2addr v4, v5

    .line 235
    int-to-float v4, v4

    .line 236
    invoke-static {v0, v2, v4}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 237
    .line 238
    .line 239
    move-result v0

    .line 240
    invoke-virtual {v1, v0}, Landroid/view/View;->setX(F)V

    .line 241
    .line 242
    .line 243
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 244
    .line 245
    iget v1, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 246
    .line 247
    int-to-float v1, v1

    .line 248
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 249
    .line 250
    .line 251
    move-result v2

    .line 252
    iget-object v4, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 253
    .line 254
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    .line 255
    .line 256
    .line 257
    move-result v4

    .line 258
    sub-int/2addr v2, v4

    .line 259
    iget p0, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 260
    .line 261
    sub-int/2addr v2, p0

    .line 262
    int-to-float p0, v2

    .line 263
    invoke-static {v3, v1, p0}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 264
    .line 265
    .line 266
    move-result p0

    .line 267
    invoke-virtual {v0, p0}, Landroid/view/View;->setY(F)V

    .line 268
    .line 269
    .line 270
    :cond_3
    :goto_0
    return-void
.end method

.method private u()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 11
    .line 12
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const v1, 0x3f70a3d7    # 0.94f

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const/high16 v1, 0x3f800000    # 1.0f

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 34
    .line 35
    iget-object v2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 36
    .line 37
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    const/4 v2, 0x0

    .line 46
    if-eqz v1, :cond_0

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    iget-boolean v1, p0, Lcom/local/deepseekshell/a0;->r:Z

    .line 50
    .line 51
    if-eqz v1, :cond_1

    .line 52
    .line 53
    const/high16 v2, 0x42340000    # 45.0f

    .line 54
    .line 55
    :cond_1
    :goto_0
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    const/4 v1, 0x2

    .line 60
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    int-to-float v1, v1

    .line 65
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-static {}, Lcom/local/deepseekshell/k1;->k()Z

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    if-eqz v1, :cond_2

    .line 74
    .line 75
    const-wide/16 v1, 0xdc

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_2
    const-wide/16 v1, 0x0

    .line 79
    .line 80
    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    .line 85
    .line 86
    const v2, 0x3f4ccccd    # 0.8f

    .line 87
    .line 88
    .line 89
    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 97
    .line 98
    .line 99
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->y:Ljava/lang/Runnable;

    .line 100
    .line 101
    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 102
    .line 103
    .line 104
    iget-boolean v0, p0, Lcom/local/deepseekshell/a0;->r:Z

    .line 105
    .line 106
    if-nez v0, :cond_3

    .line 107
    .line 108
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->y:Ljava/lang/Runnable;

    .line 109
    .line 110
    const-wide/16 v1, 0xaf0

    .line 111
    .line 112
    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 113
    .line 114
    .line 115
    :cond_3
    return-void
.end method

.method private v()V
    .locals 3

    .line 1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    iget-object v1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v2}, Lcom/local/deepseekshell/k1;->a(Landroid/content/Context;)I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 26
    .line 27
    .line 28
    :cond_0
    if-eqz v0, :cond_1

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const/16 v0, 0x8

    .line 33
    .line 34
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    iget v1, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 39
    .line 40
    div-int/lit8 v1, v1, 0x4

    .line 41
    .line 42
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    :goto_0
    iget-object v1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 47
    .line 48
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 49
    .line 50
    .line 51
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    .line 52
    .line 53
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    invoke-static {v1}, Lcom/local/deepseekshell/k1;->p(Landroid/content/Context;)I

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 65
    .line 66
    .line 67
    iget v1, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 68
    .line 69
    int-to-float v1, v1

    .line 70
    const/high16 v2, 0x40000000    # 2.0f

    .line 71
    .line 72
    div-float/2addr v1, v2

    .line 73
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 74
    .line 75
    .line 76
    const/4 v1, 0x1

    .line 77
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    invoke-static {v2}, Lcom/local/deepseekshell/k1;->d(Landroid/content/Context;)Z

    .line 86
    .line 87
    .line 88
    move-result v2

    .line 89
    if-eqz v2, :cond_2

    .line 90
    .line 91
    const v2, -0xac9f8b

    .line 92
    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_2
    const v2, -0x261f15

    .line 96
    .line 97
    .line 98
    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 99
    .line 100
    .line 101
    iget-object p0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 102
    .line 103
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 104
    .line 105
    .line 106
    return-void
.end method


# virtual methods
.method public g()V
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/a0;->x:J

    .line 2
    .line 3
    const-wide/16 v2, 0x1

    .line 4
    .line 5
    add-long/2addr v0, v2

    .line 6
    iput-wide v0, p0, Lcom/local/deepseekshell/a0;->x:J

    .line 7
    .line 8
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->z:Ljava/lang/Runnable;

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 11
    .line 12
    .line 13
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->h()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public i(IFF)V
    .locals 2

    .line 1
    iget v0, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 2
    .line 3
    const/16 v1, 0x58

    .line 4
    .line 5
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    const/16 v1, 0x28

    .line 10
    .line 11
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    iput p1, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 20
    .line 21
    const/4 p1, 0x0

    .line 22
    const/high16 v1, 0x3f800000    # 1.0f

    .line 23
    .line 24
    invoke-static {p2, p1, v1}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 25
    .line 26
    .line 27
    move-result p2

    .line 28
    iput p2, p0, Lcom/local/deepseekshell/a0;->k:F

    .line 29
    .line 30
    invoke-static {p3, p1, v1}, Lcom/local/deepseekshell/a0;->f(FFF)F

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    iput p1, p0, Lcom/local/deepseekshell/a0;->l:F

    .line 35
    .line 36
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 37
    .line 38
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    .line 39
    .line 40
    iget p3, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 41
    .line 42
    invoke-direct {p2, p3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    .line 47
    .line 48
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->v()V

    .line 49
    .line 50
    .line 51
    new-instance p1, Lcom/local/deepseekshell/x;

    .line 52
    .line 53
    const/4 p2, 0x2

    .line 54
    invoke-direct {p1, p0, p2}, Lcom/local/deepseekshell/x;-><init>(Lcom/local/deepseekshell/a0;I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 58
    .line 59
    .line 60
    iget p1, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 61
    .line 62
    if-eq v0, p1, :cond_0

    .line 63
    .line 64
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    if-eqz p1, :cond_0

    .line 69
    .line 70
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 71
    .line 72
    const p2, 0x3f70a3d7    # 0.94f

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 76
    .line 77
    .line 78
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 79
    .line 80
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 81
    .line 82
    .line 83
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->u()V

    .line 84
    .line 85
    .line 86
    :cond_0
    return-void
.end method

.method public l(Z)V
    .locals 4

    .line 1
    iput-boolean p1, p0, Lcom/local/deepseekshell/a0;->r:Z

    .line 2
    .line 3
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->y:Ljava/lang/Runnable;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 18
    .line 19
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const/high16 v1, 0x3f800000    # 1.0f

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 30
    .line 31
    iget-object v3, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 32
    .line 33
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    const/4 v3, 0x0

    .line 42
    if-eqz v2, :cond_0

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_0
    if-eqz p1, :cond_1

    .line 46
    .line 47
    const/high16 v3, 0x42340000    # 45.0f

    .line 48
    .line 49
    :cond_1
    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-static {}, Lcom/local/deepseekshell/k1;->k()Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-eqz v1, :cond_2

    .line 66
    .line 67
    const-wide/16 v1, 0xc8

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_2
    const-wide/16 v1, 0x0

    .line 71
    .line 72
    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    .line 77
    .line 78
    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 86
    .line 87
    .line 88
    if-nez p1, :cond_3

    .line 89
    .line 90
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->y:Ljava/lang/Runnable;

    .line 91
    .line 92
    const-wide/16 v0, 0xaf0

    .line 93
    .line 94
    invoke-virtual {p0, p1, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 95
    .line 96
    .line 97
    :cond_3
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->u()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->y:Ljava/lang/Runnable;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/local/deepseekshell/a0;->g()V

    .line 16
    .line 17
    .line 18
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public onSizeChanged(IIII)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/local/deepseekshell/a0;->s()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public q(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 1
    if-eqz p1, :cond_a

    const-string v0, "key"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :goto_4
    const-string v0, "model"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :goto_4
    const-string v0, "endpoint"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :goto_4
    const-string v0, "prompt"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :goto_4
    const-string v0, "text"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :goto_4
    const-string v0, "authorization"
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :goto_4

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto/16 :goto_4

    .line 14
    .line 15
    :cond_0
    const-string v0, "\u5b9e\u65f6\u901f\u5ea6 "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_speed_full

    iget-object v1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_speed_full

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_speed_full

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/local/deepseekshell/a0;->z:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0xa28

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/local/deepseekshell/a0;->v:J

    const-wide/16 v1, 0xa28

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_speed_full
    const-string v0, "warning"

    .line 16
    .line 17
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    const/4 v2, 0x0

    .line 22
    const-string v3, "success"

    .line 23
    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    const/4 v1, 0x2

    .line 27
    goto :goto_0

    .line 28
    :cond_1
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-eqz v1, :cond_2

    .line 33
    .line 34
    const/4 v1, 0x1

    .line 35
    goto :goto_0

    .line 36
    :cond_2
    move v1, v2

    .line 37
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 38
    .line 39
    .line 40
    move-result-wide v4

    .line 41
    iget-wide v6, p0, Lcom/local/deepseekshell/a0;->v:J

    .line 42
    .line 43
    cmp-long v4, v4, v6

    .line 44
    .line 45
    if-gez v4, :cond_3

    .line 46
    .line 47
    iget v4, p0, Lcom/local/deepseekshell/a0;->w:I

    .line 48
    .line 49
    if-ge v1, v4, :cond_3

    .line 50
    .line 51
    goto/16 :goto_4

    .line 52
    .line 53
    :cond_3
    iget-object v4, p0, Lcom/local/deepseekshell/a0;->z:Ljava/lang/Runnable;

    .line 54
    .line 55
    invoke-virtual {p0, v4}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 56
    .line 57
    .line 58
    iget-wide v4, p0, Lcom/local/deepseekshell/a0;->x:J

    .line 59
    .line 60
    const-wide/16 v6, 0x1

    .line 61
    .line 62
    add-long/2addr v4, v6

    .line 63
    iput-wide v4, p0, Lcom/local/deepseekshell/a0;->x:J

    .line 64
    .line 65
    iget-object v4, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 66
    .line 67
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 68
    .line 69
    .line 70
    move-result-object v4

    .line 71
    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 72
    .line 73
    .line 74
    iput v1, p0, Lcom/local/deepseekshell/a0;->w:I

    .line 75
    .line 76
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 77
    .line 78
    .line 79
    move-result-wide v4

    .line 80
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    if-eqz v1, :cond_4

    .line 85
    .line 86
    const/16 v1, 0xed8

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_4
    const/16 v1, 0xa28

    .line 90
    .line 91
    :goto_1
    int-to-long v6, v1

    .line 92
    add-long/2addr v4, v6

    .line 93
    iput-wide v4, p0, Lcom/local/deepseekshell/a0;->v:J

    .line 94
    .line 95
    iget-object v1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 96
    .line 97

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    .line 111
    .line 112
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 113
    .line 114
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    if-eqz v1, :cond_6

    .line 119
    .line 120
    const v1, -0x8fbbec

    .line 121
    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_6
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move-result v1

    .line 128
    if-eqz v1, :cond_7

    .line 129
    .line 130
    const v1, -0xe39ec7

    .line 131
    .line 132
    .line 133
    goto :goto_2

    .line 134
    :cond_7
    const v1, -0xcfb486

    .line 135
    .line 136
    .line 137
    :goto_2
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 138
    .line 139
    .line 140
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    .line 141
    .line 142
    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 143
    .line 144
    .line 145
    const/16 v1, 0xe

    .line 146
    .line 147
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/a0;->k(I)I

    .line 148
    .line 149
    .line 150
    move-result v1

    .line 151
    int-to-float v1, v1

    .line 152
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 153
    .line 154
    .line 155
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v0

    .line 159
    if-eqz v0, :cond_8

    .line 160
    .line 161
    const/16 p2, -0xd27

    .line 162
    .line 163
    goto :goto_3

    .line 164
    :cond_8
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 165
    .line 166
    .line 167
    move-result p2

    .line 168
    if-eqz p2, :cond_9

    .line 169
    .line 170
    const p2, -0x180915

    .line 171
    .line 172
    .line 173
    goto :goto_3

    .line 174
    :cond_9
    const p2, -0x120c01

    .line 175
    .line 176
    .line 177
    :goto_3
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 178
    .line 179
    .line 180
    iget-object p2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 181
    .line 182
    invoke-virtual {p2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    .line 184
    .line 185
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 186
    .line 187
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 188
    .line 189
    .line 190
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->r()V

    .line 191
    .line 192
    .line 193
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 194
    .line 195
    iget-object p2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 196
    .line 197
    invoke-virtual {p2}, Landroid/view/View;->getX()F

    .line 198
    .line 199
    .line 200
    move-result p2

    .line 201
    iget v0, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 202
    .line 203
    int-to-float v0, v0

    .line 204
    const/high16 v1, 0x40000000    # 2.0f

    .line 205
    .line 206
    div-float/2addr v0, v1

    .line 207
    add-float/2addr v0, p2

    .line 208
    iget-object p2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 209
    .line 210
    invoke-virtual {p2}, Landroid/view/View;->getX()F

    .line 211
    .line 212
    .line 213
    move-result p2

    .line 214
    sub-float/2addr v0, p2

    .line 215
    iget-object p2, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 216
    .line 217
    invoke-virtual {p2}, Landroid/view/View;->getY()F

    .line 218
    .line 219
    .line 220
    move-result p2

    .line 221
    iget v2, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 222
    .line 223
    int-to-float v2, v2

    .line 224
    div-float/2addr v2, v1

    .line 225
    add-float/2addr v2, p2

    .line 226
    iget-object p2, p0, Lcom/local/deepseekshell/a0;->j:Landroid/widget/TextView;

    .line 227
    .line 228
    invoke-virtual {p2}, Landroid/view/View;->getY()F

    .line 229
    .line 230
    .line 231
    move-result p2

    .line 232
    sub-float/2addr v2, p2

    .line 233
    invoke-static {p1, v0, v2}, Lcom/local/deepseekshell/k1;->h(Landroid/view/View;FF)V

    .line 234
    .line 235
    .line 236
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->z:Ljava/lang/Runnable;

    .line 237
    .line 238
    iget-wide v0, p0, Lcom/local/deepseekshell/a0;->v:J

    .line 239
    .line 240
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 241
    .line 242
    .line 243
    move-result-wide v2

    .line 244
    sub-long/2addr v0, v2

    .line 245
    invoke-virtual {p0, p1, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 246
    .line 247
    .line 248
    :cond_a
    :goto_4
    return-void
.end method

.method public s()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 2
    .line 3
    iget v1, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 4
    .line 5
    int-to-float v1, v1

    .line 6
    iget v2, p0, Lcom/local/deepseekshell/a0;->k:F

    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 9
    .line 10
    .line 11
    move-result v3

    .line 12
    iget v4, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 13
    .line 14
    sub-int/2addr v3, v4

    .line 15
    iget v4, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 16
    .line 17
    mul-int/lit8 v4, v4, 0x2

    .line 18
    .line 19
    sub-int/2addr v3, v4

    .line 20
    const/4 v4, 0x0

    .line 21
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    int-to-float v3, v3

    .line 26
    mul-float/2addr v2, v3

    .line 27
    add-float/2addr v2, v1

    .line 28
    invoke-virtual {v0, v2}, Landroid/view/View;->setX(F)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 32
    .line 33
    iget v1, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 34
    .line 35
    int-to-float v1, v1

    .line 36
    iget v2, p0, Lcom/local/deepseekshell/a0;->l:F

    .line 37
    .line 38
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    iget v5, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 43
    .line 44
    sub-int/2addr v3, v5

    .line 45
    iget v5, p0, Lcom/local/deepseekshell/a0;->t:I

    .line 46
    .line 47
    mul-int/lit8 v5, v5, 0x2

    .line 48
    .line 49
    sub-int/2addr v3, v5

    .line 50
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    int-to-float v3, v3

    .line 55
    mul-float/2addr v2, v3

    .line 56
    add-float/2addr v2, v1

    .line 57
    invoke-virtual {v0, v2}, Landroid/view/View;->setY(F)V

    .line 58
    .line 59
    .line 60
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 61
    .line 62
    const/16 v1, 0x1d

    .line 63
    .line 64
    if-lt v0, v1, :cond_0

    .line 65
    .line 66
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 67
    .line 68
    new-instance v1, Landroid/graphics/Rect;

    .line 69
    .line 70
    iget v2, p0, Lcom/local/deepseekshell/a0;->s:I

    .line 71
    .line 72
    invoke-direct {v1, v4, v4, v2, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 73
    .line 74
    .line 75
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    new-instance v2, Ljava/util/ArrayList;

    .line 80
    .line 81
    const/4 v3, 0x1

    .line 82
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 83
    .line 84
    .line 85
    aget-object v1, v1, v4

    .line 86
    .line 87
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setSystemGestureExclusionRects(Ljava/util/List;)V

    .line 98
    .line 99
    .line 100
    :cond_0
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->r()V

    .line 101
    .line 102
    .line 103
    return-void
.end method

.method public t(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {v0, v1}, Landroid/view/View;->setRotation(F)V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 19
    .line 20
    if-nez p1, :cond_0

    .line 21
    .line 22
    sget p1, Lcom/local/deepseekshell/e1$a;->ic_settings:I

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 25
    .line 26
    .line 27
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 28
    .line 29
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-static {v0}, Lcom/local/deepseekshell/k1;->a(Landroid/content/Context;)I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 38
    .line 39
    .line 40
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 41
    .line 42
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 43
    .line 44
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 48
    .line 49
    const/4 v0, 0x0

    .line 50
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 51
    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 55
    .line 56
    .line 57
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 58
    .line 59
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 60
    .line 61
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 65
    .line 66
    const/4 v0, 0x1

    .line 67
    goto :goto_0

    .line 68
    :goto_1
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->v()V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    if-eqz p1, :cond_1

    .line 76
    .line 77
    iget-object p1, p0, Lcom/local/deepseekshell/a0;->c:Landroid/widget/ImageButton;

    .line 78
    .line 79
    const v0, 0x3f19999a    # 0.6f

    .line 80
    .line 81
    .line 82
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 83
    .line 84
    .line 85
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->u()V

    .line 86
    .line 87
    .line 88
    :cond_1
    return-void
.end method

.method public w()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/a0;->v()V

    .line 2
    .line 3
    .line 4
    return-void
.end method
