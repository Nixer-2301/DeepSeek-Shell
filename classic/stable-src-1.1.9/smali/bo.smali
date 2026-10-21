.class public final Lbo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lev;
.implements Lhv0;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;

.field public n:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    iput p1, p0, Lbo;->c:I

    packed-switch p1, :pswitch_data_0

    .line 538
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 539
    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object p1, p0, Lbo;->n:Ljava/lang/Object;

    .line 540
    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object p1, p0, Lbo;->j:Ljava/lang/Object;

    .line 541
    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object p1, p0, Lbo;->k:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 542
    iput-object p1, p0, Lbo;->l:Ljava/lang/Object;

    .line 543
    new-instance p1, Lm5;

    new-instance v0, Lur;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lur;-><init>(I)V

    invoke-direct {p1, v0}, Lm5;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lbo;->m:Ljava/lang/Object;

    return-void

    .line 544
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Landroid/opengl/EGLContext;[I)V
    .locals 11

    const/4 v0, 0x1

    iput v0, p0, Lbo;->c:I

    .line 493
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 494
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lbo;->n:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 495
    invoke-static {v1}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v2

    .line 496
    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v2, v3, :cond_8

    const/4 v10, 0x2

    .line 497
    new-array v3, v10, [I

    .line 498
    invoke-static {v2, v3, v1, v3, v0}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 499
    iput-object v2, p0, Lbo;->k:Ljava/lang/Object;

    const/4 v7, 0x1

    .line 500
    new-array v5, v7, [Landroid/opengl/EGLConfig;

    .line 501
    new-array v8, v0, [I

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v4, 0x0

    move-object v3, p2

    .line 502
    invoke-static/range {v2 .. v9}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 503
    aget p2, v8, v1

    const/4 v0, 0x0

    if-lez p2, :cond_5

    .line 504
    aget-object p2, v5, v1

    if-eqz p2, :cond_4

    .line 505
    iput-object p2, p0, Lbo;->l:Ljava/lang/Object;

    .line 506
    invoke-static {v3}, Lorg/webrtc/b;->b([I)I

    move-result v3

    .line 507
    const-string v4, "EglBase14Impl"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Using OpenGL ES version "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 508
    invoke-static {v10, v4, v5}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 509
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq p1, v4, :cond_0

    goto :goto_0

    .line 510
    :cond_0
    const-string p0, "Invalid sharedContext"

    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    const/16 v0, 0x3098

    const/16 v4, 0x3038

    .line 511
    filled-new-array {v0, v3, v4}, [I

    move-result-object v0

    if-nez p1, :cond_2

    .line 512
    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    .line 513
    :cond_2
    sget-object v3, Lorg/webrtc/b;->a:Ljava/lang/Object;

    monitor-enter v3

    .line 514
    :try_start_0
    invoke-static {v2, p2, p1, v0, v1}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object p1

    .line 515
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 516
    sget-object p2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq p1, p2, :cond_3

    .line 517
    iput-object p1, p0, Lbo;->j:Ljava/lang/Object;

    .line 518
    new-instance p1, Lm5;

    new-instance p2, Lx2;

    const/16 v0, 0xc

    invoke-direct {p2, p0, v0}, Lx2;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, p2}, Lm5;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lbo;->m:Ljava/lang/Object;

    return-void

    .line 519
    :cond_3
    new-instance p0, Landroid/opengl/GLException;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result p1

    const-string p2, "Failed to create EGL context: 0x"

    .line 520
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 521
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 522
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    throw p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 523
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 524
    :cond_4
    const-string p0, "eglChooseConfig returned null"

    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    throw v0

    .line 525
    :cond_5
    const-string p0, "Unable to find any matching EGL config"

    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    throw v0

    .line 526
    :cond_6
    new-instance p0, Landroid/opengl/GLException;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result p1

    const-string p2, "eglChooseConfig failed: 0x"

    .line 527
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 528
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 529
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    throw p0

    .line 530
    :cond_7
    new-instance p0, Landroid/opengl/GLException;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result p1

    const-string p2, "Unable to initialize EGL14: 0x"

    .line 531
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 532
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 533
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    throw p0

    .line 534
    :cond_8
    new-instance p0, Landroid/opengl/GLException;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result p1

    const-string p2, "Unable to get EGL14 display: 0x"

    .line 535
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 536
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 537
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Lbm0;Lbm0;Lv6;Lbm0;Lbm0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lbo;->c:I

    .line 476
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 477
    iput-object p1, p0, Lbo;->j:Ljava/lang/Object;

    .line 478
    iput-object p2, p0, Lbo;->k:Ljava/lang/Object;

    .line 479
    iput-object p3, p0, Lbo;->n:Ljava/lang/Object;

    .line 480
    iput-object p4, p0, Lbo;->l:Ljava/lang/Object;

    .line 481
    iput-object p5, p0, Lbo;->m:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lij;)V
    .locals 11

    .line 1
    const/4 v0, 0x3

    .line 2
    iput v0, p0, Lbo;->c:I

    .line 3
    .line 4
    new-instance v0, Lap0;

    .line 5
    .line 6
    invoke-direct {v0}, Lap0;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v1, Ltm2;

    .line 10
    .line 11
    const/16 v2, 0xb

    .line 12
    .line 13
    invoke-direct {v1, v2}, Ltm2;-><init>(I)V

    .line 14
    .line 15
    .line 16
    iget-object v3, v0, Lap0;->a:Ljava/util/HashMap;

    .line 17
    .line 18
    const-class v4, Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v3, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    new-instance v1, Luf0;

    .line 24
    .line 25
    const/16 v4, 0xa

    .line 26
    .line 27
    invoke-direct {v1, v4}, Luf0;-><init>(I)V

    .line 28
    .line 29
    .line 30
    const-class v5, Ljava/lang/Boolean;

    .line 31
    .line 32
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    new-instance v1, Ltm2;

    .line 36
    .line 37
    invoke-direct {v1, v2}, Ltm2;-><init>(I)V

    .line 38
    .line 39
    .line 40
    const-class v5, Ljava/lang/Character;

    .line 41
    .line 42
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    new-instance v1, Lkw2;

    .line 46
    .line 47
    invoke-direct {v1, v2}, Lkw2;-><init>(I)V

    .line 48
    .line 49
    .line 50
    const-class v5, Ljava/util/UUID;

    .line 51
    .line 52
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    new-instance v1, Llg0;

    .line 56
    .line 57
    invoke-direct {v1, v4}, Llg0;-><init>(I)V

    .line 58
    .line 59
    .line 60
    const-class v5, [B

    .line 61
    .line 62
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    new-instance v1, Llg0;

    .line 66
    .line 67
    invoke-direct {v1, v2}, Llg0;-><init>(I)V

    .line 68
    .line 69
    .line 70
    const-class v5, [S

    .line 71
    .line 72
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    const-class v5, [I

    .line 76
    .line 77
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    const-class v5, [J

    .line 81
    .line 82
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    const-class v5, [F

    .line 86
    .line 87
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    const-class v5, [D

    .line 91
    .line 92
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    const-class v5, [C

    .line 96
    .line 97
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    const-class v5, [Z

    .line 101
    .line 102
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    new-instance v1, Luf0;

    .line 106
    .line 107
    invoke-direct {v1, v2}, Luf0;-><init>(I)V

    .line 108
    .line 109
    .line 110
    iget-object v5, v0, Lap0;->b:Ljava/util/LinkedHashMap;

    .line 111
    .line 112
    const-class v6, Ljava/lang/Number;

    .line 113
    .line 114
    invoke-interface {v5, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    new-instance v1, Loy2;

    .line 118
    .line 119
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 120
    .line 121
    .line 122
    const-class v6, Ljava/util/List;

    .line 123
    .line 124
    invoke-interface {v5, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    new-instance v1, Lbh;

    .line 128
    .line 129
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 130
    .line 131
    .line 132
    const-class v6, Ljava/util/Map;

    .line 133
    .line 134
    invoke-interface {v5, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    new-instance v1, Ly62;

    .line 138
    .line 139
    invoke-direct {v1, v2}, Ly62;-><init>(I)V

    .line 140
    .line 141
    .line 142
    const-class v2, Ljava/util/Set;

    .line 143
    .line 144
    invoke-interface {v5, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    new-instance v1, Lkw2;

    .line 148
    .line 149
    invoke-direct {v1, v4}, Lkw2;-><init>(I)V

    .line 150
    .line 151
    .line 152
    const-class v2, Ljava/util/Iterator;

    .line 153
    .line 154
    invoke-interface {v5, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    const/4 v1, 0x0

    .line 158
    new-array v1, v1, [Ljava/lang/Object;

    .line 159
    .line 160
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    new-instance v2, Lbh;

    .line 165
    .line 166
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 167
    .line 168
    .line 169
    invoke-interface {v5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    new-instance v1, Ly62;

    .line 173
    .line 174
    invoke-direct {v1, v4}, Ly62;-><init>(I)V

    .line 175
    .line 176
    .line 177
    const-class v2, Ljava/util/Date;

    .line 178
    .line 179
    invoke-interface {v5, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    new-instance v1, Ltm2;

    .line 183
    .line 184
    invoke-direct {v1, v4}, Ltm2;-><init>(I)V

    .line 185
    .line 186
    .line 187
    const-class v2, Ljava/lang/Enum;

    .line 188
    .line 189
    invoke-interface {v5, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    new-instance v1, Ly62;

    .line 193
    .line 194
    invoke-direct {v1, v4}, Ly62;-><init>(I)V

    .line 195
    .line 196
    .line 197
    const-class v2, Ljava/util/Calendar;

    .line 198
    .line 199
    invoke-interface {v5, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    new-instance v1, Ljava/util/HashMap;

    .line 203
    .line 204
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 205
    .line 206
    .line 207
    iput-object v1, v0, Lap0;->g:Ljava/util/HashMap;

    .line 208
    .line 209
    sget-object v1, Lvq;->n:Lvq;

    .line 210
    .line 211
    iput-object v1, v0, Lap0;->c:Lvq;

    .line 212
    .line 213
    sget-object v2, Luq;->l:Luq;

    .line 214
    .line 215
    iput-object v2, v0, Lap0;->d:Luq;

    .line 216
    .line 217
    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 218
    .line 219
    iput-object v2, v0, Lap0;->h:Ljava/util/Map;

    .line 220
    .line 221
    new-instance v2, Loy2;

    .line 222
    .line 223
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 224
    .line 225
    .line 226
    const/4 v5, 0x0

    .line 227
    invoke-virtual {v3, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    iget-object v2, v0, Lap0;->d:Luq;

    .line 231
    .line 232
    if-eqz v2, :cond_5

    .line 233
    .line 234
    iget-object v3, v0, Lap0;->c:Lvq;

    .line 235
    .line 236
    if-nez v3, :cond_0

    .line 237
    .line 238
    goto :goto_0

    .line 239
    :cond_0
    move-object v1, v3

    .line 240
    :goto_0
    invoke-virtual {v0}, Lap0;->a()Lzl0;

    .line 241
    .line 242
    .line 243
    move-result-object v3

    .line 244
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 245
    .line 246
    .line 247
    iget-object v3, p1, Lmc;->n:Ly71;

    .line 248
    .line 249
    new-instance v6, Lip0;

    .line 250
    .line 251
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 252
    .line 253
    .line 254
    new-instance v7, Ljava/util/HashMap;

    .line 255
    .line 256
    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 257
    .line 258
    .line 259
    iput-object v7, v6, Lip0;->a:Ljava/util/HashMap;

    .line 260
    .line 261
    sget-object v7, Lww0;->l:Lww0;

    .line 262
    .line 263
    sget-object v8, Lip0;->b:Ljava/util/regex/Pattern;

    .line 264
    .line 265
    const-string v9, "yYnNtTfFoO"

    .line 266
    .line 267
    invoke-virtual {v6, v7, v8, v9, v4}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 268
    .line 269
    .line 270
    sget-object v7, Lww0;->i:Lww0;

    .line 271
    .line 272
    sget-object v8, Lip0;->d:Ljava/util/regex/Pattern;

    .line 273
    .line 274
    const-string v9, "-+0123456789"

    .line 275
    .line 276
    const/16 v10, 0x400

    .line 277
    .line 278
    invoke-virtual {v6, v7, v8, v9, v10}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 279
    .line 280
    .line 281
    sget-object v7, Lww0;->j:Lww0;

    .line 282
    .line 283
    sget-object v8, Lip0;->c:Ljava/util/regex/Pattern;

    .line 284
    .line 285
    const-string v9, "-+0123456789."

    .line 286
    .line 287
    invoke-virtual {v6, v7, v8, v9, v10}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 288
    .line 289
    .line 290
    sget-object v7, Lww0;->d:Lww0;

    .line 291
    .line 292
    sget-object v8, Lip0;->e:Ljava/util/regex/Pattern;

    .line 293
    .line 294
    const-string v9, "<"

    .line 295
    .line 296
    invoke-virtual {v6, v7, v8, v9, v4}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 297
    .line 298
    .line 299
    sget-object v7, Lww0;->m:Lww0;

    .line 300
    .line 301
    sget-object v8, Lip0;->f:Ljava/util/regex/Pattern;

    .line 302
    .line 303
    const-string v9, "~nN\u0000"

    .line 304
    .line 305
    invoke-virtual {v6, v7, v8, v9, v4}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 306
    .line 307
    .line 308
    sget-object v8, Lip0;->g:Ljava/util/regex/Pattern;

    .line 309
    .line 310
    invoke-virtual {v6, v7, v8, v5, v4}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 311
    .line 312
    .line 313
    sget-object v7, Lww0;->k:Lww0;

    .line 314
    .line 315
    sget-object v8, Lip0;->h:Ljava/util/regex/Pattern;

    .line 316
    .line 317
    const-string v9, "0123456789"

    .line 318
    .line 319
    const/16 v10, 0x32

    .line 320
    .line 321
    invoke-virtual {v6, v7, v8, v9, v10}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 322
    .line 323
    .line 324
    sget-object v7, Lww0;->c:Lww0;

    .line 325
    .line 326
    sget-object v8, Lip0;->i:Ljava/util/regex/Pattern;

    .line 327
    .line 328
    const-string v9, "!&*"

    .line 329
    .line 330
    invoke-virtual {v6, v7, v8, v9, v4}, Lip0;->a(Lww0;Ljava/util/regex/Pattern;Ljava/lang/String;I)V

    .line 331
    .line 332
    .line 333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 334
    .line 335
    .line 336
    if-eqz v3, :cond_4

    .line 337
    .line 338
    iget-boolean v4, p1, Lmc;->j:Z

    .line 339
    .line 340
    const/4 v5, 0x1

    .line 341
    if-nez v4, :cond_1

    .line 342
    .line 343
    invoke-virtual {v0}, Lap0;->a()Lzl0;

    .line 344
    .line 345
    .line 346
    move-result-object v4

    .line 347
    iput-object v4, p1, Lmc;->i:Lzl0;

    .line 348
    .line 349
    iput-boolean v5, p1, Lmc;->j:Z

    .line 350
    .line 351
    iget-object v7, p1, Lmc;->l:Ljava/util/HashMap;

    .line 352
    .line 353
    invoke-virtual {v7}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 354
    .line 355
    .line 356
    move-result-object v7

    .line 357
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 358
    .line 359
    .line 360
    move-result-object v7

    .line 361
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 362
    .line 363
    .line 364
    move-result v8

    .line 365
    if-eqz v8, :cond_3

    .line 366
    .line 367
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 368
    .line 369
    .line 370
    move-result-object v8

    .line 371
    check-cast v8, Lc01;

    .line 372
    .line 373
    iput-object v4, v8, Lc01;->d:Lzl0;

    .line 374
    .line 375
    goto :goto_1

    .line 376
    :cond_1
    iget-boolean v4, v0, Lap0;->f:Z

    .line 377
    .line 378
    if-nez v4, :cond_3

    .line 379
    .line 380
    iget-object v4, p1, Lmc;->i:Lzl0;

    .line 381
    .line 382
    if-nez v4, :cond_2

    .line 383
    .line 384
    new-instance v4, Lzl0;

    .line 385
    .line 386
    invoke-direct {v4}, Lzl0;-><init>()V

    .line 387
    .line 388
    .line 389
    iput-object v4, p1, Lmc;->i:Lzl0;

    .line 390
    .line 391
    :cond_2
    iget-object v4, p1, Lmc;->i:Lzl0;

    .line 392
    .line 393
    iput-object v4, v0, Lap0;->e:Lzl0;

    .line 394
    .line 395
    iput-boolean v5, v0, Lap0;->f:Z

    .line 396
    .line 397
    iget-object v7, v0, Lap0;->h:Ljava/util/Map;

    .line 398
    .line 399
    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 400
    .line 401
    .line 402
    move-result-object v7

    .line 403
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 404
    .line 405
    .line 406
    move-result-object v7

    .line 407
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 408
    .line 409
    .line 410
    move-result v8

    .line 411
    if-eqz v8, :cond_3

    .line 412
    .line 413
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 414
    .line 415
    .line 416
    move-result-object v8

    .line 417
    check-cast v8, Lc01;

    .line 418
    .line 419
    iput-object v4, v8, Lc01;->d:Lzl0;

    .line 420
    .line 421
    goto :goto_2

    .line 422
    :cond_3
    iput-object p1, p0, Lbo;->l:Ljava/lang/Object;

    .line 423
    .line 424
    iput-boolean v5, p1, Lmc;->k:Z

    .line 425
    .line 426
    iput-object v2, v0, Lap0;->d:Luq;

    .line 427
    .line 428
    iput-object v1, v0, Lap0;->c:Lvq;

    .line 429
    .line 430
    invoke-virtual {v0}, Lap0;->a()Lzl0;

    .line 431
    .line 432
    .line 433
    move-result-object p1

    .line 434
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 435
    .line 436
    .line 437
    iput-object v0, p0, Lbo;->m:Ljava/lang/Object;

    .line 438
    .line 439
    iput-object v3, p0, Lbo;->n:Ljava/lang/Object;

    .line 440
    .line 441
    iput-object v6, p0, Lbo;->j:Ljava/lang/Object;

    .line 442
    .line 443
    new-instance p1, Ljava/lang/StringBuilder;

    .line 444
    .line 445
    const-string v0, "Yaml:"

    .line 446
    .line 447
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 448
    .line 449
    .line 450
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 451
    .line 452
    .line 453
    move-result v0

    .line 454
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 455
    .line 456
    .line 457
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 458
    .line 459
    .line 460
    move-result-object p1

    .line 461
    iput-object p1, p0, Lbo;->k:Ljava/lang/Object;

    .line 462
    .line 463
    return-void

    .line 464
    :cond_4
    const-string p0, "LoaderOptions must be provided"

    .line 465
    .line 466
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 467
    .line 468
    .line 469
    throw v5

    .line 470
    :cond_5
    const-string p0, "Use FlowStyle enum."

    .line 471
    .line 472
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 473
    .line 474
    .line 475
    throw v5
.end method

.method public constructor <init>(Lk23;Lbd2;Ljava/util/HashMap;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lbo;->c:I

    .line 545
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lbo;->j:Ljava/lang/Object;

    .line 546
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 547
    iput-object p1, p0, Lbo;->k:Ljava/lang/Object;

    .line 548
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 549
    iput-object p2, p0, Lbo;->l:Ljava/lang/Object;

    .line 550
    iput-object p3, p0, Lbo;->n:Ljava/lang/Object;

    .line 551
    invoke-virtual {p3}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lai2;->a(Z)V

    sget-object p1, Ld02;->c:Ld02;

    iput-object p1, p0, Lbo;->m:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lvz0;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, Lbo;->c:I

    .line 482
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 483
    iput-object p1, p0, Lbo;->j:Ljava/lang/Object;

    .line 484
    iput-object p3, p0, Lbo;->m:Ljava/lang/Object;

    .line 485
    iput-object p4, p0, Lbo;->n:Ljava/lang/Object;

    .line 486
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Lbo;->l:Ljava/lang/Object;

    .line 487
    new-instance p2, Ljava/util/TreeSet;

    invoke-direct {p2}, Ljava/util/TreeSet;-><init>()V

    const/4 p3, 0x0

    .line 488
    invoke-virtual {p1, p2, p3}, Lvz0;->d(Ljava/util/TreeSet;Z)V

    .line 489
    invoke-virtual {p2}, Ljava/util/TreeSet;->size()I

    move-result p1

    new-array p1, p1, [J

    .line 490
    invoke-virtual {p2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Long;

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    add-int/lit8 p4, p3, 0x1

    .line 491
    aput-wide v0, p1, p3

    move p3, p4

    goto :goto_0

    .line 492
    :cond_0
    iput-object p1, p0, Lbo;->k:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(J)I
    .locals 1

    .line 1
    iget-object p0, p0, Lbo;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, [J

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-static {p0, p1, p2, v0}, Lb11;->b([JJZ)I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    array-length p0, p0

    .line 11
    if-ge p1, p0, :cond_0

    .line 12
    .line 13
    return p1

    .line 14
    :cond_0
    const/4 p0, -0x1

    .line 15
    return p0
.end method

.method public b(Ljava/io/FileInputStream;)Ljava/lang/Object;
    .locals 10

    .line 1
    new-instance v0, Lru0;

    .line 2
    .line 3
    new-instance v1, Lp01;

    .line 4
    .line 5
    invoke-direct {v1, p1}, Lp01;-><init>(Ljava/io/FileInputStream;)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, Lru0;-><init>(Lp01;)V

    .line 9
    .line 10
    .line 11
    new-instance p1, Lni;

    .line 12
    .line 13
    new-instance v1, Lpj0;

    .line 14
    .line 15
    iget-object v2, p0, Lbo;->n:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v2, Ly71;

    .line 18
    .line 19
    invoke-direct {v1, v0, v2}, Lpj0;-><init>(Lru0;Ly71;)V

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lbo;->j:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v0, Lip0;

    .line 25
    .line 26
    invoke-direct {p1, v1, v0, v2}, Lni;-><init>(Lpj0;Lip0;Ly71;)V

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lbo;->l:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p0, Lij;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1}, Lpj0;->d()Let;

    .line 37
    .line 38
    .line 39
    const/16 v0, 0xa

    .line 40
    .line 41
    invoke-virtual {v1, v0}, Lpj0;->c(I)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    const/4 v3, 0x0

    .line 46
    if-nez v2, :cond_2

    .line 47
    .line 48
    iget-object v2, p1, Lni;->g:Lv6;

    .line 49
    .line 50
    invoke-virtual {v2}, Lv6;->g()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1, v0}, Lpj0;->c(I)Z

    .line 54
    .line 55
    .line 56
    move-result v4

    .line 57
    if-eqz v4, :cond_0

    .line 58
    .line 59
    invoke-virtual {v2}, Lv6;->j()Ljava/util/List;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    const/4 v2, 0x0

    .line 64
    check-cast p1, Ljava/util/ArrayList;

    .line 65
    .line 66
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    check-cast p1, Lwh;

    .line 71
    .line 72
    iget-object v8, p1, Lwh;->a:Lpb0;

    .line 73
    .line 74
    sget-object v7, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 75
    .line 76
    new-instance v4, Llb0;

    .line 77
    .line 78
    sget-object v5, Lww0;->r:Lww0;

    .line 79
    .line 80
    const/4 v6, 0x0

    .line 81
    sget-object v9, Luq;->k:Luq;

    .line 82
    .line 83
    invoke-direct/range {v4 .. v9}, Llb0;-><init>(Lww0;ZLjava/util/List;Lpb0;Luq;)V

    .line 84
    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_0
    invoke-virtual {v1}, Lpj0;->d()Let;

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1, v3}, Lni;->a(Llh;)Lph0;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-virtual {v2}, Lv6;->g()V

    .line 95
    .line 96
    .line 97
    iget-object v5, v2, Lv6;->j:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast v5, Ljava/util/ArrayList;

    .line 100
    .line 101
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 102
    .line 103
    .line 104
    move-result v5

    .line 105
    if-nez v5, :cond_1

    .line 106
    .line 107
    invoke-virtual {v2}, Lv6;->j()Ljava/util/List;

    .line 108
    .line 109
    .line 110
    move-result-object v2

    .line 111
    iput-object v2, v4, Lph0;->h:Ljava/util/List;

    .line 112
    .line 113
    :cond_1
    invoke-virtual {v1}, Lpj0;->d()Let;

    .line 114
    .line 115
    .line 116
    iget-object v2, p1, Lni;->c:Ljava/util/HashMap;

    .line 117
    .line 118
    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 119
    .line 120
    .line 121
    iget-object p1, p1, Lni;->d:Ljava/util/HashSet;

    .line 122
    .line 123
    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    .line 124
    .line 125
    .line 126
    goto :goto_0

    .line 127
    :cond_2
    move-object v4, v3

    .line 128
    :goto_0
    invoke-virtual {v1, v0}, Lpj0;->c(I)Z

    .line 129
    .line 130
    .line 131
    move-result p1

    .line 132
    if-nez p1, :cond_4

    .line 133
    .line 134
    invoke-virtual {v1}, Lpj0;->d()Let;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    if-eqz v4, :cond_3

    .line 139
    .line 140
    iget-object v3, v4, Lph0;->b:Lpb0;

    .line 141
    .line 142
    :cond_3
    move-object v6, v3

    .line 143
    new-instance v4, Loi;

    .line 144
    .line 145
    iget-object v8, p0, Let;->a:Lpb0;

    .line 146
    .line 147
    const/4 v9, 0x0

    .line 148
    const-string v5, "expected a single document in the stream"

    .line 149
    .line 150
    const-string v7, "but found another document"

    .line 151
    .line 152
    invoke-direct/range {v4 .. v9}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 153
    .line 154
    .line 155
    throw v4

    .line 156
    :cond_4
    invoke-virtual {v1}, Lpj0;->d()Let;

    .line 157
    .line 158
    .line 159
    if-eqz v4, :cond_6

    .line 160
    .line 161
    sget-object p1, Lww0;->m:Lww0;

    .line 162
    .line 163
    iget-object v0, v4, Lph0;->a:Lww0;

    .line 164
    .line 165
    invoke-virtual {p1, v0}, Lww0;->equals(Ljava/lang/Object;)Z

    .line 166
    .line 167
    .line 168
    move-result p1

    .line 169
    if-nez p1, :cond_6

    .line 170
    .line 171
    iget-object p1, p0, Lmc;->h:Lww0;

    .line 172
    .line 173
    if-eqz p1, :cond_5

    .line 174
    .line 175
    iput-object p1, v4, Lph0;->a:Lww0;

    .line 176
    .line 177
    :cond_5
    iget-object p1, p0, Lmc;->e:Ljava/util/HashSet;

    .line 178
    .line 179
    iget-object v1, p0, Lmc;->d:Ljava/util/HashMap;

    .line 180
    .line 181
    :try_start_0
    invoke-virtual {p0, v4}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-virtual {p0}, Lmc;->e()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 186
    .line 187
    .line 188
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 189
    .line 190
    .line 191
    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    .line 192
    .line 193
    .line 194
    return-object v0

    .line 195
    :catchall_0
    move-exception v0

    .line 196
    move-object p0, v0

    .line 197
    goto :goto_1

    .line 198
    :catch_0
    move-exception v0

    .line 199
    move-object p0, v0

    .line 200
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 201
    :goto_1
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 202
    .line 203
    .line 204
    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    .line 205
    .line 206
    .line 207
    throw p0

    .line 208
    :cond_6
    iget-object p0, p0, Lmc;->b:Ljava/util/HashMap;

    .line 209
    .line 210
    sget-object p1, Lww0;->m:Lww0;

    .line 211
    .line 212
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    .line 214
    .line 215
    move-result-object p0

    .line 216
    check-cast p0, Ldj;

    .line 217
    .line 218
    invoke-interface {p0, v4}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object p0

    .line 222
    return-object p0
.end method

.method public e(I)J
    .locals 2

    .line 1
    iget-object p0, p0, Lbo;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, [J

    .line 4
    .line 5
    aget-wide v0, p0, p1

    .line 6
    .line 7
    return-wide v0
.end method

.method public get()Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object v0, p0, Lbo;->j:Ljava/lang/Object;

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
    move-object v2, v0

    .line 10
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 11
    .line 12
    iget-object v0, p0, Lbo;->k:Ljava/lang/Object;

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
    move-object v3, v0

    .line 21
    check-cast v3, Lef0;

    .line 22
    .line 23
    iget-object v0, p0, Lbo;->n:Ljava/lang/Object;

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
    move-object v4, v0

    .line 32
    check-cast v4, Lv6;

    .line 33
    .line 34
    iget-object v0, p0, Lbo;->l:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v0, Lbm0;

    .line 37
    .line 38
    invoke-interface {v0}, Lbm0;->get()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    move-object v5, v0

    .line 43
    check-cast v5, Lfq0;

    .line 44
    .line 45
    iget-object p0, p0, Lbo;->m:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p0, Lbm0;

    .line 48
    .line 49
    invoke-interface {p0}, Lbm0;->get()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    move-object v6, p0

    .line 54
    check-cast v6, Lfq0;

    .line 55
    .line 56
    new-instance v1, Lao;

    .line 57
    .line 58
    invoke-direct/range {v1 .. v6}, Lao;-><init>(Ljava/util/concurrent/Executor;Lef0;Lv6;Lfq0;Lfq0;)V

    .line 59
    .line 60
    .line 61
    return-object v1
.end method

.method public h(J)Ljava/util/List;
    .locals 30

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lbo;->j:Ljava/lang/Object;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    check-cast v2, Lvz0;

    .line 7
    .line 8
    iget-object v1, v0, Lbo;->l:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Ljava/util/Map;

    .line 11
    .line 12
    iget-object v3, v0, Lbo;->m:Ljava/lang/Object;

    .line 13
    .line 14
    move-object v8, v3

    .line 15
    check-cast v8, Ljava/util/HashMap;

    .line 16
    .line 17
    iget-object v0, v0, Lbo;->n:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v0, Ljava/util/HashMap;

    .line 20
    .line 21
    new-instance v9, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    iget-object v3, v2, Lvz0;->h:Ljava/lang/String;

    .line 27
    .line 28
    move-wide/from16 v4, p1

    .line 29
    .line 30
    invoke-virtual {v2, v4, v5, v3, v9}, Lvz0;->g(JLjava/lang/String;Ljava/util/ArrayList;)V

    .line 31
    .line 32
    .line 33
    new-instance v7, Ljava/util/TreeMap;

    .line 34
    .line 35
    invoke-direct {v7}, Ljava/util/TreeMap;-><init>()V

    .line 36
    .line 37
    .line 38
    const/4 v5, 0x0

    .line 39
    iget-object v6, v2, Lvz0;->h:Ljava/lang/String;

    .line 40
    .line 41
    move-wide/from16 v3, p1

    .line 42
    .line 43
    invoke-virtual/range {v2 .. v7}, Lvz0;->i(JZLjava/lang/String;Ljava/util/TreeMap;)V

    .line 44
    .line 45
    .line 46
    iget-object v3, v2, Lvz0;->h:Ljava/lang/String;

    .line 47
    .line 48
    move-object v5, v1

    .line 49
    move-object v6, v8

    .line 50
    move-object v8, v7

    .line 51
    move-object v7, v3

    .line 52
    move-wide/from16 v3, p1

    .line 53
    .line 54
    invoke-virtual/range {v2 .. v8}, Lvz0;->h(JLjava/util/Map;Ljava/util/HashMap;Ljava/lang/String;Ljava/util/TreeMap;)V

    .line 55
    .line 56
    .line 57
    move-object v7, v8

    .line 58
    new-instance v1, Ljava/util/ArrayList;

    .line 59
    .line 60
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    const/4 v3, 0x0

    .line 68
    move v4, v3

    .line 69
    :goto_0
    if-ge v4, v2, :cond_1

    .line 70
    .line 71
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    add-int/lit8 v4, v4, 0x1

    .line 76
    .line 77
    check-cast v5, Landroid/util/Pair;

    .line 78
    .line 79
    iget-object v8, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 80
    .line 81
    invoke-virtual {v0, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v8

    .line 85
    check-cast v8, Ljava/lang/String;

    .line 86
    .line 87
    if-nez v8, :cond_0

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_0
    invoke-static {v8, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 91
    .line 92
    .line 93
    move-result-object v8

    .line 94
    array-length v10, v8

    .line 95
    invoke-static {v8, v3, v10}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    .line 96
    .line 97
    .line 98
    move-result-object v15

    .line 99
    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 100
    .line 101
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v5

    .line 105
    check-cast v5, Lyz0;

    .line 106
    .line 107
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 108
    .line 109
    .line 110
    iget v8, v5, Lyz0;->b:F

    .line 111
    .line 112
    iget v10, v5, Lyz0;->c:F

    .line 113
    .line 114
    iget v11, v5, Lyz0;->e:I

    .line 115
    .line 116
    iget v12, v5, Lyz0;->f:F

    .line 117
    .line 118
    iget v13, v5, Lyz0;->g:F

    .line 119
    .line 120
    iget v5, v5, Lyz0;->j:I

    .line 121
    .line 122
    move/from16 v18, v11

    .line 123
    .line 124
    new-instance v11, Lgk;

    .line 125
    .line 126
    move/from16 v23, v12

    .line 127
    .line 128
    const/4 v12, 0x0

    .line 129
    move/from16 v24, v13

    .line 130
    .line 131
    const/4 v13, 0x0

    .line 132
    const/16 v17, 0x0

    .line 133
    .line 134
    const/16 v20, 0x0

    .line 135
    .line 136
    const/high16 v21, -0x80000000

    .line 137
    .line 138
    const v22, -0x800001

    .line 139
    .line 140
    .line 141
    const/16 v25, 0x0

    .line 142
    .line 143
    const/high16 v26, -0x1000000

    .line 144
    .line 145
    const/16 v28, 0x0

    .line 146
    .line 147
    const/16 v29, 0x0

    .line 148
    .line 149
    move-object v14, v13

    .line 150
    move/from16 v27, v5

    .line 151
    .line 152
    move/from16 v19, v8

    .line 153
    .line 154
    move/from16 v16, v10

    .line 155
    .line 156
    invoke-direct/range {v11 .. v29}, Lgk;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIFI)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    goto :goto_0

    .line 163
    :cond_1
    invoke-virtual {v7}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 172
    .line 173
    .line 174
    move-result v2

    .line 175
    if-eqz v2, :cond_d

    .line 176
    .line 177
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    check-cast v2, Ljava/util/Map$Entry;

    .line 182
    .line 183
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object v4

    .line 187
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v4

    .line 191
    check-cast v4, Lyz0;

    .line 192
    .line 193
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 194
    .line 195
    .line 196
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    move-result-object v2

    .line 200
    check-cast v2, Lfk;

    .line 201
    .line 202
    iget-object v5, v2, Lfk;->a:Ljava/lang/CharSequence;

    .line 203
    .line 204
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 205
    .line 206
    .line 207
    check-cast v5, Landroid/text/SpannableStringBuilder;

    .line 208
    .line 209
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 210
    .line 211
    .line 212
    move-result v7

    .line 213
    const-class v8, Lbp;

    .line 214
    .line 215
    invoke-virtual {v5, v3, v7, v8}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object v7

    .line 219
    check-cast v7, [Lbp;

    .line 220
    .line 221
    array-length v8, v7

    .line 222
    move v9, v3

    .line 223
    :goto_2
    if-ge v9, v8, :cond_2

    .line 224
    .line 225
    aget-object v10, v7, v9

    .line 226
    .line 227
    invoke-virtual {v5, v10}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    .line 228
    .line 229
    .line 230
    move-result v11

    .line 231
    invoke-virtual {v5, v10}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    .line 232
    .line 233
    .line 234
    move-result v10

    .line 235
    const-string v12, ""

    .line 236
    .line 237
    invoke-virtual {v5, v11, v10, v12}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 238
    .line 239
    .line 240
    add-int/lit8 v9, v9, 0x1

    .line 241
    .line 242
    goto :goto_2

    .line 243
    :cond_2
    move v7, v3

    .line 244
    :goto_3
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 245
    .line 246
    .line 247
    move-result v8

    .line 248
    const/16 v9, 0x20

    .line 249
    .line 250
    if-ge v7, v8, :cond_5

    .line 251
    .line 252
    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 253
    .line 254
    .line 255
    move-result v8

    .line 256
    if-ne v8, v9, :cond_4

    .line 257
    .line 258
    add-int/lit8 v8, v7, 0x1

    .line 259
    .line 260
    move v10, v8

    .line 261
    :goto_4
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 262
    .line 263
    .line 264
    move-result v11

    .line 265
    if-ge v10, v11, :cond_3

    .line 266
    .line 267
    invoke-virtual {v5, v10}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 268
    .line 269
    .line 270
    move-result v11

    .line 271
    if-ne v11, v9, :cond_3

    .line 272
    .line 273
    add-int/lit8 v10, v10, 0x1

    .line 274
    .line 275
    goto :goto_4

    .line 276
    :cond_3
    sub-int/2addr v10, v8

    .line 277
    if-lez v10, :cond_4

    .line 278
    .line 279
    add-int/2addr v10, v7

    .line 280
    invoke-virtual {v5, v7, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 281
    .line 282
    .line 283
    :cond_4
    add-int/lit8 v7, v7, 0x1

    .line 284
    .line 285
    goto :goto_3

    .line 286
    :cond_5
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 287
    .line 288
    .line 289
    move-result v7

    .line 290
    const/4 v8, 0x1

    .line 291
    if-lez v7, :cond_6

    .line 292
    .line 293
    invoke-virtual {v5, v3}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 294
    .line 295
    .line 296
    move-result v7

    .line 297
    if-ne v7, v9, :cond_6

    .line 298
    .line 299
    invoke-virtual {v5, v3, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 300
    .line 301
    .line 302
    :cond_6
    move v7, v3

    .line 303
    :goto_5
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 304
    .line 305
    .line 306
    move-result v10

    .line 307
    sub-int/2addr v10, v8

    .line 308
    const/16 v11, 0xa

    .line 309
    .line 310
    if-ge v7, v10, :cond_8

    .line 311
    .line 312
    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 313
    .line 314
    .line 315
    move-result v10

    .line 316
    if-ne v10, v11, :cond_7

    .line 317
    .line 318
    add-int/lit8 v10, v7, 0x1

    .line 319
    .line 320
    invoke-virtual {v5, v10}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 321
    .line 322
    .line 323
    move-result v11

    .line 324
    if-ne v11, v9, :cond_7

    .line 325
    .line 326
    add-int/lit8 v11, v7, 0x2

    .line 327
    .line 328
    invoke-virtual {v5, v10, v11}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 329
    .line 330
    .line 331
    :cond_7
    add-int/lit8 v7, v7, 0x1

    .line 332
    .line 333
    goto :goto_5

    .line 334
    :cond_8
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 335
    .line 336
    .line 337
    move-result v7

    .line 338
    if-lez v7, :cond_9

    .line 339
    .line 340
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 341
    .line 342
    .line 343
    move-result v7

    .line 344
    sub-int/2addr v7, v8

    .line 345
    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 346
    .line 347
    .line 348
    move-result v7

    .line 349
    if-ne v7, v9, :cond_9

    .line 350
    .line 351
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 352
    .line 353
    .line 354
    move-result v7

    .line 355
    sub-int/2addr v7, v8

    .line 356
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 357
    .line 358
    .line 359
    move-result v10

    .line 360
    invoke-virtual {v5, v7, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 361
    .line 362
    .line 363
    :cond_9
    move v7, v3

    .line 364
    :goto_6
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 365
    .line 366
    .line 367
    move-result v10

    .line 368
    sub-int/2addr v10, v8

    .line 369
    if-ge v7, v10, :cond_b

    .line 370
    .line 371
    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 372
    .line 373
    .line 374
    move-result v10

    .line 375
    if-ne v10, v9, :cond_a

    .line 376
    .line 377
    add-int/lit8 v10, v7, 0x1

    .line 378
    .line 379
    invoke-virtual {v5, v10}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 380
    .line 381
    .line 382
    move-result v12

    .line 383
    if-ne v12, v11, :cond_a

    .line 384
    .line 385
    invoke-virtual {v5, v7, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 386
    .line 387
    .line 388
    :cond_a
    add-int/lit8 v7, v7, 0x1

    .line 389
    .line 390
    goto :goto_6

    .line 391
    :cond_b
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 392
    .line 393
    .line 394
    move-result v7

    .line 395
    if-lez v7, :cond_c

    .line 396
    .line 397
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 398
    .line 399
    .line 400
    move-result v7

    .line 401
    sub-int/2addr v7, v8

    .line 402
    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 403
    .line 404
    .line 405
    move-result v7

    .line 406
    if-ne v7, v11, :cond_c

    .line 407
    .line 408
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 409
    .line 410
    .line 411
    move-result v7

    .line 412
    sub-int/2addr v7, v8

    .line 413
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    .line 414
    .line 415
    .line 416
    move-result v8

    .line 417
    invoke-virtual {v5, v7, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 418
    .line 419
    .line 420
    :cond_c
    iget v5, v4, Lyz0;->c:F

    .line 421
    .line 422
    iget v7, v4, Lyz0;->d:I

    .line 423
    .line 424
    iput v5, v2, Lfk;->e:F

    .line 425
    .line 426
    iput v7, v2, Lfk;->f:I

    .line 427
    .line 428
    iget v5, v4, Lyz0;->e:I

    .line 429
    .line 430
    iput v5, v2, Lfk;->g:I

    .line 431
    .line 432
    iget v5, v4, Lyz0;->b:F

    .line 433
    .line 434
    iput v5, v2, Lfk;->h:F

    .line 435
    .line 436
    iget v5, v4, Lyz0;->f:F

    .line 437
    .line 438
    iput v5, v2, Lfk;->l:F

    .line 439
    .line 440
    iget v5, v4, Lyz0;->i:F

    .line 441
    .line 442
    iget v7, v4, Lyz0;->h:I

    .line 443
    .line 444
    iput v5, v2, Lfk;->k:F

    .line 445
    .line 446
    iput v7, v2, Lfk;->j:I

    .line 447
    .line 448
    iget v4, v4, Lyz0;->j:I

    .line 449
    .line 450
    iput v4, v2, Lfk;->p:I

    .line 451
    .line 452
    invoke-virtual {v2}, Lfk;->a()Lgk;

    .line 453
    .line 454
    .line 455
    move-result-object v2

    .line 456
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 457
    .line 458
    .line 459
    goto/16 :goto_1

    .line 460
    .line 461
    :cond_d
    return-object v1
.end method

.method public n()I
    .locals 0

    .line 1
    iget-object p0, p0, Lbo;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, [J

    .line 4
    .line 5
    array-length p0, p0

    .line 6
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1
    iget v0, p0, Lbo;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    iget-object p0, p0, Lbo;->k:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Ljava/lang/String;

    .line 14
    .line 15
    return-object p0

    .line 16
    nop

    .line 17
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
