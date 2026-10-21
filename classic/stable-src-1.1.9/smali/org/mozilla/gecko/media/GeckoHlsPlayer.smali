.class public Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lpk0;


# annotations
.annotation build Lorg/mozilla/gecko/annotation/ReflectionTarget;
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEFAULT_MAX_BUFFER_MS:I = 0x2710

.field private static final DEFAULT_MIN_BUFFER_MS:I = 0x1388

.field private static final LOGTAG:Ljava/lang/String; = "GeckoHlsPlayer"

.field private static final MAX_TIMELINE_ITEM_LINES:I = 0x3

.field public static final synthetic a:I

.field private static final sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private mARenderer:Lox;

.field private mComponentEventDispatcher:Lvx;

.field private mComponentListener:Lwx;

.field private mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

.field private mDurationUs:J

.field private mExoplayerSuspended:Z

.field private mIsDemuxerInitDone:Z

.field private mIsPlayerInitDone:Z

.field private volatile mIsTimelineStatic:Z

.field private mMainHandler:Landroid/os/Handler;

.field private mMediaDecoderPlayState:Lyx;

.field private mPlayer:Ldu;

.field private final mPlayerId:I

.field private mReleasing:Z

.field private final mRendererController:Lzx;

.field private mRenderers:[Lay;

.field private mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

.field private mThread:Landroid/os/HandlerThread;

.field private mTrackSelector:Lto;

.field private final mTracksInfo:Lxx;

.field private mVRenderer:Ldy;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 6
    .line 7
    sget-object v1, Lyx;->c:Lyx;

    .line 8
    .line 9
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 10
    .line 11
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 15
    .line 16
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lox;

    .line 17
    .line 18
    new-instance v1, Lzx;

    .line 19
    .line 20
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lzx;

    .line 24
    .line 25
    new-instance v1, Lxx;

    .line 26
    .line 27
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 28
    .line 29
    .line 30
    iput v0, v1, Lxx;->a:I

    .line 31
    .line 32
    iput v0, v1, Lxx;->b:I

    .line 33
    .line 34
    iput-boolean v0, v1, Lxx;->c:Z

    .line 35
    .line 36
    iput-boolean v0, v1, Lxx;->d:Z

    .line 37
    .line 38
    iput-boolean v0, v1, Lxx;->e:Z

    .line 39
    .line 40
    iput-boolean v0, v1, Lxx;->f:Z

    .line 41
    .line 42
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 43
    .line 44
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 45
    .line 46
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 47
    .line 48
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 49
    .line 50
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 51
    .line 52
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayerId:I

    .line 57
    .line 58
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$suspend$6()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static assertTrue(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method private awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    xor-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 8
    .line 9
    .line 10
    :try_start_0
    new-instance v0, Ljava/util/concurrent/FutureTask;

    .line 11
    .line 12
    invoke-direct {v0, p1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    return-object p0

    .line 25
    :catch_0
    move-exception p0

    .line 26
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getBufferedPosition$4()Ljava/lang/Long;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private buildDataSourceFactory(Landroid/content/Context;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;
    .locals 3

    .line 1
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    .line 2
    .line 3
    new-instance v1, Lm5;

    .line 4
    .line 5
    new-instance v2, Lv6;

    .line 6
    .line 7
    invoke-direct {v2, p0}, Lv6;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, Lorg/mozilla/geckoview/GeckoSession;->getDefaultUserAgent()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    iput-object p0, v2, Lv6;->l:Ljava/lang/Object;

    .line 15
    .line 16
    invoke-direct {v1, p1, v2}, Lm5;-><init>(Landroid/content/Context;Lwl;)V

    .line 17
    .line 18
    .line 19
    invoke-direct {v0, v1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;-><init>(Lwl;)V

    .line 20
    .line 21
    .line 22
    return-object v0
.end method

.method public static synthetic c(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$init$3(Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private createExoPlayer(Ljava/lang/String;)V
    .locals 37

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    new-instance v2, Lwx;

    .line 15
    .line 16
    invoke-direct {v2, v0}, Lwx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 17
    .line 18
    .line 19
    iput-object v2, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentListener:Lwx;

    .line 20
    .line 21
    new-instance v2, Lvx;

    .line 22
    .line 23
    invoke-direct {v2, v0}, Lvx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 24
    .line 25
    .line 26
    iput-object v2, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lvx;

    .line 27
    .line 28
    const-wide/16 v2, 0x0

    .line 29
    .line 30
    iput-wide v2, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 31
    .line 32
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    const/4 v5, 0x0

    .line 42
    if-nez v1, :cond_0

    .line 43
    .line 44
    move-object v6, v5

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    :goto_0
    new-instance v7, Ljava/util/HashMap;

    .line 51
    .line 52
    const/16 v8, 0x8

    .line 53
    .line 54
    invoke-direct {v7, v8}, Ljava/util/HashMap;-><init>(I)V

    .line 55
    .line 56
    .line 57
    const/4 v8, 0x0

    .line 58
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v9

    .line 62
    const-wide/32 v10, 0xf4240

    .line 63
    .line 64
    .line 65
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 66
    .line 67
    .line 68
    move-result-object v10

    .line 69
    invoke-virtual {v7, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    const/4 v9, 0x2

    .line 73
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object v10

    .line 77
    invoke-virtual {v7, v10, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    const/4 v10, 0x3

    .line 81
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v11

    .line 85
    invoke-virtual {v7, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    const/16 v18, 0x4

    .line 89
    .line 90
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v11

    .line 94
    invoke-virtual {v7, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    const/4 v11, 0x5

    .line 98
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 99
    .line 100
    .line 101
    move-result-object v11

    .line 102
    invoke-virtual {v7, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    const/16 v11, 0xa

    .line 106
    .line 107
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 108
    .line 109
    .line 110
    move-result-object v11

    .line 111
    invoke-virtual {v7, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    const/16 v11, 0x9

    .line 115
    .line 116
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 117
    .line 118
    .line 119
    move-result-object v11

    .line 120
    invoke-virtual {v7, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    const/4 v11, 0x7

    .line 124
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object v11

    .line 128
    invoke-virtual {v7, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    new-instance v4, Len;

    .line 132
    .line 133
    invoke-direct {v4, v6, v7}, Len;-><init>(Landroid/content/Context;Ljava/util/HashMap;)V

    .line 134
    .line 135
    .line 136
    new-instance v6, Lto;

    .line 137
    .line 138
    new-instance v7, Loy2;

    .line 139
    .line 140
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 141
    .line 142
    .line 143
    invoke-direct {v6, v1, v7}, Lto;-><init>(Landroid/content/Context;Loy2;)V

    .line 144
    .line 145
    .line 146
    iput-object v6, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Lto;

    .line 147
    .line 148
    new-array v6, v9, [Lay;

    .line 149
    .line 150
    iput-object v6, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lay;

    .line 151
    .line 152
    new-instance v6, Ldy;

    .line 153
    .line 154
    iget-object v7, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lvx;

    .line 155
    .line 156
    invoke-direct {v6, v9, v7}, Lay;-><init>(ILvx;)V

    .line 157
    .line 158
    .line 159
    const/4 v7, 0x1

    .line 160
    iput v7, v6, Ldy;->O:I

    .line 161
    .line 162
    new-instance v11, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 163
    .line 164
    invoke-direct {v11}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 165
    .line 166
    .line 167
    iput-object v11, v6, Ldy;->Q:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 168
    .line 169
    iput-object v5, v6, Ldy;->R:[B

    .line 170
    .line 171
    const-class v11, Ldy;

    .line 172
    .line 173
    invoke-virtual {v11}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v11

    .line 177
    iput-object v11, v6, Lay;->C:Ljava/lang/String;

    .line 178
    .line 179
    iput-object v6, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 180
    .line 181
    new-instance v6, Lox;

    .line 182
    .line 183
    iget-object v11, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lvx;

    .line 184
    .line 185
    invoke-direct {v6, v7, v11}, Lay;-><init>(ILvx;)V

    .line 186
    .line 187
    .line 188
    const-class v11, Lox;

    .line 189
    .line 190
    invoke-virtual {v11}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v11

    .line 194
    iput-object v11, v6, Lay;->C:Ljava/lang/String;

    .line 195
    .line 196
    iput-object v6, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lox;

    .line 197
    .line 198
    iget-object v11, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lay;

    .line 199
    .line 200
    iget-object v12, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 201
    .line 202
    aput-object v12, v11, v8

    .line 203
    .line 204
    aput-object v6, v11, v7

    .line 205
    .line 206
    new-instance v6, Ljava/util/HashMap;

    .line 207
    .line 208
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 209
    .line 210
    .line 211
    sget-object v11, Lsk0;->c:Lsk0;

    .line 212
    .line 213
    iget-object v11, v11, Lsk0;->a:Ljava/lang/String;

    .line 214
    .line 215
    const/high16 v12, 0x8980000

    .line 216
    .line 217
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 218
    .line 219
    .line 220
    move-result-object v12

    .line 221
    invoke-virtual {v6, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move v11, v10

    .line 225
    new-instance v10, Llm;

    .line 226
    .line 227
    invoke-direct {v10}, Llm;-><init>()V

    .line 228
    .line 229
    .line 230
    const-string v12, "bufferForPlaybackMs"

    .line 231
    .line 232
    const/16 v13, 0x3e8

    .line 233
    .line 234
    const-string v14, "0"

    .line 235
    .line 236
    invoke-static {v12, v13, v8, v14}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 237
    .line 238
    .line 239
    const-string v15, "bufferForPlaybackAfterRebufferMs"

    .line 240
    .line 241
    const/16 v9, 0x7d0

    .line 242
    .line 243
    invoke-static {v15, v9, v8, v14}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 244
    .line 245
    .line 246
    const-string v14, "minBufferMs"

    .line 247
    .line 248
    move/from16 v17, v11

    .line 249
    .line 250
    const/16 v11, 0x1388

    .line 251
    .line 252
    invoke-static {v14, v11, v13, v12}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 253
    .line 254
    .line 255
    invoke-static {v14, v11, v9, v15}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 256
    .line 257
    .line 258
    const-string v12, "maxBufferMs"

    .line 259
    .line 260
    const/16 v13, 0x2710

    .line 261
    .line 262
    invoke-static {v12, v13, v11, v14}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 263
    .line 264
    .line 265
    move v15, v9

    .line 266
    new-instance v9, Lun;

    .line 267
    .line 268
    move v12, v11

    .line 269
    move v14, v13

    .line 270
    move/from16 v16, v8

    .line 271
    .line 272
    move/from16 v8, v17

    .line 273
    .line 274
    move-object/from16 v17, v6

    .line 275
    .line 276
    const/4 v6, 0x2

    .line 277
    invoke-direct/range {v9 .. v17}, Lun;-><init>(Llm;IIIIIZLjava/util/Map;)V

    .line 278
    .line 279
    .line 280
    move-object v10, v9

    .line 281
    move/from16 v9, v16

    .line 282
    .line 283
    new-instance v11, Lsx;

    .line 284
    .line 285
    invoke-direct {v11, v0}, Lsx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 286
    .line 287
    .line 288
    new-instance v12, Lbu;

    .line 289
    .line 290
    invoke-direct {v12, v1}, Lbu;-><init>(Landroid/content/Context;)V

    .line 291
    .line 292
    .line 293
    iget-boolean v13, v12, Lbu;->w:Z

    .line 294
    .line 295
    xor-int/2addr v13, v7

    .line 296
    invoke-static {v13}, Lza2;->p(Z)V

    .line 297
    .line 298
    .line 299
    new-instance v13, Lau;

    .line 300
    .line 301
    invoke-direct {v13, v11, v8}, Lau;-><init>(Ljava/lang/Object;I)V

    .line 302
    .line 303
    .line 304
    iput-object v13, v12, Lbu;->c:Lrv0;

    .line 305
    .line 306
    iget-object v11, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Lto;

    .line 307
    .line 308
    iget-boolean v13, v12, Lbu;->w:Z

    .line 309
    .line 310
    xor-int/2addr v13, v7

    .line 311
    invoke-static {v13}, Lza2;->p(Z)V

    .line 312
    .line 313
    .line 314
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 315
    .line 316
    .line 317
    new-instance v13, Lau;

    .line 318
    .line 319
    invoke-direct {v13, v11, v6}, Lau;-><init>(Ljava/lang/Object;I)V

    .line 320
    .line 321
    .line 322
    iput-object v13, v12, Lbu;->e:Lrv0;

    .line 323
    .line 324
    iget-boolean v11, v12, Lbu;->w:Z

    .line 325
    .line 326
    xor-int/2addr v11, v7

    .line 327
    invoke-static {v11}, Lza2;->p(Z)V

    .line 328
    .line 329
    .line 330
    new-instance v11, Lau;

    .line 331
    .line 332
    const/4 v13, 0x0

    .line 333
    invoke-direct {v11, v10, v13}, Lau;-><init>(Ljava/lang/Object;I)V

    .line 334
    .line 335
    .line 336
    iput-object v11, v12, Lbu;->f:Lrv0;

    .line 337
    .line 338
    iget-boolean v10, v12, Lbu;->w:Z

    .line 339
    .line 340
    xor-int/2addr v10, v7

    .line 341
    invoke-static {v10}, Lza2;->p(Z)V

    .line 342
    .line 343
    .line 344
    sget-object v10, Lic;->a:Lfc;

    .line 345
    .line 346
    if-eq v4, v10, :cond_1

    .line 347
    .line 348
    move v10, v7

    .line 349
    goto :goto_1

    .line 350
    :cond_1
    move v10, v9

    .line 351
    :goto_1
    invoke-static {v10}, Lza2;->f(Z)V

    .line 352
    .line 353
    .line 354
    new-instance v10, Lau;

    .line 355
    .line 356
    invoke-direct {v10, v4, v7}, Lau;-><init>(Ljava/lang/Object;I)V

    .line 357
    .line 358
    .line 359
    iput-object v10, v12, Lbu;->g:Lrv0;

    .line 360
    .line 361
    iget-boolean v4, v12, Lbu;->w:Z

    .line 362
    .line 363
    xor-int/2addr v4, v7

    .line 364
    invoke-static {v4}, Lza2;->p(Z)V

    .line 365
    .line 366
    .line 367
    iput-boolean v7, v12, Lbu;->w:Z

    .line 368
    .line 369
    new-instance v4, Lqu;

    .line 370
    .line 371
    invoke-direct {v4, v12}, Lqu;-><init>(Lbu;)V

    .line 372
    .line 373
    .line 374
    iput-object v4, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 375
    .line 376
    iget-object v4, v4, Lqu;->m:Lf80;

    .line 377
    .line 378
    invoke-virtual {v4, v0}, Lf80;->a(Ljava/lang/Object;)V

    .line 379
    .line 380
    .line 381
    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 382
    .line 383
    .line 384
    move-result-object v4

    .line 385
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->buildDataSourceFactory(Landroid/content/Context;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    .line 386
    .line 387
    .line 388
    move-result-object v1

    .line 389
    new-instance v10, Loy2;

    .line 390
    .line 391
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 392
    .line 393
    .line 394
    sget-object v11, Lv40;->j:Ls40;

    .line 395
    .line 396
    sget-object v11, Lzn0;->m:Lzn0;

    .line 397
    .line 398
    sget-object v12, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 399
    .line 400
    new-instance v12, Luc0;

    .line 401
    .line 402
    invoke-direct {v12}, Luc0;-><init>()V

    .line 403
    .line 404
    .line 405
    sget-object v25, Lxc0;->a:Lxc0;

    .line 406
    .line 407
    if-eqz v4, :cond_2

    .line 408
    .line 409
    new-instance v13, Lwc0;

    .line 410
    .line 411
    invoke-direct {v13, v4, v11}, Lwc0;-><init>(Landroid/net/Uri;Lv40;)V

    .line 412
    .line 413
    .line 414
    move-object/from16 v22, v13

    .line 415
    .line 416
    goto :goto_2

    .line 417
    :cond_2
    move-object/from16 v22, v5

    .line 418
    .line 419
    :goto_2
    new-instance v19, Lzc0;

    .line 420
    .line 421
    new-instance v4, Ltc0;

    .line 422
    .line 423
    invoke-direct {v4, v10}, Lsc0;-><init>(Loy2;)V

    .line 424
    .line 425
    .line 426
    new-instance v10, Lvc0;

    .line 427
    .line 428
    invoke-direct {v10, v12}, Lvc0;-><init>(Luc0;)V

    .line 429
    .line 430
    .line 431
    sget-object v24, Led0;->A:Led0;

    .line 432
    .line 433
    const-string v20, ""

    .line 434
    .line 435
    move-object/from16 v21, v4

    .line 436
    .line 437
    move-object/from16 v23, v10

    .line 438
    .line 439
    invoke-direct/range {v19 .. v25}, Lzc0;-><init>(Ljava/lang/String;Ltc0;Lwc0;Lvc0;Led0;Lxc0;)V

    .line 440
    .line 441
    .line 442
    move-object/from16 v13, v22

    .line 443
    .line 444
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 445
    .line 446
    .line 447
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 448
    .line 449
    .line 450
    iget-object v4, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->b:Li;

    .line 451
    .line 452
    if-nez v4, :cond_3

    .line 453
    .line 454
    new-instance v4, Li;

    .line 455
    .line 456
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 457
    .line 458
    .line 459
    new-instance v10, Loy2;

    .line 460
    .line 461
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 462
    .line 463
    .line 464
    iput-object v10, v4, Li;->c:Ljava/lang/Object;

    .line 465
    .line 466
    iput v8, v4, Li;->b:I

    .line 467
    .line 468
    iput-object v4, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->b:Li;

    .line 469
    .line 470
    :cond_3
    iget-object v4, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->b:Li;

    .line 471
    .line 472
    iget-boolean v8, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->c:Z

    .line 473
    .line 474
    iput-boolean v8, v4, Li;->a:Z

    .line 475
    .line 476
    iget v8, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->d:I

    .line 477
    .line 478
    iput v8, v4, Li;->b:I

    .line 479
    .line 480
    iget-object v8, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->e:Llg0;

    .line 481
    .line 482
    iget-object v10, v13, Lwc0;->c:Ljava/util/List;

    .line 483
    .line 484
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    .line 485
    .line 486
    .line 487
    move-result v11

    .line 488
    const/16 v12, 0x11

    .line 489
    .line 490
    if-nez v11, :cond_4

    .line 491
    .line 492
    new-instance v11, Lm5;

    .line 493
    .line 494
    invoke-direct {v11, v12, v8, v10}, Lm5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 495
    .line 496
    .line 497
    move-object v8, v11

    .line 498
    :cond_4
    new-instance v26, Lt10;

    .line 499
    .line 500
    iget-object v10, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->a:Ly31;

    .line 501
    .line 502
    iget-object v11, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->g:Lbh;

    .line 503
    .line 504
    iget-object v13, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->h:Lfi;

    .line 505
    .line 506
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 507
    .line 508
    .line 509
    iget-object v13, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->i:Ltm2;

    .line 510
    .line 511
    iget-object v14, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->f:Lsm;

    .line 512
    .line 513
    iget-object v15, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->a:Ly31;

    .line 514
    .line 515
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 516
    .line 517
    .line 518
    new-instance v14, Lon;

    .line 519
    .line 520
    invoke-direct {v14, v15, v13, v8}, Lon;-><init>(Ly31;Ltm2;La20;)V

    .line 521
    .line 522
    .line 523
    iget-wide v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->l:J

    .line 524
    .line 525
    iget-boolean v15, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->j:Z

    .line 526
    .line 527
    iget v1, v1, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->k:I

    .line 528
    .line 529
    move/from16 v36, v1

    .line 530
    .line 531
    move-object/from16 v29, v4

    .line 532
    .line 533
    move-wide/from16 v33, v5

    .line 534
    .line 535
    move-object/from16 v28, v10

    .line 536
    .line 537
    move-object/from16 v30, v11

    .line 538
    .line 539
    move-object/from16 v31, v13

    .line 540
    .line 541
    move-object/from16 v32, v14

    .line 542
    .line 543
    move/from16 v35, v15

    .line 544
    .line 545
    move-object/from16 v27, v19

    .line 546
    .line 547
    invoke-direct/range {v26 .. v36}, Lt10;-><init>(Lzc0;Ly31;Li;Lbh;Ltm2;Lon;JZI)V

    .line 548
    .line 549
    .line 550
    iget-object v1, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 551
    .line 552
    check-cast v1, Lqu;

    .line 553
    .line 554
    invoke-virtual {v1}, Lqu;->C()V

    .line 555
    .line 556
    .line 557
    invoke-virtual {v1, v7, v9}, Lqu;->z(IZ)V

    .line 558
    .line 559
    .line 560
    iget-object v1, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 561
    .line 562
    check-cast v1, Lqu;

    .line 563
    .line 564
    invoke-virtual {v1}, Lqu;->C()V

    .line 565
    .line 566
    .line 567
    invoke-static/range {v26 .. v26}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 568
    .line 569
    .line 570
    move-result-object v4

    .line 571
    invoke-virtual {v1}, Lqu;->C()V

    .line 572
    .line 573
    .line 574
    invoke-virtual {v1}, Lqu;->C()V

    .line 575
    .line 576
    .line 577
    iget-object v5, v1, Lqu;->Y:Ldk0;

    .line 578
    .line 579
    invoke-virtual {v1, v5}, Lqu;->l(Ldk0;)I

    .line 580
    .line 581
    .line 582
    invoke-virtual {v1}, Lqu;->i()J

    .line 583
    .line 584
    .line 585
    iget v5, v1, Lqu;->G:I

    .line 586
    .line 587
    add-int/2addr v5, v7

    .line 588
    iput v5, v1, Lqu;->G:I

    .line 589
    .line 590
    iget-object v5, v1, Lqu;->p:Ljava/util/ArrayList;

    .line 591
    .line 592
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 593
    .line 594
    .line 595
    new-instance v6, Ljava/util/ArrayList;

    .line 596
    .line 597
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 598
    .line 599
    .line 600
    move v10, v9

    .line 601
    :goto_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 602
    .line 603
    .line 604
    move-result v11

    .line 605
    if-ge v10, v11, :cond_5

    .line 606
    .line 607
    new-instance v11, Lzd0;

    .line 608
    .line 609
    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 610
    .line 611
    .line 612
    move-result-object v13

    .line 613
    check-cast v13, Lvc;

    .line 614
    .line 615
    iget-boolean v14, v1, Lqu;->q:Z

    .line 616
    .line 617
    invoke-direct {v11, v13, v14}, Lzd0;-><init>(Lvc;Z)V

    .line 618
    .line 619
    .line 620
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 621
    .line 622
    .line 623
    new-instance v13, Lnu;

    .line 624
    .line 625
    iget-object v14, v11, Lzd0;->b:Ljava/lang/Object;

    .line 626
    .line 627
    iget-object v11, v11, Lzd0;->a:Lub0;

    .line 628
    .line 629
    invoke-direct {v13, v14, v11}, Lnu;-><init>(Ljava/lang/Object;Lub0;)V

    .line 630
    .line 631
    .line 632
    invoke-virtual {v5, v10, v13}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 633
    .line 634
    .line 635
    add-int/lit8 v10, v10, 0x1

    .line 636
    .line 637
    goto :goto_3

    .line 638
    :cond_5
    iget-object v4, v1, Lqu;->K:Lrs0;

    .line 639
    .line 640
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 641
    .line 642
    .line 643
    move-result v10

    .line 644
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 645
    .line 646
    .line 647
    new-instance v11, Lrs0;

    .line 648
    .line 649
    new-instance v13, Ljava/util/Random;

    .line 650
    .line 651
    iget-object v4, v4, Lrs0;->a:Ljava/util/Random;

    .line 652
    .line 653
    invoke-virtual {v4}, Ljava/util/Random;->nextLong()J

    .line 654
    .line 655
    .line 656
    move-result-wide v14

    .line 657
    invoke-direct {v13, v14, v15}, Ljava/util/Random;-><init>(J)V

    .line 658
    .line 659
    .line 660
    invoke-direct {v11, v13}, Lrs0;-><init>(Ljava/util/Random;)V

    .line 661
    .line 662
    .line 663
    invoke-virtual {v11, v10}, Lrs0;->a(I)Lrs0;

    .line 664
    .line 665
    .line 666
    move-result-object v4

    .line 667
    iput-object v4, v1, Lqu;->K:Lrs0;

    .line 668
    .line 669
    new-instance v4, Lwk0;

    .line 670
    .line 671
    iget-object v10, v1, Lqu;->K:Lrs0;

    .line 672
    .line 673
    invoke-direct {v4, v5, v10}, Lwk0;-><init>(Ljava/util/ArrayList;Lrs0;)V

    .line 674
    .line 675
    .line 676
    invoke-virtual {v4}, Lzx0;->p()Z

    .line 677
    .line 678
    .line 679
    move-result v5

    .line 680
    const/4 v10, -0x1

    .line 681
    iget v11, v4, Lwk0;->d:I

    .line 682
    .line 683
    if-nez v5, :cond_7

    .line 684
    .line 685
    if-ge v10, v11, :cond_6

    .line 686
    .line 687
    goto :goto_4

    .line 688
    :cond_6
    new-instance v0, Lyq;

    .line 689
    .line 690
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 691
    .line 692
    .line 693
    throw v0

    .line 694
    :cond_7
    :goto_4
    invoke-virtual {v4, v9}, Lwk0;->a(Z)I

    .line 695
    .line 696
    .line 697
    move-result v5

    .line 698
    iget-object v13, v1, Lqu;->Y:Ldk0;

    .line 699
    .line 700
    invoke-virtual {v1, v4, v5, v2, v3}, Lqu;->t(Lzx0;IJ)Landroid/util/Pair;

    .line 701
    .line 702
    .line 703
    move-result-object v14

    .line 704
    invoke-virtual {v1, v13, v4, v14}, Lqu;->s(Ldk0;Lzx0;Landroid/util/Pair;)Ldk0;

    .line 705
    .line 706
    .line 707
    move-result-object v13

    .line 708
    iget v14, v13, Ldk0;->e:I

    .line 709
    .line 710
    if-ne v14, v7, :cond_8

    .line 711
    .line 712
    move v14, v7

    .line 713
    goto :goto_6

    .line 714
    :cond_8
    invoke-virtual {v4}, Lzx0;->p()Z

    .line 715
    .line 716
    .line 717
    move-result v4

    .line 718
    if-eqz v4, :cond_9

    .line 719
    .line 720
    :goto_5
    move/from16 v14, v18

    .line 721
    .line 722
    goto :goto_6

    .line 723
    :cond_9
    if-ne v5, v10, :cond_a

    .line 724
    .line 725
    goto :goto_6

    .line 726
    :cond_a
    if-lt v5, v11, :cond_b

    .line 727
    .line 728
    goto :goto_5

    .line 729
    :cond_b
    const/4 v14, 0x2

    .line 730
    :goto_6
    invoke-static {v13, v14}, Lqu;->r(Ldk0;I)Ldk0;

    .line 731
    .line 732
    .line 733
    move-result-object v4

    .line 734
    iget-object v10, v1, Lqu;->l:Lyu;

    .line 735
    .line 736
    invoke-static {v2, v3}, Lb11;->I(J)J

    .line 737
    .line 738
    .line 739
    move-result-wide v23

    .line 740
    iget-object v2, v1, Lqu;->K:Lrs0;

    .line 741
    .line 742
    iget-object v3, v10, Lyu;->o:Ltw0;

    .line 743
    .line 744
    new-instance v19, Luu;

    .line 745
    .line 746
    move-object/from16 v21, v2

    .line 747
    .line 748
    move/from16 v22, v5

    .line 749
    .line 750
    move-object/from16 v20, v6

    .line 751
    .line 752
    invoke-direct/range {v19 .. v24}, Luu;-><init>(Ljava/util/ArrayList;Lrs0;IJ)V

    .line 753
    .line 754
    .line 755
    move-object/from16 v2, v19

    .line 756
    .line 757
    invoke-virtual {v3, v12, v2}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 758
    .line 759
    .line 760
    move-result-object v2

    .line 761
    invoke-virtual {v2}, Lsw0;->b()V

    .line 762
    .line 763
    .line 764
    iget-object v2, v1, Lqu;->Y:Ldk0;

    .line 765
    .line 766
    iget-object v2, v2, Ldk0;->b:Lmd0;

    .line 767
    .line 768
    iget-object v2, v2, Lmd0;->a:Ljava/lang/Object;

    .line 769
    .line 770
    iget-object v3, v4, Ldk0;->b:Lmd0;

    .line 771
    .line 772
    iget-object v3, v3, Lmd0;->a:Ljava/lang/Object;

    .line 773
    .line 774
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 775
    .line 776
    .line 777
    move-result v2

    .line 778
    if-nez v2, :cond_c

    .line 779
    .line 780
    iget-object v2, v1, Lqu;->Y:Ldk0;

    .line 781
    .line 782
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 783
    .line 784
    invoke-virtual {v2}, Lzx0;->p()Z

    .line 785
    .line 786
    .line 787
    move-result v2

    .line 788
    if-nez v2, :cond_c

    .line 789
    .line 790
    move/from16 v30, v7

    .line 791
    .line 792
    goto :goto_7

    .line 793
    :cond_c
    move/from16 v30, v9

    .line 794
    .line 795
    :goto_7
    invoke-virtual {v1, v4}, Lqu;->j(Ldk0;)J

    .line 796
    .line 797
    .line 798
    move-result-wide v32

    .line 799
    const/16 v34, -0x1

    .line 800
    .line 801
    const/16 v29, 0x0

    .line 802
    .line 803
    const/16 v31, 0x4

    .line 804
    .line 805
    move-object/from16 v27, v1

    .line 806
    .line 807
    move-object/from16 v28, v4

    .line 808
    .line 809
    invoke-virtual/range {v27 .. v34}, Lqu;->A(Ldk0;IZIJI)V

    .line 810
    .line 811
    .line 812
    iget-object v1, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 813
    .line 814
    check-cast v1, Lqu;

    .line 815
    .line 816
    invoke-virtual {v1}, Lqu;->C()V

    .line 817
    .line 818
    .line 819
    iget-object v2, v1, Lqu;->Y:Ldk0;

    .line 820
    .line 821
    iget v3, v2, Ldk0;->e:I

    .line 822
    .line 823
    if-eq v3, v7, :cond_d

    .line 824
    .line 825
    goto :goto_9

    .line 826
    :cond_d
    const/4 v8, 0x0

    .line 827
    invoke-virtual {v2, v8}, Ldk0;->f(Lzt;)Ldk0;

    .line 828
    .line 829
    .line 830
    move-result-object v2

    .line 831
    iget-object v3, v2, Ldk0;->a:Lzx0;

    .line 832
    .line 833
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 834
    .line 835
    .line 836
    move-result v3

    .line 837
    if-eqz v3, :cond_e

    .line 838
    .line 839
    move/from16 v9, v18

    .line 840
    .line 841
    goto :goto_8

    .line 842
    :cond_e
    const/4 v9, 0x2

    .line 843
    :goto_8
    invoke-static {v2, v9}, Lqu;->r(Ldk0;I)Ldk0;

    .line 844
    .line 845
    .line 846
    move-result-object v20

    .line 847
    iget v2, v1, Lqu;->G:I

    .line 848
    .line 849
    add-int/2addr v2, v7

    .line 850
    iput v2, v1, Lqu;->G:I

    .line 851
    .line 852
    iget-object v2, v1, Lqu;->l:Lyu;

    .line 853
    .line 854
    iget-object v2, v2, Lyu;->o:Ltw0;

    .line 855
    .line 856
    const/16 v3, 0x1d

    .line 857
    .line 858
    invoke-virtual {v2, v3}, Ltw0;->a(I)Lsw0;

    .line 859
    .line 860
    .line 861
    move-result-object v2

    .line 862
    invoke-virtual {v2}, Lsw0;->b()V

    .line 863
    .line 864
    .line 865
    const-wide v24, -0x7fffffffffffffffL    # -4.9E-324

    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    const/16 v26, -0x1

    .line 871
    .line 872
    const/16 v21, 0x1

    .line 873
    .line 874
    const/16 v22, 0x0

    .line 875
    .line 876
    const/16 v23, 0x5

    .line 877
    .line 878
    move-object/from16 v19, v1

    .line 879
    .line 880
    invoke-virtual/range {v19 .. v26}, Lqu;->A(Ldk0;IZIJI)V

    .line 881
    .line 882
    .line 883
    :goto_9
    iput-boolean v7, v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 884
    .line 885
    return-void
.end method

.method public static synthetic d(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getDuration$0()Ljava/lang/Long;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic e(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$pause$9()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$play$8()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic g(Lyy0;ILhz0;)Z
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getTrackStatusString$1(Lyy0;ILhz0;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private static getAdaptiveSupportString(II)Ljava/lang/String;
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    if-ge p0, v0, :cond_0

    .line 3
    .line 4
    const-string p0, "N/A"

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_0
    if-eqz p1, :cond_3

    .line 8
    .line 9
    const/16 p0, 0x8

    .line 10
    .line 11
    if-eq p1, p0, :cond_2

    .line 12
    .line 13
    const/16 p0, 0x10

    .line 14
    .line 15
    if-eq p1, p0, :cond_1

    .line 16
    .line 17
    const-string p0, "?"

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_1
    const-string p0, "YES"

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_2
    const-string p0, "YES_NOT_SEAMLESS"

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_3
    const-string p0, "NO"

    .line 27
    .line 28
    return-object p0
.end method

.method private getDuration()J
    .locals 2

    .line 1
    new-instance v0, Lrx;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, v1}, Lrx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Ljava/lang/Long;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    return-wide v0
.end method

.method private static getFormatSupportString(I)Ljava/lang/String;
    .locals 1

    .line 1
    if-eqz p0, :cond_4

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p0, v0, :cond_3

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-eq p0, v0, :cond_2

    .line 8
    .line 9
    const/4 v0, 0x3

    .line 10
    if-eq p0, v0, :cond_1

    .line 11
    .line 12
    const/4 v0, 0x4

    .line 13
    if-eq p0, v0, :cond_0

    .line 14
    .line 15
    const-string p0, "?"

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    const-string p0, "YES"

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_1
    const-string p0, "NO_EXCEEDS_CAPABILITIES"

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_2
    const-string p0, "NO_UNSUPPORTED_DRM"

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_3
    const-string p0, "NO_UNSUPPORTED_TYPE"

    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_4
    const-string p0, "NO"

    .line 31
    .line 32
    return-object p0
.end method

.method private static getStateString(I)Ljava/lang/String;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p0, v0, :cond_3

    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    if-eq p0, v0, :cond_2

    .line 6
    .line 7
    const/4 v0, 0x3

    .line 8
    if-eq p0, v0, :cond_1

    .line 9
    .line 10
    const/4 v0, 0x4

    .line 11
    if-eq p0, v0, :cond_0

    .line 12
    .line 13
    const-string p0, "?"

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_0
    const-string p0, "E"

    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_1
    const-string p0, "R"

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_2
    const-string p0, "B"

    .line 23
    .line 24
    return-object p0

    .line 25
    :cond_3
    const-string p0, "I"

    .line 26
    .line 27
    return-object p0
.end method

.method private static getTrackStatusString(Ljava/util/List;Lyy0;I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lhz0;",
            ">;",
            "Lyy0;",
            "I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    new-instance v0, Ltx;

    .line 14
    .line 15
    invoke-direct {v0, p1, p2}, Ltx;-><init>(Lyy0;I)V

    .line 16
    .line 17
    .line 18
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-eqz p0, :cond_0

    .line 23
    .line 24
    const/4 p0, 0x1

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 p0, 0x0

    .line 27
    :goto_0
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getTrackStatusString(Z)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    return-object p0
.end method

.method private static getTrackStatusString(Z)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 32
    const-string p0, "[X]"

    return-object p0

    :cond_0
    const-string p0, "[ ]"

    return-object p0
.end method

.method private static getTrackTypeString(I)Ljava/lang/String;
    .locals 0

    .line 1
    packed-switch p0, :pswitch_data_0

    .line 2
    .line 3
    .line 4
    const-string p0, "?"

    .line 5
    .line 6
    return-object p0

    .line 7
    :pswitch_0
    const-string p0, "C"

    .line 8
    .line 9
    return-object p0

    .line 10
    :pswitch_1
    const-string p0, "M"

    .line 11
    .line 12
    return-object p0

    .line 13
    :pswitch_2
    const-string p0, "I"

    .line 14
    .line 15
    return-object p0

    .line 16
    :pswitch_3
    const-string p0, "T"

    .line 17
    .line 18
    return-object p0

    .line 19
    :pswitch_4
    const-string p0, "V"

    .line 20
    .line 21
    return-object p0

    .line 22
    :pswitch_5
    const-string p0, "A"

    .line 23
    .line 24
    return-object p0

    .line 25
    :pswitch_6
    const-string p0, "D"

    .line 26
    .line 27
    return-object p0

    .line 28
    :pswitch_7
    const-string p0, "U"

    .line 29
    .line 30
    return-object p0

    .line 31
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic h(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$release$10()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private hasMappedTrack(Liz0;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Lto;

    .line 2
    .line 3
    iget-object p0, p0, Lto;->c:Lnb0;

    .line 4
    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const-string p0, "GeckoHlsPlayer"

    .line 8
    .line 9
    const-string p1, "No mapped track"

    .line 10
    .line 11
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public static synthetic i(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$seek$5(J)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private isPlayerThread()Z
    .locals 1

    .line 1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-ne v0, p0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :cond_0
    const/4 p0, 0x0

    .line 20
    return p0
.end method

.method public static synthetic j(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Landroid/os/Handler;Llu;Llu;Llu;Llu;)[Lqo0;
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$createExoPlayer$2(Landroid/os/Handler;Lb21;Lj9;Lkx0;Lif0;)[Lqo0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic k(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$resume$7()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentListener:Lwx;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic lambda$createExoPlayer$2(Landroid/os/Handler;Lb21;Lj9;Lkx0;Lif0;)[Lqo0;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lay;

    .line 2
    .line 3
    return-object p0
.end method

.method private synthetic lambda$getBufferedPosition$4()Ljava/lang/Long;
    .locals 6

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 2
    .line 3
    const-wide/16 v0, 0x0

    .line 4
    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    check-cast p0, Lqu;

    .line 9
    .line 10
    invoke-virtual {p0}, Lqu;->c()J

    .line 11
    .line 12
    .line 13
    move-result-wide v2

    .line 14
    const-wide/16 v4, 0x3e8

    .line 15
    .line 16
    mul-long/2addr v2, v4

    .line 17
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 18
    .line 19
    .line 20
    move-result-wide v0

    .line 21
    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method private synthetic lambda$getDuration$0()Ljava/lang/Long;
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isLiveStream()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 14
    .line 15
    check-cast p0, Lqu;

    .line 16
    .line 17
    invoke-virtual {p0}, Lqu;->m()J

    .line 18
    .line 19
    .line 20
    move-result-wide v3

    .line 21
    const-wide/16 v5, 0x3e8

    .line 22
    .line 23
    mul-long/2addr v3, v5

    .line 24
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 25
    .line 26
    .line 27
    move-result-wide v1

    .line 28
    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method

.method private static lambda$getTrackStatusString$1(Lyy0;ILhz0;)Z
    .locals 1

    .line 1
    iget-object v0, p2, Lhz0;->b:Lyy0;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lyy0;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    iget-object p0, p2, Lhz0;->e:[Z

    .line 10
    .line 11
    aget-boolean p0, p0, p1

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method private synthetic lambda$init$3(Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->createExoPlayer(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private synthetic lambda$pause$9()V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 2
    .line 3
    sget-object v1, Lyx;->k:Lyx;

    .line 4
    .line 5
    if-eq v0, v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    sget-object v0, Lyx;->j:Lyx;

    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 11
    .line 12
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method private synthetic lambda$play$8()V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 2
    .line 3
    sget-object v1, Lyx;->k:Lyx;

    .line 4
    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 9
    .line 10
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method private lambda$release$10()V
    .locals 9

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    if-eqz v0, :cond_8

    .line 6
    .line 7
    check-cast v0, Lqu;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lqu;->u(Lpk0;)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 13
    .line 14
    check-cast v0, Lqu;

    .line 15
    .line 16
    invoke-virtual {v0}, Lqu;->C()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v2}, Lqu;->y(Lzt;)V

    .line 20
    .line 21
    .line 22
    new-instance v3, Lhk;

    .line 23
    .line 24
    sget-object v4, Lzn0;->m:Lzn0;

    .line 25
    .line 26
    iget-object v0, v0, Lqu;->Y:Ldk0;

    .line 27
    .line 28
    iget-wide v5, v0, Ldk0;->s:J

    .line 29
    .line 30
    invoke-direct {v3, v4}, Lhk;-><init>(Ljava/util/List;)V

    .line 31
    .line 32
    .line 33
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 34
    .line 35
    check-cast v0, Lqu;

    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    const-string v3, "ExoPlayerImpl"

    .line 41
    .line 42
    new-instance v4, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    const-string v5, "Release "

    .line 45
    .line 46
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 50
    .line 51
    .line 52
    move-result v5

    .line 53
    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v5

    .line 57
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    const-string v5, " [AndroidXMedia3/1.11.0] ["

    .line 61
    .line 62
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    sget-object v5, Lb11;->a:Ljava/lang/String;

    .line 66
    .line 67
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string v5, "] ["

    .line 71
    .line 72
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    sget-object v5, Lad0;->a:Ljava/util/HashSet;

    .line 76
    .line 77
    const-class v5, Lad0;

    .line 78
    .line 79
    monitor-enter v5

    .line 80
    :try_start_0
    sget-object v6, Lad0;->b:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    .line 82
    monitor-exit v5

    .line 83
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string v5, "]"

    .line 87
    .line 88
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    invoke-static {v3, v4}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v0}, Lqu;->C()V

    .line 99
    .line 100
    .line 101
    iget-object v3, v0, Lqu;->x:Lb8;

    .line 102
    .line 103
    invoke-virtual {v3}, Lb8;->e()V

    .line 104
    .line 105
    .line 106
    iget-object v3, v0, Lqu;->y:Lr31;

    .line 107
    .line 108
    invoke-virtual {v3, v1}, Lr31;->b(Z)V

    .line 109
    .line 110
    .line 111
    iget-object v3, v0, Lqu;->z:Lqe;

    .line 112
    .line 113
    invoke-virtual {v3, v1}, Lqe;->k(Z)V

    .line 114
    .line 115
    .line 116
    iget-object v3, v0, Lqu;->D:Lpu;

    .line 117
    .line 118
    if-eqz v3, :cond_0

    .line 119
    .line 120
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 121
    .line 122
    const/16 v5, 0x22

    .line 123
    .line 124
    if-lt v4, v5, :cond_0

    .line 125
    .line 126
    invoke-static {v3}, Lpu;->a(Lpu;)V

    .line 127
    .line 128
    .line 129
    :cond_0
    iget-object v3, v0, Lqu;->C:Lav0;

    .line 130
    .line 131
    iget-object v4, v3, Lav0;->f:Ljava/lang/Object;

    .line 132
    .line 133
    check-cast v4, Ltw0;

    .line 134
    .line 135
    invoke-virtual {v4}, Ltw0;->e()V

    .line 136
    .line 137
    .line 138
    iget-object v4, v3, Lav0;->a:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v4, Lqu;

    .line 141
    .line 142
    iget-object v3, v3, Lav0;->b:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v3, Lvu0;

    .line 145
    .line 146
    invoke-virtual {v4, v3}, Lqu;->u(Lpk0;)V

    .line 147
    .line 148
    .line 149
    iget-object v3, v0, Lqu;->l:Lyu;

    .line 150
    .line 151
    iget-boolean v4, v3, Lyu;->R:Z

    .line 152
    .line 153
    const/4 v5, 0x7

    .line 154
    const/4 v6, 0x1

    .line 155
    if-nez v4, :cond_2

    .line 156
    .line 157
    iget-object v4, v3, Lyu;->q:Landroid/os/Looper;

    .line 158
    .line 159
    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 160
    .line 161
    .line 162
    move-result-object v4

    .line 163
    invoke-virtual {v4}, Ljava/lang/Thread;->isAlive()Z

    .line 164
    .line 165
    .line 166
    move-result v4

    .line 167
    if-nez v4, :cond_1

    .line 168
    .line 169
    goto :goto_0

    .line 170
    :cond_1
    iput-boolean v6, v3, Lyu;->R:Z

    .line 171
    .line 172
    new-instance v4, Lxi;

    .line 173
    .line 174
    iget-object v7, v3, Lyu;->w:Lrw0;

    .line 175
    .line 176
    invoke-direct {v4, v7}, Lxi;-><init>(Lrw0;)V

    .line 177
    .line 178
    .line 179
    iget-object v7, v3, Lyu;->o:Ltw0;

    .line 180
    .line 181
    invoke-virtual {v7, v5, v4}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 182
    .line 183
    .line 184
    move-result-object v7

    .line 185
    invoke-virtual {v7}, Lsw0;->b()V

    .line 186
    .line 187
    .line 188
    iget-wide v7, v3, Lyu;->B:J

    .line 189
    .line 190
    invoke-virtual {v4, v7, v8}, Lxi;->b(J)Z

    .line 191
    .line 192
    .line 193
    move-result v3

    .line 194
    goto :goto_1

    .line 195
    :cond_2
    :goto_0
    move v3, v6

    .line 196
    :goto_1
    if-nez v3, :cond_3

    .line 197
    .line 198
    iget-object v3, v0, Lqu;->m:Lf80;

    .line 199
    .line 200
    new-instance v4, Lsm;

    .line 201
    .line 202
    const/16 v7, 0xf

    .line 203
    .line 204
    invoke-direct {v4, v7}, Lsm;-><init>(I)V

    .line 205
    .line 206
    .line 207
    const/16 v7, 0xa

    .line 208
    .line 209
    invoke-virtual {v3, v7, v4}, Lf80;->e(ILc80;)V

    .line 210
    .line 211
    .line 212
    :cond_3
    iget-object v3, v0, Lqu;->m:Lf80;

    .line 213
    .line 214
    invoke-virtual {v3}, Lf80;->d()V

    .line 215
    .line 216
    .line 217
    iget-object v3, v0, Lqu;->j:Ltw0;

    .line 218
    .line 219
    invoke-virtual {v3}, Ltw0;->e()V

    .line 220
    .line 221
    .line 222
    iget-object v3, v0, Lqu;->t:Lic;

    .line 223
    .line 224
    iget-object v4, v0, Lqu;->r:Ltm;

    .line 225
    .line 226
    invoke-interface {v3, v4}, Lic;->b(Ltm;)V

    .line 227
    .line 228
    .line 229
    iget-object v3, v0, Lqu;->Y:Ldk0;

    .line 230
    .line 231
    iget-boolean v4, v3, Ldk0;->p:Z

    .line 232
    .line 233
    if-eqz v4, :cond_4

    .line 234
    .line 235
    invoke-virtual {v3}, Ldk0;->a()Ldk0;

    .line 236
    .line 237
    .line 238
    move-result-object v3

    .line 239
    iput-object v3, v0, Lqu;->Y:Ldk0;

    .line 240
    .line 241
    :cond_4
    iget-object v3, v0, Lqu;->Y:Ldk0;

    .line 242
    .line 243
    invoke-static {v3, v6}, Lqu;->r(Ldk0;I)Ldk0;

    .line 244
    .line 245
    .line 246
    move-result-object v3

    .line 247
    iput-object v3, v0, Lqu;->Y:Ldk0;

    .line 248
    .line 249
    iget-object v4, v3, Ldk0;->b:Lmd0;

    .line 250
    .line 251
    invoke-virtual {v3, v4}, Ldk0;->c(Lmd0;)Ldk0;

    .line 252
    .line 253
    .line 254
    move-result-object v3

    .line 255
    iput-object v3, v0, Lqu;->Y:Ldk0;

    .line 256
    .line 257
    iget-wide v7, v3, Ldk0;->s:J

    .line 258
    .line 259
    iput-wide v7, v3, Ldk0;->q:J

    .line 260
    .line 261
    iget-object v3, v0, Lqu;->Y:Ldk0;

    .line 262
    .line 263
    const-wide/16 v7, 0x0

    .line 264
    .line 265
    iput-wide v7, v3, Ldk0;->r:J

    .line 266
    .line 267
    iget-object v3, v0, Lqu;->r:Ltm;

    .line 268
    .line 269
    iget-object v4, v3, Ltm;->h:Ltw0;

    .line 270
    .line 271
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 272
    .line 273
    .line 274
    new-instance v7, Lx2;

    .line 275
    .line 276
    invoke-direct {v7, v3, v5}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 277
    .line 278
    .line 279
    invoke-virtual {v4, v7}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 280
    .line 281
    .line 282
    iget-object v3, v0, Lqu;->O:Landroid/view/Surface;

    .line 283
    .line 284
    if-eqz v3, :cond_5

    .line 285
    .line 286
    invoke-virtual {v3}, Landroid/view/Surface;->release()V

    .line 287
    .line 288
    .line 289
    iput-object v2, v0, Lqu;->O:Landroid/view/Surface;

    .line 290
    .line 291
    :cond_5
    iput-boolean v6, v0, Lqu;->W:Z

    .line 292
    .line 293
    iget-object v3, v0, Lqu;->Y:Ldk0;

    .line 294
    .line 295
    iget-object v3, v3, Ldk0;->a:Lzx0;

    .line 296
    .line 297
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 298
    .line 299
    .line 300
    move-result v3

    .line 301
    if-nez v3, :cond_7

    .line 302
    .line 303
    iget-object v3, v0, Lqu;->Y:Ldk0;

    .line 304
    .line 305
    iget-object v4, v3, Ldk0;->a:Lzx0;

    .line 306
    .line 307
    iget-object v3, v3, Ldk0;->b:Lmd0;

    .line 308
    .line 309
    iget-object v3, v3, Lmd0;->a:Ljava/lang/Object;

    .line 310
    .line 311
    invoke-virtual {v4, v3}, Lzx0;->b(Ljava/lang/Object;)I

    .line 312
    .line 313
    .line 314
    move-result v3

    .line 315
    const/4 v4, -0x1

    .line 316
    if-eq v3, v4, :cond_6

    .line 317
    .line 318
    goto :goto_2

    .line 319
    :cond_6
    move v6, v1

    .line 320
    :goto_2
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 321
    .line 322
    const-string v4, "periodUid %s not found in timeline %s with size %d"

    .line 323
    .line 324
    iget-object v5, v0, Lqu;->Y:Ldk0;

    .line 325
    .line 326
    iget-object v7, v5, Ldk0;->b:Lmd0;

    .line 327
    .line 328
    iget-object v7, v7, Lmd0;->a:Ljava/lang/Object;

    .line 329
    .line 330
    iget-object v5, v5, Ldk0;->a:Lzx0;

    .line 331
    .line 332
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 333
    .line 334
    .line 335
    move-result-object v5

    .line 336
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object v5

    .line 340
    iget-object v0, v0, Lqu;->Y:Ldk0;

    .line 341
    .line 342
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 343
    .line 344
    invoke-virtual {v0}, Lzx0;->o()I

    .line 345
    .line 346
    .line 347
    move-result v0

    .line 348
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 349
    .line 350
    .line 351
    move-result-object v0

    .line 352
    filled-new-array {v7, v5, v0}, [Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    move-result-object v0

    .line 356
    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v0

    .line 360
    invoke-static {v0, v6}, Lza2;->o(Ljava/lang/String;Z)V

    .line 361
    .line 362
    .line 363
    :cond_7
    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 364
    .line 365
    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lox;

    .line 366
    .line 367
    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 368
    .line 369
    goto :goto_3

    .line 370
    :catchall_0
    move-exception p0

    .line 371
    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 372
    throw p0

    .line 373
    :cond_8
    :goto_3
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 374
    .line 375
    if-eqz v0, :cond_9

    .line 376
    .line 377
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 378
    .line 379
    .line 380
    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 381
    .line 382
    :cond_9
    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 383
    .line 384
    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 385
    .line 386
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 387
    .line 388
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 389
    .line 390
    return-void
.end method

.method private synthetic lambda$resume$7()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 7
    .line 8
    sget-object v1, Lyx;->k:Lyx;

    .line 9
    .line 10
    if-ne v0, v1, :cond_1

    .line 11
    .line 12
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 13
    .line 14
    .line 15
    :cond_1
    :goto_0
    return-void
.end method

.method private lambda$seek$5(J)Ljava/lang/Boolean;
    .locals 12

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 6
    .line 7
    .line 8
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lay;

    .line 9
    .line 10
    array-length v1, v0

    .line 11
    const/4 v2, 0x0

    .line 12
    const-wide v3, 0x7fffffffffffffffL

    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    move v5, v2

    .line 18
    move-wide v6, v3

    .line 19
    :goto_0
    const/4 v8, 0x1

    .line 20
    if-ge v5, v1, :cond_6

    .line 21
    .line 22
    aget-object v9, v0, v5

    .line 23
    .line 24
    iget-object v10, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 25
    .line 26
    if-ne v9, v10, :cond_2

    .line 27
    .line 28
    iget-object v10, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lzx;

    .line 29
    .line 30
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    iget-object v10, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 34
    .line 35
    iget v10, v10, Lxx;->a:I

    .line 36
    .line 37
    if-lez v10, :cond_1

    .line 38
    .line 39
    move v10, v8

    .line 40
    goto :goto_1

    .line 41
    :cond_1
    move v10, v2

    .line 42
    :goto_1
    if-nez v10, :cond_4

    .line 43
    .line 44
    :cond_2
    iget-object v10, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lox;

    .line 45
    .line 46
    if-ne v9, v10, :cond_5

    .line 47
    .line 48
    iget-object v10, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lzx;

    .line 49
    .line 50
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    iget-object v10, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 54
    .line 55
    iget v10, v10, Lxx;->b:I

    .line 56
    .line 57
    if-lez v10, :cond_3

    .line 58
    .line 59
    goto :goto_2

    .line 60
    :cond_3
    move v8, v2

    .line 61
    :goto_2
    if-eqz v8, :cond_5

    .line 62
    .line 63
    :cond_4
    monitor-enter v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    :try_start_1
    iget-wide v10, v9, Lay;->K:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 65
    .line 66
    :try_start_2
    monitor-exit v9

    .line 67
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(JJ)J

    .line 68
    .line 69
    .line 70
    move-result-wide v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 71
    goto :goto_3

    .line 72
    :catchall_0
    move-exception p1

    .line 73
    :try_start_3
    monitor-exit v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 74
    :try_start_4
    throw p1

    .line 75
    :cond_5
    :goto_3
    add-int/lit8 v5, v5, 0x1

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_6
    cmp-long v0, v6, v3

    .line 79
    .line 80
    if-eqz v0, :cond_7

    .line 81
    .line 82
    const-wide/high16 v0, -0x8000000000000000L

    .line 83
    .line 84
    cmp-long v0, v6, v0

    .line 85
    .line 86
    if-eqz v0, :cond_7

    .line 87
    .line 88
    move v2, v8

    .line 89
    :cond_7
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 90
    .line 91
    .line 92
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 93
    .line 94
    const-wide/16 v1, 0x3e8

    .line 95
    .line 96
    div-long/2addr p1, v1

    .line 97
    div-long/2addr v6, v1

    .line 98
    sub-long/2addr p1, v6

    .line 99
    check-cast v0, Lqu;

    .line 100
    .line 101
    invoke-virtual {v0, p1, p2}, Lqu;->v(J)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 102
    .line 103
    .line 104
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 105
    .line 106
    return-object p0

    .line 107
    :catch_0
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 108
    .line 109
    if-eqz p1, :cond_8

    .line 110
    .line 111
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 112
    .line 113
    return-object p0

    .line 114
    :cond_8
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 115
    .line 116
    if-eqz p0, :cond_9

    .line 117
    .line 118
    const/16 p1, -0xc9

    .line 119
    .line 120
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V

    .line 121
    .line 122
    .line 123
    :cond_9
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 124
    .line 125
    return-object p0
.end method

.method private synthetic lambda$suspend$6()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 7
    .line 8
    sget-object v1, Lyx;->k:Lyx;

    .line 9
    .line 10
    if-eq v0, v1, :cond_1

    .line 11
    .line 12
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 13
    .line 14
    .line 15
    :cond_1
    :goto_0
    return-void
.end method

.method public static bridge synthetic m(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic n(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic o(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic p(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lxx;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 2
    .line 3
    return-object p0
.end method

.method private static printTracks(Liz0;)V
    .locals 12

    .line 1
    iget-object v0, p0, Liz0;->a:Lv40;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const-string v1, "GeckoHlsPlayer"

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    const-string p0, "onTracksChanged : No tracks:"

    .line 12
    .line 13
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    const-string v0, "onTracksChanged : Tracks: ["

    .line 18
    .line 19
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Liz0;->a:Lv40;

    .line 23
    .line 24
    const/4 v0, 0x0

    .line 25
    invoke-virtual {p0, v0}, Lv40;->l(I)Ls40;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    move v2, v0

    .line 30
    :goto_0
    invoke-virtual {p0}, Ls40;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    if-eqz v3, :cond_7

    .line 35
    .line 36
    invoke-virtual {p0}, Ls40;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    check-cast v3, Lhz0;

    .line 41
    .line 42
    new-instance v4, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    const-string v5, "  Group#"

    .line 45
    .line 46
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    add-int/lit8 v5, v2, 0x1

    .line 50
    .line 51
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string v2, " type="

    .line 55
    .line 56
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    iget-object v2, v3, Lhz0;->b:Lyy0;

    .line 60
    .line 61
    iget-object v6, v3, Lhz0;->e:[Z

    .line 62
    .line 63
    iget-object v7, v3, Lhz0;->d:[I

    .line 64
    .line 65
    iget v2, v2, Lyy0;->c:I

    .line 66
    .line 67
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getTrackTypeString(I)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    const-string v2, ", selected="

    .line 75
    .line 76
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    array-length v2, v6

    .line 80
    move v8, v0

    .line 81
    :goto_1
    const/4 v9, 0x1

    .line 82
    if-ge v8, v2, :cond_2

    .line 83
    .line 84
    aget-boolean v10, v6, v8

    .line 85
    .line 86
    if-ne v10, v9, :cond_1

    .line 87
    .line 88
    move v2, v9

    .line 89
    goto :goto_2

    .line 90
    :cond_1
    add-int/lit8 v8, v8, 0x1

    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_2
    move v2, v0

    .line 94
    :goto_2
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v2, ", supported="

    .line 98
    .line 99
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    move v8, v0

    .line 103
    :goto_3
    array-length v10, v7

    .line 104
    const/4 v11, 0x4

    .line 105
    if-ge v8, v10, :cond_4

    .line 106
    .line 107
    aget v10, v7, v8

    .line 108
    .line 109
    if-eq v10, v11, :cond_3

    .line 110
    .line 111
    add-int/lit8 v8, v8, 0x1

    .line 112
    .line 113
    goto :goto_3

    .line 114
    :cond_3
    move v8, v9

    .line 115
    goto :goto_4

    .line 116
    :cond_4
    move v8, v0

    .line 117
    :goto_4
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    .line 126
    .line 127
    move v4, v0

    .line 128
    :goto_5
    iget v8, v3, Lhz0;->a:I

    .line 129
    .line 130
    if-ge v4, v8, :cond_6

    .line 131
    .line 132
    const-string v8, "    Track#"

    .line 133
    .line 134
    const-string v10, "selected="

    .line 135
    .line 136
    invoke-static {v4, v8, v10}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    move-result-object v8

    .line 140
    aget-boolean v10, v6, v4

    .line 141
    .line 142
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    aget v10, v7, v4

    .line 149
    .line 150
    if-eq v10, v11, :cond_5

    .line 151
    .line 152
    move v10, v0

    .line 153
    goto :goto_6

    .line 154
    :cond_5
    move v10, v9

    .line 155
    :goto_6
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    const-string v10, ", format="

    .line 159
    .line 160
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    iget-object v10, v3, Lhz0;->b:Lyy0;

    .line 164
    .line 165
    iget-object v10, v10, Lyy0;->d:[Llw;

    .line 166
    .line 167
    aget-object v10, v10, v4

    .line 168
    .line 169
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    const-string v10, ", support="

    .line 173
    .line 174
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    .line 176
    .line 177
    aget v10, v7, v4

    .line 178
    .line 179
    invoke-static {v10}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getFormatSupportString(I)Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v10

    .line 183
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v8

    .line 190
    invoke-static {v1, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    .line 192
    .line 193
    add-int/lit8 v4, v4, 0x1

    .line 194
    .line 195
    goto :goto_5

    .line 196
    :cond_6
    move v2, v5

    .line 197
    goto/16 :goto_0

    .line 198
    .line 199
    :cond_7
    const-string p0, "]"

    .line 200
    .line 201
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    .line 203
    .line 204
    return-void
.end method

.method public static bridge synthetic q(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static bridge synthetic r(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private resumeExoplayer()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 15
    .line 16
    check-cast v0, Lqu;

    .line 17
    .line 18
    invoke-virtual {v0}, Lqu;->C()V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    invoke-virtual {v0, p0, p0}, Lqu;->z(IZ)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method private runOnPlayerThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public static bridge synthetic s(Z)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private suspendExoplayer()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const/4 v1, 0x1

    .line 14
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 15
    .line 16
    check-cast v0, Lqu;

    .line 17
    .line 18
    invoke-virtual {v0}, Lqu;->C()V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    invoke-virtual {v0, v1, p0}, Lqu;->z(IZ)V

    .line 23
    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public declared-synchronized addDemuxerWrapperCallbackListener(Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;)V
    .locals 0

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    monitor-exit p0

    .line 5
    return-void

    .line 6
    :catchall_0
    move-exception p1

    .line 7
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    throw p1
.end method

.method public checkInitDone()V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_1

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    const/4 v2, 0x1

    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    move v0, v2

    .line 13
    goto :goto_0

    .line 14
    :cond_1
    move v0, v1

    .line 15
    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 19
    .line 20
    iget v3, v0, Lxx;->a:I

    .line 21
    .line 22
    if-lez v3, :cond_2

    .line 23
    .line 24
    iget-boolean v4, v0, Lxx;->c:Z

    .line 25
    .line 26
    if-eqz v4, :cond_3

    .line 27
    .line 28
    iget-boolean v4, v0, Lxx;->e:Z

    .line 29
    .line 30
    if-eqz v4, :cond_3

    .line 31
    .line 32
    :cond_2
    iget v4, v0, Lxx;->b:I

    .line 33
    .line 34
    if-lez v4, :cond_4

    .line 35
    .line 36
    iget-boolean v5, v0, Lxx;->d:Z

    .line 37
    .line 38
    if-eqz v5, :cond_3

    .line 39
    .line 40
    iget-boolean v0, v0, Lxx;->f:Z

    .line 41
    .line 42
    if-eqz v0, :cond_3

    .line 43
    .line 44
    goto :goto_2

    .line 45
    :cond_3
    :goto_1
    return-void

    .line 46
    :cond_4
    :goto_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 47
    .line 48
    if-eqz v0, :cond_7

    .line 49
    .line 50
    if-lez v4, :cond_5

    .line 51
    .line 52
    move v4, v2

    .line 53
    goto :goto_3

    .line 54
    :cond_5
    move v4, v1

    .line 55
    :goto_3
    if-lez v3, :cond_6

    .line 56
    .line 57
    move v1, v2

    .line 58
    :cond_6
    invoke-interface {v0, v4, v1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onInitialized(ZZ)V

    .line 59
    .line 60
    .line 61
    :cond_7
    iput-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 62
    .line 63
    return-void
.end method

.method public getAudioInfo(I)Lorg/mozilla/gecko/media/GeckoAudioInfo;
    .locals 12

    .line 1
    const-string v0, "no render to get audio info from. Index : "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lox;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    const-string v1, "GeckoHlsPlayer"

    .line 10
    .line 11
    new-instance v3, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    monitor-exit p0

    .line 27
    return-object v2

    .line 28
    :catchall_0
    move-exception v0

    .line 29
    move-object p1, v0

    .line 30
    goto :goto_3

    .line 31
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 32
    .line 33
    iget v0, v0, Lxx;->b:I

    .line 34
    .line 35
    const/4 v3, 0x0

    .line 36
    const/4 v4, 0x1

    .line 37
    if-lez v0, :cond_1

    .line 38
    .line 39
    move v0, v4

    .line 40
    goto :goto_0

    .line 41
    :cond_1
    move v0, v3

    .line 42
    :goto_0
    if-nez v0, :cond_2

    .line 43
    .line 44
    monitor-exit p0

    .line 45
    return-object v2

    .line 46
    :cond_2
    invoke-virtual {v1, p1}, Lay;->J(I)Llw;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    if-nez p1, :cond_3

    .line 51
    .line 52
    monitor-exit p0

    .line 53
    return-object v2

    .line 54
    :cond_3
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    const-string v0, "audio/raw"

    .line 56
    .line 57
    iget-object v1, p1, Llw;->o:Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    xor-int/2addr v0, v4

    .line 64
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 65
    .line 66
    .line 67
    iget-object v0, p1, Llw;->r:Ljava/util/List;

    .line 68
    .line 69
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    if-eqz v0, :cond_4

    .line 74
    .line 75
    :goto_1
    move-object v11, v2

    .line 76
    goto :goto_2

    .line 77
    :cond_4
    iget-object v0, p1, Llw;->r:Ljava/util/List;

    .line 78
    .line 79
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    move-object v2, v0

    .line 84
    check-cast v2, [B

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :goto_2
    new-instance v3, Lorg/mozilla/gecko/media/GeckoAudioInfo;

    .line 88
    .line 89
    iget v4, p1, Llw;->K:I

    .line 90
    .line 91
    iget v5, p1, Llw;->I:I

    .line 92
    .line 93
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getDuration()J

    .line 94
    .line 95
    .line 96
    move-result-wide v8

    .line 97
    iget-object v10, p1, Llw;->o:Ljava/lang/String;

    .line 98
    .line 99
    const/16 v6, 0x10

    .line 100
    .line 101
    const/4 v7, 0x0

    .line 102
    invoke-direct/range {v3 .. v11}, Lorg/mozilla/gecko/media/GeckoAudioInfo;-><init>(IIIIJLjava/lang/String;[B)V

    .line 103
    .line 104
    .line 105
    return-object v3

    .line 106
    :goto_3
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    throw p1
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 1
    new-instance v0, Lrx;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, Lrx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Ljava/lang/Long;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    return-wide v0
.end method

.method public getId()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayerId:I

    .line 2
    .line 3
    return p0
.end method

.method public declared-synchronized getNextKeyFrameTime()J
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 3
    .line 4
    const-wide v1, 0x7fffffffffffffffL

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-object v0, v0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_1

    .line 22
    .line 23
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    check-cast v3, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 28
    .line 29
    if-eqz v3, :cond_0

    .line 30
    .line 31
    iget-object v3, v3, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 32
    .line 33
    iget v4, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 34
    .line 35
    and-int/lit8 v4, v4, 0x1

    .line 36
    .line 37
    if-eqz v4, :cond_0

    .line 38
    .line 39
    iget-wide v1, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    :cond_1
    monitor-exit p0

    .line 42
    return-wide v1

    .line 43
    :catchall_0
    move-exception v0

    .line 44
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    throw v0
.end method

.method public declared-synchronized getNumberOfTracks(Luc;)I
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget-object v0, Luc;->k:Luc;

    .line 3
    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 7
    .line 8
    iget p1, p1, Lxx;->a:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return p1

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    :try_start_1
    sget-object v0, Luc;->j:Luc;

    .line 15
    .line 16
    if-ne p1, v0, :cond_1

    .line 17
    .line 18
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 19
    .line 20
    iget p1, p1, Lxx;->b:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    .line 22
    monitor-exit p0

    .line 23
    return p1

    .line 24
    :cond_1
    monitor-exit p0

    .line 25
    const/4 p0, 0x0

    .line 26
    return p0

    .line 27
    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 28
    throw p1
.end method

.method public declared-synchronized getSamples(Luc;I)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Luc;",
            "I)",
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget-object v0, Luc;->k:Luc;

    .line 3
    .line 4
    if-ne p1, v0, :cond_1

    .line 5
    .line 6
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p1, p2}, Lay;->K(I)Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception p1

    .line 16
    goto :goto_2

    .line 17
    :cond_0
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 18
    .line 19
    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    .line 21
    .line 22
    :goto_0
    monitor-exit p0

    .line 23
    return-object p1

    .line 24
    :cond_1
    :try_start_1
    sget-object v0, Luc;->j:Luc;

    .line 25
    .line 26
    if-ne p1, v0, :cond_3

    .line 27
    .line 28
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lox;

    .line 29
    .line 30
    if-eqz p1, :cond_2

    .line 31
    .line 32
    invoke-virtual {p1, p2}, Lay;->K(I)Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    goto :goto_1

    .line 37
    :cond_2
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 38
    .line 39
    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    .line 41
    .line 42
    :goto_1
    monitor-exit p0

    .line 43
    return-object p1

    .line 44
    :cond_3
    :try_start_2
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 45
    .line 46
    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 47
    .line 48
    .line 49
    monitor-exit p0

    .line 50
    return-object p1

    .line 51
    :goto_2
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 52
    throw p1
.end method

.method public getVideoInfo(I)Lorg/mozilla/gecko/media/GeckoVideoInfo;
    .locals 12

    .line 1
    const-string v0, "no render to get video info from. Index : "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Ldy;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    const-string v1, "GeckoHlsPlayer"

    .line 10
    .line 11
    new-instance v3, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    monitor-exit p0

    .line 27
    return-object v2

    .line 28
    :catchall_0
    move-exception v0

    .line 29
    move-object p1, v0

    .line 30
    goto :goto_1

    .line 31
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 32
    .line 33
    iget v0, v0, Lxx;->a:I

    .line 34
    .line 35
    if-lez v0, :cond_1

    .line 36
    .line 37
    const/4 v0, 0x1

    .line 38
    goto :goto_0

    .line 39
    :cond_1
    const/4 v0, 0x0

    .line 40
    :goto_0
    if-nez v0, :cond_2

    .line 41
    .line 42
    monitor-exit p0

    .line 43
    return-object v2

    .line 44
    :cond_2
    invoke-virtual {v1, p1}, Lay;->J(I)Llw;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    if-nez p1, :cond_3

    .line 49
    .line 50
    monitor-exit p0

    .line 51
    return-object v2

    .line 52
    :cond_3
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    new-instance v0, Lorg/mozilla/gecko/media/GeckoVideoInfo;

    .line 54
    .line 55
    iget v1, p1, Llw;->v:I

    .line 56
    .line 57
    iget v2, p1, Llw;->w:I

    .line 58
    .line 59
    iget v5, p1, Llw;->B:I

    .line 60
    .line 61
    iget v6, p1, Llw;->F:I

    .line 62
    .line 63
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getDuration()J

    .line 64
    .line 65
    .line 66
    move-result-wide v7

    .line 67
    iget-object v9, p1, Llw;->o:Ljava/lang/String;

    .line 68
    .line 69
    const/4 v10, 0x0

    .line 70
    const/4 v11, 0x0

    .line 71
    move v3, v1

    .line 72
    move v4, v2

    .line 73
    invoke-direct/range {v0 .. v11}, Lorg/mozilla/gecko/media/GeckoVideoInfo;-><init>(IIIIIIJLjava/lang/String;[B[B)V

    .line 74
    .line 75
    .line 76
    return-object v0

    .line 77
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    throw p1
.end method

.method public declared-synchronized init(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    if-eqz p2, :cond_0

    .line 4
    .line 5
    move v1, v0

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v1, 0x0

    .line 8
    :goto_0
    :try_start_0
    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 9
    .line 10
    .line 11
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 12
    .line 13
    xor-int/2addr v0, v1

    .line 14
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 15
    .line 16
    .line 17
    new-instance v0, Landroid/os/HandlerThread;

    .line 18
    .line 19
    const-string v1, "GeckoHlsPlayerThread"

    .line 20
    .line 21
    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 27
    .line 28
    .line 29
    new-instance v0, Landroid/os/Handler;

    .line 30
    .line 31
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 32
    .line 33
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 38
    .line 39
    .line 40
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    .line 41
    .line 42
    new-instance v1, Ls9;

    .line 43
    .line 44
    const/4 v2, 0x2

    .line 45
    invoke-direct {v1, p0, p2, p1, v2}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    .line 50
    .line 51
    monitor-exit p0

    .line 52
    return-void

    .line 53
    :catchall_0
    move-exception p1

    .line 54
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 55
    throw p1
.end method

.method public isLiveStream()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    .line 2
    .line 3
    xor-int/lit8 p0, p0, 0x1

    .line 4
    .line 5
    return p0
.end method

.method public bridge synthetic onAudioAttributesChanged(Lz7;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onAudioSessionIdChanged(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onAvailableCommandsChanged(Lnk0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onCues(Lhk;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onCues(Ljava/util/List;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2
    return-void
.end method

.method public bridge synthetic onDeviceInfoChanged(Lfp;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onDeviceVolumeChanged(IZ)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onEvents(Lrk0;Lok0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public declared-synchronized onIsLoadingChanged(Z)V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 7
    .line 8
    .line 9
    if-nez p1, :cond_5

    .line 10
    .line 11
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 12
    .line 13
    sget-object v0, Lyx;->k:Lyx;

    .line 14
    .line 15
    if-eq p1, v0, :cond_0

    .line 16
    .line 17
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    goto :goto_2

    .line 23
    :cond_0
    :goto_0
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 24
    .line 25
    const/4 v0, 0x2

    .line 26
    const/4 v1, 0x0

    .line 27
    if-nez p1, :cond_3

    .line 28
    .line 29
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isLiveStream()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-nez p1, :cond_3

    .line 34
    .line 35
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 36
    .line 37
    if-eqz p1, :cond_3

    .line 38
    .line 39
    check-cast p1, Lqu;

    .line 40
    .line 41
    invoke-virtual {p1}, Lqu;->o()I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    if-ne p1, v0, :cond_3

    .line 46
    .line 47
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 48
    .line 49
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 50
    .line 51
    if-nez p1, :cond_2

    .line 52
    .line 53
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 54
    .line 55
    if-eqz p1, :cond_1

    .line 56
    .line 57
    const/16 v0, -0x67

    .line 58
    .line 59
    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onError(I)V

    .line 60
    .line 61
    .line 62
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 63
    .line 64
    if-eqz p1, :cond_2

    .line 65
    .line 66
    const/16 v0, -0xcb

    .line 67
    .line 68
    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    .line 70
    .line 71
    :cond_2
    monitor-exit p0

    .line 72
    return-void

    .line 73
    :cond_3
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lvx;

    .line 74
    .line 75
    iget-object v2, p1, Lvx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 76
    .line 77
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    if-eqz v3, :cond_4

    .line 82
    .line 83
    const/4 v3, 0x1

    .line 84
    goto :goto_1

    .line 85
    :cond_4
    move v3, v1

    .line 86
    :goto_1
    invoke-static {v3}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->s(Z)V

    .line 87
    .line 88
    .line 89
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    if-eqz v3, :cond_5

    .line 94
    .line 95
    new-instance v3, Li9;

    .line 96
    .line 97
    invoke-direct {v3, v1, v0, p1}, Li9;-><init>(IILjava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    invoke-static {v2, v3}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->r(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 101
    .line 102
    .line 103
    :cond_5
    monitor-exit p0

    .line 104
    return-void

    .line 105
    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 106
    throw p1
.end method

.method public bridge synthetic onIsPlayingChanged(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onLoadingChanged(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    return-void
.end method

.method public bridge synthetic onMaxSeekToPreviousPositionChanged(J)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onMediaItemTransition(Lzc0;I)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onMediaMetadataChanged(Led0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onMetadata(Ldf0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onPlayWhenReadyChanged(ZI)V
    .locals 0

    .line 1
    return-void
.end method

.method public onPlaybackParametersChanged(Lfk0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public declared-synchronized onPlaybackStateChanged(I)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 7
    .line 8
    .line 9
    const/4 v0, 0x3

    .line 10
    if-ne p1, v0, :cond_0

    .line 11
    .line 12
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 13
    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lyx;

    .line 17
    .line 18
    sget-object v0, Lyx;->k:Lyx;

    .line 19
    .line 20
    if-ne p1, v0, :cond_0

    .line 21
    .line 22
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :catchall_0
    move-exception p1

    .line 27
    goto :goto_1

    .line 28
    :cond_0
    :goto_0
    monitor-exit p0

    .line 29
    return-void

    .line 30
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    throw p1
.end method

.method public bridge synthetic onPlaybackSuppressionReasonChanged(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public declared-synchronized onPlayerError(Lck0;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 3
    .line 4
    .line 5
    move-result p1

    .line 6
    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 11
    .line 12
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    monitor-exit p0

    .line 17
    return-void

    .line 18
    :cond_0
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 19
    .line 20
    if-eqz p1, :cond_1

    .line 21
    .line 22
    const/16 v0, -0x66

    .line 23
    .line 24
    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onError(I)V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :catchall_0
    move-exception p1

    .line 29
    goto :goto_1

    .line 30
    :cond_1
    :goto_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 31
    .line 32
    if-eqz p1, :cond_2

    .line 33
    .line 34
    const/16 v0, -0xca

    .line 35
    .line 36
    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    .line 38
    .line 39
    :cond_2
    monitor-exit p0

    .line 40
    return-void

    .line 41
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 42
    throw p1
.end method

.method public bridge synthetic onPlayerErrorChanged(Lck0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onPlayerStateChanged(ZI)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    return-void
.end method

.method public bridge synthetic onPlaylistMetadataChanged(Led0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onPositionDiscontinuity(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 9
    return-void
.end method

.method public onPositionDiscontinuity(Lqk0;Lqk0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public bridge synthetic onRenderedFirstFrame()V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onRepeatModeChanged(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onSeekBackIncrementChanged(J)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onSeekForwardIncrementChanged(J)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onShuffleModeEnabledChanged(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onSkipSilenceEnabledChanged(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onSurfaceSizeChanged(II)V
    .locals 0

    .line 1
    return-void
.end method

.method public declared-synchronized onTimelineChanged(Lzx0;I)V
    .locals 9

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 3
    .line 4
    .line 5
    move-result p2

    .line 6
    invoke-static {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 7
    .line 8
    .line 9
    new-instance p2, Lyx0;

    .line 10
    .line 11
    invoke-direct {p2}, Lyx0;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Lzx0;->p()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    const/4 v1, 0x0

    .line 19
    if-nez v0, :cond_0

    .line 20
    .line 21
    invoke-virtual {p1}, Lzx0;->o()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const/4 v2, 0x1

    .line 26
    sub-int/2addr v0, v2

    .line 27
    const-wide/16 v3, 0x0

    .line 28
    .line 29
    invoke-virtual {p1, v0, p2, v3, v4}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iget-boolean v0, v0, Lyx0;->h:Z

    .line 34
    .line 35
    if-nez v0, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catchall_0
    move-exception p1

    .line 39
    goto :goto_3

    .line 40
    :cond_0
    move v2, v1

    .line 41
    :goto_0
    iput-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    .line 42
    .line 43
    invoke-virtual {p1}, Lzx0;->h()I

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    invoke-virtual {p1}, Lzx0;->o()I

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    new-instance v3, Lxx0;

    .line 52
    .line 53
    invoke-direct {v3}, Lxx0;-><init>()V

    .line 54
    .line 55
    .line 56
    move v4, v1

    .line 57
    :goto_1
    const/4 v5, 0x3

    .line 58
    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    .line 59
    .line 60
    .line 61
    move-result v6

    .line 62
    if-ge v4, v6, :cond_2

    .line 63
    .line 64
    invoke-virtual {p1, v4, v3, v1}, Lzx0;->f(ILxx0;Z)Lxx0;

    .line 65
    .line 66
    .line 67
    iget-wide v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 68
    .line 69
    iget-wide v7, v3, Lxx0;->d:J

    .line 70
    .line 71
    cmp-long v5, v5, v7

    .line 72
    .line 73
    if-gez v5, :cond_1

    .line 74
    .line 75
    iput-wide v7, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 76
    .line 77
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_2
    :goto_2
    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    if-ge v1, v0, :cond_4

    .line 85
    .line 86
    invoke-virtual {p1, v1, p2}, Lzx0;->n(ILyx0;)V

    .line 87
    .line 88
    .line 89
    iget-wide v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 90
    .line 91
    iget-wide v6, p2, Lyx0;->l:J

    .line 92
    .line 93
    cmp-long v0, v3, v6

    .line 94
    .line 95
    if-gez v0, :cond_3

    .line 96
    .line 97
    iput-wide v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    .line 99
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 100
    .line 101
    goto :goto_2

    .line 102
    :cond_4
    monitor-exit p0

    .line 103
    return-void

    .line 104
    :goto_3
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 105
    throw p1
.end method

.method public bridge synthetic onTrackSelectionParametersChanged(Lfz0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public declared-synchronized onTracksChanged(Liz0;)V
    .locals 8

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    iput v1, v0, Lxx;->a:I

    .line 13
    .line 14
    iput v1, v0, Lxx;->b:I

    .line 15
    .line 16
    iput-boolean v1, v0, Lxx;->c:Z

    .line 17
    .line 18
    iput-boolean v1, v0, Lxx;->d:Z

    .line 19
    .line 20
    iput-boolean v1, v0, Lxx;->e:Z

    .line 21
    .line 22
    iput-boolean v1, v0, Lxx;->f:Z

    .line 23
    .line 24
    iget-object p1, p1, Liz0;->a:Lv40;

    .line 25
    .line 26
    invoke-virtual {p1, v1}, Lv40;->l(I)Ls40;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    move v0, v1

    .line 31
    move v2, v0

    .line 32
    :cond_0
    invoke-virtual {p1}, Ls40;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    if-eqz v3, :cond_3

    .line 37
    .line 38
    invoke-virtual {p1}, Ls40;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    check-cast v3, Lhz0;

    .line 43
    .line 44
    move v4, v1

    .line 45
    :goto_0
    iget v5, v3, Lhz0;->a:I

    .line 46
    .line 47
    if-ge v4, v5, :cond_0

    .line 48
    .line 49
    iget-object v5, v3, Lhz0;->b:Lyy0;

    .line 50
    .line 51
    iget-object v5, v5, Lyy0;->d:[Llw;

    .line 52
    .line 53
    aget-object v5, v5, v4

    .line 54
    .line 55
    iget-object v6, v5, Llw;->o:Ljava/lang/String;

    .line 56
    .line 57
    if-eqz v6, :cond_2

    .line 58
    .line 59
    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lzx;

    .line 60
    .line 61
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    iget-object v6, v5, Llw;->o:Ljava/lang/String;

    .line 65
    .line 66
    const-string v7, "video"

    .line 67
    .line 68
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 69
    .line 70
    .line 71
    move-result v6

    .line 72
    if-eqz v6, :cond_1

    .line 73
    .line 74
    add-int/lit8 v0, v0, 0x1

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_1
    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lzx;

    .line 78
    .line 79
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    iget-object v5, v5, Llw;->o:Ljava/lang/String;

    .line 83
    .line 84
    const-string v6, "audio"

    .line 85
    .line 86
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 87
    .line 88
    .line 89
    move-result v5

    .line 90
    if-eqz v5, :cond_2

    .line 91
    .line 92
    add-int/lit8 v2, v2, 0x1

    .line 93
    .line 94
    goto :goto_1

    .line 95
    :catchall_0
    move-exception p1

    .line 96
    goto :goto_2

    .line 97
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_3
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lxx;

    .line 101
    .line 102
    iput v0, p1, Lxx;->a:I

    .line 103
    .line 104
    iput v2, p1, Lxx;->b:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    .line 106
    monitor-exit p0

    .line 107
    return-void

    .line 108
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    throw p1
.end method

.method public bridge synthetic onVideoSizeChanged(Lg21;)V
    .locals 0

    .line 1
    return-void
.end method

.method public bridge synthetic onVolumeChanged(F)V
    .locals 0

    .line 1
    return-void
.end method

.method public openChannel(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onOpenChannel(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public declared-synchronized pause()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    new-instance v0, Lpx;

    .line 3
    .line 4
    const/4 v1, 0x3

    .line 5
    invoke-direct {v0, p0, v1}, Lpx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    monitor-exit p0

    .line 12
    return-void

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    throw v0
.end method

.method public declared-synchronized play()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    new-instance v0, Lpx;

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    invoke-direct {v0, p0, v1}, Lpx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    monitor-exit p0

    .line 12
    return-void

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    throw v0
.end method

.method public release()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :catchall_0
    move-exception v0

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleasing:Z

    .line 12
    .line 13
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    new-instance v0, Lpx;

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    invoke-direct {v0, p0, v1}, Lpx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V

    .line 18
    .line 19
    .line 20
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    throw v0
.end method

.method public declared-synchronized resume()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    new-instance v0, Lpx;

    .line 3
    .line 4
    const/4 v1, 0x2

    .line 5
    invoke-direct {v0, p0, v1}, Lpx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    monitor-exit p0

    .line 12
    return-void

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    throw v0
.end method

.method public seek(J)Z
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Ldu;

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    const-string p1, "GeckoHlsPlayer"

    .line 7
    .line 8
    const-string p2, "Seek operation won\'t be performed as no player exists!"

    .line 9
    .line 10
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    monitor-exit p0

    .line 15
    return p1

    .line 16
    :catchall_0
    move-exception p1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    new-instance v0, Lqx;

    .line 20
    .line 21
    invoke-direct {v0, p0, p1, p2}, Lqx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)V

    .line 22
    .line 23
    .line 24
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Ljava/lang/Boolean;

    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    return p0

    .line 35
    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    throw p1
.end method

.method public declared-synchronized suspend()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    new-instance v0, Lpx;

    .line 3
    .line 4
    const/4 v1, 0x4

    .line 5
    invoke-direct {v0, p0, v1}, Lpx;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;I)V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    monitor-exit p0

    .line 12
    return-void

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    throw v0
.end method
