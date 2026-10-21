.class public final synthetic Laa;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/webrtc/VideoSink;
.implements Lc80;
.implements Lqo;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;
.implements Lwl;
.implements Lkj;
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 12
    iput p2, p0, Laa;->c:I

    iput-object p1, p0, Laa;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lx3;Ljava/lang/Object;I)V
    .locals 0

    .line 10
    iput p3, p0, Laa;->c:I

    iput-object p2, p0, Laa;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lx3;Ljava/lang/Object;J)V
    .locals 0

    .line 11
    const/4 p1, 0x7

    iput p1, p0, Laa;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Laa;->j:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lx3;Ln80;Lbd0;Ljava/io/IOException;Z)V
    .locals 0

    .line 1
    const/4 p1, 0x6

    .line 2
    iput p1, p0, Laa;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p3, p0, Laa;->j:Ljava/lang/Object;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public a(Ltf;)V
    .locals 6

    .line 1
    iget v0, p0, Laa;->c:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const-string v2, "Texture frame captured but camera is no longer running."

    .line 5
    .line 6
    const/4 v3, 0x1

    .line 7
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast p0, Lze;

    .line 13
    .line 14
    iget-object p0, p0, Lze;->a:Laf;

    .line 15
    .line 16
    sget-object v0, Laf;->q:Llg0;

    .line 17
    .line 18
    invoke-virtual {p0}, Laf;->c()V

    .line 19
    .line 20
    .line 21
    iget v0, p0, Laf;->o:I

    .line 22
    .line 23
    if-eq v0, v3, :cond_0

    .line 24
    .line 25
    const-string p0, "Camera2Session"

    .line 26
    .line 27
    invoke-static {v1, p0, v2}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    iget-boolean v0, p0, Laf;->p:Z

    .line 32
    .line 33
    if-nez v0, :cond_1

    .line 34
    .line 35
    iput-boolean v3, p0, Laf;->p:Z

    .line 36
    .line 37
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 38
    .line 39
    .line 40
    :cond_1
    new-instance v0, Ltf;

    .line 41
    .line 42
    iget-object v1, p1, Ltf;->c:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v1, Lorg/webrtc/VideoFrame$Buffer;

    .line 45
    .line 46
    check-cast v1, Lrx0;

    .line 47
    .line 48
    iget-boolean v2, p0, Laf;->i:Z

    .line 49
    .line 50
    iget v3, p0, Laf;->h:I

    .line 51
    .line 52
    neg-int v3, v3

    .line 53
    invoke-static {v1, v2, v3}, Lnf;->a(Lrx0;ZI)Lrx0;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    iget-object v2, p0, Laf;->d:Landroid/content/Context;

    .line 58
    .line 59
    invoke-static {v2}, Lnf;->b(Landroid/content/Context;)I

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    iget-boolean v3, p0, Laf;->i:Z

    .line 64
    .line 65
    if-nez v3, :cond_2

    .line 66
    .line 67
    rsub-int v2, v2, 0x168

    .line 68
    .line 69
    :cond_2
    iget v3, p0, Laf;->h:I

    .line 70
    .line 71
    add-int/2addr v3, v2

    .line 72
    rem-int/lit16 v3, v3, 0x168

    .line 73
    .line 74
    iget-wide v4, p1, Ltf;->b:J

    .line 75
    .line 76
    invoke-direct {v0, v1, v3, v4, v5}, Ltf;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    .line 77
    .line 78
    .line 79
    iget-object p1, p0, Laf;->c:Ly71;

    .line 80
    .line 81
    invoke-virtual {p1, p0, v0}, Ly71;->A(Lnf;Ltf;)V

    .line 82
    .line 83
    .line 84
    invoke-interface {v1}, Lorg/webrtc/VideoFrame$Buffer;->a()V

    .line 85
    .line 86
    .line 87
    :goto_0
    return-void

    .line 88
    :pswitch_0
    check-cast p0, Lue;

    .line 89
    .line 90
    iget-object v0, p0, Lue;->g:Landroid/hardware/Camera$CameraInfo;

    .line 91
    .line 92
    invoke-virtual {p0}, Lue;->c()V

    .line 93
    .line 94
    .line 95
    iget v4, p0, Lue;->i:I

    .line 96
    .line 97
    if-eq v4, v3, :cond_3

    .line 98
    .line 99
    const-string p0, "Camera1Session"

    .line 100
    .line 101
    invoke-static {v1, p0, v2}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    goto :goto_2

    .line 105
    :cond_3
    iget-boolean v1, p0, Lue;->j:Z

    .line 106
    .line 107
    if-nez v1, :cond_4

    .line 108
    .line 109
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 110
    .line 111
    .line 112
    iput-boolean v3, p0, Lue;->j:Z

    .line 113
    .line 114
    :cond_4
    new-instance v1, Ltf;

    .line 115
    .line 116
    iget-object v2, p1, Ltf;->c:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast v2, Lorg/webrtc/VideoFrame$Buffer;

    .line 119
    .line 120
    check-cast v2, Lrx0;

    .line 121
    .line 122
    iget v4, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    .line 123
    .line 124
    const/4 v5, 0x0

    .line 125
    if-ne v4, v3, :cond_5

    .line 126
    .line 127
    goto :goto_1

    .line 128
    :cond_5
    move v3, v5

    .line 129
    :goto_1
    invoke-static {v2, v3, v5}, Lnf;->a(Lrx0;ZI)Lrx0;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    iget-object v3, p0, Lue;->c:Landroid/content/Context;

    .line 134
    .line 135
    invoke-static {v3}, Lnf;->b(Landroid/content/Context;)I

    .line 136
    .line 137
    .line 138
    move-result v3

    .line 139
    iget v4, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    .line 140
    .line 141
    if-nez v4, :cond_6

    .line 142
    .line 143
    rsub-int v3, v3, 0x168

    .line 144
    .line 145
    :cond_6
    iget v0, v0, Landroid/hardware/Camera$CameraInfo;->orientation:I

    .line 146
    .line 147
    add-int/2addr v0, v3

    .line 148
    rem-int/lit16 v0, v0, 0x168

    .line 149
    .line 150
    iget-wide v3, p1, Ltf;->b:J

    .line 151
    .line 152
    invoke-direct {v1, v2, v0, v3, v4}, Ltf;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    .line 153
    .line 154
    .line 155
    iget-object p1, p0, Lue;->b:Ly71;

    .line 156
    .line 157
    invoke-virtual {p1, p0, v1}, Ly71;->A(Lnf;Ltf;)V

    .line 158
    .line 159
    .line 160
    invoke-interface {v2}, Lorg/webrtc/VideoFrame$Buffer;->a()V

    .line 161
    .line 162
    .line 163
    :goto_2
    return-void

    .line 164
    nop

    .line 165
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Laa;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/WebExtension$Action;

    .line 9
    .line 10
    check-cast p1, Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->b(Lorg/mozilla/geckoview/WebExtension$Action;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_1
    check-cast p0, Ljava/lang/String;

    .line 17
    .line 18
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    .line 19
    .line 20
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->a(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_2
    check-cast p0, Lr40;

    .line 25
    .line 26
    check-cast p1, Ljk;

    .line 27
    .line 28
    invoke-virtual {p0, p1}, Ln40;->b(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    nop

    .line 33
    :pswitch_data_0
    .packed-switch 0x19
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public b(ILyy0;[I)Lzn0;
    .locals 6

    .line 1
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 2
    .line 3
    move-object v4, p0

    .line 4
    check-cast v4, Loo;

    .line 5
    .line 6
    invoke-static {}, Lv40;->i()Lr40;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const/4 v0, 0x0

    .line 11
    move v3, v0

    .line 12
    :goto_0
    iget v0, p2, Lyy0;->a:I

    .line 13
    .line 14
    if-ge v3, v0, :cond_0

    .line 15
    .line 16
    new-instance v0, Llo;

    .line 17
    .line 18
    aget v5, p3, v3

    .line 19
    .line 20
    move v1, p1

    .line 21
    move-object v2, p2

    .line 22
    invoke-direct/range {v0 .. v5}, Llo;-><init>(ILyy0;ILoo;I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, v0}, Ln40;->b(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {p0}, Lr40;->f()Lzn0;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0
.end method

.method public c(JLij0;)V
    .locals 1

    .line 1
    iget v0, p0, Laa;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 4
    .line 5
    sparse-switch v0, :sswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lzr0;

    .line 9
    .line 10
    iget-object p0, p0, Lzr0;->c:[Lbz0;

    .line 11
    .line 12
    invoke-static {p1, p2, p3, p0}, Lrz1;->b(JLij0;[Lbz0;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :sswitch_0
    check-cast p0, Lzr0;

    .line 17
    .line 18
    iget-object p0, p0, Lzr0;->c:[Lbz0;

    .line 19
    .line 20
    invoke-static {p1, p2, p3, p0}, Lrz1;->a(JLij0;[Lbz0;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :sswitch_1
    check-cast p0, Lyw;

    .line 25
    .line 26
    iget-object p0, p0, Lyw;->I:[Lbz0;

    .line 27
    .line 28
    invoke-static {p1, p2, p3, p0}, Lrz1;->a(JLij0;[Lbz0;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    nop

    .line 33
    :sswitch_data_0
    .sparse-switch
        0xf -> :sswitch_1
        0x18 -> :sswitch_0
    .end sparse-switch
.end method

.method public f()Lxl;
    .locals 0

    .line 1
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ly31;

    .line 4
    .line 5
    iget-object p0, p0, Ly31;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lwl;

    .line 8
    .line 9
    invoke-interface {p0}, Lwl;->f()Lxl;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public invoke(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget v0, p0, Laa;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    :pswitch_0
    check-cast p0, Ldf0;

    .line 9
    .line 10
    check-cast p1, Lpk0;

    .line 11
    .line 12
    invoke-interface {p1, p0}, Lpk0;->onMetadata(Ldf0;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_1
    check-cast p0, Llu;

    .line 17
    .line 18
    check-cast p1, Lpk0;

    .line 19
    .line 20
    iget-object p0, p0, Llu;->c:Lqu;

    .line 21
    .line 22
    iget-object p0, p0, Lqu;->M:Led0;

    .line 23
    .line 24
    invoke-interface {p1, p0}, Lpk0;->onMediaMetadataChanged(Led0;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_2
    check-cast p0, Lhk;

    .line 29
    .line 30
    check-cast p1, Lpk0;

    .line 31
    .line 32
    invoke-interface {p1, p0}, Lpk0;->onCues(Lhk;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :pswitch_3
    check-cast p0, Led0;

    .line 37
    .line 38
    check-cast p1, Lpk0;

    .line 39
    .line 40
    invoke-interface {p1, p0}, Lpk0;->onMediaMetadataChanged(Led0;)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :pswitch_4
    check-cast p1, Ly3;

    .line 45
    .line 46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :pswitch_5
    check-cast p0, Lbd0;

    .line 51
    .line 52
    check-cast p1, Ly3;

    .line 53
    .line 54
    check-cast p1, Lgd0;

    .line 55
    .line 56
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    iget p0, p0, Lbd0;->a:I

    .line 60
    .line 61
    iput p0, p1, Lgd0;->w:I

    .line 62
    .line 63
    return-void

    .line 64
    :pswitch_6
    check-cast p0, Ldm;

    .line 65
    .line 66
    check-cast p1, Ly3;

    .line 67
    .line 68
    check-cast p1, Lgd0;

    .line 69
    .line 70
    iget v0, p1, Lgd0;->y:I

    .line 71
    .line 72
    iget v1, p0, Ldm;->g:I

    .line 73
    .line 74
    add-int/2addr v0, v1

    .line 75
    iput v0, p1, Lgd0;->y:I

    .line 76
    .line 77
    iget v0, p1, Lgd0;->z:I

    .line 78
    .line 79
    iget p0, p0, Ldm;->e:I

    .line 80
    .line 81
    add-int/2addr v0, p0

    .line 82
    iput v0, p1, Lgd0;->z:I

    .line 83
    .line 84
    return-void

    .line 85
    :pswitch_7
    check-cast p0, Lck0;

    .line 86
    .line 87
    check-cast p1, Ly3;

    .line 88
    .line 89
    check-cast p1, Lgd0;

    .line 90
    .line 91
    iput-object p0, p1, Lgd0;->o:Lck0;

    .line 92
    .line 93
    return-void

    .line 94
    nop

    .line 95
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;

    .line 4
    .line 5
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->d(Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 1
    iget v0, p0, Laa;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 9
    .line 10
    check-cast p1, Ljava/io/InputStream;

    .line 11
    .line 12
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->f(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0

    .line 17
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;

    .line 18
    .line 19
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->b(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :pswitch_1
    check-cast p0, Ljava/lang/Throwable;

    .line 25
    .line 26
    check-cast p1, Ljava/lang/Void;

    .line 27
    .line 28
    sget-object p1, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 29
    .line 30
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0

    .line 35
    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
