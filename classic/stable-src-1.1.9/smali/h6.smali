.class public final Lh6;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Landroid/widget/TextView;

.field public b:Ldy0;

.field public c:Ldy0;

.field public d:Ldy0;

.field public e:Ldy0;

.field public f:Ldy0;

.field public g:Ldy0;

.field public h:Ldy0;

.field public final i:Lq6;

.field public j:I

.field public k:I

.field public l:Landroid/graphics/Typeface;

.field public m:Z


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lh6;->j:I

    .line 6
    .line 7
    const/4 v0, -0x1

    .line 8
    iput v0, p0, Lh6;->k:I

    .line 9
    .line 10
    iput-object p1, p0, Lh6;->a:Landroid/widget/TextView;

    .line 11
    .line 12
    new-instance v0, Lq6;

    .line 13
    .line 14
    invoke-direct {v0, p1}, Lq6;-><init>(Landroid/widget/TextView;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lh6;->i:Lq6;

    .line 18
    .line 19
    return-void
.end method

.method public static c(Landroid/content/Context;Li5;I)Ldy0;
    .locals 1

    .line 1
    monitor-enter p1

    .line 2
    :try_start_0
    iget-object v0, p1, Li5;->a:Llp0;

    .line 3
    .line 4
    invoke-virtual {v0, p0, p2}, Llp0;->g(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 5
    .line 6
    .line 7
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    monitor-exit p1

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    new-instance p1, Ldy0;

    .line 12
    .line 13
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    const/4 p2, 0x1

    .line 17
    iput-boolean p2, p1, Ldy0;->d:Z

    .line 18
    .line 19
    iput-object p0, p1, Ldy0;->a:Landroid/content/res/ColorStateList;

    .line 20
    .line 21
    return-object p1

    .line 22
    :cond_0
    const/4 p0, 0x0

    .line 23
    return-object p0

    .line 24
    :catchall_0
    move-exception p0

    .line 25
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    throw p0
.end method

.method public static h(Landroid/view/inputmethod/EditorInfo;Landroid/view/inputmethod/InputConnection;Landroid/widget/TextView;)V
    .locals 10

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1e

    .line 4
    .line 5
    if-ge v0, v1, :cond_d

    .line 6
    .line 7
    if-eqz p1, :cond_d

    .line 8
    .line 9
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    if-lt v0, v1, :cond_0

    .line 14
    .line 15
    invoke-static {p0, p1}, Ln1;->g(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    if-lt v0, v1, :cond_1

    .line 23
    .line 24
    invoke-static {p0, p1}, Ln1;->g(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1
    iget p2, p0, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 29
    .line 30
    iget v0, p0, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 31
    .line 32
    if-le p2, v0, :cond_2

    .line 33
    .line 34
    move v1, v0

    .line 35
    goto :goto_0

    .line 36
    :cond_2
    move v1, p2

    .line 37
    :goto_0
    if-le p2, v0, :cond_3

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_3
    move p2, v0

    .line 41
    :goto_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    const/4 v2, 0x0

    .line 46
    const/4 v3, 0x0

    .line 47
    if-ltz v1, :cond_c

    .line 48
    .line 49
    if-le p2, v0, :cond_4

    .line 50
    .line 51
    goto/16 :goto_5

    .line 52
    .line 53
    :cond_4
    iget v4, p0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 54
    .line 55
    and-int/lit16 v4, v4, 0xfff

    .line 56
    .line 57
    const/16 v5, 0x81

    .line 58
    .line 59
    if-eq v4, v5, :cond_b

    .line 60
    .line 61
    const/16 v5, 0xe1

    .line 62
    .line 63
    if-eq v4, v5, :cond_b

    .line 64
    .line 65
    const/16 v5, 0x12

    .line 66
    .line 67
    if-ne v4, v5, :cond_5

    .line 68
    .line 69
    goto/16 :goto_4

    .line 70
    .line 71
    :cond_5
    const/16 v3, 0x800

    .line 72
    .line 73
    if-gt v0, v3, :cond_6

    .line 74
    .line 75
    invoke-static {p0, p1, v1, p2}, Ln02;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :cond_6
    sub-int v0, p2, v1

    .line 80
    .line 81
    const/16 v3, 0x400

    .line 82
    .line 83
    if-le v0, v3, :cond_7

    .line 84
    .line 85
    move v3, v2

    .line 86
    goto :goto_2

    .line 87
    :cond_7
    move v3, v0

    .line 88
    :goto_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 89
    .line 90
    .line 91
    move-result v4

    .line 92
    sub-int/2addr v4, p2

    .line 93
    rsub-int v5, v3, 0x800

    .line 94
    .line 95
    const-wide v6, 0x3fe999999999999aL    # 0.8

    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    int-to-double v8, v5

    .line 101
    mul-double/2addr v8, v6

    .line 102
    double-to-int v6, v8

    .line 103
    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    .line 104
    .line 105
    .line 106
    move-result v6

    .line 107
    sub-int v6, v5, v6

    .line 108
    .line 109
    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    .line 110
    .line 111
    .line 112
    move-result v4

    .line 113
    sub-int/2addr v5, v4

    .line 114
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    sub-int/2addr v1, v5

    .line 119
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    .line 120
    .line 121
    .line 122
    move-result v6

    .line 123
    invoke-static {v6}, Ljava/lang/Character;->isLowSurrogate(C)Z

    .line 124
    .line 125
    .line 126
    move-result v6

    .line 127
    if-eqz v6, :cond_8

    .line 128
    .line 129
    add-int/lit8 v1, v1, 0x1

    .line 130
    .line 131
    add-int/lit8 v5, v5, -0x1

    .line 132
    .line 133
    :cond_8
    add-int v6, p2, v4

    .line 134
    .line 135
    const/4 v7, 0x1

    .line 136
    sub-int/2addr v6, v7

    .line 137
    invoke-interface {p1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    .line 138
    .line 139
    .line 140
    move-result v6

    .line 141
    invoke-static {v6}, Ljava/lang/Character;->isHighSurrogate(C)Z

    .line 142
    .line 143
    .line 144
    move-result v6

    .line 145
    if-eqz v6, :cond_9

    .line 146
    .line 147
    add-int/lit8 v4, v4, -0x1

    .line 148
    .line 149
    :cond_9
    add-int v6, v5, v3

    .line 150
    .line 151
    add-int v8, v6, v4

    .line 152
    .line 153
    if-eq v3, v0, :cond_a

    .line 154
    .line 155
    add-int v0, v1, v5

    .line 156
    .line 157
    invoke-interface {p1, v1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    add-int/2addr v4, p2

    .line 162
    invoke-interface {p1, p2, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    const/4 p2, 0x2

    .line 167
    new-array p2, p2, [Ljava/lang/CharSequence;

    .line 168
    .line 169
    aput-object v0, p2, v2

    .line 170
    .line 171
    aput-object p1, p2, v7

    .line 172
    .line 173
    invoke-static {p2}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    goto :goto_3

    .line 178
    :cond_a
    add-int/2addr v8, v1

    .line 179
    invoke-interface {p1, v1, v8}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 180
    .line 181
    .line 182
    move-result-object p1

    .line 183
    :goto_3
    invoke-static {p0, p1, v5, v6}, Ln02;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 184
    .line 185
    .line 186
    return-void

    .line 187
    :cond_b
    :goto_4
    invoke-static {p0, v3, v2, v2}, Ln02;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 188
    .line 189
    .line 190
    return-void

    .line 191
    :cond_c
    :goto_5
    invoke-static {p0, v3, v2, v2}, Ln02;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 192
    .line 193
    .line 194
    :cond_d
    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/Drawable;Ldy0;)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    if-eqz p2, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lh6;->a:Landroid/widget/TextView;

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p1, p2, p0}, Li5;->d(Landroid/graphics/drawable/Drawable;Ldy0;[I)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public final b()V
    .locals 6

    .line 1
    iget-object v0, p0, Lh6;->b:Ldy0;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    iget-object v3, p0, Lh6;->a:Landroid/widget/TextView;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lh6;->c:Ldy0;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lh6;->d:Ldy0;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    iget-object v0, p0, Lh6;->e:Ldy0;

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    :cond_0
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    aget-object v4, v0, v2

    .line 26
    .line 27
    iget-object v5, p0, Lh6;->b:Ldy0;

    .line 28
    .line 29
    invoke-virtual {p0, v4, v5}, Lh6;->a(Landroid/graphics/drawable/Drawable;Ldy0;)V

    .line 30
    .line 31
    .line 32
    const/4 v4, 0x1

    .line 33
    aget-object v4, v0, v4

    .line 34
    .line 35
    iget-object v5, p0, Lh6;->c:Ldy0;

    .line 36
    .line 37
    invoke-virtual {p0, v4, v5}, Lh6;->a(Landroid/graphics/drawable/Drawable;Ldy0;)V

    .line 38
    .line 39
    .line 40
    aget-object v4, v0, v1

    .line 41
    .line 42
    iget-object v5, p0, Lh6;->d:Ldy0;

    .line 43
    .line 44
    invoke-virtual {p0, v4, v5}, Lh6;->a(Landroid/graphics/drawable/Drawable;Ldy0;)V

    .line 45
    .line 46
    .line 47
    const/4 v4, 0x3

    .line 48
    aget-object v0, v0, v4

    .line 49
    .line 50
    iget-object v4, p0, Lh6;->e:Ldy0;

    .line 51
    .line 52
    invoke-virtual {p0, v0, v4}, Lh6;->a(Landroid/graphics/drawable/Drawable;Ldy0;)V

    .line 53
    .line 54
    .line 55
    :cond_1
    iget-object v0, p0, Lh6;->f:Ldy0;

    .line 56
    .line 57
    if-nez v0, :cond_3

    .line 58
    .line 59
    iget-object v0, p0, Lh6;->g:Ldy0;

    .line 60
    .line 61
    if-eqz v0, :cond_2

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_2
    return-void

    .line 65
    :cond_3
    :goto_0
    invoke-static {v3}, Ld6;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    aget-object v2, v0, v2

    .line 70
    .line 71
    iget-object v3, p0, Lh6;->f:Ldy0;

    .line 72
    .line 73
    invoke-virtual {p0, v2, v3}, Lh6;->a(Landroid/graphics/drawable/Drawable;Ldy0;)V

    .line 74
    .line 75
    .line 76
    aget-object v0, v0, v1

    .line 77
    .line 78
    iget-object v1, p0, Lh6;->g:Ldy0;

    .line 79
    .line 80
    invoke-virtual {p0, v0, v1}, Lh6;->a(Landroid/graphics/drawable/Drawable;Ldy0;)V

    .line 81
    .line 82
    .line 83
    return-void
.end method

.method public final d()Landroid/content/res/ColorStateList;
    .locals 0

    .line 1
    iget-object p0, p0, Lh6;->h:Ldy0;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Ldy0;->a:Landroid/content/res/ColorStateList;

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    const/4 p0, 0x0

    .line 9
    return-object p0
.end method

.method public final e()Landroid/graphics/PorterDuff$Mode;
    .locals 0

    .line 1
    iget-object p0, p0, Lh6;->h:Ldy0;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Ldy0;->b:Landroid/graphics/PorterDuff$Mode;

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    const/4 p0, 0x0

    .line 9
    return-object p0
.end method

.method public final f(Landroid/util/AttributeSet;I)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p1

    .line 4
    .line 5
    move/from16 v5, p2

    .line 6
    .line 7
    iget-object v1, v0, Lh6;->a:Landroid/widget/TextView;

    .line 8
    .line 9
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 10
    .line 11
    .line 12
    move-result-object v7

    .line 13
    invoke-static {}, Li5;->a()Li5;

    .line 14
    .line 15
    .line 16
    move-result-object v8

    .line 17
    sget-object v2, Lkn0;->AppCompatTextHelper:[I

    .line 18
    .line 19
    invoke-static {v7, v3, v2, v5}, Lv6;->y(Landroid/content/Context;Landroid/util/AttributeSet;[II)Lv6;

    .line 20
    .line 21
    .line 22
    move-result-object v9

    .line 23
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    sget-object v3, Lkn0;->AppCompatTextHelper:[I

    .line 28
    .line 29
    iget-object v4, v9, Lv6;->j:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v4, Landroid/content/res/TypedArray;

    .line 32
    .line 33
    move v6, v5

    .line 34
    move-object v5, v4

    .line 35
    move-object/from16 v4, p1

    .line 36
    .line 37
    invoke-static/range {v1 .. v6}, Lt21;->i(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 38
    .line 39
    .line 40
    move-object v3, v4

    .line 41
    move v5, v6

    .line 42
    move-object v6, v1

    .line 43
    sget v1, Lkn0;->AppCompatTextHelper_android_textAppearance:I

    .line 44
    .line 45
    iget-object v2, v9, Lv6;->j:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v2, Landroid/content/res/TypedArray;

    .line 48
    .line 49
    const/4 v10, -0x1

    .line 50
    invoke-virtual {v2, v1, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableLeft:I

    .line 55
    .line 56
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    const/4 v11, 0x0

    .line 61
    if-eqz v4, :cond_0

    .line 62
    .line 63
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableLeft:I

    .line 64
    .line 65
    invoke-virtual {v2, v4, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    invoke-static {v7, v8, v4}, Lh6;->c(Landroid/content/Context;Li5;I)Ldy0;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    iput-object v4, v0, Lh6;->b:Ldy0;

    .line 74
    .line 75
    :cond_0
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableTop:I

    .line 76
    .line 77
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    if-eqz v4, :cond_1

    .line 82
    .line 83
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableTop:I

    .line 84
    .line 85
    invoke-virtual {v2, v4, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    invoke-static {v7, v8, v4}, Lh6;->c(Landroid/content/Context;Li5;I)Ldy0;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    iput-object v4, v0, Lh6;->c:Ldy0;

    .line 94
    .line 95
    :cond_1
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableRight:I

    .line 96
    .line 97
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    if-eqz v4, :cond_2

    .line 102
    .line 103
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableRight:I

    .line 104
    .line 105
    invoke-virtual {v2, v4, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 106
    .line 107
    .line 108
    move-result v4

    .line 109
    invoke-static {v7, v8, v4}, Lh6;->c(Landroid/content/Context;Li5;I)Ldy0;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    iput-object v4, v0, Lh6;->d:Ldy0;

    .line 114
    .line 115
    :cond_2
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableBottom:I

    .line 116
    .line 117
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 118
    .line 119
    .line 120
    move-result v4

    .line 121
    if-eqz v4, :cond_3

    .line 122
    .line 123
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableBottom:I

    .line 124
    .line 125
    invoke-virtual {v2, v4, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 126
    .line 127
    .line 128
    move-result v4

    .line 129
    invoke-static {v7, v8, v4}, Lh6;->c(Landroid/content/Context;Li5;I)Ldy0;

    .line 130
    .line 131
    .line 132
    move-result-object v4

    .line 133
    iput-object v4, v0, Lh6;->e:Ldy0;

    .line 134
    .line 135
    :cond_3
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableStart:I

    .line 136
    .line 137
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 138
    .line 139
    .line 140
    move-result v4

    .line 141
    if-eqz v4, :cond_4

    .line 142
    .line 143
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableStart:I

    .line 144
    .line 145
    invoke-virtual {v2, v4, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 146
    .line 147
    .line 148
    move-result v4

    .line 149
    invoke-static {v7, v8, v4}, Lh6;->c(Landroid/content/Context;Li5;I)Ldy0;

    .line 150
    .line 151
    .line 152
    move-result-object v4

    .line 153
    iput-object v4, v0, Lh6;->f:Ldy0;

    .line 154
    .line 155
    :cond_4
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableEnd:I

    .line 156
    .line 157
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    if-eqz v4, :cond_5

    .line 162
    .line 163
    sget v4, Lkn0;->AppCompatTextHelper_android_drawableEnd:I

    .line 164
    .line 165
    invoke-virtual {v2, v4, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 166
    .line 167
    .line 168
    move-result v2

    .line 169
    invoke-static {v7, v8, v2}, Lh6;->c(Landroid/content/Context;Li5;I)Ldy0;

    .line 170
    .line 171
    .line 172
    move-result-object v2

    .line 173
    iput-object v2, v0, Lh6;->g:Ldy0;

    .line 174
    .line 175
    :cond_5
    invoke-virtual {v9}, Lv6;->D()V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v6}, Landroid/widget/TextView;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    .line 179
    .line 180
    .line 181
    move-result-object v2

    .line 182
    instance-of v2, v2, Landroid/text/method/PasswordTransformationMethod;

    .line 183
    .line 184
    if-eq v1, v10, :cond_9

    .line 185
    .line 186
    sget-object v4, Lkn0;->TextAppearance:[I

    .line 187
    .line 188
    new-instance v13, Lv6;

    .line 189
    .line 190
    invoke-virtual {v7, v1, v4}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 191
    .line 192
    .line 193
    move-result-object v1

    .line 194
    invoke-direct {v13, v7, v1}, Lv6;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 195
    .line 196
    .line 197
    if-nez v2, :cond_6

    .line 198
    .line 199
    sget v4, Lkn0;->TextAppearance_textAllCaps:I

    .line 200
    .line 201
    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 202
    .line 203
    .line 204
    move-result v4

    .line 205
    if-eqz v4, :cond_6

    .line 206
    .line 207
    sget v4, Lkn0;->TextAppearance_textAllCaps:I

    .line 208
    .line 209
    invoke-virtual {v1, v4, v11}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 210
    .line 211
    .line 212
    move-result v4

    .line 213
    const/4 v14, 0x1

    .line 214
    goto :goto_0

    .line 215
    :cond_6
    move v4, v11

    .line 216
    move v14, v4

    .line 217
    :goto_0
    invoke-virtual {v0, v7, v13}, Lh6;->n(Landroid/content/Context;Lv6;)V

    .line 218
    .line 219
    .line 220
    sget v15, Lkn0;->TextAppearance_textLocale:I

    .line 221
    .line 222
    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 223
    .line 224
    .line 225
    move-result v15

    .line 226
    if-eqz v15, :cond_7

    .line 227
    .line 228
    sget v15, Lkn0;->TextAppearance_textLocale:I

    .line 229
    .line 230
    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v15

    .line 234
    goto :goto_1

    .line 235
    :cond_7
    const/4 v15, 0x0

    .line 236
    :goto_1
    sget v12, Lkn0;->TextAppearance_fontVariationSettings:I

    .line 237
    .line 238
    invoke-virtual {v1, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 239
    .line 240
    .line 241
    move-result v12

    .line 242
    if-eqz v12, :cond_8

    .line 243
    .line 244
    sget v12, Lkn0;->TextAppearance_fontVariationSettings:I

    .line 245
    .line 246
    invoke-virtual {v1, v12}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object v1

    .line 250
    goto :goto_2

    .line 251
    :cond_8
    const/4 v1, 0x0

    .line 252
    :goto_2
    invoke-virtual {v13}, Lv6;->D()V

    .line 253
    .line 254
    .line 255
    goto :goto_3

    .line 256
    :cond_9
    move v4, v11

    .line 257
    move v14, v4

    .line 258
    const/4 v1, 0x0

    .line 259
    const/4 v15, 0x0

    .line 260
    :goto_3
    sget-object v12, Lkn0;->TextAppearance:[I

    .line 261
    .line 262
    new-instance v13, Lv6;

    .line 263
    .line 264
    invoke-virtual {v7, v3, v12, v5, v11}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 265
    .line 266
    .line 267
    move-result-object v12

    .line 268
    invoke-direct {v13, v7, v12}, Lv6;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 269
    .line 270
    .line 271
    if-nez v2, :cond_a

    .line 272
    .line 273
    sget v9, Lkn0;->TextAppearance_textAllCaps:I

    .line 274
    .line 275
    invoke-virtual {v12, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 276
    .line 277
    .line 278
    move-result v9

    .line 279
    if-eqz v9, :cond_a

    .line 280
    .line 281
    sget v4, Lkn0;->TextAppearance_textAllCaps:I

    .line 282
    .line 283
    invoke-virtual {v12, v4, v11}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 284
    .line 285
    .line 286
    move-result v4

    .line 287
    const/4 v14, 0x1

    .line 288
    :cond_a
    sget v9, Lkn0;->TextAppearance_textLocale:I

    .line 289
    .line 290
    invoke-virtual {v12, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 291
    .line 292
    .line 293
    move-result v9

    .line 294
    if-eqz v9, :cond_b

    .line 295
    .line 296
    sget v9, Lkn0;->TextAppearance_textLocale:I

    .line 297
    .line 298
    invoke-virtual {v12, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v15

    .line 302
    :cond_b
    sget v9, Lkn0;->TextAppearance_fontVariationSettings:I

    .line 303
    .line 304
    invoke-virtual {v12, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 305
    .line 306
    .line 307
    move-result v9

    .line 308
    if-eqz v9, :cond_c

    .line 309
    .line 310
    sget v1, Lkn0;->TextAppearance_fontVariationSettings:I

    .line 311
    .line 312
    invoke-virtual {v12, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v1

    .line 316
    :cond_c
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 317
    .line 318
    const/16 v11, 0x1c

    .line 319
    .line 320
    if-lt v9, v11, :cond_d

    .line 321
    .line 322
    sget v9, Lkn0;->TextAppearance_android_textSize:I

    .line 323
    .line 324
    invoke-virtual {v12, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 325
    .line 326
    .line 327
    move-result v9

    .line 328
    if-eqz v9, :cond_d

    .line 329
    .line 330
    sget v9, Lkn0;->TextAppearance_android_textSize:I

    .line 331
    .line 332
    invoke-virtual {v12, v9, v10}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 333
    .line 334
    .line 335
    move-result v9

    .line 336
    if-nez v9, :cond_d

    .line 337
    .line 338
    const/4 v9, 0x0

    .line 339
    const/4 v11, 0x0

    .line 340
    invoke-virtual {v6, v11, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 341
    .line 342
    .line 343
    :cond_d
    invoke-virtual {v0, v7, v13}, Lh6;->n(Landroid/content/Context;Lv6;)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {v13}, Lv6;->D()V

    .line 347
    .line 348
    .line 349
    if-nez v2, :cond_e

    .line 350
    .line 351
    if-eqz v14, :cond_e

    .line 352
    .line 353
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 354
    .line 355
    .line 356
    :cond_e
    iget-object v2, v0, Lh6;->l:Landroid/graphics/Typeface;

    .line 357
    .line 358
    if-eqz v2, :cond_10

    .line 359
    .line 360
    iget v4, v0, Lh6;->k:I

    .line 361
    .line 362
    if-ne v4, v10, :cond_f

    .line 363
    .line 364
    iget v4, v0, Lh6;->j:I

    .line 365
    .line 366
    invoke-virtual {v6, v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 367
    .line 368
    .line 369
    goto :goto_4

    .line 370
    :cond_f
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 371
    .line 372
    .line 373
    :cond_10
    :goto_4
    if-eqz v1, :cond_11

    .line 374
    .line 375
    invoke-static {v6, v1}, Lf6;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    .line 376
    .line 377
    .line 378
    :cond_11
    if-eqz v15, :cond_12

    .line 379
    .line 380
    invoke-static {v15}, Le6;->a(Ljava/lang/String;)Landroid/os/LocaleList;

    .line 381
    .line 382
    .line 383
    move-result-object v1

    .line 384
    invoke-static {v6, v1}, Le6;->b(Landroid/widget/TextView;Landroid/os/LocaleList;)V

    .line 385
    .line 386
    .line 387
    :cond_12
    iget-object v9, v0, Lh6;->i:Lq6;

    .line 388
    .line 389
    iget-object v11, v9, Lq6;->j:Landroid/content/Context;

    .line 390
    .line 391
    sget-object v0, Lkn0;->AppCompatTextView:[I

    .line 392
    .line 393
    const/4 v12, 0x0

    .line 394
    invoke-virtual {v11, v3, v0, v5, v12}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 395
    .line 396
    .line 397
    move-result-object v4

    .line 398
    iget-object v0, v9, Lq6;->i:Landroid/widget/TextView;

    .line 399
    .line 400
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 401
    .line 402
    .line 403
    move-result-object v1

    .line 404
    sget-object v2, Lkn0;->AppCompatTextView:[I

    .line 405
    .line 406
    invoke-static/range {v0 .. v5}, Lt21;->i(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 407
    .line 408
    .line 409
    sget v0, Lkn0;->AppCompatTextView_autoSizeTextType:I

    .line 410
    .line 411
    invoke-virtual {v4, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 412
    .line 413
    .line 414
    move-result v0

    .line 415
    if-eqz v0, :cond_13

    .line 416
    .line 417
    sget v0, Lkn0;->AppCompatTextView_autoSizeTextType:I

    .line 418
    .line 419
    invoke-virtual {v4, v0, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 420
    .line 421
    .line 422
    move-result v0

    .line 423
    iput v0, v9, Lq6;->a:I

    .line 424
    .line 425
    :cond_13
    sget v0, Lkn0;->AppCompatTextView_autoSizeStepGranularity:I

    .line 426
    .line 427
    invoke-virtual {v4, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 428
    .line 429
    .line 430
    move-result v0

    .line 431
    const/high16 v1, -0x40800000    # -1.0f

    .line 432
    .line 433
    if-eqz v0, :cond_14

    .line 434
    .line 435
    sget v0, Lkn0;->AppCompatTextView_autoSizeStepGranularity:I

    .line 436
    .line 437
    invoke-virtual {v4, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 438
    .line 439
    .line 440
    move-result v0

    .line 441
    goto :goto_5

    .line 442
    :cond_14
    move v0, v1

    .line 443
    :goto_5
    sget v2, Lkn0;->AppCompatTextView_autoSizeMinTextSize:I

    .line 444
    .line 445
    invoke-virtual {v4, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 446
    .line 447
    .line 448
    move-result v2

    .line 449
    if-eqz v2, :cond_15

    .line 450
    .line 451
    sget v2, Lkn0;->AppCompatTextView_autoSizeMinTextSize:I

    .line 452
    .line 453
    invoke-virtual {v4, v2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 454
    .line 455
    .line 456
    move-result v2

    .line 457
    goto :goto_6

    .line 458
    :cond_15
    move v2, v1

    .line 459
    :goto_6
    sget v5, Lkn0;->AppCompatTextView_autoSizeMaxTextSize:I

    .line 460
    .line 461
    invoke-virtual {v4, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 462
    .line 463
    .line 464
    move-result v5

    .line 465
    if-eqz v5, :cond_16

    .line 466
    .line 467
    sget v5, Lkn0;->AppCompatTextView_autoSizeMaxTextSize:I

    .line 468
    .line 469
    invoke-virtual {v4, v5, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 470
    .line 471
    .line 472
    move-result v5

    .line 473
    goto :goto_7

    .line 474
    :cond_16
    move v5, v1

    .line 475
    :goto_7
    sget v12, Lkn0;->AppCompatTextView_autoSizePresetSizes:I

    .line 476
    .line 477
    invoke-virtual {v4, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 478
    .line 479
    .line 480
    move-result v12

    .line 481
    if-eqz v12, :cond_19

    .line 482
    .line 483
    sget v12, Lkn0;->AppCompatTextView_autoSizePresetSizes:I

    .line 484
    .line 485
    const/4 v13, 0x0

    .line 486
    invoke-virtual {v4, v12, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 487
    .line 488
    .line 489
    move-result v12

    .line 490
    if-lez v12, :cond_19

    .line 491
    .line 492
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    .line 493
    .line 494
    .line 495
    move-result-object v13

    .line 496
    invoke-virtual {v13, v12}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    .line 497
    .line 498
    .line 499
    move-result-object v12

    .line 500
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->length()I

    .line 501
    .line 502
    .line 503
    move-result v13

    .line 504
    new-array v14, v13, [I

    .line 505
    .line 506
    if-lez v13, :cond_18

    .line 507
    .line 508
    const/4 v15, 0x0

    .line 509
    :goto_8
    if-ge v15, v13, :cond_17

    .line 510
    .line 511
    invoke-virtual {v12, v15, v10}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 512
    .line 513
    .line 514
    move-result v18

    .line 515
    aput v18, v14, v15

    .line 516
    .line 517
    add-int/lit8 v15, v15, 0x1

    .line 518
    .line 519
    goto :goto_8

    .line 520
    :cond_17
    invoke-static {v14}, Lq6;->b([I)[I

    .line 521
    .line 522
    .line 523
    move-result-object v13

    .line 524
    iput-object v13, v9, Lq6;->f:[I

    .line 525
    .line 526
    invoke-virtual {v9}, Lq6;->i()Z

    .line 527
    .line 528
    .line 529
    :cond_18
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 530
    .line 531
    .line 532
    :cond_19
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 533
    .line 534
    .line 535
    invoke-virtual {v9}, Lq6;->j()Z

    .line 536
    .line 537
    .line 538
    move-result v4

    .line 539
    const/high16 v12, 0x3f800000    # 1.0f

    .line 540
    .line 541
    const/4 v13, 0x2

    .line 542
    if-eqz v4, :cond_1e

    .line 543
    .line 544
    iget v4, v9, Lq6;->a:I

    .line 545
    .line 546
    const/4 v14, 0x1

    .line 547
    if-ne v4, v14, :cond_1f

    .line 548
    .line 549
    iget-boolean v4, v9, Lq6;->g:Z

    .line 550
    .line 551
    if-nez v4, :cond_1d

    .line 552
    .line 553
    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 554
    .line 555
    .line 556
    move-result-object v4

    .line 557
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 558
    .line 559
    .line 560
    move-result-object v4

    .line 561
    cmpl-float v11, v2, v1

    .line 562
    .line 563
    if-nez v11, :cond_1a

    .line 564
    .line 565
    const/high16 v2, 0x41400000    # 12.0f

    .line 566
    .line 567
    invoke-static {v13, v2, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 568
    .line 569
    .line 570
    move-result v2

    .line 571
    :cond_1a
    cmpl-float v11, v5, v1

    .line 572
    .line 573
    if-nez v11, :cond_1b

    .line 574
    .line 575
    const/high16 v5, 0x42e00000    # 112.0f

    .line 576
    .line 577
    invoke-static {v13, v5, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 578
    .line 579
    .line 580
    move-result v5

    .line 581
    :cond_1b
    cmpl-float v4, v0, v1

    .line 582
    .line 583
    if-nez v4, :cond_1c

    .line 584
    .line 585
    move v0, v12

    .line 586
    :cond_1c
    invoke-virtual {v9, v2, v5, v0}, Lq6;->k(FFF)V

    .line 587
    .line 588
    .line 589
    :cond_1d
    invoke-virtual {v9}, Lq6;->h()Z

    .line 590
    .line 591
    .line 592
    goto :goto_9

    .line 593
    :cond_1e
    const/4 v11, 0x0

    .line 594
    iput v11, v9, Lq6;->a:I

    .line 595
    .line 596
    :cond_1f
    :goto_9
    sget-boolean v0, Lj31;->b:Z

    .line 597
    .line 598
    if-eqz v0, :cond_21

    .line 599
    .line 600
    iget v0, v9, Lq6;->a:I

    .line 601
    .line 602
    if-eqz v0, :cond_21

    .line 603
    .line 604
    iget-object v0, v9, Lq6;->f:[I

    .line 605
    .line 606
    array-length v2, v0

    .line 607
    if-lez v2, :cond_21

    .line 608
    .line 609
    invoke-static {v6}, Lf6;->a(Landroid/widget/TextView;)I

    .line 610
    .line 611
    .line 612
    move-result v2

    .line 613
    int-to-float v2, v2

    .line 614
    cmpl-float v1, v2, v1

    .line 615
    .line 616
    if-eqz v1, :cond_20

    .line 617
    .line 618
    iget v0, v9, Lq6;->d:F

    .line 619
    .line 620
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 621
    .line 622
    .line 623
    move-result v0

    .line 624
    iget v1, v9, Lq6;->e:F

    .line 625
    .line 626
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 627
    .line 628
    .line 629
    move-result v1

    .line 630
    iget v2, v9, Lq6;->c:F

    .line 631
    .line 632
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 633
    .line 634
    .line 635
    move-result v2

    .line 636
    const/4 v11, 0x0

    .line 637
    invoke-static {v6, v0, v1, v2, v11}, Lf6;->b(Landroid/widget/TextView;IIII)V

    .line 638
    .line 639
    .line 640
    goto :goto_a

    .line 641
    :cond_20
    const/4 v11, 0x0

    .line 642
    invoke-static {v6, v0, v11}, Lf6;->c(Landroid/widget/TextView;[II)V

    .line 643
    .line 644
    .line 645
    :cond_21
    :goto_a
    sget-object v0, Lkn0;->AppCompatTextView:[I

    .line 646
    .line 647
    invoke-virtual {v7, v3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 648
    .line 649
    .line 650
    move-result-object v0

    .line 651
    sget v1, Lkn0;->AppCompatTextView_drawableLeftCompat:I

    .line 652
    .line 653
    invoke-virtual {v0, v1, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 654
    .line 655
    .line 656
    move-result v1

    .line 657
    if-eq v1, v10, :cond_22

    .line 658
    .line 659
    invoke-virtual {v8, v7, v1}, Li5;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 660
    .line 661
    .line 662
    move-result-object v1

    .line 663
    goto :goto_b

    .line 664
    :cond_22
    const/4 v1, 0x0

    .line 665
    :goto_b
    sget v2, Lkn0;->AppCompatTextView_drawableTopCompat:I

    .line 666
    .line 667
    invoke-virtual {v0, v2, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 668
    .line 669
    .line 670
    move-result v2

    .line 671
    if-eq v2, v10, :cond_23

    .line 672
    .line 673
    invoke-virtual {v8, v7, v2}, Li5;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 674
    .line 675
    .line 676
    move-result-object v2

    .line 677
    goto :goto_c

    .line 678
    :cond_23
    const/4 v2, 0x0

    .line 679
    :goto_c
    sget v3, Lkn0;->AppCompatTextView_drawableRightCompat:I

    .line 680
    .line 681
    invoke-virtual {v0, v3, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 682
    .line 683
    .line 684
    move-result v3

    .line 685
    if-eq v3, v10, :cond_24

    .line 686
    .line 687
    invoke-virtual {v8, v7, v3}, Li5;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 688
    .line 689
    .line 690
    move-result-object v3

    .line 691
    goto :goto_d

    .line 692
    :cond_24
    const/4 v3, 0x0

    .line 693
    :goto_d
    sget v4, Lkn0;->AppCompatTextView_drawableBottomCompat:I

    .line 694
    .line 695
    invoke-virtual {v0, v4, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 696
    .line 697
    .line 698
    move-result v4

    .line 699
    if-eq v4, v10, :cond_25

    .line 700
    .line 701
    invoke-virtual {v8, v7, v4}, Li5;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 702
    .line 703
    .line 704
    move-result-object v4

    .line 705
    goto :goto_e

    .line 706
    :cond_25
    const/4 v4, 0x0

    .line 707
    :goto_e
    sget v5, Lkn0;->AppCompatTextView_drawableStartCompat:I

    .line 708
    .line 709
    invoke-virtual {v0, v5, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 710
    .line 711
    .line 712
    move-result v5

    .line 713
    if-eq v5, v10, :cond_26

    .line 714
    .line 715
    invoke-virtual {v8, v7, v5}, Li5;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 716
    .line 717
    .line 718
    move-result-object v5

    .line 719
    goto :goto_f

    .line 720
    :cond_26
    const/4 v5, 0x0

    .line 721
    :goto_f
    sget v9, Lkn0;->AppCompatTextView_drawableEndCompat:I

    .line 722
    .line 723
    invoke-virtual {v0, v9, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 724
    .line 725
    .line 726
    move-result v9

    .line 727
    if-eq v9, v10, :cond_27

    .line 728
    .line 729
    invoke-virtual {v8, v7, v9}, Li5;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 730
    .line 731
    .line 732
    move-result-object v8

    .line 733
    goto :goto_10

    .line 734
    :cond_27
    const/4 v8, 0x0

    .line 735
    :goto_10
    const/4 v9, 0x3

    .line 736
    if-nez v5, :cond_32

    .line 737
    .line 738
    if-eqz v8, :cond_28

    .line 739
    .line 740
    goto :goto_18

    .line 741
    :cond_28
    if-nez v1, :cond_29

    .line 742
    .line 743
    if-nez v2, :cond_29

    .line 744
    .line 745
    if-nez v3, :cond_29

    .line 746
    .line 747
    if-eqz v4, :cond_37

    .line 748
    .line 749
    :cond_29
    invoke-static {v6}, Ld6;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 750
    .line 751
    .line 752
    move-result-object v5

    .line 753
    const/16 v17, 0x0

    .line 754
    .line 755
    aget-object v8, v5, v17

    .line 756
    .line 757
    if-nez v8, :cond_2f

    .line 758
    .line 759
    aget-object v11, v5, v13

    .line 760
    .line 761
    if-eqz v11, :cond_2a

    .line 762
    .line 763
    goto :goto_15

    .line 764
    :cond_2a
    invoke-virtual {v6}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    .line 765
    .line 766
    .line 767
    move-result-object v5

    .line 768
    if-eqz v1, :cond_2b

    .line 769
    .line 770
    goto :goto_11

    .line 771
    :cond_2b
    aget-object v1, v5, v17

    .line 772
    .line 773
    :goto_11
    if-eqz v2, :cond_2c

    .line 774
    .line 775
    goto :goto_12

    .line 776
    :cond_2c
    const/16 v16, 0x1

    .line 777
    .line 778
    aget-object v2, v5, v16

    .line 779
    .line 780
    :goto_12
    if-eqz v3, :cond_2d

    .line 781
    .line 782
    goto :goto_13

    .line 783
    :cond_2d
    aget-object v3, v5, v13

    .line 784
    .line 785
    :goto_13
    if-eqz v4, :cond_2e

    .line 786
    .line 787
    goto :goto_14

    .line 788
    :cond_2e
    aget-object v4, v5, v9

    .line 789
    .line 790
    :goto_14
    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 791
    .line 792
    .line 793
    goto :goto_1d

    .line 794
    :cond_2f
    :goto_15
    if-eqz v2, :cond_30

    .line 795
    .line 796
    goto :goto_16

    .line 797
    :cond_30
    const/16 v16, 0x1

    .line 798
    .line 799
    aget-object v2, v5, v16

    .line 800
    .line 801
    :goto_16
    aget-object v1, v5, v13

    .line 802
    .line 803
    if-eqz v4, :cond_31

    .line 804
    .line 805
    goto :goto_17

    .line 806
    :cond_31
    aget-object v4, v5, v9

    .line 807
    .line 808
    :goto_17
    invoke-static {v6, v8, v2, v1, v4}, Ld6;->b(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 809
    .line 810
    .line 811
    goto :goto_1d

    .line 812
    :cond_32
    :goto_18
    invoke-static {v6}, Ld6;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 813
    .line 814
    .line 815
    move-result-object v1

    .line 816
    if-eqz v5, :cond_33

    .line 817
    .line 818
    goto :goto_19

    .line 819
    :cond_33
    const/16 v17, 0x0

    .line 820
    .line 821
    aget-object v5, v1, v17

    .line 822
    .line 823
    :goto_19
    if-eqz v2, :cond_34

    .line 824
    .line 825
    goto :goto_1a

    .line 826
    :cond_34
    const/16 v16, 0x1

    .line 827
    .line 828
    aget-object v2, v1, v16

    .line 829
    .line 830
    :goto_1a
    if-eqz v8, :cond_35

    .line 831
    .line 832
    goto :goto_1b

    .line 833
    :cond_35
    aget-object v8, v1, v13

    .line 834
    .line 835
    :goto_1b
    if-eqz v4, :cond_36

    .line 836
    .line 837
    goto :goto_1c

    .line 838
    :cond_36
    aget-object v4, v1, v9

    .line 839
    .line 840
    :goto_1c
    invoke-static {v6, v5, v2, v8, v4}, Ld6;->b(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 841
    .line 842
    .line 843
    :cond_37
    :goto_1d
    sget v1, Lkn0;->AppCompatTextView_drawableTint:I

    .line 844
    .line 845
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 846
    .line 847
    .line 848
    move-result v1

    .line 849
    if-eqz v1, :cond_39

    .line 850
    .line 851
    sget v1, Lkn0;->AppCompatTextView_drawableTint:I

    .line 852
    .line 853
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 854
    .line 855
    .line 856
    move-result v2

    .line 857
    if-eqz v2, :cond_38

    .line 858
    .line 859
    const/4 v11, 0x0

    .line 860
    invoke-virtual {v0, v1, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 861
    .line 862
    .line 863
    move-result v2

    .line 864
    if-eqz v2, :cond_38

    .line 865
    .line 866
    invoke-static {v7, v2}, Lkw1;->a(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 867
    .line 868
    .line 869
    move-result-object v2

    .line 870
    if-eqz v2, :cond_38

    .line 871
    .line 872
    goto :goto_1e

    .line 873
    :cond_38
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    .line 874
    .line 875
    .line 876
    move-result-object v2

    .line 877
    :goto_1e
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    .line 878
    .line 879
    .line 880
    :cond_39
    sget v1, Lkn0;->AppCompatTextView_drawableTintMode:I

    .line 881
    .line 882
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 883
    .line 884
    .line 885
    move-result v1

    .line 886
    if-eqz v1, :cond_3a

    .line 887
    .line 888
    sget v1, Lkn0;->AppCompatTextView_drawableTintMode:I

    .line 889
    .line 890
    invoke-virtual {v0, v1, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 891
    .line 892
    .line 893
    move-result v1

    .line 894
    const/4 v2, 0x0

    .line 895
    invoke-static {v1, v2}, Lzp;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    .line 896
    .line 897
    .line 898
    move-result-object v1

    .line 899
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setCompoundDrawableTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 900
    .line 901
    .line 902
    :cond_3a
    sget v1, Lkn0;->AppCompatTextView_firstBaselineToTopHeight:I

    .line 903
    .line 904
    invoke-virtual {v0, v1, v10}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 905
    .line 906
    .line 907
    move-result v1

    .line 908
    sget v2, Lkn0;->AppCompatTextView_lastBaselineToBottomHeight:I

    .line 909
    .line 910
    invoke-virtual {v0, v2, v10}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 911
    .line 912
    .line 913
    move-result v2

    .line 914
    sget v3, Lkn0;->AppCompatTextView_lineHeight:I

    .line 915
    .line 916
    invoke-virtual {v0, v3, v10}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 917
    .line 918
    .line 919
    move-result v3

    .line 920
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 921
    .line 922
    .line 923
    if-eq v1, v10, :cond_3b

    .line 924
    .line 925
    invoke-static {v6, v1}, Lyc2;->b(Landroid/widget/TextView;I)V

    .line 926
    .line 927
    .line 928
    :cond_3b
    if-eq v2, v10, :cond_3c

    .line 929
    .line 930
    invoke-static {v6, v2}, Lyc2;->c(Landroid/widget/TextView;I)V

    .line 931
    .line 932
    .line 933
    :cond_3c
    if-eq v3, v10, :cond_3e

    .line 934
    .line 935
    if-ltz v3, :cond_3d

    .line 936
    .line 937
    invoke-virtual {v6}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    .line 938
    .line 939
    .line 940
    move-result-object v0

    .line 941
    const/4 v2, 0x0

    .line 942
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 943
    .line 944
    .line 945
    move-result v0

    .line 946
    if-eq v3, v0, :cond_3e

    .line 947
    .line 948
    sub-int/2addr v3, v0

    .line 949
    int-to-float v0, v3

    .line 950
    invoke-virtual {v6, v0, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 951
    .line 952
    .line 953
    return-void

    .line 954
    :cond_3d
    invoke-static {}, Lyf0;->d()V

    .line 955
    .line 956
    .line 957
    :cond_3e
    return-void
.end method

.method public final g(Landroid/content/Context;I)V
    .locals 5

    .line 1
    sget-object v0, Lkn0;->TextAppearance:[I

    .line 2
    .line 3
    new-instance v1, Lv6;

    .line 4
    .line 5
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    invoke-direct {v1, p1, p2}, Lv6;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 10
    .line 11
    .line 12
    sget v0, Lkn0;->TextAppearance_textAllCaps:I

    .line 13
    .line 14
    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    const/4 v2, 0x0

    .line 19
    iget-object v3, p0, Lh6;->a:Landroid/widget/TextView;

    .line 20
    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    sget v0, Lkn0;->TextAppearance_textAllCaps:I

    .line 24
    .line 25
    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 30
    .line 31
    .line 32
    :cond_0
    sget v0, Lkn0;->TextAppearance_android_textSize:I

    .line 33
    .line 34
    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_1

    .line 39
    .line 40
    sget v0, Lkn0;->TextAppearance_android_textSize:I

    .line 41
    .line 42
    const/4 v4, -0x1

    .line 43
    invoke-virtual {p2, v0, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    const/4 v0, 0x0

    .line 50
    invoke-virtual {v3, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 51
    .line 52
    .line 53
    :cond_1
    invoke-virtual {p0, p1, v1}, Lh6;->n(Landroid/content/Context;Lv6;)V

    .line 54
    .line 55
    .line 56
    sget p1, Lkn0;->TextAppearance_fontVariationSettings:I

    .line 57
    .line 58
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    if-eqz p1, :cond_2

    .line 63
    .line 64
    sget p1, Lkn0;->TextAppearance_fontVariationSettings:I

    .line 65
    .line 66
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    if-eqz p1, :cond_2

    .line 71
    .line 72
    invoke-static {v3, p1}, Lf6;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    .line 73
    .line 74
    .line 75
    :cond_2
    invoke-virtual {v1}, Lv6;->D()V

    .line 76
    .line 77
    .line 78
    iget-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 79
    .line 80
    if-eqz p1, :cond_3

    .line 81
    .line 82
    iget p0, p0, Lh6;->j:I

    .line 83
    .line 84
    invoke-virtual {v3, p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 85
    .line 86
    .line 87
    :cond_3
    return-void
.end method

.method public final i(IIII)V
    .locals 1

    .line 1
    iget-object p0, p0, Lh6;->i:Lq6;

    .line 2
    .line 3
    invoke-virtual {p0}, Lq6;->j()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lq6;->j:Landroid/content/Context;

    .line 10
    .line 11
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    int-to-float p1, p1

    .line 20
    invoke-static {p4, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    int-to-float p2, p2

    .line 25
    invoke-static {p4, p2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 26
    .line 27
    .line 28
    move-result p2

    .line 29
    int-to-float p3, p3

    .line 30
    invoke-static {p4, p3, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 31
    .line 32
    .line 33
    move-result p3

    .line 34
    invoke-virtual {p0, p1, p2, p3}, Lq6;->k(FFF)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Lq6;->h()Z

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    if-eqz p1, :cond_0

    .line 42
    .line 43
    invoke-virtual {p0}, Lq6;->a()V

    .line 44
    .line 45
    .line 46
    :cond_0
    return-void
.end method

.method public final j([II)V
    .locals 5

    .line 1
    iget-object p0, p0, Lh6;->i:Lq6;

    .line 2
    .line 3
    invoke-virtual {p0}, Lq6;->j()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_4

    .line 8
    .line 9
    array-length v0, p1

    .line 10
    const/4 v1, 0x0

    .line 11
    if-lez v0, :cond_3

    .line 12
    .line 13
    new-array v2, v0, [I

    .line 14
    .line 15
    if-nez p2, :cond_0

    .line 16
    .line 17
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    goto :goto_1

    .line 22
    :cond_0
    iget-object v3, p0, Lq6;->j:Landroid/content/Context;

    .line 23
    .line 24
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    :goto_0
    if-ge v1, v0, :cond_1

    .line 33
    .line 34
    aget v4, p1, v1

    .line 35
    .line 36
    int-to-float v4, v4

    .line 37
    invoke-static {p2, v4, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    aput v4, v2, v1

    .line 46
    .line 47
    add-int/lit8 v1, v1, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    :goto_1
    invoke-static {v2}, Lq6;->b([I)[I

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    iput-object p2, p0, Lq6;->f:[I

    .line 55
    .line 56
    invoke-virtual {p0}, Lq6;->i()Z

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    if-eqz p2, :cond_2

    .line 61
    .line 62
    goto :goto_2

    .line 63
    :cond_2
    const-string p0, "None of the preset sizes is valid: "

    .line 64
    .line 65
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-static {p1, p0}, Loy;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    return-void

    .line 73
    :cond_3
    iput-boolean v1, p0, Lq6;->g:Z

    .line 74
    .line 75
    :goto_2
    invoke-virtual {p0}, Lq6;->h()Z

    .line 76
    .line 77
    .line 78
    move-result p1

    .line 79
    if-eqz p1, :cond_4

    .line 80
    .line 81
    invoke-virtual {p0}, Lq6;->a()V

    .line 82
    .line 83
    .line 84
    :cond_4
    return-void
.end method

.method public final k(I)V
    .locals 3

    .line 1
    iget-object p0, p0, Lh6;->i:Lq6;

    .line 2
    .line 3
    invoke-virtual {p0}, Lq6;->j()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    if-eqz p1, :cond_1

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    if-ne p1, v0, :cond_0

    .line 13
    .line 14
    iget-object p1, p0, Lq6;->j:Landroid/content/Context;

    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const/high16 v0, 0x41400000    # 12.0f

    .line 25
    .line 26
    const/4 v1, 0x2

    .line 27
    invoke-static {v1, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    const/high16 v2, 0x42e00000    # 112.0f

    .line 32
    .line 33
    invoke-static {v1, v2, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    const/high16 v1, 0x3f800000    # 1.0f

    .line 38
    .line 39
    invoke-virtual {p0, v0, p1, v1}, Lq6;->k(FFF)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Lq6;->h()Z

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    if-eqz p1, :cond_2

    .line 47
    .line 48
    invoke-virtual {p0}, Lq6;->a()V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_0
    const-string p0, "Unknown auto-size text type: "

    .line 53
    .line 54
    invoke-static {p1, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :cond_1
    const/4 p1, 0x0

    .line 63
    iput p1, p0, Lq6;->a:I

    .line 64
    .line 65
    const/high16 v0, -0x40800000    # -1.0f

    .line 66
    .line 67
    iput v0, p0, Lq6;->d:F

    .line 68
    .line 69
    iput v0, p0, Lq6;->e:F

    .line 70
    .line 71
    iput v0, p0, Lq6;->c:F

    .line 72
    .line 73
    new-array v0, p1, [I

    .line 74
    .line 75
    iput-object v0, p0, Lq6;->f:[I

    .line 76
    .line 77
    iput-boolean p1, p0, Lq6;->b:Z

    .line 78
    .line 79
    :cond_2
    return-void
.end method

.method public final l(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lh6;->h:Ldy0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ldy0;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lh6;->h:Ldy0;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Lh6;->h:Ldy0;

    .line 13
    .line 14
    iput-object p1, v0, Ldy0;->a:Landroid/content/res/ColorStateList;

    .line 15
    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const/4 p1, 0x0

    .line 21
    :goto_0
    iput-boolean p1, v0, Ldy0;->d:Z

    .line 22
    .line 23
    iput-object v0, p0, Lh6;->b:Ldy0;

    .line 24
    .line 25
    iput-object v0, p0, Lh6;->c:Ldy0;

    .line 26
    .line 27
    iput-object v0, p0, Lh6;->d:Ldy0;

    .line 28
    .line 29
    iput-object v0, p0, Lh6;->e:Ldy0;

    .line 30
    .line 31
    iput-object v0, p0, Lh6;->f:Ldy0;

    .line 32
    .line 33
    iput-object v0, p0, Lh6;->g:Ldy0;

    .line 34
    .line 35
    return-void
.end method

.method public final m(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lh6;->h:Ldy0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ldy0;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lh6;->h:Ldy0;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Lh6;->h:Ldy0;

    .line 13
    .line 14
    iput-object p1, v0, Ldy0;->b:Landroid/graphics/PorterDuff$Mode;

    .line 15
    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const/4 p1, 0x0

    .line 21
    :goto_0
    iput-boolean p1, v0, Ldy0;->c:Z

    .line 22
    .line 23
    iput-object v0, p0, Lh6;->b:Ldy0;

    .line 24
    .line 25
    iput-object v0, p0, Lh6;->c:Ldy0;

    .line 26
    .line 27
    iput-object v0, p0, Lh6;->d:Ldy0;

    .line 28
    .line 29
    iput-object v0, p0, Lh6;->e:Ldy0;

    .line 30
    .line 31
    iput-object v0, p0, Lh6;->f:Ldy0;

    .line 32
    .line 33
    iput-object v0, p0, Lh6;->g:Ldy0;

    .line 34
    .line 35
    return-void
.end method

.method public final n(Landroid/content/Context;Lv6;)V
    .locals 11

    .line 1
    sget v0, Lkn0;->TextAppearance_android_textStyle:I

    .line 2
    .line 3
    iget v1, p0, Lh6;->j:I

    .line 4
    .line 5
    iget-object v2, p2, Lv6;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Landroid/content/res/TypedArray;

    .line 8
    .line 9
    invoke-virtual {v2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    iput v0, p0, Lh6;->j:I

    .line 14
    .line 15
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 16
    .line 17
    const/4 v1, 0x2

    .line 18
    const/4 v3, -0x1

    .line 19
    const/16 v4, 0x1c

    .line 20
    .line 21
    if-lt v0, v4, :cond_0

    .line 22
    .line 23
    sget v5, Lkn0;->TextAppearance_android_textFontWeight:I

    .line 24
    .line 25
    invoke-virtual {v2, v5, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 26
    .line 27
    .line 28
    move-result v5

    .line 29
    iput v5, p0, Lh6;->k:I

    .line 30
    .line 31
    if-eq v5, v3, :cond_0

    .line 32
    .line 33
    iget v5, p0, Lh6;->j:I

    .line 34
    .line 35
    and-int/2addr v5, v1

    .line 36
    iput v5, p0, Lh6;->j:I

    .line 37
    .line 38
    :cond_0
    sget v5, Lkn0;->TextAppearance_android_fontFamily:I

    .line 39
    .line 40
    invoke-virtual {v2, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 41
    .line 42
    .line 43
    move-result v5

    .line 44
    const/4 v6, 0x1

    .line 45
    const/4 v7, 0x0

    .line 46
    if-nez v5, :cond_5

    .line 47
    .line 48
    sget v5, Lkn0;->TextAppearance_fontFamily:I

    .line 49
    .line 50
    invoke-virtual {v2, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    if-eqz v5, :cond_1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    sget p1, Lkn0;->TextAppearance_android_typeface:I

    .line 58
    .line 59
    invoke-virtual {v2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    if-eqz p1, :cond_e

    .line 64
    .line 65
    iput-boolean v7, p0, Lh6;->m:Z

    .line 66
    .line 67
    sget p1, Lkn0;->TextAppearance_android_typeface:I

    .line 68
    .line 69
    invoke-virtual {v2, p1, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-eq p1, v6, :cond_4

    .line 74
    .line 75
    if-eq p1, v1, :cond_3

    .line 76
    .line 77
    const/4 p2, 0x3

    .line 78
    if-eq p1, p2, :cond_2

    .line 79
    .line 80
    goto/16 :goto_6

    .line 81
    .line 82
    :cond_2
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 83
    .line 84
    iput-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 85
    .line 86
    return-void

    .line 87
    :cond_3
    sget-object p1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    .line 88
    .line 89
    iput-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 90
    .line 91
    return-void

    .line 92
    :cond_4
    sget-object p1, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    .line 93
    .line 94
    iput-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 95
    .line 96
    return-void

    .line 97
    :cond_5
    :goto_0
    const/4 v5, 0x0

    .line 98
    iput-object v5, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 99
    .line 100
    sget v5, Lkn0;->TextAppearance_fontFamily:I

    .line 101
    .line 102
    invoke-virtual {v2, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 103
    .line 104
    .line 105
    move-result v5

    .line 106
    if-eqz v5, :cond_6

    .line 107
    .line 108
    sget v5, Lkn0;->TextAppearance_fontFamily:I

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_6
    sget v5, Lkn0;->TextAppearance_android_fontFamily:I

    .line 112
    .line 113
    :goto_1
    iget v8, p0, Lh6;->k:I

    .line 114
    .line 115
    iget v9, p0, Lh6;->j:I

    .line 116
    .line 117
    invoke-virtual {p1}, Landroid/content/Context;->isRestricted()Z

    .line 118
    .line 119
    .line 120
    move-result p1

    .line 121
    if-nez p1, :cond_b

    .line 122
    .line 123
    new-instance p1, Ljava/lang/ref/WeakReference;

    .line 124
    .line 125
    iget-object v10, p0, Lh6;->a:Landroid/widget/TextView;

    .line 126
    .line 127
    invoke-direct {p1, v10}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 128
    .line 129
    .line 130
    new-instance v10, Lb6;

    .line 131
    .line 132
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 133
    .line 134
    .line 135
    iput-object p0, v10, Lb6;->d:Ljava/lang/Object;

    .line 136
    .line 137
    iput v8, v10, Lb6;->a:I

    .line 138
    .line 139
    iput v9, v10, Lb6;->b:I

    .line 140
    .line 141
    iput-object p1, v10, Lb6;->c:Ljava/lang/Object;

    .line 142
    .line 143
    :try_start_0
    iget p1, p0, Lh6;->j:I

    .line 144
    .line 145
    invoke-virtual {p2, v5, p1, v10}, Lv6;->r(IILb6;)Landroid/graphics/Typeface;

    .line 146
    .line 147
    .line 148
    move-result-object p1

    .line 149
    if-eqz p1, :cond_9

    .line 150
    .line 151
    if-lt v0, v4, :cond_8

    .line 152
    .line 153
    iget p2, p0, Lh6;->k:I

    .line 154
    .line 155
    if-eq p2, v3, :cond_8

    .line 156
    .line 157
    invoke-static {p1, v7}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    iget p2, p0, Lh6;->k:I

    .line 162
    .line 163
    iget v0, p0, Lh6;->j:I

    .line 164
    .line 165
    and-int/2addr v0, v1

    .line 166
    if-eqz v0, :cond_7

    .line 167
    .line 168
    move v0, v6

    .line 169
    goto :goto_2

    .line 170
    :cond_7
    move v0, v7

    .line 171
    :goto_2
    invoke-static {p1, p2, v0}, Lg6;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    .line 172
    .line 173
    .line 174
    move-result-object p1

    .line 175
    iput-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 176
    .line 177
    goto :goto_3

    .line 178
    :cond_8
    iput-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 179
    .line 180
    :cond_9
    :goto_3
    iget-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 181
    .line 182
    if-nez p1, :cond_a

    .line 183
    .line 184
    move p1, v6

    .line 185
    goto :goto_4

    .line 186
    :cond_a
    move p1, v7

    .line 187
    :goto_4
    iput-boolean p1, p0, Lh6;->m:Z
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    .line 189
    :catch_0
    :cond_b
    iget-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 190
    .line 191
    if-nez p1, :cond_e

    .line 192
    .line 193
    invoke-virtual {v2, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object p1

    .line 197
    if-eqz p1, :cond_e

    .line 198
    .line 199
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 200
    .line 201
    if-lt p2, v4, :cond_d

    .line 202
    .line 203
    iget p2, p0, Lh6;->k:I

    .line 204
    .line 205
    if-eq p2, v3, :cond_d

    .line 206
    .line 207
    invoke-static {p1, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    iget p2, p0, Lh6;->k:I

    .line 212
    .line 213
    iget v0, p0, Lh6;->j:I

    .line 214
    .line 215
    and-int/2addr v0, v1

    .line 216
    if-eqz v0, :cond_c

    .line 217
    .line 218
    goto :goto_5

    .line 219
    :cond_c
    move v6, v7

    .line 220
    :goto_5
    invoke-static {p1, p2, v6}, Lg6;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    .line 221
    .line 222
    .line 223
    move-result-object p1

    .line 224
    iput-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 225
    .line 226
    goto :goto_6

    .line 227
    :cond_d
    iget p2, p0, Lh6;->j:I

    .line 228
    .line 229
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    .line 230
    .line 231
    .line 232
    move-result-object p1

    .line 233
    iput-object p1, p0, Lh6;->l:Landroid/graphics/Typeface;

    .line 234
    .line 235
    :cond_e
    :goto_6
    return-void
.end method
