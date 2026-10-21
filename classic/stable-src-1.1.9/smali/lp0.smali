.class public final Llp0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final f:Landroid/graphics/PorterDuff$Mode;

.field public static g:Llp0;

.field public static final h:Lkp0;


# instance fields
.field public a:Ljava/util/WeakHashMap;

.field public final b:Ljava/util/WeakHashMap;

.field public c:Landroid/util/TypedValue;

.field public d:Z

.field public e:Lh5;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 2
    .line 3
    sput-object v0, Llp0;->f:Landroid/graphics/PorterDuff$Mode;

    .line 4
    .line 5
    new-instance v0, Lkp0;

    .line 6
    .line 7
    const/4 v1, 0x6

    .line 8
    invoke-direct {v0, v1}, Lf90;-><init>(I)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Llp0;->h:Lkp0;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/WeakHashMap;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Ljava/util/WeakHashMap;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Llp0;->b:Ljava/util/WeakHashMap;

    .line 11
    .line 12
    return-void
.end method

.method public static declared-synchronized c()Llp0;
    .locals 2

    .line 1
    const-class v0, Llp0;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Llp0;->g:Llp0;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Llp0;

    .line 9
    .line 10
    invoke-direct {v1}, Llp0;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v1, Llp0;->g:Llp0;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception v1

    .line 17
    goto :goto_1

    .line 18
    :cond_0
    :goto_0
    sget-object v1, Llp0;->g:Llp0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    monitor-exit v0

    .line 21
    return-object v1

    .line 22
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    throw v1
.end method

