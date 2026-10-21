.class public final Lpe;
.super Lcf;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final v:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/webrtc/videoengine/VideoCaptureAndroid;Z)V
    .locals 2

    .line 1
    new-instance v0, Lqe;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1, p3}, Lqe;-><init>(IZ)V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1, p2, v0}, Lcf;-><init>(Ljava/lang/String;Lorg/webrtc/videoengine/VideoCaptureAndroid;Lkf;)V

    .line 8
    .line 9
    .line 10
    iput-boolean p3, p0, Lpe;->v:Z

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final c(Lup0;Ly71;Landroid/content/Context;Lew0;Ljava/lang/String;III)V
    .locals 13

    .line 1
    move/from16 v0, p6

    .line 2
    .line 3
    move/from16 v1, p7

    .line 4
    .line 5
    iget-boolean v3, p0, Lpe;->v:Z

    .line 6
    .line 7
    sget-object p0, Lue;->k:Llg0;

    .line 8
    .line 9
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v10

    .line 13
    new-instance p0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v2, "Open camera "

    .line 16
    .line 17
    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    move-object/from16 v2, p5

    .line 21
    .line 22
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    const/4 v4, 0x2

    .line 30
    const-string v5, "Camera1Session"

    .line 31
    .line 32
    invoke-static {v4, v5, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p2}, Ly71;->z()V

    .line 36
    .line 37
    .line 38
    const/4 p0, 0x1

    .line 39
    :try_start_0
    invoke-static {v2}, Lqe;->h(Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    move-result v6
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_5

    .line 43
    :try_start_1
    invoke-static {v6}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    .line 44
    .line 45
    .line 46
    move-result-object v7
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4

    .line 47
    if-nez v7, :cond_0

    .line 48
    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    const-string v1, "Camera.open returned null for camera id = "

    .line 52
    .line 53
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    invoke-virtual {p1, p0, v0}, Lup0;->E(ILjava/lang/String;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :cond_0
    move-object/from16 v5, p4

    .line 68
    .line 69
    :try_start_2
    iget-object v2, v5, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 70
    .line 71
    invoke-virtual {v7, v2}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    .line 72
    .line 73
    .line 74
    new-instance v8, Landroid/hardware/Camera$CameraInfo;

    .line 75
    .line 76
    invoke-direct {v8}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 77
    .line 78
    .line 79
    invoke-static {v6, v8}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 80
    .line 81
    .line 82
    :try_start_3
    invoke-virtual {v7}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    move/from16 v4, p8

    .line 87
    .line 88
    invoke-static {v2, v0, v1, v4}, Lue;->d(Landroid/hardware/Camera$Parameters;III)Lgf;

    .line 89
    .line 90
    .line 91
    move-result-object v9

    .line 92
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedPictureSizes()Ljava/util/List;

    .line 93
    .line 94
    .line 95
    move-result-object v4

    .line 96
    invoke-static {v4}, Lqe;->f(Ljava/util/List;)Ljava/util/ArrayList;

    .line 97
    .line 98
    .line 99
    move-result-object v4

    .line 100
    new-instance v12, Lef;

    .line 101
    .line 102
    invoke-direct {v12, v0, v1}, Lef;-><init>(II)V

    .line 103
    .line 104
    .line 105
    invoke-static {v4, v12}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    check-cast v0, Lat0;

    .line 110
    .line 111
    invoke-static {v7, v2, v9, v0, v3}, Lue;->f(Landroid/hardware/Camera;Landroid/hardware/Camera$Parameters;Lgf;Lat0;Z)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    .line 112
    .line 113
    .line 114
    const/4 v0, 0x0

    .line 115
    if-nez v3, :cond_1

    .line 116
    .line 117
    iget v1, v9, Lgf;->a:I

    .line 118
    .line 119
    iget v2, v9, Lgf;->b:I

    .line 120
    .line 121
    mul-int/2addr v1, v2

    .line 122
    const/16 v2, 0x11

    .line 123
    .line 124
    invoke-static {v2}, Landroid/graphics/ImageFormat;->getBitsPerPixel(I)I

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    mul-int/2addr v2, v1

    .line 129
    div-int/lit8 v2, v2, 0x8

    .line 130
    .line 131
    move v1, v0

    .line 132
    :goto_0
    const/4 v4, 0x3

    .line 133
    if-ge v1, v4, :cond_1

    .line 134
    .line 135
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 136
    .line 137
    .line 138
    move-result-object v4

    .line 139
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    .line 140
    .line 141
    .line 142
    move-result-object v4

    .line 143
    invoke-virtual {v7, v4}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 144
    .line 145
    .line 146
    add-int/lit8 v1, v1, 0x1

    .line 147
    .line 148
    goto :goto_0

    .line 149
    :cond_1
    :try_start_4
    invoke-virtual {v7, v0}, Landroid/hardware/Camera;->setDisplayOrientation(I)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 150
    .line 151
    .line 152
    new-instance v1, Lue;

    .line 153
    .line 154
    move-object v2, p2

    .line 155
    move-object/from16 v4, p3

    .line 156
    .line 157
    invoke-direct/range {v1 .. v11}, Lue;-><init>(Ly71;ZLandroid/content/Context;Lew0;ILandroid/hardware/Camera;Landroid/hardware/Camera$CameraInfo;Lgf;J)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {p1, v1}, Lup0;->D(Lnf;)V

    .line 161
    .line 162
    .line 163
    return-void

    .line 164
    :catch_0
    move-exception v0

    .line 165
    invoke-virtual {v7}, Landroid/hardware/Camera;->release()V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    invoke-virtual {p1, p0, v0}, Lup0;->E(ILjava/lang/String;)V

    .line 173
    .line 174
    .line 175
    goto :goto_2

    .line 176
    :catch_1
    move-exception v0

    .line 177
    invoke-virtual {v7}, Landroid/hardware/Camera;->release()V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    invoke-virtual {p1, p0, v0}, Lup0;->E(ILjava/lang/String;)V

    .line 185
    .line 186
    .line 187
    goto :goto_2

    .line 188
    :catch_2
    move-exception v0

    .line 189
    goto :goto_1

    .line 190
    :catch_3
    move-exception v0

    .line 191
    :goto_1
    invoke-virtual {v7}, Landroid/hardware/Camera;->release()V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    invoke-virtual {p1, p0, v0}, Lup0;->E(ILjava/lang/String;)V

    .line 199
    .line 200
    .line 201
    goto :goto_2

    .line 202
    :catch_4
    move-exception v0

    .line 203
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    invoke-virtual {p1, p0, v0}, Lup0;->E(ILjava/lang/String;)V

    .line 208
    .line 209
    .line 210
    goto :goto_2

    .line 211
    :catch_5
    move-exception v0

    .line 212
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-virtual {p1, p0, v0}, Lup0;->E(ILjava/lang/String;)V

    .line 217
    .line 218
    .line 219
    :goto_2
    return-void
.end method
