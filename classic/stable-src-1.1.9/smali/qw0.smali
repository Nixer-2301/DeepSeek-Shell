.class public final Lqw0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Low0;

.field public final b:Ljava/util/ArrayList;

.field public c:Ll50;

.field public d:Ll50;

.field public e:I


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lqw0;->b:Ljava/util/ArrayList;

    .line 10
    .line 11
    sget-object v0, Ll50;->e:Ll50;

    .line 12
    .line 13
    iput-object v0, p0, Lqw0;->c:Ll50;

    .line 14
    .line 15
    iput-object v0, p0, Lqw0;->d:Ll50;

    .line 16
    .line 17
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    instance-of v1, v0, Landroid/graphics/drawable/ColorDrawable;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    if-eqz v1, :cond_0

    .line 25
    .line 26
    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    .line 27
    .line 28
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    move v0, v2

    .line 34
    :goto_0
    iput v0, p0, Lqw0;->e:I

    .line 35
    .line 36
    new-instance v0, Low0;

    .line 37
    .line 38
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-direct {v0, p0, v1, p1}, Low0;-><init>(Lqw0;Landroid/content/Context;Landroid/view/ViewGroup;)V

    .line 43
    .line 44
    .line 45
    iput-object v0, p0, Lqw0;->a:Low0;

    .line 46
    .line 47
    const/16 v1, 0x8

    .line 48
    .line 49
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 50
    .line 51
    .line 52
    const/4 v1, 0x1

    .line 53
    invoke-virtual {v0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 54
    .line 55
    .line 56
    new-instance v3, Lpz;

    .line 57
    .line 58
    invoke-direct {v3, p0, v1}, Lpz;-><init>(Ljava/lang/Object;I)V

    .line 59
    .line 60
    .line 61
    sget-object v4, Lt21;->a:Ljava/util/WeakHashMap;

    .line 62
    .line 63
    invoke-static {v0, v3}, Lm21;->c(Landroid/view/View;Lei0;)V

    .line 64
    .line 65
    .line 66
    new-instance v3, Lv6;

    .line 67
    .line 68
    invoke-direct {v3, p0}, Lv6;-><init>(Lqw0;)V

    .line 69
    .line 70
    .line 71
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 72
    .line 73
    const/16 v4, 0x1e

    .line 74
    .line 75
    if-lt p0, v4, :cond_1

    .line 76
    .line 77
    invoke-static {v0, v3}, Lb51;->h(Low0;Lv6;)V

    .line 78
    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_1
    sget-object p0, Ly41;->e:Landroid/view/animation/PathInterpolator;

    .line 82
    .line 83
    new-instance p0, Lx41;

    .line 84
    .line 85
    invoke-direct {p0, v0, v3}, Lx41;-><init>(Low0;Lv6;)V

    .line 86
    .line 87
    .line 88
    sget v3, Lym0;->tag_window_insets_animation_callback:I

    .line 89
    .line 90
    invoke-virtual {v0, v3, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    sget v3, Lym0;->tag_compat_insets_dispatch:I

    .line 94
    .line 95
    invoke-virtual {v0, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v3

    .line 99
    if-nez v3, :cond_2

    .line 100
    .line 101
    sget v3, Lym0;->tag_on_apply_window_listener:I

    .line 102
    .line 103
    invoke-virtual {v0, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    if-nez v3, :cond_2

    .line 108
    .line 109
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 110
    .line 111
    .line 112
    :cond_2
    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    .line 113
    .line 114
    .line 115
    move-result p0

    .line 116
    sub-int/2addr p0, v1

    .line 117
    :goto_2
    if-ltz p0, :cond_4

    .line 118
    .line 119
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    .line 124
    .line 125
    .line 126
    move-result v3

    .line 127
    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    if-eq v3, v4, :cond_3

    .line 132
    .line 133
    goto :goto_3

    .line 134
    :cond_3
    add-int/lit8 p0, p0, -0x1

    .line 135
    .line 136
    goto :goto_2

    .line 137
    :cond_4
    const/4 v1, 0x0

    .line 138
    :goto_3
    if-nez v1, :cond_5

    .line 139
    .line 140
    invoke-virtual {p1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 141
    .line 142
    .line 143
    return-void

    .line 144
    :cond_5
    new-instance p0, Lpw0;

    .line 145
    .line 146
    invoke-direct {p0, p1, v0}, Lpw0;-><init>(Landroid/view/ViewGroup;Low0;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 150
    .line 151
    .line 152
    return-void
.end method
