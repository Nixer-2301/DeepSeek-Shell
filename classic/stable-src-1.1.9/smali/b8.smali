.class public final Lb8;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ldv;
.implements Lcl2;


# instance fields
.field public final synthetic c:I

.field public j:Z

.field public final k:Ljava/lang/Object;

.field public final l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 1
    iput p1, p0, Lb8;->c:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    const/16 p1, 0x10

    .line 10
    .line 11
    new-array v0, p1, [F

    .line 12
    .line 13
    iput-object v0, p0, Lb8;->k:Ljava/lang/Object;

    .line 14
    .line 15
    new-array p1, p1, [F

    .line 16
    .line 17
    iput-object p1, p0, Lb8;->l:Ljava/lang/Object;

    .line 18
    .line 19
    new-instance p1, Lb6;

    .line 20
    .line 21
    invoke-direct {p1}, Lb6;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Lb8;->m:Ljava/lang/Object;

    .line 25
    .line 26
    return-void

    .line 27
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    .line 29
    .line 30
    new-instance p1, Ljava/lang/Object;

    .line 31
    .line 32
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Lb8;->k:Ljava/lang/Object;

    .line 36
    .line 37
    new-instance p1, Ljava/util/ArrayDeque;

    .line 38
    .line 39
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 40
    .line 41
    .line 42
    iput-object p1, p0, Lb8;->l:Ljava/lang/Object;

    .line 43
    .line 44
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    .line 45
    .line 46
    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 47
    .line 48
    .line 49
    iput-object p1, p0, Lb8;->m:Ljava/lang/Object;

    .line 50
    .line 51
    return-void

    .line 52
    nop

    .line 53
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lae;Lpg0;[Lhv;Z)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lb8;->c:I

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lb8;->m:Ljava/lang/Object;

    .line 57
    iput-object p2, p0, Lb8;->k:Ljava/lang/Object;

    iput-object p3, p0, Lb8;->l:Ljava/lang/Object;

    iput-boolean p4, p0, Lb8;->j:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x5

    iput v0, p0, Lb8;->c:I

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lbq2;

    const/4 v1, 0x0

    .line 54
    invoke-direct {v0, v1}, Lbq2;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lb8;->l:Ljava/lang/Object;

    iput-object p1, p0, Lb8;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/os/Looper;Llu;Lrw0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lb8;->c:I

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lb8;->k:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 64
    invoke-virtual {p5, p2, p1}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    move-result-object p2

    iput-object p2, p0, Lb8;->m:Ljava/lang/Object;

    .line 65
    new-instance p2, La8;

    .line 66
    invoke-virtual {p5, p3, p1}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    move-result-object p1

    invoke-direct {p2, p0, p1, p4}, La8;-><init>(Lb8;Ltw0;Llu;)V

    iput-object p2, p0, Lb8;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ldv;Lmv0;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lb8;->c:I

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lb8;->k:Ljava/lang/Object;

    .line 60
    iput-object p2, p0, Lb8;->l:Ljava/lang/Object;

    .line 61
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lb8;->m:Ljava/lang/Object;

    return-void
.end method

.method public static d([F[F)V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {p0, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 3
    .line 4
    .line 5
    const/16 v1, 0xa

    .line 6
    .line 7
    aget v2, p1, v1

    .line 8
    .line 9
    mul-float/2addr v2, v2

    .line 10
    const/16 v3, 0x8

    .line 11
    .line 12
    aget v4, p1, v3

    .line 13
    .line 14
    mul-float/2addr v4, v4

    .line 15
    add-float/2addr v4, v2

    .line 16
    float-to-double v4, v4

    .line 17
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    .line 18
    .line 19
    .line 20
    move-result-wide v4

    .line 21
    double-to-float v2, v4

    .line 22
    aget v4, p1, v1

    .line 23
    .line 24
    div-float/2addr v4, v2

    .line 25
    aput v4, p0, v0

    .line 26
    .line 27
    aget p1, p1, v3

    .line 28
    .line 29
    div-float v0, p1, v2

    .line 30
    .line 31
    const/4 v5, 0x2

    .line 32
    aput v0, p0, v5

    .line 33
    .line 34
    neg-float p1, p1

    .line 35
    div-float/2addr p1, v2

    .line 36
    aput p1, p0, v3

    .line 37
    .line 38
    aput v4, p0, v1

    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 1
    iget v0, p0, Lb8;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lb8;->m:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lk92;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    :try_start_0
    invoke-virtual {v0}, Ll61;->l()Landroid/os/Parcel;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const/4 v2, 0x2

    .line 17
    invoke-virtual {v0, v1, v2}, Ll61;->O(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catch_0
    move-exception v0

    .line 22
    const-string v1, "LegacyTextDelegate"

    .line 23
    .line 24
    const-string v2, "Failed to release legacy text recognizer."

    .line 25
    .line 26
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 27
    .line 28
    .line 29
    :goto_0
    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lb8;->m:Ljava/lang/Object;

    .line 31
    .line 32
    :cond_0
    return-void

    .line 33
    :pswitch_0
    iget-object v0, p0, Lb8;->k:Ljava/lang/Object;

    .line 34
    .line 35
    monitor-enter v0

    .line 36
    :try_start_1
    iget-object v1, p0, Lb8;->l:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v1, Ljava/util/ArrayDeque;

    .line 39
    .line 40
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v1, :cond_1

    .line 45
    .line 46
    const/4 v1, 0x0

    .line 47
    iput-boolean v1, p0, Lb8;->j:Z

    .line 48
    .line 49
    monitor-exit v0

    .line 50
    goto :goto_1

    .line 51
    :catchall_0
    move-exception p0

    .line 52
    goto :goto_2

    .line 53
    :cond_1
    iget-object v1, p0, Lb8;->l:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast v1, Ljava/util/ArrayDeque;

    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    check-cast v1, Lbz2;

    .line 62
    .line 63
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    iget-object v0, v1, Lbz2;->a:Ljava/util/concurrent/Executor;

    .line 65
    .line 66
    iget-object v1, v1, Lbz2;->b:Ljava/lang/Runnable;

    .line 67
    .line 68
    invoke-virtual {p0, v1, v0}, Lb8;->g(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 69
    .line 70
    .line 71
    :goto_1
    return-void

    .line 72
    :goto_2
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 73
    throw p0

    .line 74
    nop

    .line 75
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lb8;->m:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/util/SparseArray;

    .line 4
    .line 5
    iget-object v1, p0, Lb8;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ldv;

    .line 8
    .line 9
    invoke-interface {v1}, Ldv;->b()V

    .line 10
    .line 11
    .line 12
    iget-boolean p0, p0, Lb8;->j:Z

    .line 13
    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-ge p0, v1, :cond_0

    .line 22
    .line 23
    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    check-cast v1, Lov0;

    .line 28
    .line 29
    const/4 v2, 0x1

    .line 30
    iput-boolean v2, v1, Lov0;->i:Z

    .line 31
    .line 32
    add-int/lit8 p0, p0, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    return-void
.end method

.method public c(Lk50;)Lgx0;
    .locals 32

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lb8;->m:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lk92;

    .line 8
    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0}, Lb8;->zzb()V

    .line 12
    .line 13
    .line 14
    :cond_0
    iget-object v2, v0, Lb8;->m:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Lk92;

    .line 17
    .line 18
    if-eqz v2, :cond_17

    .line 19
    .line 20
    iget v2, v1, Lk50;->d:I

    .line 21
    .line 22
    const/4 v3, -0x1

    .line 23
    const/4 v4, 0x0

    .line 24
    if-ne v2, v3, :cond_1

    .line 25
    .line 26
    iget-object v2, v1, Lk50;->a:Landroid/graphics/Bitmap;

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    if-eq v2, v3, :cond_5

    .line 30
    .line 31
    const/16 v0, 0x11

    .line 32
    .line 33
    const/4 v1, 0x0

    .line 34
    if-eq v2, v0, :cond_4

    .line 35
    .line 36
    const/16 v0, 0x23

    .line 37
    .line 38
    if-eq v2, v0, :cond_3

    .line 39
    .line 40
    const v0, 0x32315659

    .line 41
    .line 42
    .line 43
    if-eq v2, v0, :cond_2

    .line 44
    .line 45
    new-instance v0, Lpf0;

    .line 46
    .line 47
    const-string v1, "Unsupported image format"

    .line 48
    .line 49
    const/16 v2, 0xd

    .line 50
    .line 51
    invoke-direct {v0, v1, v2}, Lpf0;-><init>(Ljava/lang/String;I)V

    .line 52
    .line 53
    .line 54
    throw v0

    .line 55
    :cond_2
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    throw v1

    .line 59
    :cond_3
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    throw v1

    .line 63
    :cond_4
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    throw v1

    .line 67
    :cond_5
    iget-object v2, v1, Lk50;->a:Landroid/graphics/Bitmap;

    .line 68
    .line 69
    invoke-static {v2}, Lxa2;->f(Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    iget v3, v1, Lk50;->b:I

    .line 73
    .line 74
    iget v5, v1, Lk50;->c:I

    .line 75
    .line 76
    invoke-static {v2, v4, v4, v3, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    :goto_0
    new-instance v3, Lzh0;

    .line 81
    .line 82
    invoke-direct {v3, v2}, Lzh0;-><init>(Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    iget v2, v1, Lk50;->b:I

    .line 86
    .line 87
    iget v1, v1, Lk50;->c:I

    .line 88
    .line 89
    :try_start_0
    iget-object v0, v0, Lb8;->m:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v0, Lk92;

    .line 92
    .line 93
    invoke-static {v0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0}, Ll61;->l()Landroid/os/Parcel;

    .line 97
    .line 98
    .line 99
    move-result-object v5

    .line 100
    sget v6, Lhx1;->a:I

    .line 101
    .line 102
    invoke-virtual {v5, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 103
    .line 104
    .line 105
    const/4 v3, 0x1

    .line 106
    invoke-virtual {v5, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    .line 108
    .line 109
    const/16 v6, 0x4f45

    .line 110
    .line 111
    invoke-static {v5, v6}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 112
    .line 113
    .line 114
    move-result v6

    .line 115
    const/4 v7, 0x4

    .line 116
    const/4 v8, 0x2

    .line 117
    invoke-static {v5, v8, v7}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v5, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    .line 122
    .line 123
    const/4 v2, 0x3

    .line 124
    invoke-static {v5, v2, v7}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v5, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    .line 129
    .line 130
    invoke-static {v5, v7, v7}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    .line 135
    .line 136
    const/4 v1, 0x5

    .line 137
    const/16 v9, 0x8

    .line 138
    .line 139
    invoke-static {v5, v1, v9}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 140
    .line 141
    .line 142
    const-wide/16 v9, 0x0

    .line 143
    .line 144
    invoke-virtual {v5, v9, v10}, Landroid/os/Parcel;->writeLong(J)V

    .line 145
    .line 146
    .line 147
    const/4 v1, 0x6

    .line 148
    invoke-static {v5, v1, v7}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 152
    .line 153
    .line 154
    invoke-static {v5, v6}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v0, v5, v3}, Ll61;->M(Landroid/os/Parcel;I)Landroid/os/Parcel;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    sget-object v1, Lwi2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 162
    .line 163
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    check-cast v1, [Lwi2;

    .line 168
    .line 169
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    .line 171
    .line 172
    new-instance v0, Landroid/util/SparseArray;

    .line 173
    .line 174
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 175
    .line 176
    .line 177
    array-length v5, v1

    .line 178
    move v6, v4

    .line 179
    :goto_1
    if-ge v6, v5, :cond_7

    .line 180
    .line 181
    aget-object v9, v1, v6

    .line 182
    .line 183
    iget v10, v9, Lwi2;->r:I

    .line 184
    .line 185
    invoke-virtual {v0, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 186
    .line 187
    .line 188
    move-result-object v10

    .line 189
    check-cast v10, Landroid/util/SparseArray;

    .line 190
    .line 191
    if-nez v10, :cond_6

    .line 192
    .line 193
    new-instance v10, Landroid/util/SparseArray;

    .line 194
    .line 195
    invoke-direct {v10}, Landroid/util/SparseArray;-><init>()V

    .line 196
    .line 197
    .line 198
    iget v11, v9, Lwi2;->r:I

    .line 199
    .line 200
    invoke-virtual {v0, v11, v10}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 201
    .line 202
    .line 203
    :cond_6
    iget v11, v9, Lwi2;->s:I

    .line 204
    .line 205
    invoke-virtual {v10, v11, v9}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 206
    .line 207
    .line 208
    add-int/lit8 v6, v6, 0x1

    .line 209
    .line 210
    goto :goto_1

    .line 211
    :cond_7
    new-array v1, v7, [Ljava/lang/Object;

    .line 212
    .line 213
    move v5, v4

    .line 214
    move v6, v5

    .line 215
    :goto_2
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 216
    .line 217
    .line 218
    move-result v9

    .line 219
    if-ge v5, v9, :cond_16

    .line 220
    .line 221
    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move-result-object v9

    .line 225
    check-cast v9, Landroid/util/SparseArray;

    .line 226
    .line 227
    new-array v10, v7, [Ljava/lang/Object;

    .line 228
    .line 229
    move v11, v4

    .line 230
    move v12, v11

    .line 231
    :goto_3
    invoke-virtual {v9}, Landroid/util/SparseArray;->size()I

    .line 232
    .line 233
    .line 234
    move-result v13

    .line 235
    if-ge v11, v13, :cond_b

    .line 236
    .line 237
    invoke-virtual {v9, v11}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v13

    .line 241
    check-cast v13, Lwi2;

    .line 242
    .line 243
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 244
    .line 245
    .line 246
    add-int/lit8 v15, v12, 0x1

    .line 247
    .line 248
    move/from16 p0, v2

    .line 249
    .line 250
    array-length v2, v10

    .line 251
    if-ge v2, v15, :cond_a

    .line 252
    .line 253
    shr-int/lit8 v16, v2, 0x1

    .line 254
    .line 255
    add-int v2, v2, v16

    .line 256
    .line 257
    add-int/2addr v2, v3

    .line 258
    if-ge v2, v15, :cond_8

    .line 259
    .line 260
    invoke-static {v12}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 261
    .line 262
    .line 263
    move-result v2

    .line 264
    add-int/2addr v2, v2

    .line 265
    :cond_8
    if-gez v2, :cond_9

    .line 266
    .line 267
    const v14, 0x7fffffff

    .line 268
    .line 269
    .line 270
    goto :goto_4

    .line 271
    :cond_9
    move v14, v2

    .line 272
    :goto_4
    invoke-static {v10, v14}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v2

    .line 276
    move-object v10, v2

    .line 277
    :cond_a
    aput-object v13, v10, v12

    .line 278
    .line 279
    add-int/lit8 v11, v11, 0x1

    .line 280
    .line 281
    move/from16 v2, p0

    .line 282
    .line 283
    move v12, v15

    .line 284
    goto :goto_3

    .line 285
    :cond_b
    move/from16 p0, v2

    .line 286
    .line 287
    invoke-static {v12, v10}, Lhw1;->m(I[Ljava/lang/Object;)Lqx1;

    .line 288
    .line 289
    .line 290
    move-result-object v2

    .line 291
    new-instance v9, Loy2;

    .line 292
    .line 293
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 294
    .line 295
    .line 296
    invoke-static {v2, v9}, Lxg2;->a(Ljava/util/List;Lzx2;)Ljava/util/AbstractList;

    .line 297
    .line 298
    .line 299
    move-result-object v9

    .line 300
    invoke-virtual {v2, v4}, Lqx1;->get(I)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    move-result-object v10

    .line 304
    check-cast v10, Lwi2;

    .line 305
    .line 306
    iget-object v10, v10, Lwi2;->j:Lk42;

    .line 307
    .line 308
    invoke-virtual {v2, v4}, Lhw1;->n(I)Ldw1;

    .line 309
    .line 310
    .line 311
    move-result-object v2

    .line 312
    const/high16 v11, -0x80000000

    .line 313
    .line 314
    move v12, v11

    .line 315
    const v13, 0x7fffffff

    .line 316
    .line 317
    .line 318
    const v15, 0x7fffffff

    .line 319
    .line 320
    .line 321
    :goto_5
    invoke-virtual {v2}, Ldw1;->hasNext()Z

    .line 322
    .line 323
    .line 324
    move-result v16

    .line 325
    if-eqz v16, :cond_d

    .line 326
    .line 327
    invoke-virtual {v2}, Ldw1;->next()Ljava/lang/Object;

    .line 328
    .line 329
    .line 330
    move-result-object v16

    .line 331
    move/from16 p1, v3

    .line 332
    .line 333
    move-object/from16 v3, v16

    .line 334
    .line 335
    check-cast v3, Lwi2;

    .line 336
    .line 337
    iget-object v3, v3, Lwi2;->j:Lk42;

    .line 338
    .line 339
    move/from16 v16, v4

    .line 340
    .line 341
    iget v4, v10, Lk42;->c:I

    .line 342
    .line 343
    move/from16 v17, v8

    .line 344
    .line 345
    iget v8, v10, Lk42;->m:F

    .line 346
    .line 347
    neg-int v4, v4

    .line 348
    iget v14, v10, Lk42;->j:I

    .line 349
    .line 350
    neg-int v14, v14

    .line 351
    float-to-double v7, v8

    .line 352
    invoke-static {v7, v8}, Ljava/lang/Math;->toRadians(D)D

    .line 353
    .line 354
    .line 355
    move-result-wide v19

    .line 356
    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->sin(D)D

    .line 357
    .line 358
    .line 359
    move-result-wide v19

    .line 360
    invoke-static {v7, v8}, Ljava/lang/Math;->toRadians(D)D

    .line 361
    .line 362
    .line 363
    move-result-wide v7

    .line 364
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    .line 365
    .line 366
    .line 367
    move-result-wide v7

    .line 368
    move-object/from16 v21, v0

    .line 369
    .line 370
    move-object/from16 v22, v2

    .line 371
    .line 372
    const/4 v0, 0x4

    .line 373
    new-array v2, v0, [Landroid/graphics/Point;

    .line 374
    .line 375
    new-instance v0, Landroid/graphics/Point;

    .line 376
    .line 377
    move-object/from16 v23, v2

    .line 378
    .line 379
    iget v2, v3, Lk42;->c:I

    .line 380
    .line 381
    move/from16 v24, v5

    .line 382
    .line 383
    iget v5, v3, Lk42;->l:I

    .line 384
    .line 385
    move/from16 v25, v5

    .line 386
    .line 387
    iget v5, v3, Lk42;->k:I

    .line 388
    .line 389
    iget v3, v3, Lk42;->j:I

    .line 390
    .line 391
    invoke-direct {v0, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    .line 392
    .line 393
    .line 394
    aput-object v0, v23, v16

    .line 395
    .line 396
    invoke-virtual {v0, v4, v14}, Landroid/graphics/Point;->offset(II)V

    .line 397
    .line 398
    .line 399
    aget-object v0, v23, v16

    .line 400
    .line 401
    iget v2, v0, Landroid/graphics/Point;->x:I

    .line 402
    .line 403
    int-to-double v3, v2

    .line 404
    mul-double/2addr v3, v7

    .line 405
    iget v14, v0, Landroid/graphics/Point;->y:I

    .line 406
    .line 407
    move-wide/from16 v26, v3

    .line 408
    .line 409
    int-to-double v3, v14

    .line 410
    mul-double v28, v3, v19

    .line 411
    .line 412
    neg-int v2, v2

    .line 413
    move-wide/from16 v30, v3

    .line 414
    .line 415
    int-to-double v2, v2

    .line 416
    mul-double v2, v2, v19

    .line 417
    .line 418
    mul-double v7, v7, v30

    .line 419
    .line 420
    move-wide/from16 v19, v2

    .line 421
    .line 422
    add-double v2, v26, v28

    .line 423
    .line 424
    double-to-int v2, v2

    .line 425
    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 426
    .line 427
    add-double v3, v19, v7

    .line 428
    .line 429
    double-to-int v3, v3

    .line 430
    iput v3, v0, Landroid/graphics/Point;->y:I

    .line 431
    .line 432
    new-instance v0, Landroid/graphics/Point;

    .line 433
    .line 434
    add-int/2addr v5, v2

    .line 435
    invoke-direct {v0, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    .line 436
    .line 437
    .line 438
    aput-object v0, v23, p1

    .line 439
    .line 440
    new-instance v0, Landroid/graphics/Point;

    .line 441
    .line 442
    add-int v3, v3, v25

    .line 443
    .line 444
    invoke-direct {v0, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    .line 445
    .line 446
    .line 447
    aput-object v0, v23, v17

    .line 448
    .line 449
    new-instance v0, Landroid/graphics/Point;

    .line 450
    .line 451
    invoke-direct {v0, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    .line 452
    .line 453
    .line 454
    aput-object v0, v23, p0

    .line 455
    .line 456
    move/from16 v0, v16

    .line 457
    .line 458
    :goto_6
    const/4 v2, 0x4

    .line 459
    if-ge v0, v2, :cond_c

    .line 460
    .line 461
    aget-object v2, v23, v0

    .line 462
    .line 463
    iget v3, v2, Landroid/graphics/Point;->x:I

    .line 464
    .line 465
    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    .line 466
    .line 467
    .line 468
    move-result v13

    .line 469
    iget v3, v2, Landroid/graphics/Point;->x:I

    .line 470
    .line 471
    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    .line 472
    .line 473
    .line 474
    move-result v11

    .line 475
    iget v3, v2, Landroid/graphics/Point;->y:I

    .line 476
    .line 477
    invoke-static {v15, v3}, Ljava/lang/Math;->min(II)I

    .line 478
    .line 479
    .line 480
    move-result v15

    .line 481
    iget v2, v2, Landroid/graphics/Point;->y:I

    .line 482
    .line 483
    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    .line 484
    .line 485
    .line 486
    move-result v12

    .line 487
    add-int/lit8 v0, v0, 0x1

    .line 488
    .line 489
    goto :goto_6

    .line 490
    :cond_c
    move/from16 v3, p1

    .line 491
    .line 492
    move v7, v2

    .line 493
    move/from16 v4, v16

    .line 494
    .line 495
    move/from16 v8, v17

    .line 496
    .line 497
    move-object/from16 v0, v21

    .line 498
    .line 499
    move-object/from16 v2, v22

    .line 500
    .line 501
    move/from16 v5, v24

    .line 502
    .line 503
    goto/16 :goto_5

    .line 504
    .line 505
    :cond_d
    move-object/from16 v21, v0

    .line 506
    .line 507
    move/from16 p1, v3

    .line 508
    .line 509
    move/from16 v16, v4

    .line 510
    .line 511
    move/from16 v24, v5

    .line 512
    .line 513
    move/from16 v17, v8

    .line 514
    .line 515
    iget v0, v10, Lk42;->c:I

    .line 516
    .line 517
    iget v2, v10, Lk42;->m:F

    .line 518
    .line 519
    iget v3, v10, Lk42;->j:I

    .line 520
    .line 521
    float-to-double v4, v2

    .line 522
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    .line 523
    .line 524
    .line 525
    move-result-wide v7

    .line 526
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    .line 527
    .line 528
    .line 529
    move-result-wide v7

    .line 530
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    .line 531
    .line 532
    .line 533
    move-result-wide v4

    .line 534
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    .line 535
    .line 536
    .line 537
    move-result-wide v4

    .line 538
    new-instance v2, Landroid/graphics/Point;

    .line 539
    .line 540
    invoke-direct {v2, v13, v15}, Landroid/graphics/Point;-><init>(II)V

    .line 541
    .line 542
    .line 543
    new-instance v10, Landroid/graphics/Point;

    .line 544
    .line 545
    invoke-direct {v10, v11, v15}, Landroid/graphics/Point;-><init>(II)V

    .line 546
    .line 547
    .line 548
    new-instance v14, Landroid/graphics/Point;

    .line 549
    .line 550
    invoke-direct {v14, v11, v12}, Landroid/graphics/Point;-><init>(II)V

    .line 551
    .line 552
    .line 553
    new-instance v11, Landroid/graphics/Point;

    .line 554
    .line 555
    invoke-direct {v11, v13, v12}, Landroid/graphics/Point;-><init>(II)V

    .line 556
    .line 557
    .line 558
    filled-new-array {v2, v10, v14, v11}, [Landroid/graphics/Point;

    .line 559
    .line 560
    .line 561
    move-result-object v2

    .line 562
    move/from16 v10, v16

    .line 563
    .line 564
    :goto_7
    const/4 v11, 0x4

    .line 565
    if-ge v10, v11, :cond_e

    .line 566
    .line 567
    aget-object v12, v2, v10

    .line 568
    .line 569
    iget v13, v12, Landroid/graphics/Point;->x:I

    .line 570
    .line 571
    int-to-double v13, v13

    .line 572
    mul-double v18, v13, v4

    .line 573
    .line 574
    iget v15, v12, Landroid/graphics/Point;->y:I

    .line 575
    .line 576
    move-object/from16 v22, v12

    .line 577
    .line 578
    int-to-double v11, v15

    .line 579
    mul-double v25, v11, v7

    .line 580
    .line 581
    mul-double/2addr v13, v7

    .line 582
    mul-double/2addr v11, v4

    .line 583
    move-wide/from16 v27, v4

    .line 584
    .line 585
    sub-double v4, v18, v25

    .line 586
    .line 587
    double-to-int v4, v4

    .line 588
    move-object/from16 v5, v22

    .line 589
    .line 590
    iput v4, v5, Landroid/graphics/Point;->x:I

    .line 591
    .line 592
    add-double/2addr v13, v11

    .line 593
    double-to-int v4, v13

    .line 594
    iput v4, v5, Landroid/graphics/Point;->y:I

    .line 595
    .line 596
    invoke-virtual {v5, v0, v3}, Landroid/graphics/Point;->offset(II)V

    .line 597
    .line 598
    .line 599
    add-int/lit8 v10, v10, 0x1

    .line 600
    .line 601
    move-wide/from16 v4, v27

    .line 602
    .line 603
    goto :goto_7

    .line 604
    :cond_e
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 605
    .line 606
    .line 607
    move-result-object v0

    .line 608
    new-instance v2, Lfx0;

    .line 609
    .line 610
    new-instance v3, Luf0;

    .line 611
    .line 612
    const/16 v4, 0x14

    .line 613
    .line 614
    invoke-direct {v3, v4}, Luf0;-><init>(I)V

    .line 615
    .line 616
    .line 617
    invoke-static {v9, v3}, Lxg2;->a(Ljava/util/List;Lzx2;)Ljava/util/AbstractList;

    .line 618
    .line 619
    .line 620
    move-result-object v3

    .line 621
    invoke-static {v3}, Ltj2;->a(Ljava/util/AbstractList;)Ljava/lang/String;

    .line 622
    .line 623
    .line 624
    move-result-object v3

    .line 625
    invoke-static {v0}, Lzf2;->a(Ljava/util/List;)Landroid/graphics/Rect;

    .line 626
    .line 627
    .line 628
    move-result-object v4

    .line 629
    new-instance v5, Ljava/util/HashMap;

    .line 630
    .line 631
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 632
    .line 633
    .line 634
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 635
    .line 636
    .line 637
    move-result-object v7

    .line 638
    :goto_8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 639
    .line 640
    .line 641
    move-result v8

    .line 642
    if-eqz v8, :cond_10

    .line 643
    .line 644
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 645
    .line 646
    .line 647
    move-result-object v8

    .line 648
    check-cast v8, Lex0;

    .line 649
    .line 650
    iget-object v8, v8, Lc5;->b:Ljava/lang/Object;

    .line 651
    .line 652
    check-cast v8, Ljava/lang/String;

    .line 653
    .line 654
    invoke-virtual {v5, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 655
    .line 656
    .line 657
    move-result v9

    .line 658
    if-eqz v9, :cond_f

    .line 659
    .line 660
    invoke-virtual {v5, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    .line 662
    .line 663
    move-result-object v9

    .line 664
    check-cast v9, Ljava/lang/Integer;

    .line 665
    .line 666
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 667
    .line 668
    .line 669
    move-result v9

    .line 670
    goto :goto_9

    .line 671
    :cond_f
    move/from16 v9, v16

    .line 672
    .line 673
    :goto_9
    add-int/lit8 v9, v9, 0x1

    .line 674
    .line 675
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 676
    .line 677
    .line 678
    move-result-object v9

    .line 679
    invoke-virtual {v5, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 680
    .line 681
    .line 682
    goto :goto_8

    .line 683
    :cond_10
    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 684
    .line 685
    .line 686
    move-result-object v5

    .line 687
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    .line 688
    .line 689
    .line 690
    move-result v7

    .line 691
    if-eqz v7, :cond_11

    .line 692
    .line 693
    goto :goto_a

    .line 694
    :cond_11
    sget-object v7, Lyv1;->a:Lw21;

    .line 695
    .line 696
    invoke-static {v5, v7}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 697
    .line 698
    .line 699
    move-result-object v5

    .line 700
    check-cast v5, Ljava/util/Map$Entry;

    .line 701
    .line 702
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 703
    .line 704
    .line 705
    move-result-object v5

    .line 706
    check-cast v5, Ljava/lang/String;

    .line 707
    .line 708
    invoke-static {v5}, Lmm2;->b(Ljava/lang/String;)Z

    .line 709
    .line 710
    .line 711
    move-result v7

    .line 712
    if-nez v7, :cond_12

    .line 713
    .line 714
    goto :goto_b

    .line 715
    :cond_12
    :goto_a
    const-string v5, "und"

    .line 716
    .line 717
    :goto_b
    invoke-direct {v2, v3, v4, v0, v5}, Lc5;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;)V

    .line 718
    .line 719
    .line 720
    add-int/lit8 v0, v6, 0x1

    .line 721
    .line 722
    array-length v3, v1

    .line 723
    if-ge v3, v0, :cond_15

    .line 724
    .line 725
    shr-int/lit8 v4, v3, 0x1

    .line 726
    .line 727
    add-int/2addr v3, v4

    .line 728
    add-int/lit8 v3, v3, 0x1

    .line 729
    .line 730
    if-ge v3, v0, :cond_13

    .line 731
    .line 732
    invoke-static {v6}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 733
    .line 734
    .line 735
    move-result v3

    .line 736
    add-int/2addr v3, v3

    .line 737
    :cond_13
    if-gez v3, :cond_14

    .line 738
    .line 739
    const v14, 0x7fffffff

    .line 740
    .line 741
    .line 742
    goto :goto_c

    .line 743
    :cond_14
    move v14, v3

    .line 744
    :goto_c
    invoke-static {v1, v14}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 745
    .line 746
    .line 747
    move-result-object v1

    .line 748
    :cond_15
    aput-object v2, v1, v6

    .line 749
    .line 750
    add-int/lit8 v5, v24, 0x1

    .line 751
    .line 752
    move/from16 v2, p0

    .line 753
    .line 754
    move/from16 v3, p1

    .line 755
    .line 756
    move v6, v0

    .line 757
    move/from16 v4, v16

    .line 758
    .line 759
    move/from16 v8, v17

    .line 760
    .line 761
    move-object/from16 v0, v21

    .line 762
    .line 763
    const/4 v7, 0x4

    .line 764
    goto/16 :goto_2

    .line 765
    .line 766
    :cond_16
    invoke-static {v6, v1}, Lhw1;->m(I[Ljava/lang/Object;)Lqx1;

    .line 767
    .line 768
    .line 769
    move-result-object v0

    .line 770
    new-instance v1, Lgx0;

    .line 771
    .line 772
    new-instance v2, Lbh;

    .line 773
    .line 774
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 775
    .line 776
    .line 777
    invoke-static {v0, v2}, Lxg2;->a(Ljava/util/List;Lzx2;)Ljava/util/AbstractList;

    .line 778
    .line 779
    .line 780
    move-result-object v2

    .line 781
    invoke-static {v2}, Ltj2;->a(Ljava/util/AbstractList;)Ljava/lang/String;

    .line 782
    .line 783
    .line 784
    move-result-object v2

    .line 785
    invoke-direct {v1, v2, v0}, Lgx0;-><init>(Ljava/lang/String;Lqx1;)V

    .line 786
    .line 787
    .line 788
    return-object v1

    .line 789
    :catch_0
    move-exception v0

    .line 790
    new-instance v1, Lpf0;

    .line 791
    .line 792
    const-string v2, "Failed to run legacy text recognizer."

    .line 793
    .line 794
    invoke-direct {v1, v2, v0}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 795
    .line 796
    .line 797
    throw v1

    .line 798
    :cond_17
    new-instance v0, Lpf0;

    .line 799
    .line 800
    const-string v1, "Waiting for the text recognition module to be downloaded. Please wait."

    .line 801
    .line 802
    const/16 v2, 0xe

    .line 803
    .line 804
    invoke-direct {v0, v1, v2}, Lpf0;-><init>(Ljava/lang/String;I)V

    .line 805
    .line 806
    .line 807
    throw v0
.end method

.method public e()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lb8;->j:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lb8;->m:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Ltw0;

    .line 9
    .line 10
    new-instance v1, Lx2;

    .line 11
    .line 12
    const/4 v2, 0x2

    .line 13
    invoke-direct {v1, p0, v2}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 17
    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lb8;->j:Z

    .line 21
    .line 22
    return-void
.end method

.method public f(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lb8;->k:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lb8;->j:Z

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-object p0, p0, Lb8;->l:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Ljava/util/ArrayDeque;

    .line 11
    .line 12
    new-instance v1, Lbz2;

    .line 13
    .line 14
    invoke-direct {v1, p1, p2}, Lbz2;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    monitor-exit v0

    .line 21
    return-void

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v1, 0x1

    .line 25
    iput-boolean v1, p0, Lb8;->j:Z

    .line 26
    .line 27
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    invoke-virtual {p0, p1, p2}, Lb8;->g(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    throw p0
.end method

.method public g(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .locals 3

    .line 1
    new-instance v0, Ll2;

    .line 2
    .line 3
    const/16 v1, 0x17

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, p0, p1, v1, v2}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 7
    .line 8
    .line 9
    :try_start_0
    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :catch_0
    invoke-virtual {p0}, Lb8;->a()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public n(II)Lbz0;
    .locals 4

    .line 1
    iget-object v0, p0, Lb8;->m:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/util/SparseArray;

    .line 4
    .line 5
    iget-object v1, p0, Lb8;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ldv;

    .line 8
    .line 9
    const/4 v2, 0x3

    .line 10
    if-eq p2, v2, :cond_0

    .line 11
    .line 12
    const/4 v3, 0x5

    .line 13
    if-eq p2, v3, :cond_0

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    iput-boolean v3, p0, Lb8;->j:Z

    .line 17
    .line 18
    :cond_0
    if-eq p2, v2, :cond_1

    .line 19
    .line 20
    invoke-interface {v1, p1, p2}, Ldv;->n(II)Lbz0;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :cond_1
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v2, Lov0;

    .line 30
    .line 31
    if-eqz v2, :cond_2

    .line 32
    .line 33
    return-object v2

    .line 34
    :cond_2
    new-instance v2, Lov0;

    .line 35
    .line 36
    invoke-interface {v1, p1, p2}, Ldv;->n(II)Lbz0;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    iget-object p0, p0, Lb8;->l:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast p0, Lmv0;

    .line 43
    .line 44
    invoke-direct {v2, p2, p0}, Lov0;-><init>(Lbz0;Lmv0;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    return-object v2
.end method

.method public s(Lwr0;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lb8;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ldv;

    .line 4
    .line 5
    invoke-interface {p0, p1}, Ldv;->s(Lwr0;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public zzb()V
    .locals 6

    .line 1
    iget-object v0, p0, Lb8;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/content/Context;

    .line 4
    .line 5
    iget-object v1, p0, Lb8;->m:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lk92;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    :try_start_0
    sget-object v1, Lmr;->b:Luf0;

    .line 13
    .line 14
    const-string v2, "com.google.android.gms.vision.dynamite"

    .line 15
    .line 16
    invoke-static {v0, v1, v2}, Lmr;->c(Landroid/content/Context;Llr;Ljava/lang/String;)Lmr;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "com.google.android.gms.vision.text.ChimeraNativeTextRecognizerCreator"

    .line 21
    .line 22
    invoke-virtual {v1, v2}, Lmr;->b(Ljava/lang/String;)Landroid/os/IBinder;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    sget v2, Lfe2;->j:I

    .line 27
    .line 28
    const-string v2, "com.google.android.gms.vision.text.internal.client.INativeTextRecognizerCreator"

    .line 29
    .line 30
    const/4 v3, 0x1

    .line 31
    if-nez v1, :cond_1

    .line 32
    .line 33
    const/4 v1, 0x0

    .line 34
    goto :goto_0

    .line 35
    :cond_1
    invoke-interface {v1, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    instance-of v5, v4, Lrg2;

    .line 40
    .line 41
    if-eqz v5, :cond_2

    .line 42
    .line 43
    move-object v1, v4

    .line 44
    check-cast v1, Lrg2;

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_2
    new-instance v4, Lvb2;

    .line 48
    .line 49
    invoke-direct {v4, v1, v2, v3}, Ll61;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 50
    .line 51
    .line 52
    move-object v1, v4

    .line 53
    :goto_0
    new-instance v2, Lzh0;

    .line 54
    .line 55
    invoke-direct {v2, v0}, Lzh0;-><init>(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    iget-object v4, p0, Lb8;->l:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v4, Lbq2;

    .line 61
    .line 62
    check-cast v1, Lvb2;

    .line 63
    .line 64
    invoke-virtual {v1, v2, v4}, Lvb2;->P(Lzh0;Lbq2;)Lk92;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    iput-object v1, p0, Lb8;->m:Ljava/lang/Object;

    .line 69
    .line 70
    if-nez v1, :cond_3

    .line 71
    .line 72
    iget-boolean v1, p0, Lb8;->j:Z

    .line 73
    .line 74
    if-nez v1, :cond_3

    .line 75
    .line 76
    const-string v1, "LegacyTextDelegate"

    .line 77
    .line 78
    const-string v2, "Request OCR optional module download."

    .line 79
    .line 80
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    .line 82
    .line 83
    invoke-static {v0}, Lsi0;->a(Landroid/content/Context;)V

    .line 84
    .line 85
    .line 86
    iput-boolean v3, p0, Lb8;->j:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljr; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    .line 88
    :cond_3
    :goto_1
    return-void

    .line 89
    :catch_0
    move-exception p0

    .line 90
    new-instance v0, Lpf0;

    .line 91
    .line 92
    const-string v1, "Failed to load deprecated vision dynamite module."

    .line 93
    .line 94
    invoke-direct {v0, v1, p0}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 95
    .line 96
    .line 97
    throw v0

    .line 98
    :catch_1
    move-exception p0

    .line 99
    new-instance v0, Lpf0;

    .line 100
    .line 101
    const-string v1, "Failed to create legacy text recognizer."

    .line 102
    .line 103
    invoke-direct {v0, v1, p0}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 104
    .line 105
    .line 106
    throw v0
.end method