.method public static declared-synchronized f(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    .locals 4

    .line 1
    const-class v0, Llp0;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Llp0;->h:Lkp0;

    .line 5
    .line 6
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    const/16 v2, 0x1f

    .line 10
    .line 11
    add-int v3, v2, p0

    .line 12
    .line 13
    mul-int/2addr v3, v2

    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    add-int/2addr v2, v3

    .line 19
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-virtual {v1, v2}, Lf90;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    check-cast v2, Landroid/graphics/PorterDuffColorFilter;

    .line 28
    .line 29
    if-nez v2, :cond_0

    .line 30
    .line 31
    new-instance v2, Landroid/graphics/PorterDuffColorFilter;

    .line 32
    .line 33
    invoke-direct {v2, p0, p1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    add-int/2addr p0, v3

    .line 41
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-virtual {v1, p0, v2}, Lf90;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    check-cast p0, Landroid/graphics/PorterDuffColorFilter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    goto :goto_1

    .line 54
    :cond_0
    :goto_0
    monitor-exit v0

    .line 55
    return-object v2

    .line 56
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    throw p0
.end method


# virtual methods
.method public final a(Landroid/content/Context;ILandroid/content/res/ColorStateList;)V
    .locals 7

    .line 1
    iget-object v0, p0, Llp0;->a:Ljava/util/WeakHashMap;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ljava/util/WeakHashMap;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Llp0;->a:Ljava/util/WeakHashMap;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Llp0;->a:Ljava/util/WeakHashMap;

    .line 13
    .line 14
    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    check-cast v0, Lmt0;

    .line 19
    .line 20
    const/16 v1, 0x20

    .line 21
    .line 22
    const/4 v2, 0x4

    .line 23
    const/4 v3, 0x1

    .line 24
    if-nez v0, :cond_3

    .line 25
    .line 26
    new-instance v0, Lmt0;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    move v4, v2

    .line 32
    :goto_0
    const/16 v5, 0x28

    .line 33
    .line 34
    if-ge v4, v1, :cond_2

    .line 35
    .line 36
    shl-int v6, v3, v4

    .line 37
    .line 38
    add-int/lit8 v6, v6, -0xc

    .line 39
    .line 40
    if-gt v5, v6, :cond_1

    .line 41
    .line 42
    move v5, v6

    .line 43
    goto :goto_1

    .line 44
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_2
    :goto_1
    div-int/2addr v5, v2

    .line 48
    new-array v4, v5, [I

    .line 49
    .line 50
    iput-object v4, v0, Lmt0;->c:[I

    .line 51
    .line 52
    new-array v4, v5, [Ljava/lang/Object;

    .line 53
    .line 54
    iput-object v4, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 55
    .line 56
    iget-object p0, p0, Llp0;->a:Ljava/util/WeakHashMap;

    .line 57
    .line 58
    invoke-virtual {p0, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    :cond_3
    iget p0, v0, Lmt0;->k:I

    .line 62
    .line 63
    if-eqz p0, :cond_a

    .line 64
    .line 65
    iget-object p1, v0, Lmt0;->c:[I

    .line 66
    .line 67
    add-int/lit8 v4, p0, -0x1

    .line 68
    .line 69
    aget v4, p1, v4

    .line 70
    .line 71
    if-gt p2, v4, :cond_a

    .line 72
    .line 73
    invoke-static {p1, p0, p2}, Lkg0;->a([III)I

    .line 74
    .line 75
    .line 76
    move-result p0

    .line 77
    if-ltz p0, :cond_4

    .line 78
    .line 79
    iget-object p1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 80
    .line 81
    aput-object p3, p1, p0

    .line 82
    .line 83
    return-void

    .line 84
    :cond_4
    not-int p0, p0

    .line 85
    iget p1, v0, Lmt0;->k:I

    .line 86
    .line 87
    if-ge p0, p1, :cond_5

    .line 88
    .line 89
    iget-object v4, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 90
    .line 91
    aget-object v5, v4, p0

    .line 92
    .line 93
    sget-object v6, Lgv1;->a:Ljava/lang/Object;

    .line 94
    .line 95
    if-ne v5, v6, :cond_5

    .line 96
    .line 97
    iget-object p1, v0, Lmt0;->c:[I

    .line 98
    .line 99
    aput p2, p1, p0

    .line 100
    .line 101
    aput-object p3, v4, p0

    .line 102
    .line 103
    return-void

    .line 104
    :cond_5
    iget-object v4, v0, Lmt0;->c:[I

    .line 105
    .line 106
    array-length v4, v4

    .line 107
    if-lt p1, v4, :cond_8

    .line 108
    .line 109
    add-int/2addr p1, v3

    .line 110
    mul-int/2addr p1, v2

    .line 111
    move v4, v2

    .line 112
    :goto_2
    if-ge v4, v1, :cond_7

    .line 113
    .line 114
    shl-int v5, v3, v4

    .line 115
    .line 116
    add-int/lit8 v5, v5, -0xc

    .line 117
    .line 118
    if-gt p1, v5, :cond_6

    .line 119
    .line 120
    move p1, v5

    .line 121
    goto :goto_3

    .line 122
    :cond_6
    add-int/lit8 v4, v4, 0x1

    .line 123
    .line 124
    goto :goto_2

    .line 125
    :cond_7
    :goto_3
    div-int/2addr p1, v2

    .line 126
    iget-object v1, v0, Lmt0;->c:[I

    .line 127
    .line 128
    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    iput-object v1, v0, Lmt0;->c:[I

    .line 133
    .line 134
    iget-object v1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 135
    .line 136
    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    iput-object p1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 141
    .line 142
    :cond_8
    iget p1, v0, Lmt0;->k:I

    .line 143
    .line 144
    sub-int v1, p1, p0

    .line 145
    .line 146
    if-eqz v1, :cond_9

    .line 147
    .line 148
    iget-object v1, v0, Lmt0;->c:[I

    .line 149
    .line 150
    add-int/lit8 v2, p0, 0x1

    .line 151
    .line 152
    invoke-static {v1, v1, v2, p0, p1}, Lkotlin/collections/ArraysKt;->j([I[IIII)V

    .line 153
    .line 154
    .line 155
    iget-object p1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 156
    .line 157
    iget v1, v0, Lmt0;->k:I

    .line 158
    .line 159
    invoke-static {p1, p1, v2, p0, v1}, Lkotlin/collections/ArraysKt;->l([Ljava/lang/Object;[Ljava/lang/Object;III)V

    .line 160
    .line 161
    .line 162
    :cond_9
    iget-object p1, v0, Lmt0;->c:[I

    .line 163
    .line 164
    aput p2, p1, p0

    .line 165
    .line 166
    iget-object p1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 167
    .line 168
    aput-object p3, p1, p0

    .line 169
    .line 170
    iget p0, v0, Lmt0;->k:I

    .line 171
    .line 172
    add-int/2addr p0, v3

    .line 173
    iput p0, v0, Lmt0;->k:I

    .line 174
    .line 175
    return-void

    .line 176
    :cond_a
    iget-object p1, v0, Lmt0;->c:[I

    .line 177
    .line 178
    array-length p1, p1

    .line 179
    if-lt p0, p1, :cond_d

    .line 180
    .line 181
    add-int/lit8 p1, p0, 0x1

    .line 182
    .line 183
    mul-int/2addr p1, v2

    .line 184
    move v4, v2

    .line 185
    :goto_4
    if-ge v4, v1, :cond_c

    .line 186
    .line 187
    shl-int v5, v3, v4

    .line 188
    .line 189
    add-int/lit8 v5, v5, -0xc

    .line 190
    .line 191
    if-gt p1, v5, :cond_b

    .line 192
    .line 193
    move p1, v5

    .line 194
    goto :goto_5

    .line 195
    :cond_b
    add-int/lit8 v4, v4, 0x1

    .line 196
    .line 197
    goto :goto_4

    .line 198
    :cond_c
    :goto_5
    div-int/2addr p1, v2

    .line 199
    iget-object v1, v0, Lmt0;->c:[I

    .line 200
    .line 201
    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    .line 202
    .line 203
    .line 204
    move-result-object v1

    .line 205
    iput-object v1, v0, Lmt0;->c:[I

    .line 206
    .line 207
    iget-object v1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 208
    .line 209
    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object p1

    .line 213
    iput-object p1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 214
    .line 215
    :cond_d
    iget-object p1, v0, Lmt0;->c:[I

    .line 216
    .line 217
    aput p2, p1, p0

    .line 218
    .line 219
    iget-object p1, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 220
    .line 221
    aput-object p3, p1, p0

    .line 222
    .line 223
    add-int/2addr p0, v3

    .line 224
    iput p0, v0, Lmt0;->k:I

    .line 225
    .line 226
    return-void
.end method

.method public final b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 11

    .line 1
    iget-object v0, p0, Llp0;->c:Landroid/util/TypedValue;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroid/util/TypedValue;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Llp0;->c:Landroid/util/TypedValue;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Llp0;->c:Landroid/util/TypedValue;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const/4 v2, 0x1

    .line 19
    invoke-virtual {v1, p2, v0, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 20
    .line 21
    .line 22
    iget v1, v0, Landroid/util/TypedValue;->assetCookie:I

    .line 23
    .line 24
    int-to-long v3, v1

    .line 25
    const/16 v1, 0x20

    .line 26
    .line 27
    shl-long/2addr v3, v1

    .line 28
    iget v5, v0, Landroid/util/TypedValue;->data:I

    .line 29
    .line 30
    int-to-long v5, v5

    .line 31
    or-long/2addr v3, v5

    .line 32
    monitor-enter p0

    .line 33
    :try_start_0
    iget-object v5, p0, Llp0;->b:Ljava/util/WeakHashMap;

    .line 34
    .line 35
    invoke-virtual {v5, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v5

    .line 39
    check-cast v5, Lb90;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    const/4 v6, 0x0

    .line 42
    if-nez v5, :cond_1

    .line 43
    .line 44
    monitor-exit p0

    .line 45
    :goto_0
    move-object v5, v6

    .line 46
    goto :goto_1

    .line 47
    :cond_1
    :try_start_1
    iget-object v7, v5, Lb90;->j:[J

    .line 48
    .line 49
    iget v8, v5, Lb90;->l:I

    .line 50
    .line 51
    invoke-static {v7, v8, v3, v4}, Lkg0;->b([JIJ)I

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    if-ltz v7, :cond_2

    .line 56
    .line 57
    iget-object v8, v5, Lb90;->k:[Ljava/lang/Object;

    .line 58
    .line 59
    aget-object v7, v8, v7

    .line 60
    .line 61
    sget-object v8, Lru1;->a:Ljava/lang/Object;

    .line 62
    .line 63
    if-ne v7, v8, :cond_3

    .line 64
    .line 65
    :cond_2
    move-object v7, v6

    .line 66
    :cond_3
    check-cast v7, Ljava/lang/ref/WeakReference;

    .line 67
    .line 68
    if-eqz v7, :cond_5

    .line 69
    .line 70
    invoke-virtual {v7}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v7

    .line 74
    check-cast v7, Landroid/graphics/drawable/Drawable$ConstantState;

    .line 75
    .line 76
    if-eqz v7, :cond_4

    .line 77
    .line 78
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 79
    .line 80
    .line 81
    move-result-object v5

    .line 82
    invoke-virtual {v7, v5}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    .line 83
    .line 84
    .line 85
    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    monitor-exit p0

    .line 87
    goto :goto_1

    .line 88
    :catchall_0
    move-exception p1

    .line 89
    goto/16 :goto_7

    .line 90
    .line 91
    :cond_4
    :try_start_2
    iget-object v7, v5, Lb90;->j:[J

    .line 92
    .line 93
    iget v8, v5, Lb90;->l:I

    .line 94
    .line 95
    invoke-static {v7, v8, v3, v4}, Lkg0;->b([JIJ)I

    .line 96
    .line 97
    .line 98
    move-result v7

    .line 99
    if-ltz v7, :cond_5

    .line 100
    .line 101
    iget-object v8, v5, Lb90;->k:[Ljava/lang/Object;

    .line 102
    .line 103
    aget-object v9, v8, v7

    .line 104
    .line 105
    sget-object v10, Lru1;->a:Ljava/lang/Object;

    .line 106
    .line 107
    if-eq v9, v10, :cond_5

    .line 108
    .line 109
    aput-object v10, v8, v7

    .line 110
    .line 111
    iput-boolean v2, v5, Lb90;->c:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 112
    .line 113
    :cond_5
    monitor-exit p0

    .line 114
    goto :goto_0

    .line 115
    :goto_1
    if-eqz v5, :cond_6

    .line 116
    .line 117
    return-object v5

    .line 118
    :cond_6
    iget-object v5, p0, Llp0;->e:Lh5;

    .line 119
    .line 120
    if-nez v5, :cond_7

    .line 121
    .line 122
    goto :goto_2

    .line 123
    :cond_7
    sget v5, Lxm0;->abc_cab_background_top_material:I

    .line 124
    .line 125
    if-ne p2, v5, :cond_8

    .line 126
    .line 127
    new-instance v6, Landroid/graphics/drawable/LayerDrawable;

    .line 128
    .line 129
    sget p2, Lxm0;->abc_cab_background_internal_bg:I

    .line 130
    .line 131
    invoke-virtual {p0, p1, p2}, Llp0;->d(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    sget v5, Lxm0;->abc_cab_background_top_mtrl_alpha:I

    .line 136
    .line 137
    invoke-virtual {p0, p1, v5}, Llp0;->d(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 138
    .line 139
    .line 140
    move-result-object v5

    .line 141
    filled-new-array {p2, v5}, [Landroid/graphics/drawable/Drawable;

    .line 142
    .line 143
    .line 144
    move-result-object p2

    .line 145
    invoke-direct {v6, p2}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 146
    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_8
    sget v5, Lxm0;->abc_ratingbar_material:I

    .line 150
    .line 151
    if-ne p2, v5, :cond_9

    .line 152
    .line 153
    sget p2, Lum0;->abc_star_big:I

    .line 154
    .line 155
    invoke-static {p0, p1, p2}, Lh5;->g(Llp0;Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    .line 156
    .line 157
    .line 158
    move-result-object v6

    .line 159
    goto :goto_2

    .line 160
    :cond_9
    sget v5, Lxm0;->abc_ratingbar_indicator_material:I

    .line 161
    .line 162
    if-ne p2, v5, :cond_a

    .line 163
    .line 164
    sget p2, Lum0;->abc_star_medium:I

    .line 165
    .line 166
    invoke-static {p0, p1, p2}, Lh5;->g(Llp0;Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    .line 167
    .line 168
    .line 169
    move-result-object v6

    .line 170
    goto :goto_2

    .line 171
    :cond_a
    sget v5, Lxm0;->abc_ratingbar_small_material:I

    .line 172
    .line 173
    if-ne p2, v5, :cond_b

    .line 174
    .line 175
    sget p2, Lum0;->abc_star_small:I

    .line 176
    .line 177
    invoke-static {p0, p1, p2}, Lh5;->g(Llp0;Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    .line 178
    .line 179
    .line 180
    move-result-object v6

    .line 181
    :cond_b
    :goto_2
    if-eqz v6, :cond_10

    .line 182
    .line 183
    iget p2, v0, Landroid/util/TypedValue;->changingConfigurations:I

    .line 184
    .line 185
    invoke-virtual {v6, p2}, Landroid/graphics/drawable/Drawable;->setChangingConfigurations(I)V

    .line 186
    .line 187
    .line 188
    monitor-enter p0

    .line 189
    :try_start_3
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    .line 190
    .line 191
    .line 192
    move-result-object p2

    .line 193
    if-eqz p2, :cond_f

    .line 194
    .line 195
    iget-object v0, p0, Llp0;->b:Ljava/util/WeakHashMap;

    .line 196
    .line 197
    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    check-cast v0, Lb90;

    .line 202
    .line 203
    if-nez v0, :cond_e

    .line 204
    .line 205
    new-instance v0, Lb90;

    .line 206
    .line 207
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 208
    .line 209
    .line 210
    const/4 v5, 0x4

    .line 211
    :goto_3
    const/16 v7, 0x50

    .line 212
    .line 213
    if-ge v5, v1, :cond_d

    .line 214
    .line 215
    shl-int v8, v2, v5

    .line 216
    .line 217
    add-int/lit8 v8, v8, -0xc

    .line 218
    .line 219
    if-gt v7, v8, :cond_c

    .line 220
    .line 221
    move v7, v8

    .line 222
    goto :goto_4

    .line 223
    :cond_c
    add-int/lit8 v5, v5, 0x1

    .line 224
    .line 225
    goto :goto_3

    .line 226
    :cond_d
    :goto_4
    div-int/lit8 v7, v7, 0x8

    .line 227
    .line 228
    new-array v1, v7, [J

    .line 229
    .line 230
    iput-object v1, v0, Lb90;->j:[J

    .line 231
    .line 232
    new-array v1, v7, [Ljava/lang/Object;

    .line 233
    .line 234
    iput-object v1, v0, Lb90;->k:[Ljava/lang/Object;

    .line 235
    .line 236
    iget-object v1, p0, Llp0;->b:Ljava/util/WeakHashMap;

    .line 237
    .line 238
    invoke-virtual {v1, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    goto :goto_5

    .line 242
    :catchall_1
    move-exception p1

    .line 243
    goto :goto_6

    .line 244
    :cond_e
    :goto_5
    new-instance p1, Ljava/lang/ref/WeakReference;

    .line 245
    .line 246
    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 247
    .line 248
    .line 249
    invoke-virtual {v0, v3, v4, p1}, Lb90;->a(JLjava/lang/ref/WeakReference;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 250
    .line 251
    .line 252
    monitor-exit p0

    .line 253
    return-object v6

    .line 254
    :cond_f
    monitor-exit p0

    .line 255
    return-object v6

    .line 256
    :goto_6
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 257
    throw p1

    .line 258
    :cond_10
    return-object v6

    .line 259
    :goto_7
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 260
    throw p1
.end method

.method public final declared-synchronized d(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_0
    invoke-virtual {p0, p1, p2, v0}, Llp0;->e(Landroid/content/Context;IZ)Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    .line 6
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    monitor-exit p0

    .line 8
    return-object p1

    .line 9
    :catchall_0
    move-exception p1

    .line 10
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 11
    throw p1
.end method

.method public final declared-synchronized e(Landroid/content/Context;IZ)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Llp0;->d:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x1

    .line 8
    iput-boolean v0, p0, Llp0;->d:Z

    .line 9
    .line 10
    sget v0, Lvm0;->abc_vector_test:I

    .line 11
    .line 12
    invoke-virtual {p0, p1, v0}, Llp0;->d(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    if-eqz v0, :cond_4

    .line 17
    .line 18
    const-string v1, "android.graphics.drawable.VectorDrawable"

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_4

    .line 33
    .line 34
    :goto_0
    invoke-virtual {p0, p1, p2}, Llp0;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    if-nez v0, :cond_1

    .line 39
    .line 40
    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    goto :goto_1

    .line 45
    :catchall_0
    move-exception p1

    .line 46
    goto :goto_2

    .line 47
    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    .line 48
    .line 49
    invoke-virtual {p0, p1, p2, p3, v0}, Llp0;->h(Landroid/content/Context;IZLandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    :cond_2
    if-eqz v0, :cond_3

    .line 54
    .line 55
    invoke-static {v0}, Lzp;->a(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    .line 57
    .line 58
    :cond_3
    monitor-exit p0

    .line 59
    return-object v0

    .line 60
    :cond_4
    const/4 p1, 0x0

    .line 61
    :try_start_1
    iput-boolean p1, p0, Llp0;->d:Z

    .line 62
    .line 63
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 64
    .line 65
    const-string p2, "This app has been built with an incorrect configuration. Please configure your build for VectorDrawableCompat."

    .line 66
    .line 67
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    throw p1

    .line 71
    :goto_2
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    throw p1
.end method

.method public final declared-synchronized g(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Llp0;->a:Ljava/util/WeakHashMap;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lmt0;

    .line 12
    .line 13
    if-eqz v0, :cond_2

    .line 14
    .line 15
    iget-object v2, v0, Lmt0;->c:[I

    .line 16
    .line 17
    iget v3, v0, Lmt0;->k:I

    .line 18
    .line 19
    invoke-static {v2, v3, p2}, Lkg0;->a([III)I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-ltz v2, :cond_0

    .line 24
    .line 25
    iget-object v0, v0, Lmt0;->j:[Ljava/lang/Object;

    .line 26
    .line 27
    aget-object v0, v0, v2

    .line 28
    .line 29
    sget-object v2, Lgv1;->a:Ljava/lang/Object;

    .line 30
    .line 31
    if-ne v0, v2, :cond_1

    .line 32
    .line 33
    :cond_0
    move-object v0, v1

    .line 34
    :cond_1
    check-cast v0, Landroid/content/res/ColorStateList;

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_2
    move-object v0, v1

    .line 38
    :goto_0
    if-nez v0, :cond_5

    .line 39
    .line 40
    iget-object v0, p0, Llp0;->e:Lh5;

    .line 41
    .line 42
    if-nez v0, :cond_3

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_3
    invoke-virtual {v0, p1, p2}, Lh5;->h(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    :goto_1
    if-eqz v1, :cond_4

    .line 50
    .line 51
    invoke-virtual {p0, p1, p2, v1}, Llp0;->a(Landroid/content/Context;ILandroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    .line 53
    .line 54
    goto :goto_2

    .line 55
    :catchall_0
    move-exception p1

    .line 56
    goto :goto_3

    .line 57
    :cond_4
    :goto_2
    move-object v0, v1

    .line 58
    :cond_5
    monitor-exit p0

    .line 59
    return-object v0

    .line 60
    :goto_3
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    throw p1
.end method

.method public final h(Landroid/content/Context;IZLandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 1
    invoke-virtual {p0, p1, p2}, Llp0;->g(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_3

    .line 7
    .line 8
    sget-object p1, Lzp;->a:[I

    .line 9
    .line 10
    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 15
    .line 16
    .line 17
    iget-object p0, p0, Llp0;->e:Lh5;

    .line 18
    .line 19
    if-nez p0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    sget p0, Lxm0;->abc_switch_thumb_material:I

    .line 23
    .line 24
    if-ne p2, p0, :cond_1

    .line 25
    .line 26
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    .line 27
    .line 28
    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    .line 29
    .line 30
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 31
    .line 32
    .line 33
    :cond_2
    return-object p1

    .line 34
    :cond_3
    iget-object v0, p0, Llp0;->e:Lh5;

    .line 35
    .line 36
    if-eqz v0, :cond_6

    .line 37
    .line 38
    sget v0, Lxm0;->abc_seekbar_track_material:I

    .line 39
    .line 40
    const v2, 0x102000d

    .line 41
    .line 42
    .line 43
    const v3, 0x102000f

    .line 44
    .line 45
    .line 46
    const/high16 v4, 0x1020000

    .line 47
    .line 48
    if-ne p2, v0, :cond_4

    .line 49
    .line 50
    move-object p0, p4

    .line 51
    check-cast p0, Landroid/graphics/drawable/LayerDrawable;

    .line 52
    .line 53
    invoke-virtual {p0, v4}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    .line 54
    .line 55
    .line 56
    move-result-object p2

    .line 57
    sget p3, Lqm0;->colorControlNormal:I

    .line 58
    .line 59
    invoke-static {p1, p3}, Lsx0;->c(Landroid/content/Context;I)I

    .line 60
    .line 61
    .line 62
    move-result p3

    .line 63
    sget-object v0, Li5;->b:Landroid/graphics/PorterDuff$Mode;

    .line 64
    .line 65
    invoke-static {p2, p3, v0}, Lh5;->j(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    sget p3, Lqm0;->colorControlNormal:I

    .line 73
    .line 74
    invoke-static {p1, p3}, Lsx0;->c(Landroid/content/Context;I)I

    .line 75
    .line 76
    .line 77
    move-result p3

    .line 78
    invoke-static {p2, p3, v0}, Lh5;->j(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    sget p2, Lqm0;->colorControlActivated:I

    .line 86
    .line 87
    invoke-static {p1, p2}, Lsx0;->c(Landroid/content/Context;I)I

    .line 88
    .line 89
    .line 90
    move-result p1

    .line 91
    invoke-static {p0, p1, v0}, Lh5;->j(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    .line 92
    .line 93
    .line 94
    return-object p4

    .line 95
    :cond_4
    sget v0, Lxm0;->abc_ratingbar_material:I

    .line 96
    .line 97
    if-eq p2, v0, :cond_5

    .line 98
    .line 99
    sget v0, Lxm0;->abc_ratingbar_indicator_material:I

    .line 100
    .line 101
    if-eq p2, v0, :cond_5

    .line 102
    .line 103
    sget v0, Lxm0;->abc_ratingbar_small_material:I

    .line 104
    .line 105
    if-ne p2, v0, :cond_6

    .line 106
    .line 107
    :cond_5
    move-object p0, p4

    .line 108
    check-cast p0, Landroid/graphics/drawable/LayerDrawable;

    .line 109
    .line 110
    invoke-virtual {p0, v4}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    .line 111
    .line 112
    .line 113
    move-result-object p2

    .line 114
    sget p3, Lqm0;->colorControlNormal:I

    .line 115
    .line 116
    invoke-static {p1, p3}, Lsx0;->b(Landroid/content/Context;I)I

    .line 117
    .line 118
    .line 119
    move-result p3

    .line 120
    sget-object v0, Li5;->b:Landroid/graphics/PorterDuff$Mode;

    .line 121
    .line 122
    invoke-static {p2, p3, v0}, Lh5;->j(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    .line 126
    .line 127
    .line 128
    move-result-object p2

    .line 129
    sget p3, Lqm0;->colorControlActivated:I

    .line 130
    .line 131
    invoke-static {p1, p3}, Lsx0;->c(Landroid/content/Context;I)I

    .line 132
    .line 133
    .line 134
    move-result p3

    .line 135
    invoke-static {p2, p3, v0}, Lh5;->j(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    sget p2, Lqm0;->colorControlActivated:I

    .line 143
    .line 144
    invoke-static {p1, p2}, Lsx0;->c(Landroid/content/Context;I)I

    .line 145
    .line 146
    .line 147
    move-result p1

    .line 148
    invoke-static {p0, p1, v0}, Lh5;->j(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    .line 149
    .line 150
    .line 151
    return-object p4

    .line 152
    :cond_6
    iget-object p0, p0, Llp0;->e:Lh5;

    .line 153
    .line 154
    const/4 v0, 0x0

    .line 155
    if-eqz p0, :cond_d

    .line 156
    .line 157
    sget-object v2, Li5;->b:Landroid/graphics/PorterDuff$Mode;

    .line 158
    .line 159
    iget-object v3, p0, Lh5;->c:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast v3, [I

    .line 162
    .line 163
    invoke-static {p2, v3}, Lh5;->c(I[I)Z

    .line 164
    .line 165
    .line 166
    move-result v3

    .line 167
    const/4 v4, 0x1

    .line 168
    const/4 v5, -0x1

    .line 169
    if-eqz v3, :cond_7

    .line 170
    .line 171
    sget p0, Lqm0;->colorControlNormal:I

    .line 172
    .line 173
    :goto_1
    move v3, v4

    .line 174
    :goto_2
    move p2, v5

    .line 175
    goto :goto_4

    .line 176
    :cond_7
    iget-object v3, p0, Lh5;->k:Ljava/lang/Object;

    .line 177
    .line 178
    check-cast v3, [I

    .line 179
    .line 180
    invoke-static {p2, v3}, Lh5;->c(I[I)Z

    .line 181
    .line 182
    .line 183
    move-result v3

    .line 184
    if-eqz v3, :cond_8

    .line 185
    .line 186
    sget p0, Lqm0;->colorControlActivated:I

    .line 187
    .line 188
    goto :goto_1

    .line 189
    :cond_8
    iget-object p0, p0, Lh5;->l:Ljava/lang/Object;

    .line 190
    .line 191
    check-cast p0, [I

    .line 192
    .line 193
    invoke-static {p2, p0}, Lh5;->c(I[I)Z

    .line 194
    .line 195
    .line 196
    move-result p0

    .line 197
    const v3, 0x1010031

    .line 198
    .line 199
    .line 200
    if-eqz p0, :cond_9

    .line 201
    .line 202
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    .line 203
    .line 204
    :goto_3
    move p0, v3

    .line 205
    goto :goto_1

    .line 206
    :cond_9
    sget p0, Lxm0;->abc_list_divider_mtrl_alpha:I

    .line 207
    .line 208
    if-ne p2, p0, :cond_a

    .line 209
    .line 210
    const p0, 0x42233333    # 40.8f

    .line 211
    .line 212
    .line 213
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    .line 214
    .line 215
    .line 216
    move-result p0

    .line 217
    const p2, 0x1010030

    .line 218
    .line 219
    .line 220
    move v3, p2

    .line 221
    move p2, p0

    .line 222
    move p0, v3

    .line 223
    move v3, v4

    .line 224
    goto :goto_4

    .line 225
    :cond_a
    sget p0, Lxm0;->abc_dialog_material_background:I

    .line 226
    .line 227
    if-ne p2, p0, :cond_b

    .line 228
    .line 229
    goto :goto_3

    .line 230
    :cond_b
    move p0, v0

    .line 231
    move v3, p0

    .line 232
    goto :goto_2

    .line 233
    :goto_4
    if-eqz v3, :cond_d

    .line 234
    .line 235
    sget-object v0, Lzp;->a:[I

    .line 236
    .line 237
    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 238
    .line 239
    .line 240
    move-result-object v0

    .line 241
    invoke-static {p1, p0}, Lsx0;->c(Landroid/content/Context;I)I

    .line 242
    .line 243
    .line 244
    move-result p0

    .line 245
    const-class p1, Li5;

    .line 246
    .line 247
    monitor-enter p1

    .line 248
    :try_start_0
    invoke-static {p0, v2}, Llp0;->f(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    .line 249
    .line 250
    .line 251
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    monitor-exit p1

    .line 253
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 254
    .line 255
    .line 256
    if-eq p2, v5, :cond_c

    .line 257
    .line 258
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 259
    .line 260
    .line 261
    :cond_c
    move v0, v4

    .line 262
    goto :goto_5

    .line 263
    :catchall_0
    move-exception p0

    .line 264
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 265
    throw p0

    .line 266
    :cond_d
    :goto_5
    if-nez v0, :cond_e

    .line 267
    .line 268
    if-eqz p3, :cond_e

    .line 269
    .line 270
    return-object v1

    .line 271
    :cond_e
    return-object p4
.end method
