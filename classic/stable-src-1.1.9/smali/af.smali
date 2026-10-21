.class public final Laf;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lnf;


# static fields
.field public static final q:Llg0;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Lup0;

.field public final c:Ly71;

.field public final d:Landroid/content/Context;

.field public final e:Lew0;

.field public final f:Ljava/lang/String;

.field public final g:Landroid/hardware/camera2/CameraCharacteristics;

.field public final h:I

.field public final i:Z

.field public final j:I

.field public final k:Lgf;

.field public l:Landroid/hardware/camera2/CameraDevice;

.field public m:Landroid/view/Surface;

.field public n:Landroid/hardware/camera2/CameraCaptureSession;

.field public o:I

.field public p:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Ljf;->a:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    new-instance v0, Llg0;

    .line 7
    .line 8
    const/16 v1, 0x8

    .line 9
    .line 10
    invoke-direct {v0, v1}, Llg0;-><init>(I)V

    .line 11
    .line 12
    .line 13
    sput-object v0, Laf;->q:Llg0;

    .line 14
    .line 15
    return-void
.end method

.method public constructor <init>(Lup0;Ly71;Landroid/content/Context;Landroid/hardware/camera2/CameraManager;Lew0;Ljava/lang/String;III)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput v0, p0, Laf;->o:I

    .line 6
    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v2, "Create new camera2 session on camera "

    .line 10
    .line 11
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    const/4 v2, 0x2

    .line 22
    const-string v3, "Camera2Session"

    .line 23
    .line 24
    invoke-static {v2, v3, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 28
    .line 29
    .line 30
    new-instance v1, Landroid/os/Handler;

    .line 31
    .line 32
    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v1, p0, Laf;->a:Landroid/os/Handler;

    .line 36
    .line 37
    iput-object p1, p0, Laf;->b:Lup0;

    .line 38
    .line 39
    iput-object p2, p0, Laf;->c:Ly71;

    .line 40
    .line 41
    iput-object p3, p0, Laf;->d:Landroid/content/Context;

    .line 42
    .line 43
    iput-object p5, p0, Laf;->e:Lew0;

    .line 44
    .line 45
    iput-object p6, p0, Laf;->f:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {p0}, Laf;->c()V

    .line 48
    .line 49
    .line 50
    const-string p1, "start"

    .line 51
    .line 52
    invoke-static {v2, v3, p1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    :try_start_0
    invoke-virtual {p4, p6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    iput-object p1, p0, Laf;->g:Landroid/hardware/camera2/CameraCharacteristics;
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3

    .line 60
    .line 61
    sget-object p3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 62
    .line 63
    invoke-virtual {p1, p3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    check-cast p1, Ljava/lang/Integer;

    .line 68
    .line 69
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    iput p1, p0, Laf;->h:I

    .line 74
    .line 75
    iget-object p1, p0, Laf;->g:Landroid/hardware/camera2/CameraCharacteristics;

    .line 76
    .line 77
    sget-object p3, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 78
    .line 79
    invoke-virtual {p1, p3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    check-cast p1, Ljava/lang/Integer;

    .line 84
    .line 85
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 86
    .line 87
    .line 88
    move-result p1

    .line 89
    const/4 p3, 0x0

    .line 90
    if-nez p1, :cond_0

    .line 91
    .line 92
    move p1, v0

    .line 93
    goto :goto_0

    .line 94
    :cond_0
    move p1, p3

    .line 95
    :goto_0
    iput-boolean p1, p0, Laf;->i:Z

    .line 96
    .line 97
    invoke-virtual {p0}, Laf;->c()V

    .line 98
    .line 99
    .line 100
    iget-object p1, p0, Laf;->g:Landroid/hardware/camera2/CameraCharacteristics;

    .line 101
    .line 102
    sget-object p5, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 103
    .line 104
    invoke-virtual {p1, p5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    check-cast p1, [Landroid/util/Range;

    .line 109
    .line 110
    sget-object p5, Lwe;->c:Ljava/util/HashMap;

    .line 111
    .line 112
    array-length p5, p1

    .line 113
    const/16 v4, 0x3e8

    .line 114
    .line 115
    if-nez p5, :cond_1

    .line 116
    .line 117
    :goto_1
    move v0, v4

    .line 118
    goto :goto_2

    .line 119
    :cond_1
    aget-object p3, p1, p3

    .line 120
    .line 121
    invoke-virtual {p3}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 122
    .line 123
    .line 124
    move-result-object p3

    .line 125
    check-cast p3, Ljava/lang/Integer;

    .line 126
    .line 127
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 128
    .line 129
    .line 130
    move-result p3

    .line 131
    if-ge p3, v4, :cond_2

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_2
    :goto_2
    iput v0, p0, Laf;->j:I

    .line 135
    .line 136
    invoke-static {p1, v0}, Lwe;->f([Landroid/util/Range;I)Ljava/util/ArrayList;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    iget-object p3, p0, Laf;->g:Landroid/hardware/camera2/CameraCharacteristics;

    .line 141
    .line 142
    invoke-static {p3}, Lwe;->g(Landroid/hardware/camera2/CameraCharacteristics;)Ljava/util/List;

    .line 143
    .line 144
    .line 145
    move-result-object p3

    .line 146
    new-instance p5, Ljava/lang/StringBuilder;

    .line 147
    .line 148
    const-string v0, "Available preview sizes: "

    .line 149
    .line 150
    invoke-direct {p5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object p5

    .line 160
    invoke-static {v2, v3, p5}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    new-instance p5, Ljava/lang/StringBuilder;

    .line 164
    .line 165
    const-string v0, "Available fps ranges: "

    .line 166
    .line 167
    invoke-direct {p5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object p5

    .line 177
    invoke-static {v2, v3, p5}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 181
    .line 182
    .line 183
    move-result p5

    .line 184
    if-nez p5, :cond_4

    .line 185
    .line 186
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    .line 187
    .line 188
    .line 189
    move-result p5

    .line 190
    if-eqz p5, :cond_3

    .line 191
    .line 192
    goto :goto_3

    .line 193
    :cond_3
    new-instance p5, Ldf;

    .line 194
    .line 195
    invoke-direct {p5, p9}, Ldf;-><init>(I)V

    .line 196
    .line 197
    .line 198
    invoke-static {p1, p5}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object p1

    .line 202
    check-cast p1, Lff;

    .line 203
    .line 204
    new-instance p5, Lef;

    .line 205
    .line 206
    invoke-direct {p5, p7, p8}, Lef;-><init>(II)V

    .line 207
    .line 208
    .line 209
    invoke-static {p3, p5}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object p3

    .line 213
    check-cast p3, Lat0;

    .line 214
    .line 215
    sget-object p5, Ljf;->a:Ljava/util/ArrayList;

    .line 216
    .line 217
    invoke-virtual {p5, p3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 218
    .line 219
    .line 220
    sget-object p5, Laf;->q:Llg0;

    .line 221
    .line 222
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 223
    .line 224
    .line 225
    new-instance p5, Lgf;

    .line 226
    .line 227
    iget p7, p3, Lat0;->a:I

    .line 228
    .line 229
    iget p3, p3, Lat0;->b:I

    .line 230
    .line 231
    invoke-direct {p5, p7, p3, p1}, Lgf;-><init>(IILff;)V

    .line 232
    .line 233
    .line 234
    iput-object p5, p0, Laf;->k:Lgf;

    .line 235
    .line 236
    new-instance p1, Ljava/lang/StringBuilder;

    .line 237
    .line 238
    const-string p3, "Using capture format: "

    .line 239
    .line 240
    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    iget-object p3, p0, Laf;->k:Lgf;

    .line 244
    .line 245
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 246
    .line 247
    .line 248
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object p1

    .line 252
    invoke-static {v2, v3, p1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    goto :goto_4

    .line 256
    :cond_4
    :goto_3
    const-string p1, "No supported capture formats."

    .line 257
    .line 258
    invoke-virtual {p0, p1}, Laf;->d(Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    :goto_4
    iget-object p1, p0, Laf;->k:Lgf;

    .line 262
    .line 263
    if-nez p1, :cond_5

    .line 264
    .line 265
    goto :goto_7

    .line 266
    :cond_5
    invoke-virtual {p0}, Laf;->c()V

    .line 267
    .line 268
    .line 269
    new-instance p1, Ljava/lang/StringBuilder;

    .line 270
    .line 271
    const-string p3, "Opening camera "

    .line 272
    .line 273
    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 274
    .line 275
    .line 276
    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    .line 278
    .line 279
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object p1

    .line 283
    invoke-static {v2, v3, p1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 284
    .line 285
    .line 286
    invoke-virtual {p2}, Ly71;->z()V

    .line 287
    .line 288
    .line 289
    :try_start_1
    new-instance p1, Lye;

    .line 290
    .line 291
    invoke-direct {p1, p0}, Lye;-><init>(Laf;)V

    .line 292
    .line 293
    .line 294
    invoke-virtual {p4, p6, p1, v1}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0

    .line 295
    .line 296
    .line 297
    return-void

    .line 298
    :catch_0
    move-exception p1

    .line 299
    goto :goto_5

    .line 300
    :catch_1
    move-exception p1

    .line 301
    goto :goto_5

    .line 302
    :catch_2
    move-exception p1

    .line 303
    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    .line 304
    .line 305
    const-string p3, "Failed to open camera: "

    .line 306
    .line 307
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 311
    .line 312
    .line 313
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    move-result-object p1

    .line 317
    invoke-virtual {p0, p1}, Laf;->d(Ljava/lang/String;)V

    .line 318
    .line 319
    .line 320
    goto :goto_7

    .line 321
    :catch_3
    move-exception p1

    .line 322
    goto :goto_6

    .line 323
    :catch_4
    move-exception p1

    .line 324
    :goto_6
    new-instance p2, Ljava/lang/StringBuilder;

    .line 325
    .line 326
    const-string p3, "getCameraCharacteristics(): "

    .line 327
    .line 328
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object p1

    .line 335
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    .line 337
    .line 338
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object p1

    .line 342
    invoke-virtual {p0, p1}, Laf;->d(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    :goto_7
    return-void
.end method


# virtual methods
.method public final c()V
    .locals 1

    .line 1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object p0, p0, Laf;->a:Landroid/os/Handler;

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
    return-void

    .line 18
    :cond_0
    const-string p0, "Wrong thread"

    .line 19
    .line 20
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Laf;->c()V

    .line 2
    .line 3
    .line 4
    const-string v0, "Error: "

    .line 5
    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const/4 v1, 0x4

    .line 11
    const-string v2, "Camera2Session"

    .line 12
    .line 13
    invoke-static {v1, v2, v0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Laf;->n:Landroid/hardware/camera2/CameraCaptureSession;

    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    const/4 v2, 0x2

    .line 20
    if-nez v0, :cond_0

    .line 21
    .line 22
    iget v0, p0, Laf;->o:I

    .line 23
    .line 24
    if-eq v0, v2, :cond_0

    .line 25
    .line 26
    move v0, v1

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 v0, 0x0

    .line 29
    :goto_0
    iput v2, p0, Laf;->o:I

    .line 30
    .line 31
    invoke-virtual {p0}, Laf;->e()V

    .line 32
    .line 33
    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    iget-object p0, p0, Laf;->b:Lup0;

    .line 37
    .line 38
    invoke-virtual {p0, v1, p1}, Lup0;->E(ILjava/lang/String;)V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_1
    iget-object v0, p0, Laf;->c:Ly71;

    .line 43
    .line 44
    invoke-virtual {v0, p0, p1}, Ly71;->y(Lnf;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public final e()V
    .locals 6

    .line 1
    const/4 v0, 0x2

    .line 2
    const-string v1, "Camera2Session"

    .line 3
    .line 4
    const-string v2, "Stop internal"

    .line 5
    .line 6
    invoke-static {v0, v1, v2}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Laf;->c()V

    .line 10
    .line 11
    .line 12
    iget-object v2, p0, Laf;->e:Lew0;

    .line 13
    .line 14
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    const-string v3, "SurfaceTextureHelper"

    .line 18
    .line 19
    const-string v4, "stopListening()"

    .line 20
    .line 21
    invoke-static {v0, v3, v4}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    iget-object v3, v2, Lew0;->b:Landroid/os/Handler;

    .line 25
    .line 26
    iget-object v4, v2, Lew0;->m:Lua;

    .line 27
    .line 28
    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 29
    .line 30
    .line 31
    new-instance v4, Lbw0;

    .line 32
    .line 33
    const/4 v5, 0x0

    .line 34
    invoke-direct {v4, v2, v5}, Lbw0;-><init>(Lew0;I)V

    .line 35
    .line 36
    .line 37
    new-instance v2, Ltx0;

    .line 38
    .line 39
    invoke-direct {v2, v4, v5}, Ltx0;-><init>(Ljava/lang/Object;I)V

    .line 40
    .line 41
    .line 42
    invoke-static {v3, v2}, Lzc2;->b(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    iget-object v2, p0, Laf;->n:Landroid/hardware/camera2/CameraCaptureSession;

    .line 46
    .line 47
    const/4 v3, 0x0

    .line 48
    if-eqz v2, :cond_0

    .line 49
    .line 50
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 51
    .line 52
    .line 53
    iput-object v3, p0, Laf;->n:Landroid/hardware/camera2/CameraCaptureSession;

    .line 54
    .line 55
    :cond_0
    iget-object v2, p0, Laf;->m:Landroid/view/Surface;

    .line 56
    .line 57
    if-eqz v2, :cond_1

    .line 58
    .line 59
    invoke-virtual {v2}, Landroid/view/Surface;->release()V

    .line 60
    .line 61
    .line 62
    iput-object v3, p0, Laf;->m:Landroid/view/Surface;

    .line 63
    .line 64
    :cond_1
    iget-object v2, p0, Laf;->l:Landroid/hardware/camera2/CameraDevice;

    .line 65
    .line 66
    if-eqz v2, :cond_2

    .line 67
    .line 68
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 69
    .line 70
    .line 71
    iput-object v3, p0, Laf;->l:Landroid/hardware/camera2/CameraDevice;

    .line 72
    .line 73
    :cond_2
    const-string p0, "Stop done"

    .line 74
    .line 75
    invoke-static {v0, v1, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method public final stop()V
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Stop camera2 session on camera "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Laf;->f:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const/4 v1, 0x2

    .line 18
    const-string v2, "Camera2Session"

    .line 19
    .line 20
    invoke-static {v1, v2, v0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Laf;->c()V

    .line 24
    .line 25
    .line 26
    iget v0, p0, Laf;->o:I

    .line 27
    .line 28
    if-eq v0, v1, :cond_0

    .line 29
    .line 30
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 31
    .line 32
    .line 33
    iput v1, p0, Laf;->o:I

    .line 34
    .line 35
    invoke-virtual {p0}, Laf;->e()V

    .line 36
    .line 37
    .line 38
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 39
    .line 40
    .line 41
    :cond_0
    return-void
.end method
