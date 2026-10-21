.class public final Lew0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ly31;

.field public final b:Landroid/os/Handler;

.field public final c:Lorg/webrtc/b;

.field public final d:Landroid/graphics/SurfaceTexture;

.field public final e:I

.field public final f:Lk9;

.field public g:Lorg/webrtc/VideoSink;

.field public h:Z

.field public volatile i:Z

.field public j:I

.field public k:I

.field public l:Lorg/webrtc/VideoSink;

.field public final m:Lua;


# direct methods
.method public constructor <init>(Lsr;Landroid/os/Handler;Lk9;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ly31;

    .line 5
    .line 6
    const/16 v1, 0x13

    .line 7
    .line 8
    invoke-direct {v0, p0, v1}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lew0;->a:Ly31;

    .line 12
    .line 13
    new-instance v0, Lua;

    .line 14
    .line 15
    const/16 v1, 0xb

    .line 16
    .line 17
    invoke-direct {v0, p0, v1}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Lew0;->m:Lua;

    .line 21
    .line 22
    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    if-ne v0, v1, :cond_0

    .line 35
    .line 36
    iput-object p2, p0, Lew0;->b:Landroid/os/Handler;

    .line 37
    .line 38
    iput-object p3, p0, Lew0;->f:Lk9;

    .line 39
    .line 40
    sget-object p3, Lorg/webrtc/b;->c:[I

    .line 41
    .line 42
    invoke-static {p1, p3}, Lorg/webrtc/b;->d(Lsr;[I)Lorg/webrtc/b;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    iput-object p1, p0, Lew0;->c:Lorg/webrtc/b;

    .line 47
    .line 48
    :try_start_0
    invoke-interface {p1}, Lorg/webrtc/b;->e()V

    .line 49
    .line 50
    .line 51
    invoke-interface {p1}, Lorg/webrtc/b;->f()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    .line 53
    .line 54
    const p1, 0x8d65

    .line 55
    .line 56
    .line 57
    invoke-static {p1}, Ll12;->b(I)I

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    iput p1, p0, Lew0;->e:I

    .line 62
    .line 63
    new-instance p3, Landroid/graphics/SurfaceTexture;

    .line 64
    .line 65
    invoke-direct {p3, p1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    .line 66
    .line 67
    .line 68
    iput-object p3, p0, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 69
    .line 70
    new-instance p1, Lxq0;

    .line 71
    .line 72
    const/4 v0, 0x1

    .line 73
    invoke-direct {p1, p0, v0}, Lxq0;-><init>(Ljava/lang/Object;I)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p3, p1, p2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :catch_0
    move-exception p1

    .line 81
    iget-object p0, p0, Lew0;->c:Lorg/webrtc/b;

    .line 82
    .line 83
    invoke-interface {p0}, Lorg/webrtc/b;->a()V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-virtual {p0}, Landroid/os/Looper;->quit()V

    .line 91
    .line 92
    .line 93
    throw p1

    .line 94
    :cond_0
    const-string p0, "SurfaceTextureHelper must be created on the handler thread"

    .line 95
    .line 96
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    const/4 p0, 0x0

    .line 100
    throw p0
.end method


# virtual methods
.method public final a(II)V
    .locals 1

    .line 1
    if-lez p1, :cond_1

    .line 2
    .line 3
    if-lez p2, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 6
    .line 7
    invoke-virtual {v0, p1, p2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 8
    .line 9
    .line 10
    new-instance v0, Lcw0;

    .line 11
    .line 12
    invoke-direct {v0, p0, p1, p2}, Lcw0;-><init>(Lew0;II)V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lew0;->b:Landroid/os/Handler;

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    const-string p0, "Texture height must be positive, but was "

    .line 22
    .line 23
    invoke-static {p2, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    const-string p0, "Texture width must be positive, but was "

    .line 32
    .line 33
    invoke-static {p1, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public final b()V
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lew0;->b:Landroid/os/Handler;

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    if-ne v1, v2, :cond_4

    .line 18
    .line 19
    iget-boolean v1, v0, Lew0;->h:Z

    .line 20
    .line 21
    if-eqz v1, :cond_3

    .line 22
    .line 23
    iget-boolean v1, v0, Lew0;->i:Z

    .line 24
    .line 25
    if-nez v1, :cond_3

    .line 26
    .line 27
    iget-object v1, v0, Lew0;->g:Lorg/webrtc/VideoSink;

    .line 28
    .line 29
    if-nez v1, :cond_0

    .line 30
    .line 31
    goto/16 :goto_1

    .line 32
    .line 33
    :cond_0
    iget v1, v0, Lew0;->j:I

    .line 34
    .line 35
    const/4 v2, 0x3

    .line 36
    if-eqz v1, :cond_2

    .line 37
    .line 38
    iget v1, v0, Lew0;->k:I

    .line 39
    .line 40
    if-nez v1, :cond_1

    .line 41
    .line 42
    goto/16 :goto_0

    .line 43
    .line 44
    :cond_1
    const/4 v1, 0x1

    .line 45
    iput-boolean v1, v0, Lew0;->i:Z

    .line 46
    .line 47
    const/4 v3, 0x0

    .line 48
    iput-boolean v3, v0, Lew0;->h:Z

    .line 49
    .line 50
    sget-object v4, Lorg/webrtc/b;->a:Ljava/lang/Object;

    .line 51
    .line 52
    monitor-enter v4

    .line 53
    :try_start_0
    iget-object v5, v0, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 54
    .line 55
    invoke-virtual {v5}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 56
    .line 57
    .line 58
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    const/16 v4, 0x10

    .line 60
    .line 61
    new-array v4, v4, [F

    .line 62
    .line 63
    iget-object v5, v0, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 64
    .line 65
    invoke-virtual {v5, v4}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 66
    .line 67
    .line 68
    iget-object v5, v0, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 69
    .line 70
    invoke-virtual {v5}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    .line 71
    .line 72
    .line 73
    move-result-wide v5

    .line 74
    new-instance v7, Lrx0;

    .line 75
    .line 76
    iget v8, v0, Lew0;->j:I

    .line 77
    .line 78
    iget v9, v0, Lew0;->k:I

    .line 79
    .line 80
    iget v10, v0, Lew0;->e:I

    .line 81
    .line 82
    aget v11, v4, v3

    .line 83
    .line 84
    const/4 v12, 0x4

    .line 85
    aget v13, v4, v12

    .line 86
    .line 87
    const/16 v14, 0xc

    .line 88
    .line 89
    aget v14, v4, v14

    .line 90
    .line 91
    aget v15, v4, v1

    .line 92
    .line 93
    const/16 v16, 0x5

    .line 94
    .line 95
    aget v17, v4, v16

    .line 96
    .line 97
    const/16 v18, 0xd

    .line 98
    .line 99
    aget v18, v4, v18

    .line 100
    .line 101
    aget v19, v4, v2

    .line 102
    .line 103
    const/16 v20, 0x7

    .line 104
    .line 105
    aget v21, v4, v20

    .line 106
    .line 107
    const/16 v22, 0xf

    .line 108
    .line 109
    aget v4, v4, v22

    .line 110
    .line 111
    move/from16 v22, v1

    .line 112
    .line 113
    const/16 v1, 0x9

    .line 114
    .line 115
    new-array v1, v1, [F

    .line 116
    .line 117
    aput v11, v1, v3

    .line 118
    .line 119
    aput v13, v1, v22

    .line 120
    .line 121
    const/4 v11, 0x2

    .line 122
    aput v14, v1, v11

    .line 123
    .line 124
    aput v15, v1, v2

    .line 125
    .line 126
    aput v17, v1, v12

    .line 127
    .line 128
    aput v18, v1, v16

    .line 129
    .line 130
    const/4 v2, 0x6

    .line 131
    aput v19, v1, v2

    .line 132
    .line 133
    aput v21, v1, v20

    .line 134
    .line 135
    const/16 v2, 0x8

    .line 136
    .line 137
    aput v4, v1, v2

    .line 138
    .line 139
    new-instance v11, Landroid/graphics/Matrix;

    .line 140
    .line 141
    invoke-direct {v11}, Landroid/graphics/Matrix;-><init>()V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v11, v1}, Landroid/graphics/Matrix;->setValues([F)V

    .line 145
    .line 146
    .line 147
    iget-object v12, v0, Lew0;->b:Landroid/os/Handler;

    .line 148
    .line 149
    iget-object v13, v0, Lew0;->f:Lk9;

    .line 150
    .line 151
    iget-object v14, v0, Lew0;->a:Ly31;

    .line 152
    .line 153
    invoke-direct/range {v7 .. v14}, Lrx0;-><init>(IIILandroid/graphics/Matrix;Landroid/os/Handler;Lk9;Lqx0;)V

    .line 154
    .line 155
    .line 156
    new-instance v1, Ltf;

    .line 157
    .line 158
    invoke-direct {v1, v7, v3, v5, v6}, Ltf;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    .line 159
    .line 160
    .line 161
    iget-object v0, v0, Lew0;->g:Lorg/webrtc/VideoSink;

    .line 162
    .line 163
    invoke-interface {v0, v1}, Lorg/webrtc/VideoSink;->a(Ltf;)V

    .line 164
    .line 165
    .line 166
    invoke-interface {v7}, Lorg/webrtc/VideoFrame$Buffer;->a()V

    .line 167
    .line 168
    .line 169
    return-void

    .line 170
    :catchall_0
    move-exception v0

    .line 171
    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 172
    throw v0

    .line 173
    :cond_2
    :goto_0
    const-string v0, "SurfaceTextureHelper"

    .line 174
    .line 175
    const-string v1, "Texture size has not been set."

    .line 176
    .line 177
    invoke-static {v2, v0, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    :cond_3
    :goto_1
    return-void

    .line 181
    :cond_4
    const-string v0, "Wrong thread."

    .line 182
    .line 183
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    return-void
.end method
