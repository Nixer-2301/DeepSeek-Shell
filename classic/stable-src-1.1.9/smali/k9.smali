.class public final Lk9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lnv0;
.implements Ltr0;
.implements Lev;
.implements Ln13;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    iput p1, p0, Lk9;->c:I

    sparse-switch p1, :sswitch_data_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    .line 225
    :sswitch_0
    new-instance p1, Ltm2;

    invoke-direct {p1}, Ltm2;-><init>()V

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 228
    new-instance v0, Lwz;

    .line 229
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    .line 230
    iput v1, v0, Lwz;->c:I

    .line 231
    iput v1, v0, Lwz;->d:I

    .line 232
    iput-object v0, p0, Lk9;->j:Ljava/lang/Object;

    .line 233
    new-instance v0, Lk61;

    .line 234
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 235
    iput-object v0, p0, Lk9;->k:Ljava/lang/Object;

    .line 236
    new-instance v1, Luz;

    invoke-direct {v1, v0}, Luz;-><init>(Lk61;)V

    iput-object v1, p0, Lk9;->l:Ljava/lang/Object;

    .line 237
    iput-object p1, p0, Lk9;->m:Ljava/lang/Object;

    return-void

    .line 238
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    new-instance p1, Lij0;

    invoke-direct {p1}, Lij0;-><init>()V

    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    .line 240
    new-instance p1, Lij0;

    invoke-direct {p1}, Lij0;-><init>()V

    iput-object p1, p0, Lk9;->k:Ljava/lang/Object;

    .line 241
    new-instance p1, Lzj0;

    invoke-direct {p1}, Lzj0;-><init>()V

    iput-object p1, p0, Lk9;->l:Ljava/lang/Object;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_1
        0xe -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 220
    iput p1, p0, Lk9;->c:I

    iput-object p2, p0, Lk9;->j:Ljava/lang/Object;

    iput-object p3, p0, Lk9;->k:Ljava/lang/Object;

    iput-object p4, p0, Lk9;->l:Ljava/lang/Object;

    iput-object p5, p0, Lk9;->m:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, Lk9;->c:I

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    iput-object p1, p0, Lk9;->k:Ljava/lang/Object;

    .line 249
    iput-object p2, p0, Lk9;->j:Ljava/lang/Object;

    .line 250
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lk9;->l:Ljava/lang/Object;

    .line 251
    new-instance p1, Lvs0;

    const/4 p2, 0x0

    .line 252
    invoke-direct {p1, p2}, Lvs0;-><init>(I)V

    .line 253
    iput-object p1, p0, Lk9;->m:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Typeface;Lhf0;)V
    .locals 7

    .line 1
    const/4 v0, 0x6

    .line 2
    iput v0, p0, Lk9;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lk9;->m:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lk9;->j:Ljava/lang/Object;

    .line 10
    .line 11
    new-instance p1, Lkf0;

    .line 12
    .line 13
    const/16 v1, 0x400

    .line 14
    .line 15
    invoke-direct {p1, v1}, Lkf0;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Lk9;->l:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-virtual {p2, v0}, Lvw0;->a(I)I

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    const/4 v1, 0x0

    .line 25
    if-eqz p1, :cond_0

    .line 26
    .line 27
    iget v2, p2, Lvw0;->a:I

    .line 28
    .line 29
    add-int/2addr p1, v2

    .line 30
    iget-object v2, p2, Lvw0;->d:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v2, Ljava/nio/ByteBuffer;

    .line 33
    .line 34
    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    add-int/2addr v2, p1

    .line 39
    iget-object p1, p2, Lvw0;->d:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p1, Ljava/nio/ByteBuffer;

    .line 42
    .line 43
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    goto :goto_0

    .line 48
    :cond_0
    move p1, v1

    .line 49
    :goto_0
    mul-int/lit8 p1, p1, 0x2

    .line 50
    .line 51
    new-array p1, p1, [C

    .line 52
    .line 53
    iput-object p1, p0, Lk9;->k:Ljava/lang/Object;

    .line 54
    .line 55
    invoke-virtual {p2, v0}, Lvw0;->a(I)I

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    if-eqz p1, :cond_1

    .line 60
    .line 61
    iget v0, p2, Lvw0;->a:I

    .line 62
    .line 63
    add-int/2addr p1, v0

    .line 64
    iget-object v0, p2, Lvw0;->d:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v0, Ljava/nio/ByteBuffer;

    .line 67
    .line 68
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    add-int/2addr v0, p1

    .line 73
    iget-object p1, p2, Lvw0;->d:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast p1, Ljava/nio/ByteBuffer;

    .line 76
    .line 77
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 78
    .line 79
    .line 80
    move-result p1

    .line 81
    goto :goto_1

    .line 82
    :cond_1
    move p1, v1

    .line 83
    :goto_1
    move p2, v1

    .line 84
    :goto_2
    if-ge p2, p1, :cond_7

    .line 85
    .line 86
    new-instance v0, Lls;

    .line 87
    .line 88
    invoke-direct {v0, p0, p2}, Lls;-><init>(Lk9;I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Lls;->b()Lgf0;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    const/4 v3, 0x4

    .line 96
    invoke-virtual {v2, v3}, Lvw0;->a(I)I

    .line 97
    .line 98
    .line 99
    move-result v3

    .line 100
    if-eqz v3, :cond_2

    .line 101
    .line 102
    iget-object v4, v2, Lvw0;->d:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v4, Ljava/nio/ByteBuffer;

    .line 105
    .line 106
    iget v2, v2, Lvw0;->a:I

    .line 107
    .line 108
    add-int/2addr v3, v2

    .line 109
    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    goto :goto_3

    .line 114
    :cond_2
    move v2, v1

    .line 115
    :goto_3
    iget-object v3, p0, Lk9;->k:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast v3, [C

    .line 118
    .line 119
    mul-int/lit8 v4, p2, 0x2

    .line 120
    .line 121
    invoke-static {v2, v3, v4}, Ljava/lang/Character;->toChars(I[CI)I

    .line 122
    .line 123
    .line 124
    invoke-virtual {v0}, Lls;->b()Lgf0;

    .line 125
    .line 126
    .line 127
    move-result-object v2

    .line 128
    const/16 v3, 0x10

    .line 129
    .line 130
    invoke-virtual {v2, v3}, Lvw0;->a(I)I

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-eqz v4, :cond_3

    .line 135
    .line 136
    iget v5, v2, Lvw0;->a:I

    .line 137
    .line 138
    add-int/2addr v4, v5

    .line 139
    iget-object v5, v2, Lvw0;->d:Ljava/lang/Object;

    .line 140
    .line 141
    check-cast v5, Ljava/nio/ByteBuffer;

    .line 142
    .line 143
    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 144
    .line 145
    .line 146
    move-result v5

    .line 147
    add-int/2addr v5, v4

    .line 148
    iget-object v2, v2, Lvw0;->d:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast v2, Ljava/nio/ByteBuffer;

    .line 151
    .line 152
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 153
    .line 154
    .line 155
    move-result v2

    .line 156
    goto :goto_4

    .line 157
    :cond_3
    move v2, v1

    .line 158
    :goto_4
    const/4 v4, 0x1

    .line 159
    if-lez v2, :cond_4

    .line 160
    .line 161
    move v2, v4

    .line 162
    goto :goto_5

    .line 163
    :cond_4
    move v2, v1

    .line 164
    :goto_5
    if-eqz v2, :cond_6

    .line 165
    .line 166
    iget-object v2, p0, Lk9;->l:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v2, Lkf0;

    .line 169
    .line 170
    invoke-virtual {v0}, Lls;->b()Lgf0;

    .line 171
    .line 172
    .line 173
    move-result-object v5

    .line 174
    invoke-virtual {v5, v3}, Lvw0;->a(I)I

    .line 175
    .line 176
    .line 177
    move-result v3

    .line 178
    if-eqz v3, :cond_5

    .line 179
    .line 180
    iget v6, v5, Lvw0;->a:I

    .line 181
    .line 182
    add-int/2addr v3, v6

    .line 183
    iget-object v6, v5, Lvw0;->d:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v6, Ljava/nio/ByteBuffer;

    .line 186
    .line 187
    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 188
    .line 189
    .line 190
    move-result v6

    .line 191
    add-int/2addr v6, v3

    .line 192
    iget-object v3, v5, Lvw0;->d:Ljava/lang/Object;

    .line 193
    .line 194
    check-cast v3, Ljava/nio/ByteBuffer;

    .line 195
    .line 196
    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 197
    .line 198
    .line 199
    move-result v3

    .line 200
    goto :goto_6

    .line 201
    :cond_5
    move v3, v1

    .line 202
    :goto_6
    sub-int/2addr v3, v4

    .line 203
    invoke-virtual {v2, v0, v1, v3}, Lkf0;->a(Lls;II)V

    .line 204
    .line 205
    .line 206
    add-int/lit8 p2, p2, 0x1

    .line 207
    .line 208
    goto :goto_2

    .line 209
    :cond_6
    const-string p0, "invalid metadata codepoint length"

    .line 210
    .line 211
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    const/4 p0, 0x0

    .line 215
    throw p0

    .line 216
    :cond_7
    return-void
.end method

.method public constructor <init>(Landroid/media/AudioTrack;Ly31;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lk9;->c:I

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 267
    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    .line 268
    iput-object p2, p0, Lk9;->k:Ljava/lang/Object;

    const/4 p2, 0x0

    .line 269
    invoke-static {p2}, Lb11;->n(Lqc0;)Landroid/os/Handler;

    move-result-object p2

    .line 270
    iput-object p2, p0, Lk9;->l:Ljava/lang/Object;

    .line 271
    new-instance v0, Lt9;

    invoke-direct {v0, p0}, Lt9;-><init>(Lk9;)V

    iput-object v0, p0, Lk9;->m:Ljava/lang/Object;

    .line 272
    invoke-virtual {p1, v0, p2}, Landroid/media/AudioTrack;->addOnRoutingChangedListener(Landroid/media/AudioRouting$OnRoutingChangedListener;Landroid/os/Handler;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lk9;->c:I

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 243
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    .line 244
    invoke-static {p2}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lk9;->k:Ljava/lang/Object;

    .line 245
    invoke-static {p3}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lk9;->l:Ljava/lang/Object;

    .line 246
    invoke-static {p4}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lk9;->m:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/security/PrivateKey;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Lk9;->c:I

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lat;

    .line 218
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput-object v0, p0, Lk9;->k:Ljava/lang/Object;

    iput-object v0, p0, Lk9;->l:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lk9;->m:Ljava/lang/Object;

    sget-object v0, Lke;->a:Ljava/util/HashSet;

    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Llw;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lk9;->c:I

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 255
    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 256
    iput-object p1, p0, Lk9;->k:Ljava/lang/Object;

    .line 257
    sget-object v0, Lzx0;->a:Lwx0;

    iput-object v0, p0, Lk9;->l:Ljava/lang/Object;

    .line 258
    iput-object p1, p0, Lk9;->m:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;Loz;)V
    .locals 3

    const/4 v0, 0x3

    iput v0, p0, Lk9;->c:I

    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 280
    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    .line 281
    iput-object p2, p0, Lk9;->l:Ljava/lang/Object;

    .line 282
    sget-object p1, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;

    .line 283
    const-class p1, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter p1

    .line 284
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->c:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p1

    const/4 p1, 0x0

    if-eqz v0, :cond_0

    .line 285
    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 286
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->c:Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    .line 287
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 288
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_0
    move-object v0, p1

    .line 289
    :goto_0
    iput-object v0, p0, Lk9;->k:Ljava/lang/Object;

    .line 290
    iget-object v0, p2, Loz;->h:[I

    array-length v0, v0

    new-array v0, v0, [Landroid/os/ParcelFileDescriptor;

    iput-object v0, p0, Lk9;->m:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 291
    :goto_1
    iget-object v1, p2, Loz;->h:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 292
    :try_start_3
    iget-object v2, p0, Lk9;->m:Ljava/lang/Object;

    check-cast v2, [Landroid/os/ParcelFileDescriptor;

    aget v1, v1, v0

    invoke-static {v1}, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    aput-object v1, v2, v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_0
    move-exception p0

    .line 293
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    throw p1

    :cond_1
    return-void

    :catchall_1
    move-exception p0

    .line 294
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method

.method public constructor <init>(Lrz0;I)V
    .locals 1

    const/16 p2, 0xb

    iput p2, p0, Lk9;->c:I

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk9;->m:Ljava/lang/Object;

    .line 274
    new-instance p1, Lag;

    const/4 p2, 0x5

    new-array v0, p2, [B

    .line 275
    invoke-direct {p1, v0, p2}, Lag;-><init>([BI)V

    .line 276
    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    .line 277
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lk9;->k:Ljava/lang/Object;

    .line 278
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lk9;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lxl;Lam;Lqj0;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Lk9;->c:I

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    .line 223
    iput-object p2, p0, Lk9;->k:Ljava/lang/Object;

    .line 224
    iput-object p3, p0, Lk9;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lzn0;Lvg0;Lvg0;Lvg0;)V
    .locals 1

    const/4 v0, 0x7

    iput v0, p0, Lk9;->c:I

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 260
    invoke-static {p1}, Lv40;->j(Ljava/util/Collection;)Lv40;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lv40;->j:Ls40;

    .line 261
    sget-object p1, Lzn0;->m:Lzn0;

    .line 262
    :goto_0
    iput-object p1, p0, Lk9;->j:Ljava/lang/Object;

    .line 263
    iput-object p2, p0, Lk9;->k:Ljava/lang/Object;

    .line 264
    iput-object p3, p0, Lk9;->l:Ljava/lang/Object;

    .line 265
    iput-object p4, p0, Lk9;->m:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Lrx0;)Lorg/webrtc/JavaI420Buffer;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    iget-object v1, v0, Lk9;->m:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ltm2;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v2}, Lrx0;->e()V

    .line 13
    .line 14
    .line 15
    iget v3, v2, Lrx0;->a:I

    .line 16
    .line 17
    iget v4, v2, Lrx0;->b:I

    .line 18
    .line 19
    add-int/lit8 v1, v3, 0x7

    .line 20
    .line 21
    div-int/lit8 v1, v1, 0x8

    .line 22
    .line 23
    mul-int/lit8 v9, v1, 0x8

    .line 24
    .line 25
    add-int/lit8 v1, v4, 0x1

    .line 26
    .line 27
    div-int/lit8 v10, v1, 0x2

    .line 28
    .line 29
    add-int v15, v4, v10

    .line 30
    .line 31
    mul-int v1, v9, v15

    .line 32
    .line 33
    invoke-static {v1}, Lorg/webrtc/JniCommon;->nativeAllocateByteBuffer(I)Ljava/nio/ByteBuffer;

    .line 34
    .line 35
    .line 36
    move-result-object v22

    .line 37
    div-int/lit8 v14, v9, 0x4

    .line 38
    .line 39
    move v5, v4

    .line 40
    move v4, v3

    .line 41
    new-instance v3, Landroid/graphics/Matrix;

    .line 42
    .line 43
    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 44
    .line 45
    .line 46
    const/high16 v1, 0x3f000000    # 0.5f

    .line 47
    .line 48
    invoke-virtual {v3, v1, v1}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 49
    .line 50
    .line 51
    const/high16 v1, -0x40800000    # -1.0f

    .line 52
    .line 53
    const/high16 v6, 0x3f800000    # 1.0f

    .line 54
    .line 55
    invoke-virtual {v3, v6, v1}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 56
    .line 57
    .line 58
    const/high16 v1, -0x41000000    # -0.5f

    .line 59
    .line 60
    invoke-virtual {v3, v1, v1}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 61
    .line 62
    .line 63
    iget-object v1, v0, Lk9;->j:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v1, Lwz;

    .line 66
    .line 67
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    const/16 v23, 0x0

    .line 71
    .line 72
    if-lez v14, :cond_6

    .line 73
    .line 74
    if-lez v15, :cond_6

    .line 75
    .line 76
    iget v7, v1, Lwz;->c:I

    .line 77
    .line 78
    const/4 v8, 0x1

    .line 79
    const v11, 0x8d40

    .line 80
    .line 81
    .line 82
    const/4 v12, 0x0

    .line 83
    if-ne v14, v7, :cond_0

    .line 84
    .line 85
    iget v7, v1, Lwz;->d:I

    .line 86
    .line 87
    if-ne v15, v7, :cond_0

    .line 88
    .line 89
    move/from16 v21, v5

    .line 90
    .line 91
    move v7, v11

    .line 92
    move v5, v12

    .line 93
    goto :goto_0

    .line 94
    :cond_0
    iput v14, v1, Lwz;->c:I

    .line 95
    .line 96
    iput v15, v1, Lwz;->d:I

    .line 97
    .line 98
    iget v7, v1, Lwz;->b:I

    .line 99
    .line 100
    const/16 v13, 0xde1

    .line 101
    .line 102
    if-nez v7, :cond_1

    .line 103
    .line 104
    invoke-static {v13}, Ll12;->b(I)I

    .line 105
    .line 106
    .line 107
    move-result v7

    .line 108
    iput v7, v1, Lwz;->b:I

    .line 109
    .line 110
    :cond_1
    iget v7, v1, Lwz;->a:I

    .line 111
    .line 112
    if-nez v7, :cond_2

    .line 113
    .line 114
    new-array v7, v8, [I

    .line 115
    .line 116
    invoke-static {v8, v7, v12}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 117
    .line 118
    .line 119
    aget v7, v7, v12

    .line 120
    .line 121
    iput v7, v1, Lwz;->a:I

    .line 122
    .line 123
    :cond_2
    const v7, 0x84c0

    .line 124
    .line 125
    .line 126
    invoke-static {v7}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 127
    .line 128
    .line 129
    iget v7, v1, Lwz;->b:I

    .line 130
    .line 131
    invoke-static {v13, v7}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 132
    .line 133
    .line 134
    const/16 v18, 0x1401

    .line 135
    .line 136
    const/16 v19, 0x0

    .line 137
    .line 138
    move v7, v11

    .line 139
    const/16 v11, 0xde1

    .line 140
    .line 141
    move/from16 v16, v12

    .line 142
    .line 143
    const/4 v12, 0x0

    .line 144
    move/from16 v17, v13

    .line 145
    .line 146
    const/16 v13, 0x1908

    .line 147
    .line 148
    move/from16 v20, v16

    .line 149
    .line 150
    const/16 v16, 0x0

    .line 151
    .line 152
    move/from16 v21, v17

    .line 153
    .line 154
    const/16 v17, 0x1908

    .line 155
    .line 156
    move/from16 v8, v21

    .line 157
    .line 158
    move/from16 v21, v5

    .line 159
    .line 160
    move/from16 v5, v20

    .line 161
    .line 162
    invoke-static/range {v11 .. v19}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 163
    .line 164
    .line 165
    invoke-static {v8, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 166
    .line 167
    .line 168
    const-string v11, "GlTextureFrameBuffer setSize"

    .line 169
    .line 170
    invoke-static {v11}, Ll12;->a(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    iget v11, v1, Lwz;->a:I

    .line 174
    .line 175
    invoke-static {v7, v11}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 176
    .line 177
    .line 178
    const v11, 0x8ce0

    .line 179
    .line 180
    .line 181
    iget v12, v1, Lwz;->b:I

    .line 182
    .line 183
    invoke-static {v7, v11, v8, v12, v5}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 184
    .line 185
    .line 186
    invoke-static {v7}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    .line 187
    .line 188
    .line 189
    move-result v8

    .line 190
    const v11, 0x8cd5

    .line 191
    .line 192
    .line 193
    if-ne v8, v11, :cond_5

    .line 194
    .line 195
    invoke-static {v7, v5}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 196
    .line 197
    .line 198
    :goto_0
    iget v8, v1, Lwz;->a:I

    .line 199
    .line 200
    invoke-static {v7, v8}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 201
    .line 202
    .line 203
    const-string v8, "glBindFramebuffer"

    .line 204
    .line 205
    invoke-static {v8}, Ll12;->a(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    iget-object v8, v0, Lk9;->k:Ljava/lang/Object;

    .line 209
    .line 210
    move-object v11, v8

    .line 211
    check-cast v11, Lk61;

    .line 212
    .line 213
    sget-object v8, Lk61;->e:[F

    .line 214
    .line 215
    iput-object v8, v11, Lk61;->c:[F

    .line 216
    .line 217
    iput v6, v11, Lk61;->d:F

    .line 218
    .line 219
    iget-object v6, v0, Lk9;->l:Ljava/lang/Object;

    .line 220
    .line 221
    check-cast v6, Luz;

    .line 222
    .line 223
    move/from16 v16, v5

    .line 224
    .line 225
    const/4 v5, 0x0

    .line 226
    move-object v8, v1

    .line 227
    move-object v1, v6

    .line 228
    const/4 v6, 0x0

    .line 229
    move v12, v14

    .line 230
    move v14, v7

    .line 231
    move v7, v12

    .line 232
    move-object v12, v8

    .line 233
    move/from16 v15, v16

    .line 234
    .line 235
    move/from16 v8, v21

    .line 236
    .line 237
    const/4 v13, 0x1

    .line 238
    invoke-static/range {v1 .. v8}, Ltm2;->f(Luz;Lrx0;Landroid/graphics/Matrix;IIIII)V

    .line 239
    .line 240
    .line 241
    move v5, v8

    .line 242
    sget-object v1, Lk61;->f:[F

    .line 243
    .line 244
    iput-object v1, v11, Lk61;->c:[F

    .line 245
    .line 246
    const/high16 v1, 0x40000000    # 2.0f

    .line 247
    .line 248
    iput v1, v11, Lk61;->d:F

    .line 249
    .line 250
    iget-object v2, v0, Lk9;->l:Ljava/lang/Object;

    .line 251
    .line 252
    check-cast v2, Luz;

    .line 253
    .line 254
    div-int/lit8 v7, v7, 0x2

    .line 255
    .line 256
    move/from16 v21, v5

    .line 257
    .line 258
    const/4 v5, 0x0

    .line 259
    move v8, v10

    .line 260
    move/from16 v6, v21

    .line 261
    .line 262
    move v10, v1

    .line 263
    move-object v1, v2

    .line 264
    move-object/from16 v2, p1

    .line 265
    .line 266
    invoke-static/range {v1 .. v8}, Ltm2;->f(Luz;Lrx0;Landroid/graphics/Matrix;IIIII)V

    .line 267
    .line 268
    .line 269
    move v5, v6

    .line 270
    move v1, v7

    .line 271
    move v7, v8

    .line 272
    sget-object v2, Lk61;->g:[F

    .line 273
    .line 274
    iput-object v2, v11, Lk61;->c:[F

    .line 275
    .line 276
    iput v10, v11, Lk61;->d:F

    .line 277
    .line 278
    iget-object v0, v0, Lk9;->l:Ljava/lang/Object;

    .line 279
    .line 280
    check-cast v0, Luz;

    .line 281
    .line 282
    move v6, v1

    .line 283
    move-object v2, v3

    .line 284
    move v3, v4

    .line 285
    move v4, v1

    .line 286
    move-object/from16 v1, p1

    .line 287
    .line 288
    invoke-static/range {v0 .. v7}, Ltm2;->f(Luz;Lrx0;Landroid/graphics/Matrix;IIIII)V

    .line 289
    .line 290
    .line 291
    move v4, v3

    .line 292
    iget v0, v12, Lwz;->c:I

    .line 293
    .line 294
    iget v1, v12, Lwz;->d:I

    .line 295
    .line 296
    const/16 v20, 0x1908

    .line 297
    .line 298
    const/16 v21, 0x1401

    .line 299
    .line 300
    const/16 v16, 0x0

    .line 301
    .line 302
    const/16 v17, 0x0

    .line 303
    .line 304
    move/from16 v18, v0

    .line 305
    .line 306
    move/from16 v19, v1

    .line 307
    .line 308
    invoke-static/range {v16 .. v22}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 309
    .line 310
    .line 311
    move-object/from16 v0, v22

    .line 312
    .line 313
    const-string v1, "YuvConverter.convert"

    .line 314
    .line 315
    invoke-static {v1}, Ll12;->a(Ljava/lang/String;)V

    .line 316
    .line 317
    .line 318
    invoke-static {v14, v15}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 319
    .line 320
    .line 321
    mul-int v1, v9, v5

    .line 322
    .line 323
    div-int/lit8 v2, v9, 0x2

    .line 324
    .line 325
    add-int v3, v1, v2

    .line 326
    .line 327
    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 328
    .line 329
    .line 330
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 331
    .line 332
    .line 333
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 334
    .line 335
    .line 336
    move-result-object v6

    .line 337
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 338
    .line 339
    .line 340
    add-int/lit8 v10, v7, -0x1

    .line 341
    .line 342
    mul-int/2addr v10, v9

    .line 343
    add-int/2addr v10, v2

    .line 344
    add-int/2addr v1, v10

    .line 345
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 346
    .line 347
    .line 348
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 349
    .line 350
    .line 351
    move-result-object v1

    .line 352
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 353
    .line 354
    .line 355
    add-int/2addr v3, v10

    .line 356
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 357
    .line 358
    .line 359
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 360
    .line 361
    .line 362
    move-result-object v2

    .line 363
    invoke-virtual/range {p1 .. p1}, Lrx0;->a()V

    .line 364
    .line 365
    .line 366
    new-instance v11, Lz50;

    .line 367
    .line 368
    invoke-direct {v11, v0, v13}, Lz50;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 369
    .line 370
    .line 371
    if-eqz v6, :cond_4

    .line 372
    .line 373
    if-eqz v1, :cond_4

    .line 374
    .line 375
    if-eqz v2, :cond_4

    .line 376
    .line 377
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 378
    .line 379
    .line 380
    move-result v0

    .line 381
    if-eqz v0, :cond_3

    .line 382
    .line 383
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 384
    .line 385
    .line 386
    move-result v0

    .line 387
    if-eqz v0, :cond_3

    .line 388
    .line 389
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 390
    .line 391
    .line 392
    move-result v0

    .line 393
    if-eqz v0, :cond_3

    .line 394
    .line 395
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 396
    .line 397
    .line 398
    move-result-object v0

    .line 399
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 400
    .line 401
    .line 402
    move-result-object v1

    .line 403
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 404
    .line 405
    .line 406
    move-result-object v2

    .line 407
    add-int/lit8 v3, v4, 0x1

    .line 408
    .line 409
    div-int/lit8 v3, v3, 0x2

    .line 410
    .line 411
    invoke-static {v4, v5, v9, v0}, Lorg/webrtc/JavaI420Buffer;->e(IIILjava/nio/ByteBuffer;)V

    .line 412
    .line 413
    .line 414
    invoke-static {v3, v7, v9, v1}, Lorg/webrtc/JavaI420Buffer;->e(IIILjava/nio/ByteBuffer;)V

    .line 415
    .line 416
    .line 417
    invoke-static {v3, v7, v9, v2}, Lorg/webrtc/JavaI420Buffer;->e(IIILjava/nio/ByteBuffer;)V

    .line 418
    .line 419
    .line 420
    move v6, v9

    .line 421
    move-object v9, v2

    .line 422
    new-instance v2, Lorg/webrtc/JavaI420Buffer;

    .line 423
    .line 424
    move v8, v6

    .line 425
    move v10, v6

    .line 426
    move-object v7, v1

    .line 427
    move v3, v4

    .line 428
    move v4, v5

    .line 429
    move-object v5, v0

    .line 430
    invoke-direct/range {v2 .. v11}, Lorg/webrtc/JavaI420Buffer;-><init>(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)V

    .line 431
    .line 432
    .line 433
    return-object v2

    .line 434
    :cond_3
    const-string v0, "Data buffers must be direct byte buffers."

    .line 435
    .line 436
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 437
    .line 438
    .line 439
    return-object v23

    .line 440
    :cond_4
    const-string v0, "Data buffers cannot be null."

    .line 441
    .line 442
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 443
    .line 444
    .line 445
    return-object v23

    .line 446
    :cond_5
    const-string v0, "Framebuffer not complete, status: "

    .line 447
    .line 448
    invoke-static {v8, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v0

    .line 452
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 453
    .line 454
    .line 455
    return-object v23

    .line 456
    :cond_6
    move v7, v14

    .line 457
    const-string v0, "Invalid size: "

    .line 458
    .line 459
    const-string v1, "x"

    .line 460
    .line 461
    invoke-static {v0, v7, v15, v1}, Lj01;->l(Ljava/lang/String;IILjava/lang/String;)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v0

    .line 465
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 466
    .line 467
    .line 468
    return-object v23
.end method

.method public b(Lij0;)V
    .locals 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lk9;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Landroid/util/SparseArray;

    .line 8
    .line 9
    iget-object v3, v0, Lk9;->l:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Landroid/util/SparseIntArray;

    .line 12
    .line 13
    iget-object v4, v0, Lk9;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v4, Lag;

    .line 16
    .line 17
    iget-object v0, v0, Lk9;->m:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v0, Lrz0;

    .line 20
    .line 21
    iget-object v5, v0, Lrz0;->h:Landroid/util/SparseBooleanArray;

    .line 22
    .line 23
    iget-object v6, v0, Lrz0;->e:Luo;

    .line 24
    .line 25
    invoke-virtual {v1}, Lij0;->t()I

    .line 26
    .line 27
    .line 28
    move-result v7

    .line 29
    const/4 v8, 0x2

    .line 30
    if-eq v7, v8, :cond_0

    .line 31
    .line 32
    goto/16 :goto_e

    .line 33
    .line 34
    :cond_0
    iget-object v7, v0, Lrz0;->b:Ljava/util/List;

    .line 35
    .line 36
    const/4 v9, 0x0

    .line 37
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v7

    .line 41
    check-cast v7, Lby0;

    .line 42
    .line 43
    invoke-virtual {v1}, Lij0;->t()I

    .line 44
    .line 45
    .line 46
    move-result v10

    .line 47
    and-int/lit16 v10, v10, 0x80

    .line 48
    .line 49
    if-nez v10, :cond_1

    .line 50
    .line 51
    goto/16 :goto_e

    .line 52
    .line 53
    :cond_1
    const/4 v10, 0x1

    .line 54
    invoke-virtual {v1, v10}, Lij0;->G(I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1}, Lij0;->A()I

    .line 58
    .line 59
    .line 60
    move-result v11

    .line 61
    const/4 v12, 0x3

    .line 62
    invoke-virtual {v1, v12}, Lij0;->G(I)V

    .line 63
    .line 64
    .line 65
    iget-object v13, v4, Lag;->a:[B

    .line 66
    .line 67
    invoke-virtual {v1, v13, v9, v8}, Lij0;->j([BII)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v4, v9}, Lag;->m(I)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v4, v12}, Lag;->o(I)V

    .line 74
    .line 75
    .line 76
    const/16 v13, 0xd

    .line 77
    .line 78
    invoke-virtual {v4, v13}, Lag;->g(I)I

    .line 79
    .line 80
    .line 81
    move-result v14

    .line 82
    iput v14, v0, Lrz0;->q:I

    .line 83
    .line 84
    iget-object v14, v4, Lag;->a:[B

    .line 85
    .line 86
    invoke-virtual {v1, v14, v9, v8}, Lij0;->j([BII)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v4, v9}, Lag;->m(I)V

    .line 90
    .line 91
    .line 92
    const/4 v8, 0x4

    .line 93
    invoke-virtual {v4, v8}, Lag;->o(I)V

    .line 94
    .line 95
    .line 96
    const/16 v14, 0xc

    .line 97
    .line 98
    invoke-virtual {v4, v14}, Lag;->g(I)I

    .line 99
    .line 100
    .line 101
    move-result v15

    .line 102
    invoke-virtual {v1, v15}, Lij0;->G(I)V

    .line 103
    .line 104
    .line 105
    iget-object v15, v0, Lrz0;->o:Luz0;

    .line 106
    .line 107
    const/16 v10, 0x2000

    .line 108
    .line 109
    const/16 v14, 0x15

    .line 110
    .line 111
    if-nez v15, :cond_2

    .line 112
    .line 113
    new-instance v17, Lek0;

    .line 114
    .line 115
    const/16 v21, 0x0

    .line 116
    .line 117
    sget-object v22, Lb11;->b:[B

    .line 118
    .line 119
    const/16 v18, 0x15

    .line 120
    .line 121
    const/16 v19, 0x0

    .line 122
    .line 123
    const/16 v20, 0x0

    .line 124
    .line 125
    invoke-direct/range {v17 .. v22}, Lek0;-><init>(ILjava/lang/String;ILjava/util/ArrayList;[B)V

    .line 126
    .line 127
    .line 128
    move-object/from16 v15, v17

    .line 129
    .line 130
    invoke-virtual {v6, v14, v15}, Luo;->a(ILek0;)Luz0;

    .line 131
    .line 132
    .line 133
    move-result-object v15

    .line 134
    iput-object v15, v0, Lrz0;->o:Luz0;

    .line 135
    .line 136
    if-eqz v15, :cond_2

    .line 137
    .line 138
    iget-object v8, v0, Lrz0;->l:Ldv;

    .line 139
    .line 140
    new-instance v13, Ltz0;

    .line 141
    .line 142
    invoke-direct {v13, v11, v14, v10}, Ltz0;-><init>(III)V

    .line 143
    .line 144
    .line 145
    invoke-interface {v15, v7, v8, v13}, Luz0;->c(Lby0;Ldv;Ltz0;)V

    .line 146
    .line 147
    .line 148
    :cond_2
    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v3}, Landroid/util/SparseIntArray;->clear()V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v1}, Lij0;->a()I

    .line 155
    .line 156
    .line 157
    move-result v8

    .line 158
    :goto_0
    if-lez v8, :cond_19

    .line 159
    .line 160
    iget-object v13, v4, Lag;->a:[B

    .line 161
    .line 162
    const/4 v15, 0x5

    .line 163
    invoke-virtual {v1, v13, v9, v15}, Lij0;->j([BII)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v4, v9}, Lag;->m(I)V

    .line 167
    .line 168
    .line 169
    const/16 v13, 0x8

    .line 170
    .line 171
    invoke-virtual {v4, v13}, Lag;->g(I)I

    .line 172
    .line 173
    .line 174
    move-result v13

    .line 175
    invoke-virtual {v4, v12}, Lag;->o(I)V

    .line 176
    .line 177
    .line 178
    const/16 v10, 0xd

    .line 179
    .line 180
    invoke-virtual {v4, v10}, Lag;->g(I)I

    .line 181
    .line 182
    .line 183
    move-result v9

    .line 184
    const/4 v10, 0x4

    .line 185
    invoke-virtual {v4, v10}, Lag;->o(I)V

    .line 186
    .line 187
    .line 188
    const/16 v10, 0xc

    .line 189
    .line 190
    invoke-virtual {v4, v10}, Lag;->g(I)I

    .line 191
    .line 192
    .line 193
    move-result v16

    .line 194
    iget v10, v1, Lij0;->b:I

    .line 195
    .line 196
    add-int v12, v10, v16

    .line 197
    .line 198
    const/16 v23, -0x1

    .line 199
    .line 200
    const/16 v24, 0x0

    .line 201
    .line 202
    move/from16 v26, v23

    .line 203
    .line 204
    move-object/from16 v27, v24

    .line 205
    .line 206
    move-object/from16 v29, v27

    .line 207
    .line 208
    const/16 v28, 0x0

    .line 209
    .line 210
    :goto_1
    iget v14, v1, Lij0;->b:I

    .line 211
    .line 212
    if-ge v14, v12, :cond_3

    .line 213
    .line 214
    invoke-virtual {v1}, Lij0;->t()I

    .line 215
    .line 216
    .line 217
    move-result v14

    .line 218
    invoke-virtual {v1}, Lij0;->t()I

    .line 219
    .line 220
    .line 221
    move-result v24

    .line 222
    iget v15, v1, Lij0;->b:I

    .line 223
    .line 224
    add-int v15, v15, v24

    .line 225
    .line 226
    if-le v15, v12, :cond_4

    .line 227
    .line 228
    :cond_3
    move-object/from16 v31, v4

    .line 229
    .line 230
    move-object/from16 v33, v7

    .line 231
    .line 232
    move/from16 v32, v8

    .line 233
    .line 234
    const/4 v8, 0x4

    .line 235
    goto/16 :goto_7

    .line 236
    .line 237
    :cond_4
    const/16 v24, 0xac

    .line 238
    .line 239
    const/16 v25, 0x87

    .line 240
    .line 241
    const/16 v30, 0x81

    .line 242
    .line 243
    move-object/from16 v31, v4

    .line 244
    .line 245
    const/4 v4, 0x5

    .line 246
    if-ne v14, v4, :cond_9

    .line 247
    .line 248
    invoke-virtual {v1}, Lij0;->v()J

    .line 249
    .line 250
    .line 251
    move-result-wide v32

    .line 252
    const-wide/32 v34, 0x41432d33

    .line 253
    .line 254
    .line 255
    cmp-long v4, v32, v34

    .line 256
    .line 257
    if-nez v4, :cond_5

    .line 258
    .line 259
    move/from16 v26, v30

    .line 260
    .line 261
    goto :goto_3

    .line 262
    :cond_5
    const-wide/32 v34, 0x45414333

    .line 263
    .line 264
    .line 265
    cmp-long v4, v32, v34

    .line 266
    .line 267
    if-nez v4, :cond_6

    .line 268
    .line 269
    move/from16 v26, v25

    .line 270
    .line 271
    goto :goto_3

    .line 272
    :cond_6
    const-wide/32 v34, 0x41432d34

    .line 273
    .line 274
    .line 275
    cmp-long v4, v32, v34

    .line 276
    .line 277
    if-nez v4, :cond_7

    .line 278
    .line 279
    :goto_2
    move/from16 v26, v24

    .line 280
    .line 281
    goto :goto_3

    .line 282
    :cond_7
    const-wide/32 v24, 0x48455643

    .line 283
    .line 284
    .line 285
    cmp-long v4, v32, v24

    .line 286
    .line 287
    if-nez v4, :cond_8

    .line 288
    .line 289
    const/16 v26, 0x24

    .line 290
    .line 291
    :cond_8
    :goto_3
    move-object/from16 v33, v7

    .line 292
    .line 293
    move/from16 v32, v8

    .line 294
    .line 295
    move/from16 v17, v15

    .line 296
    .line 297
    :goto_4
    const/4 v8, 0x4

    .line 298
    goto/16 :goto_6

    .line 299
    .line 300
    :cond_9
    const/16 v4, 0x6a

    .line 301
    .line 302
    if-ne v14, v4, :cond_a

    .line 303
    .line 304
    move-object/from16 v33, v7

    .line 305
    .line 306
    move/from16 v32, v8

    .line 307
    .line 308
    move/from16 v17, v15

    .line 309
    .line 310
    move/from16 v26, v30

    .line 311
    .line 312
    goto :goto_4

    .line 313
    :cond_a
    const/16 v4, 0x7a

    .line 314
    .line 315
    if-ne v14, v4, :cond_b

    .line 316
    .line 317
    move-object/from16 v33, v7

    .line 318
    .line 319
    move/from16 v32, v8

    .line 320
    .line 321
    move/from16 v17, v15

    .line 322
    .line 323
    move/from16 v26, v25

    .line 324
    .line 325
    goto :goto_4

    .line 326
    :cond_b
    const/16 v4, 0x7f

    .line 327
    .line 328
    if-ne v14, v4, :cond_e

    .line 329
    .line 330
    invoke-virtual {v1}, Lij0;->t()I

    .line 331
    .line 332
    .line 333
    move-result v4

    .line 334
    const/16 v14, 0x15

    .line 335
    .line 336
    if-ne v4, v14, :cond_c

    .line 337
    .line 338
    goto :goto_2

    .line 339
    :cond_c
    const/16 v14, 0xe

    .line 340
    .line 341
    if-ne v4, v14, :cond_d

    .line 342
    .line 343
    const/16 v26, 0x88

    .line 344
    .line 345
    goto :goto_3

    .line 346
    :cond_d
    const/16 v14, 0x21

    .line 347
    .line 348
    if-ne v4, v14, :cond_8

    .line 349
    .line 350
    const/16 v26, 0x8b

    .line 351
    .line 352
    goto :goto_3

    .line 353
    :cond_e
    const/16 v4, 0x7b

    .line 354
    .line 355
    if-ne v14, v4, :cond_f

    .line 356
    .line 357
    const/16 v4, 0x8a

    .line 358
    .line 359
    move/from16 v26, v4

    .line 360
    .line 361
    goto :goto_3

    .line 362
    :cond_f
    const/16 v4, 0xa

    .line 363
    .line 364
    if-ne v14, v4, :cond_10

    .line 365
    .line 366
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 367
    .line 368
    const/4 v14, 0x3

    .line 369
    invoke-virtual {v1, v14, v4}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v4

    .line 373
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v4

    .line 377
    invoke-virtual {v1}, Lij0;->t()I

    .line 378
    .line 379
    .line 380
    move-result v28

    .line 381
    move-object/from16 v27, v4

    .line 382
    .line 383
    goto :goto_3

    .line 384
    :cond_10
    const/16 v4, 0x59

    .line 385
    .line 386
    if-ne v14, v4, :cond_12

    .line 387
    .line 388
    new-instance v14, Ljava/util/ArrayList;

    .line 389
    .line 390
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 391
    .line 392
    .line 393
    :goto_5
    iget v4, v1, Lij0;->b:I

    .line 394
    .line 395
    if-ge v4, v15, :cond_11

    .line 396
    .line 397
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 398
    .line 399
    move/from16 v32, v8

    .line 400
    .line 401
    const/4 v8, 0x3

    .line 402
    invoke-virtual {v1, v8, v4}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v4

    .line 406
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 407
    .line 408
    .line 409
    move-result-object v4

    .line 410
    invoke-virtual {v1}, Lij0;->t()I

    .line 411
    .line 412
    .line 413
    move/from16 v17, v15

    .line 414
    .line 415
    const/4 v8, 0x4

    .line 416
    new-array v15, v8, [B

    .line 417
    .line 418
    move-object/from16 v33, v7

    .line 419
    .line 420
    const/4 v7, 0x0

    .line 421
    invoke-virtual {v1, v15, v7, v8}, Lij0;->j([BII)V

    .line 422
    .line 423
    .line 424
    new-instance v7, Lsz0;

    .line 425
    .line 426
    invoke-direct {v7, v4, v15}, Lsz0;-><init>(Ljava/lang/String;[B)V

    .line 427
    .line 428
    .line 429
    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 430
    .line 431
    .line 432
    move/from16 v15, v17

    .line 433
    .line 434
    move/from16 v8, v32

    .line 435
    .line 436
    move-object/from16 v7, v33

    .line 437
    .line 438
    goto :goto_5

    .line 439
    :cond_11
    move-object/from16 v33, v7

    .line 440
    .line 441
    move/from16 v32, v8

    .line 442
    .line 443
    move/from16 v17, v15

    .line 444
    .line 445
    const/4 v8, 0x4

    .line 446
    move-object/from16 v29, v14

    .line 447
    .line 448
    const/16 v26, 0x59

    .line 449
    .line 450
    goto :goto_6

    .line 451
    :cond_12
    move-object/from16 v33, v7

    .line 452
    .line 453
    move/from16 v32, v8

    .line 454
    .line 455
    move/from16 v17, v15

    .line 456
    .line 457
    const/4 v8, 0x4

    .line 458
    const/16 v4, 0x6f

    .line 459
    .line 460
    if-ne v14, v4, :cond_13

    .line 461
    .line 462
    const/16 v4, 0x101

    .line 463
    .line 464
    move/from16 v26, v4

    .line 465
    .line 466
    :cond_13
    :goto_6
    iget v4, v1, Lij0;->b:I

    .line 467
    .line 468
    sub-int v15, v17, v4

    .line 469
    .line 470
    invoke-virtual {v1, v15}, Lij0;->G(I)V

    .line 471
    .line 472
    .line 473
    move-object/from16 v4, v31

    .line 474
    .line 475
    move/from16 v8, v32

    .line 476
    .line 477
    move-object/from16 v7, v33

    .line 478
    .line 479
    const/4 v15, 0x5

    .line 480
    goto/16 :goto_1

    .line 481
    .line 482
    :goto_7
    invoke-virtual {v1, v12}, Lij0;->F(I)V

    .line 483
    .line 484
    .line 485
    new-instance v25, Lek0;

    .line 486
    .line 487
    iget-object v4, v1, Lij0;->a:[B

    .line 488
    .line 489
    invoke-static {v4, v10, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 490
    .line 491
    .line 492
    move-result-object v30

    .line 493
    invoke-direct/range {v25 .. v30}, Lek0;-><init>(ILjava/lang/String;ILjava/util/ArrayList;[B)V

    .line 494
    .line 495
    .line 496
    move-object/from16 v4, v25

    .line 497
    .line 498
    const/4 v7, 0x6

    .line 499
    if-eq v13, v7, :cond_14

    .line 500
    .line 501
    const/4 v7, 0x5

    .line 502
    if-ne v13, v7, :cond_15

    .line 503
    .line 504
    :cond_14
    move/from16 v13, v26

    .line 505
    .line 506
    :cond_15
    add-int/lit8 v16, v16, 0x5

    .line 507
    .line 508
    sub-int v7, v32, v16

    .line 509
    .line 510
    invoke-virtual {v5, v13}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 511
    .line 512
    .line 513
    move-result v10

    .line 514
    if-eqz v10, :cond_16

    .line 515
    .line 516
    const/16 v14, 0x15

    .line 517
    .line 518
    goto :goto_a

    .line 519
    :cond_16
    const/16 v14, 0x15

    .line 520
    .line 521
    if-ne v13, v14, :cond_17

    .line 522
    .line 523
    iget-object v4, v0, Lrz0;->o:Luz0;

    .line 524
    .line 525
    :goto_8
    const/16 v10, 0x2000

    .line 526
    .line 527
    goto :goto_9

    .line 528
    :cond_17
    invoke-virtual {v6, v13, v4}, Luo;->a(ILek0;)Luz0;

    .line 529
    .line 530
    .line 531
    move-result-object v4

    .line 532
    goto :goto_8

    .line 533
    :goto_9
    invoke-virtual {v3, v13, v10}, Landroid/util/SparseIntArray;->get(II)I

    .line 534
    .line 535
    .line 536
    move-result v12

    .line 537
    if-ge v9, v12, :cond_18

    .line 538
    .line 539
    invoke-virtual {v3, v13, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 540
    .line 541
    .line 542
    invoke-virtual {v2, v13, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 543
    .line 544
    .line 545
    :cond_18
    :goto_a
    move v8, v7

    .line 546
    move-object/from16 v4, v31

    .line 547
    .line 548
    move-object/from16 v7, v33

    .line 549
    .line 550
    const/4 v9, 0x0

    .line 551
    const/16 v10, 0x2000

    .line 552
    .line 553
    const/4 v12, 0x3

    .line 554
    goto/16 :goto_0

    .line 555
    .line 556
    :cond_19
    move-object/from16 v33, v7

    .line 557
    .line 558
    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    .line 559
    .line 560
    .line 561
    move-result v1

    .line 562
    const/4 v9, 0x0

    .line 563
    :goto_b
    if-ge v9, v1, :cond_1c

    .line 564
    .line 565
    invoke-virtual {v3, v9}, Landroid/util/SparseIntArray;->keyAt(I)I

    .line 566
    .line 567
    .line 568
    move-result v4

    .line 569
    invoke-virtual {v3, v9}, Landroid/util/SparseIntArray;->valueAt(I)I

    .line 570
    .line 571
    .line 572
    move-result v6

    .line 573
    const/4 v7, 0x1

    .line 574
    invoke-virtual {v5, v4, v7}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 575
    .line 576
    .line 577
    iget-object v8, v0, Lrz0;->i:Landroid/util/SparseBooleanArray;

    .line 578
    .line 579
    invoke-virtual {v8, v6, v7}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 580
    .line 581
    .line 582
    invoke-virtual {v2, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 583
    .line 584
    .line 585
    move-result-object v7

    .line 586
    check-cast v7, Luz0;

    .line 587
    .line 588
    if-eqz v7, :cond_1b

    .line 589
    .line 590
    iget-object v8, v0, Lrz0;->o:Luz0;

    .line 591
    .line 592
    if-eq v7, v8, :cond_1a

    .line 593
    .line 594
    iget-object v8, v0, Lrz0;->l:Ldv;

    .line 595
    .line 596
    new-instance v10, Ltz0;

    .line 597
    .line 598
    const/16 v12, 0x2000

    .line 599
    .line 600
    invoke-direct {v10, v11, v4, v12}, Ltz0;-><init>(III)V

    .line 601
    .line 602
    .line 603
    move-object/from16 v4, v33

    .line 604
    .line 605
    invoke-interface {v7, v4, v8, v10}, Luz0;->c(Lby0;Ldv;Ltz0;)V

    .line 606
    .line 607
    .line 608
    goto :goto_c

    .line 609
    :cond_1a
    move-object/from16 v4, v33

    .line 610
    .line 611
    const/16 v12, 0x2000

    .line 612
    .line 613
    :goto_c
    iget-object v8, v0, Lrz0;->g:Landroid/util/SparseArray;

    .line 614
    .line 615
    invoke-virtual {v8, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 616
    .line 617
    .line 618
    goto :goto_d

    .line 619
    :cond_1b
    move-object/from16 v4, v33

    .line 620
    .line 621
    const/16 v12, 0x2000

    .line 622
    .line 623
    :goto_d
    add-int/lit8 v9, v9, 0x1

    .line 624
    .line 625
    move-object/from16 v33, v4

    .line 626
    .line 627
    goto :goto_b

    .line 628
    :cond_1c
    iget-boolean v1, v0, Lrz0;->m:Z

    .line 629
    .line 630
    if-nez v1, :cond_1d

    .line 631
    .line 632
    iget-object v1, v0, Lrz0;->l:Ldv;

    .line 633
    .line 634
    invoke-interface {v1}, Ldv;->b()V

    .line 635
    .line 636
    .line 637
    const/4 v7, 0x1

    .line 638
    iput-boolean v7, v0, Lrz0;->m:Z

    .line 639
    .line 640
    :cond_1d
    :goto_e
    return-void
.end method

.method public c(Lby0;Ldv;Ltz0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public d(Ls3;[B)Ly71;
    .locals 5

    .line 1
    iget-object v0, p0, Lk9;->m:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/security/PrivateKey;

    .line 4
    .line 5
    iget-object v1, p0, Lk9;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ls3;

    .line 8
    .line 9
    iget-object v2, p0, Lk9;->k:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lqi0;

    .line 12
    .line 13
    :try_start_0
    iget-object v3, v1, Ls3;->c:Lr;

    .line 14
    .line 15
    iget-object p0, p0, Lk9;->l:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, Ljava/util/HashMap;

    .line 18
    .line 19
    invoke-virtual {v2, v3, p0}, Lqi0;->b(Lr;Ljava/util/HashMap;)Ljavax/crypto/Cipher;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {v2, v1}, Lqi0;->a(Ls3;)Ljava/security/AlgorithmParameters;

    .line 24
    .line 25
    .line 26
    move-result-object v1
    :try_end_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_1

    .line 27
    const/4 v2, 0x4

    .line 28
    const/4 v3, 0x0

    .line 29
    if-eqz v1, :cond_0

    .line 30
    .line 31
    :try_start_1
    invoke-virtual {p0, v2, v0, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/AlgorithmParameters;)V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {p0, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 36
    .line 37
    .line 38
    :goto_0
    iget-object v2, p1, Ls3;->c:Lr;

    .line 39
    .line 40
    invoke-static {v2}, Lqi0;->c(Lr;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    const/4 v4, 0x3

    .line 45
    invoke-virtual {p0, p2, v2, v4}, Ljavax/crypto/Cipher;->unwrap([BLjava/lang/String;I)Ljava/security/Key;

    .line 46
    .line 47
    .line 48
    move-result-object v3
    :try_end_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/security/ProviderException; {:try_start_1 .. :try_end_1} :catch_0

    .line 49
    :catch_0
    if-nez v3, :cond_2

    .line 50
    .line 51
    const/4 v2, 0x2

    .line 52
    if-eqz v1, :cond_1

    .line 53
    .line 54
    :try_start_2
    invoke-virtual {p0, v2, v0, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/AlgorithmParameters;)V

    .line 55
    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_1
    invoke-virtual {p0, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 59
    .line 60
    .line 61
    :goto_1
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    .line 62
    .line 63
    invoke-virtual {p0, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    iget-object p1, p1, Ls3;->c:Lr;

    .line 68
    .line 69
    iget-object p1, p1, Lr;->c:Ljava/lang/String;

    .line 70
    .line 71
    invoke-direct {v3, p0, p1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 72
    .line 73
    .line 74
    :cond_2
    new-instance p0, Ly71;

    .line 75
    .line 76
    invoke-interface {v3}, Ljava/security/Key;->getEncoded()[B

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    if-eqz p1, :cond_3

    .line 81
    .line 82
    move-object v3, p1

    .line 83
    :cond_3
    const/16 p1, 0xc

    .line 84
    .line 85
    const/4 p2, 0x0

    .line 86
    invoke-direct {p0, p1, p2}, Ly71;-><init>(IZ)V

    .line 87
    .line 88
    .line 89
    iput-object v3, p0, Ly71;->j:Ljava/lang/Object;
    :try_end_2
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljavax/crypto/BadPaddingException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_1

    .line 90
    .line 91
    return-object p0

    .line 92
    :catch_1
    move-exception p0

    .line 93
    new-instance p1, Lpi0;

    .line 94
    .line 95
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    .line 100
    .line 101
    const-string v1, "invalid algorithm parameters: "

    .line 102
    .line 103
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object p2

    .line 113
    invoke-direct {p1, p2, p0}, Lpi0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 114
    .line 115
    .line 116
    throw p1

    .line 117
    :catch_2
    move-exception p0

    .line 118
    new-instance p1, Lpi0;

    .line 119
    .line 120
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object p2

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    .line 125
    .line 126
    const-string v1, "bad padding: "

    .line 127
    .line 128
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p2

    .line 138
    invoke-direct {p1, p2, p0}, Lpi0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 139
    .line 140
    .line 141
    throw p1

    .line 142
    :catch_3
    move-exception p0

    .line 143
    new-instance p1, Lpi0;

    .line 144
    .line 145
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p2

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    .line 150
    .line 151
    const-string v1, "illegal blocksize: "

    .line 152
    .line 153
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object p2

    .line 163
    invoke-direct {p1, p2, p0}, Lpi0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 164
    .line 165
    .line 166
    throw p1

    .line 167
    :catch_4
    move-exception p0

    .line 168
    new-instance p1, Lpi0;

    .line 169
    .line 170
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object p2

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    .line 175
    .line 176
    const-string v1, "key invalid: "

    .line 177
    .line 178
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object p2

    .line 188
    invoke-direct {p1, p2, p0}, Lpi0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 189
    .line 190
    .line 191
    throw p1
.end method

.method public e(Lp2;)Luv0;
    .locals 5

    .line 1
    iget-object v0, p0, Lk9;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    :goto_0
    if-ge v2, v1, :cond_1

    .line 11
    .line 12
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    check-cast v3, Luv0;

    .line 17
    .line 18
    if-eqz v3, :cond_0

    .line 19
    .line 20
    iget-object v4, v3, Luv0;->b:Lp2;

    .line 21
    .line 22
    if-ne v4, p1, :cond_0

    .line 23
    .line 24
    return-object v3

    .line 25
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    new-instance v1, Luv0;

    .line 29
    .line 30
    iget-object p0, p0, Lk9;->k:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast p0, Landroid/content/Context;

    .line 33
    .line 34
    invoke-direct {v1, p0, p1}, Luv0;-><init>(Landroid/content/Context;Lp2;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    return-object v1
.end method

.method public f(Lp2;Landroid/view/MenuItem;)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lk9;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ActionMode$Callback;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lk9;->e(Lp2;)Luv0;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    new-instance v1, Loe0;

    .line 10
    .line 11
    iget-object p0, p0, Lk9;->k:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Landroid/content/Context;

    .line 14
    .line 15
    check-cast p2, Lzv0;

    .line 16
    .line 17
    invoke-direct {v1, p0, p2}, Loe0;-><init>(Landroid/content/Context;Lzv0;)V

    .line 18
    .line 19
    .line 20
    invoke-interface {v0, p1, v1}, Landroid/view/ActionMode$Callback;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    return p0
.end method

.method public g(Lp2;Landroid/view/Menu;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lk9;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ActionMode$Callback;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lk9;->e(Lp2;)Luv0;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    iget-object v1, p0, Lk9;->m:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v1, Lvs0;

    .line 12
    .line 13
    invoke-virtual {v1, p2}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Landroid/view/Menu;

    .line 18
    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    new-instance v2, Laf0;

    .line 22
    .line 23
    iget-object p0, p0, Lk9;->k:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast p0, Landroid/content/Context;

    .line 26
    .line 27
    move-object v3, p2

    .line 28
    check-cast v3, Lhe0;

    .line 29
    .line 30
    invoke-direct {v2, p0, v3}, Laf0;-><init>(Landroid/content/Context;Lhe0;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, p2, v2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    :cond_0
    invoke-interface {v0, p1, v2}, Landroid/view/ActionMode$Callback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    return p0
.end method

.method public get()Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object v0, p0, Lk9;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lbm0;

    .line 4
    .line 5
    invoke-interface {v0}, Lbm0;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    move-object v3, v0

    .line 10
    check-cast v3, Ljava/util/concurrent/Executor;

    .line 11
    .line 12
    iget-object v0, p0, Lk9;->k:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, Lbm0;

    .line 15
    .line 16
    invoke-interface {v0}, Lbm0;->get()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    move-object v4, v0

    .line 21
    check-cast v4, Lfq0;

    .line 22
    .line 23
    iget-object v0, p0, Lk9;->l:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v0, Lv6;

    .line 26
    .line 27
    invoke-virtual {v0}, Lv6;->get()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    move-object v5, v0

    .line 32
    check-cast v5, Lv6;

    .line 33
    .line 34
    iget-object p0, p0, Lk9;->m:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p0, Lbm0;

    .line 37
    .line 38
    invoke-interface {p0}, Lbm0;->get()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    move-object v6, p0

    .line 43
    check-cast v6, Lfq0;

    .line 44
    .line 45
    new-instance v1, Lk9;

    .line 46
    .line 47
    const/16 v2, 0xc

    .line 48
    .line 49
    invoke-direct/range {v1 .. v6}, Lk9;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    return-object v1
.end method

.method public t([BIILkj;)V
    .locals 37

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    iget-object v2, v0, Lk9;->l:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lzj0;

    .line 8
    .line 9
    iget-object v3, v0, Lk9;->k:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Lij0;

    .line 12
    .line 13
    iget-object v4, v0, Lk9;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v4, Lij0;

    .line 16
    .line 17
    add-int v5, v1, p3

    .line 18
    .line 19
    move-object/from16 v6, p1

    .line 20
    .line 21
    invoke-virtual {v4, v5, v6}, Lij0;->D(I[B)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v4, v1}, Lij0;->F(I)V

    .line 25
    .line 26
    .line 27
    iget-object v1, v0, Lk9;->m:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v1, Ljava/util/zip/Inflater;

    .line 30
    .line 31
    if-nez v1, :cond_0

    .line 32
    .line 33
    new-instance v1, Ljava/util/zip/Inflater;

    .line 34
    .line 35
    invoke-direct {v1}, Ljava/util/zip/Inflater;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object v1, v0, Lk9;->m:Ljava/lang/Object;

    .line 39
    .line 40
    :cond_0
    iget-object v0, v0, Lk9;->m:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast v0, Ljava/util/zip/Inflater;

    .line 43
    .line 44
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {v4}, Lij0;->a()I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-lez v1, :cond_1

    .line 51
    .line 52
    invoke-virtual {v4}, Lij0;->i()I

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    const/16 v5, 0x78

    .line 57
    .line 58
    if-ne v1, v5, :cond_1

    .line 59
    .line 60
    invoke-static {v4, v3, v0}, Lb11;->C(Lij0;Lij0;Ljava/util/zip/Inflater;)Z

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-eqz v0, :cond_1

    .line 65
    .line 66
    iget-object v0, v3, Lij0;->a:[B

    .line 67
    .line 68
    iget v1, v3, Lij0;->c:I

    .line 69
    .line 70
    invoke-virtual {v4, v1, v0}, Lij0;->D(I[B)V

    .line 71
    .line 72
    .line 73
    :cond_1
    const/4 v0, 0x0

    .line 74
    iput v0, v2, Lzj0;->d:I

    .line 75
    .line 76
    iget-object v1, v2, Lzj0;->b:[I

    .line 77
    .line 78
    iget-object v3, v2, Lzj0;->a:Lij0;

    .line 79
    .line 80
    iput v0, v2, Lzj0;->e:I

    .line 81
    .line 82
    iput v0, v2, Lzj0;->f:I

    .line 83
    .line 84
    iput v0, v2, Lzj0;->g:I

    .line 85
    .line 86
    iput v0, v2, Lzj0;->h:I

    .line 87
    .line 88
    iput v0, v2, Lzj0;->i:I

    .line 89
    .line 90
    invoke-virtual {v3, v0}, Lij0;->C(I)V

    .line 91
    .line 92
    .line 93
    iput-boolean v0, v2, Lzj0;->c:Z

    .line 94
    .line 95
    new-instance v10, Ljava/util/ArrayList;

    .line 96
    .line 97
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .line 99
    .line 100
    :goto_0
    invoke-virtual {v4}, Lij0;->a()I

    .line 101
    .line 102
    .line 103
    move-result v5

    .line 104
    const/4 v6, 0x3

    .line 105
    if-lt v5, v6, :cond_15

    .line 106
    .line 107
    iget v5, v4, Lij0;->c:I

    .line 108
    .line 109
    invoke-virtual {v4}, Lij0;->t()I

    .line 110
    .line 111
    .line 112
    move-result v7

    .line 113
    invoke-virtual {v4}, Lij0;->A()I

    .line 114
    .line 115
    .line 116
    move-result v8

    .line 117
    iget v9, v4, Lij0;->b:I

    .line 118
    .line 119
    add-int/2addr v9, v8

    .line 120
    if-le v9, v5, :cond_2

    .line 121
    .line 122
    invoke-virtual {v4, v5}, Lij0;->F(I)V

    .line 123
    .line 124
    .line 125
    move v12, v0

    .line 126
    move-object/from16 v17, v1

    .line 127
    .line 128
    const/4 v11, 0x0

    .line 129
    goto/16 :goto_d

    .line 130
    .line 131
    :cond_2
    const/16 v5, 0x80

    .line 132
    .line 133
    if-eq v7, v5, :cond_c

    .line 134
    .line 135
    packed-switch v7, :pswitch_data_0

    .line 136
    .line 137
    .line 138
    :cond_3
    :goto_1
    move-object/from16 v17, v1

    .line 139
    .line 140
    goto/16 :goto_4

    .line 141
    .line 142
    :pswitch_0
    const/16 v5, 0x13

    .line 143
    .line 144
    if-ge v8, v5, :cond_4

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_4
    invoke-virtual {v4}, Lij0;->A()I

    .line 148
    .line 149
    .line 150
    move-result v5

    .line 151
    iput v5, v2, Lzj0;->d:I

    .line 152
    .line 153
    invoke-virtual {v4}, Lij0;->A()I

    .line 154
    .line 155
    .line 156
    move-result v5

    .line 157
    iput v5, v2, Lzj0;->e:I

    .line 158
    .line 159
    const/16 v5, 0xb

    .line 160
    .line 161
    invoke-virtual {v4, v5}, Lij0;->G(I)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v4}, Lij0;->A()I

    .line 165
    .line 166
    .line 167
    move-result v5

    .line 168
    iput v5, v2, Lzj0;->f:I

    .line 169
    .line 170
    invoke-virtual {v4}, Lij0;->A()I

    .line 171
    .line 172
    .line 173
    move-result v5

    .line 174
    iput v5, v2, Lzj0;->g:I

    .line 175
    .line 176
    goto :goto_1

    .line 177
    :pswitch_1
    const/4 v7, 0x4

    .line 178
    if-ge v8, v7, :cond_5

    .line 179
    .line 180
    goto :goto_1

    .line 181
    :cond_5
    invoke-virtual {v4, v6}, Lij0;->G(I)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {v4}, Lij0;->t()I

    .line 185
    .line 186
    .line 187
    move-result v6

    .line 188
    and-int/2addr v5, v6

    .line 189
    if-eqz v5, :cond_6

    .line 190
    .line 191
    const/4 v12, 0x1

    .line 192
    goto :goto_2

    .line 193
    :cond_6
    move v12, v0

    .line 194
    :goto_2
    add-int/lit8 v5, v8, -0x4

    .line 195
    .line 196
    if-eqz v12, :cond_9

    .line 197
    .line 198
    const/4 v6, 0x7

    .line 199
    if-ge v5, v6, :cond_7

    .line 200
    .line 201
    goto :goto_1

    .line 202
    :cond_7
    invoke-virtual {v4}, Lij0;->w()I

    .line 203
    .line 204
    .line 205
    move-result v5

    .line 206
    if-ge v5, v7, :cond_8

    .line 207
    .line 208
    goto :goto_1

    .line 209
    :cond_8
    invoke-virtual {v4}, Lij0;->A()I

    .line 210
    .line 211
    .line 212
    move-result v6

    .line 213
    iput v6, v2, Lzj0;->h:I

    .line 214
    .line 215
    invoke-virtual {v4}, Lij0;->A()I

    .line 216
    .line 217
    .line 218
    move-result v6

    .line 219
    iput v6, v2, Lzj0;->i:I

    .line 220
    .line 221
    add-int/lit8 v5, v5, -0x4

    .line 222
    .line 223
    invoke-virtual {v3, v5}, Lij0;->C(I)V

    .line 224
    .line 225
    .line 226
    add-int/lit8 v5, v8, -0xb

    .line 227
    .line 228
    :cond_9
    iget v6, v3, Lij0;->b:I

    .line 229
    .line 230
    iget v7, v3, Lij0;->c:I

    .line 231
    .line 232
    if-ge v6, v7, :cond_3

    .line 233
    .line 234
    if-lez v5, :cond_3

    .line 235
    .line 236
    sub-int/2addr v7, v6

    .line 237
    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    .line 238
    .line 239
    .line 240
    move-result v5

    .line 241
    iget-object v7, v3, Lij0;->a:[B

    .line 242
    .line 243
    invoke-virtual {v4, v7, v6, v5}, Lij0;->j([BII)V

    .line 244
    .line 245
    .line 246
    add-int/2addr v6, v5

    .line 247
    invoke-virtual {v3, v6}, Lij0;->F(I)V

    .line 248
    .line 249
    .line 250
    goto :goto_1

    .line 251
    :pswitch_2
    rem-int/lit8 v6, v8, 0x5

    .line 252
    .line 253
    const/4 v7, 0x2

    .line 254
    if-eq v6, v7, :cond_a

    .line 255
    .line 256
    goto :goto_1

    .line 257
    :cond_a
    invoke-virtual {v4, v7}, Lij0;->G(I)V

    .line 258
    .line 259
    .line 260
    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([II)V

    .line 261
    .line 262
    .line 263
    div-int/lit8 v8, v8, 0x5

    .line 264
    .line 265
    move v6, v0

    .line 266
    :goto_3
    if-ge v6, v8, :cond_b

    .line 267
    .line 268
    invoke-virtual {v4}, Lij0;->t()I

    .line 269
    .line 270
    .line 271
    move-result v7

    .line 272
    invoke-virtual {v4}, Lij0;->t()I

    .line 273
    .line 274
    .line 275
    move-result v13

    .line 276
    invoke-virtual {v4}, Lij0;->t()I

    .line 277
    .line 278
    .line 279
    move-result v14

    .line 280
    invoke-virtual {v4}, Lij0;->t()I

    .line 281
    .line 282
    .line 283
    move-result v15

    .line 284
    invoke-virtual {v4}, Lij0;->t()I

    .line 285
    .line 286
    .line 287
    move-result v16

    .line 288
    move/from16 p0, v5

    .line 289
    .line 290
    move/from16 p1, v6

    .line 291
    .line 292
    int-to-double v5, v13

    .line 293
    add-int/lit8 v14, v14, -0x80

    .line 294
    .line 295
    int-to-double v13, v14

    .line 296
    const-wide v17, 0x3ff66e978d4fdf3bL    # 1.402

    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    mul-double v17, v17, v13

    .line 302
    .line 303
    add-double v11, v17, v5

    .line 304
    .line 305
    double-to-int v11, v11

    .line 306
    add-int/lit8 v15, v15, -0x80

    .line 307
    .line 308
    move-object/from16 v17, v1

    .line 309
    .line 310
    int-to-double v0, v15

    .line 311
    const-wide v18, 0x3fd60663c74fb54aL    # 0.34414

    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    mul-double v18, v18, v0

    .line 317
    .line 318
    sub-double v18, v5, v18

    .line 319
    .line 320
    const-wide v20, 0x3fe6da3c21187e7cL    # 0.71414

    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    mul-double v13, v13, v20

    .line 326
    .line 327
    sub-double v13, v18, v13

    .line 328
    .line 329
    double-to-int v13, v13

    .line 330
    const-wide v14, 0x3ffc5a1cac083127L    # 1.772

    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    mul-double/2addr v0, v14

    .line 336
    add-double/2addr v0, v5

    .line 337
    double-to-int v0, v0

    .line 338
    shl-int/lit8 v1, v16, 0x18

    .line 339
    .line 340
    const/16 v5, 0xff

    .line 341
    .line 342
    const/4 v12, 0x0

    .line 343
    invoke-static {v11, v12, v5}, Lb11;->h(III)I

    .line 344
    .line 345
    .line 346
    move-result v6

    .line 347
    shl-int/lit8 v6, v6, 0x10

    .line 348
    .line 349
    or-int/2addr v1, v6

    .line 350
    invoke-static {v13, v12, v5}, Lb11;->h(III)I

    .line 351
    .line 352
    .line 353
    move-result v6

    .line 354
    shl-int/lit8 v6, v6, 0x8

    .line 355
    .line 356
    or-int/2addr v1, v6

    .line 357
    invoke-static {v0, v12, v5}, Lb11;->h(III)I

    .line 358
    .line 359
    .line 360
    move-result v0

    .line 361
    or-int/2addr v0, v1

    .line 362
    aput v0, v17, v7

    .line 363
    .line 364
    add-int/lit8 v6, p1, 0x1

    .line 365
    .line 366
    move/from16 v5, p0

    .line 367
    .line 368
    move-object/from16 v1, v17

    .line 369
    .line 370
    const/4 v0, 0x0

    .line 371
    goto :goto_3

    .line 372
    :cond_b
    move-object/from16 v17, v1

    .line 373
    .line 374
    const/4 v0, 0x1

    .line 375
    iput-boolean v0, v2, Lzj0;->c:Z

    .line 376
    .line 377
    :goto_4
    const/4 v11, 0x0

    .line 378
    const/4 v12, 0x0

    .line 379
    goto/16 :goto_c

    .line 380
    .line 381
    :cond_c
    move-object/from16 v17, v1

    .line 382
    .line 383
    iget v0, v2, Lzj0;->d:I

    .line 384
    .line 385
    if-eqz v0, :cond_13

    .line 386
    .line 387
    iget v0, v2, Lzj0;->e:I

    .line 388
    .line 389
    if-eqz v0, :cond_13

    .line 390
    .line 391
    iget v0, v2, Lzj0;->h:I

    .line 392
    .line 393
    if-eqz v0, :cond_13

    .line 394
    .line 395
    iget v0, v2, Lzj0;->i:I

    .line 396
    .line 397
    if-eqz v0, :cond_13

    .line 398
    .line 399
    iget v0, v3, Lij0;->c:I

    .line 400
    .line 401
    if-eqz v0, :cond_13

    .line 402
    .line 403
    iget v1, v3, Lij0;->b:I

    .line 404
    .line 405
    if-ne v1, v0, :cond_13

    .line 406
    .line 407
    iget-boolean v0, v2, Lzj0;->c:Z

    .line 408
    .line 409
    if-nez v0, :cond_d

    .line 410
    .line 411
    goto/16 :goto_a

    .line 412
    .line 413
    :cond_d
    const/4 v12, 0x0

    .line 414
    invoke-virtual {v3, v12}, Lij0;->F(I)V

    .line 415
    .line 416
    .line 417
    iget v0, v2, Lzj0;->h:I

    .line 418
    .line 419
    iget v1, v2, Lzj0;->i:I

    .line 420
    .line 421
    mul-int/2addr v0, v1

    .line 422
    new-array v1, v0, [I

    .line 423
    .line 424
    const/4 v5, 0x0

    .line 425
    :cond_e
    :goto_5
    if-ge v5, v0, :cond_12

    .line 426
    .line 427
    invoke-virtual {v3}, Lij0;->t()I

    .line 428
    .line 429
    .line 430
    move-result v6

    .line 431
    if-eqz v6, :cond_f

    .line 432
    .line 433
    add-int/lit8 v7, v5, 0x1

    .line 434
    .line 435
    aget v6, v17, v6

    .line 436
    .line 437
    aput v6, v1, v5

    .line 438
    .line 439
    :goto_6
    move v5, v7

    .line 440
    goto :goto_5

    .line 441
    :cond_f
    invoke-virtual {v3}, Lij0;->t()I

    .line 442
    .line 443
    .line 444
    move-result v6

    .line 445
    if-eqz v6, :cond_e

    .line 446
    .line 447
    and-int/lit8 v7, v6, 0x40

    .line 448
    .line 449
    if-nez v7, :cond_10

    .line 450
    .line 451
    and-int/lit8 v7, v6, 0x3f

    .line 452
    .line 453
    goto :goto_7

    .line 454
    :cond_10
    and-int/lit8 v7, v6, 0x3f

    .line 455
    .line 456
    shl-int/lit8 v7, v7, 0x8

    .line 457
    .line 458
    invoke-virtual {v3}, Lij0;->t()I

    .line 459
    .line 460
    .line 461
    move-result v8

    .line 462
    or-int/2addr v7, v8

    .line 463
    :goto_7
    and-int/lit16 v6, v6, 0x80

    .line 464
    .line 465
    if-nez v6, :cond_11

    .line 466
    .line 467
    const/4 v12, 0x0

    .line 468
    aget v6, v17, v12

    .line 469
    .line 470
    goto :goto_8

    .line 471
    :cond_11
    invoke-virtual {v3}, Lij0;->t()I

    .line 472
    .line 473
    .line 474
    move-result v6

    .line 475
    aget v6, v17, v6

    .line 476
    .line 477
    :goto_8
    add-int/2addr v7, v5

    .line 478
    invoke-static {v1, v5, v7, v6}, Ljava/util/Arrays;->fill([IIII)V

    .line 479
    .line 480
    .line 481
    goto :goto_6

    .line 482
    :cond_12
    iget v0, v2, Lzj0;->h:I

    .line 483
    .line 484
    iget v5, v2, Lzj0;->i:I

    .line 485
    .line 486
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 487
    .line 488
    invoke-static {v1, v0, v5, v6}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 489
    .line 490
    .line 491
    move-result-object v22

    .line 492
    iget v0, v2, Lzj0;->f:I

    .line 493
    .line 494
    int-to-float v0, v0

    .line 495
    iget v1, v2, Lzj0;->d:I

    .line 496
    .line 497
    int-to-float v1, v1

    .line 498
    div-float v26, v0, v1

    .line 499
    .line 500
    iget v0, v2, Lzj0;->g:I

    .line 501
    .line 502
    int-to-float v0, v0

    .line 503
    iget v5, v2, Lzj0;->e:I

    .line 504
    .line 505
    int-to-float v5, v5

    .line 506
    div-float v23, v0, v5

    .line 507
    .line 508
    iget v0, v2, Lzj0;->h:I

    .line 509
    .line 510
    int-to-float v0, v0

    .line 511
    div-float v30, v0, v1

    .line 512
    .line 513
    iget v0, v2, Lzj0;->i:I

    .line 514
    .line 515
    int-to-float v0, v0

    .line 516
    div-float v31, v0, v5

    .line 517
    .line 518
    new-instance v18, Lgk;

    .line 519
    .line 520
    const/16 v19, 0x0

    .line 521
    .line 522
    const/16 v20, 0x0

    .line 523
    .line 524
    const/16 v24, 0x0

    .line 525
    .line 526
    const/16 v25, 0x0

    .line 527
    .line 528
    const/16 v27, 0x0

    .line 529
    .line 530
    const/high16 v28, -0x80000000

    .line 531
    .line 532
    const v29, -0x800001

    .line 533
    .line 534
    .line 535
    const/16 v32, 0x0

    .line 536
    .line 537
    const/high16 v33, -0x1000000

    .line 538
    .line 539
    const/16 v35, 0x0

    .line 540
    .line 541
    const/16 v36, 0x0

    .line 542
    .line 543
    move-object/from16 v21, v20

    .line 544
    .line 545
    move/from16 v34, v28

    .line 546
    .line 547
    invoke-direct/range {v18 .. v36}, Lgk;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIFI)V

    .line 548
    .line 549
    .line 550
    move-object/from16 v11, v18

    .line 551
    .line 552
    :goto_9
    const/4 v12, 0x0

    .line 553
    goto :goto_b

    .line 554
    :cond_13
    :goto_a
    const/4 v11, 0x0

    .line 555
    goto :goto_9

    .line 556
    :goto_b
    iput v12, v2, Lzj0;->d:I

    .line 557
    .line 558
    iput v12, v2, Lzj0;->e:I

    .line 559
    .line 560
    iput v12, v2, Lzj0;->f:I

    .line 561
    .line 562
    iput v12, v2, Lzj0;->g:I

    .line 563
    .line 564
    iput v12, v2, Lzj0;->h:I

    .line 565
    .line 566
    iput v12, v2, Lzj0;->i:I

    .line 567
    .line 568
    invoke-virtual {v3, v12}, Lij0;->C(I)V

    .line 569
    .line 570
    .line 571
    iput-boolean v12, v2, Lzj0;->c:Z

    .line 572
    .line 573
    :goto_c
    invoke-virtual {v4, v9}, Lij0;->F(I)V

    .line 574
    .line 575
    .line 576
    :goto_d
    if-eqz v11, :cond_14

    .line 577
    .line 578
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 579
    .line 580
    .line 581
    :cond_14
    move v0, v12

    .line 582
    move-object/from16 v1, v17

    .line 583
    .line 584
    goto/16 :goto_0

    .line 585
    .line 586
    :cond_15
    new-instance v5, Ljk;

    .line 587
    .line 588
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    invoke-direct/range {v5 .. v10}, Ljk;-><init>(JJLjava/util/List;)V

    .line 599
    .line 600
    .line 601
    move-object/from16 v0, p4

    .line 602
    .line 603
    invoke-interface {v0, v5}, Lkj;->accept(Ljava/lang/Object;)V

    .line 604
    .line 605
    .line 606
    return-void

    .line 607
    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public zza()Lg23;
    .locals 7

    .line 1
    iget v0, p0, Lk9;->c:I

    .line 2
    .line 3
    sget-object v1, Lr13;->c:Lr13;

    .line 4
    .line 5
    const/4 v2, 0x5

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    new-instance v0, Lei2;

    .line 10
    .line 11
    iget-object v3, p0, Lk9;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v3, Lbh2;

    .line 14
    .line 15
    iget-object v4, p0, Lk9;->l:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v4, Lh52;

    .line 18
    .line 19
    iget-object v5, p0, Lk9;->m:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v5, Ljava/util/concurrent/Executor;

    .line 22
    .line 23
    const/4 v6, 0x1

    .line 24
    invoke-direct {v0, v3, v4, v5, v6}, Lei2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 25
    .line 26
    .line 27
    sget v3, Lco2;->a:I

    .line 28
    .line 29
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    new-instance v4, Lh52;

    .line 34
    .line 35
    invoke-direct {v4, v2, v3, v0}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Lk9;->k:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p0, Lx03;

    .line 41
    .line 42
    invoke-static {p0, v4, v1}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0

    .line 47
    :pswitch_0
    new-instance v0, Lzh2;

    .line 48
    .line 49
    iget-object v3, p0, Lk9;->j:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast v3, Lav0;

    .line 52
    .line 53
    const/4 v4, 0x0

    .line 54
    invoke-direct {v0, v3, v4}, Lzh2;-><init>(Lav0;I)V

    .line 55
    .line 56
    .line 57
    iget-object v5, p0, Lk9;->k:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v5, Lg23;

    .line 60
    .line 61
    invoke-static {v5, v0, v1}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    iget-object v5, p0, Lk9;->l:Ljava/lang/Object;

    .line 66
    .line 67
    check-cast v5, Lh52;

    .line 68
    .line 69
    iget-object p0, p0, Lk9;->m:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast p0, Ljava/util/concurrent/Executor;

    .line 72
    .line 73
    invoke-static {v0, v5, p0}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    new-instance v5, Lei2;

    .line 78
    .line 79
    invoke-direct {v5, v3, v0, p0, v4}, Lei2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 80
    .line 81
    .line 82
    sget v0, Lco2;->a:I

    .line 83
    .line 84
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    new-instance v3, Lh52;

    .line 89
    .line 90
    invoke-direct {v3, v2, v0, v5}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    invoke-static {p0, v3, v1}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    return-object p0

    .line 98
    nop

    .line 99
    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_0
    .end packed-switch
.end method
