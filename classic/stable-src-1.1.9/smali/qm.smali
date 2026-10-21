.class public final synthetic Lqm;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;
.implements Ld80;
.implements Lzk0;
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;
.implements Lkc0;
.implements Lkj;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lqm;->c:I

    .line 2
    .line 3
    iput-object p2, p0, Lqm;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lqm;->k:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Lvv;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lqm;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ltm;

    .line 4
    .line 5
    iget-object p0, p0, Lqm;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lrk0;

    .line 8
    .line 9
    check-cast p1, Ly3;

    .line 10
    .line 11
    new-instance v1, Lm5;

    .line 12
    .line 13
    iget-object v0, v0, Ltm;->e:Landroid/util/SparseArray;

    .line 14
    .line 15
    invoke-direct {v1, p2, v0}, Lm5;-><init>(Lvv;Landroid/util/SparseArray;)V

    .line 16
    .line 17
    .line 18
    check-cast p1, Lgd0;

    .line 19
    .line 20
    invoke-virtual {p1, p0, v1}, Lgd0;->k(Lrk0;Lm5;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public accept(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget v0, p0, Lqm;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lqm;->k:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lqm;->j:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    :pswitch_0
    check-cast p0, Ljava/lang/String;

    .line 11
    .line 12
    check-cast v1, [B

    .line 13
    .line 14
    check-cast p1, Ljava/lang/Void;

    .line 15
    .line 16
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/WebPushController;->b(Ljava/lang/String;[BLjava/lang/Void;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_1
    check-cast p0, Lorg/mozilla/geckoview/WebExtensionController;

    .line 21
    .line 22
    check-cast v1, Lorg/mozilla/geckoview/WebExtension;

    .line 23
    .line 24
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 25
    .line 26
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController;->s(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :pswitch_2
    check-cast p0, Ljq;

    .line 31
    .line 32
    check-cast v1, Lbd0;

    .line 33
    .line 34
    check-cast p1, Lrd0;

    .line 35
    .line 36
    iget v0, p0, Ljq;->a:I

    .line 37
    .line 38
    iget-object p0, p0, Ljq;->b:Lmd0;

    .line 39
    .line 40
    invoke-interface {p1, v0, p0, v1}, Lrd0;->a(ILmd0;Lbd0;)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :pswitch_3
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 45
    .line 46
    check-cast v1, Lgs0;

    .line 47
    .line 48
    check-cast p1, Ljava/lang/Void;

    .line 49
    .line 50
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :pswitch_4
    check-cast p0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 55
    .line 56
    check-cast v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 57
    .line 58
    check-cast p1, Ljava/lang/Throwable;

    .line 59
    .line 60
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 61
    .line 62
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 63
    .line 64
    if-ne p0, v0, :cond_0

    .line 65
    .line 66
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->logGpuProcessLaunchFailure(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    :cond_0
    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 74
    .line 75
    .line 76
    return-void

    .line 77
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public apply(Ljava/lang/Object;)Z
    .locals 7

    .line 1
    iget-object v0, p0, Lqm;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lto;

    .line 4
    .line 5
    iget-object p0, p0, Lqm;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Loo;

    .line 8
    .line 9
    check-cast p1, Llw;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-boolean p0, p0, Loo;->A:Z

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    if-eqz p0, :cond_7

    .line 18
    .line 19
    iget-object p0, v0, Lto;->k:Ljava/lang/Boolean;

    .line 20
    .line 21
    if-eqz p0, :cond_0

    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    if-nez p0, :cond_7

    .line 28
    .line 29
    :cond_0
    iget p0, p1, Llw;->I:I

    .line 30
    .line 31
    const/4 v2, -0x1

    .line 32
    if-eq p0, v2, :cond_7

    .line 33
    .line 34
    const/4 v3, 0x2

    .line 35
    if-le p0, v3, :cond_7

    .line 36
    .line 37
    iget-object p0, p1, Llw;->o:Ljava/lang/String;

    .line 38
    .line 39
    const/4 v4, 0x0

    .line 40
    const/16 v5, 0x20

    .line 41
    .line 42
    if-nez p0, :cond_1

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 46
    .line 47
    .line 48
    move-result v6

    .line 49
    sparse-switch v6, :sswitch_data_0

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :sswitch_0
    const-string v3, "audio/eac3"

    .line 54
    .line 55
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    if-nez p0, :cond_2

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    const/4 v2, 0x3

    .line 63
    goto :goto_0

    .line 64
    :sswitch_1
    const-string v6, "audio/ac4"

    .line 65
    .line 66
    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result p0

    .line 70
    if-nez p0, :cond_3

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_3
    move v2, v3

    .line 74
    goto :goto_0

    .line 75
    :sswitch_2
    const-string v3, "audio/ac3"

    .line 76
    .line 77
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result p0

    .line 81
    if-nez p0, :cond_4

    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_4
    move v2, v1

    .line 85
    goto :goto_0

    .line 86
    :sswitch_3
    const-string v3, "audio/eac3-joc"

    .line 87
    .line 88
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result p0

    .line 92
    if-nez p0, :cond_5

    .line 93
    .line 94
    goto :goto_0

    .line 95
    :cond_5
    move v2, v4

    .line 96
    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 97
    .line 98
    .line 99
    goto :goto_1

    .line 100
    :pswitch_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 101
    .line 102
    if-lt p0, v5, :cond_7

    .line 103
    .line 104
    iget-object p0, v0, Lto;->i:Lot0;

    .line 105
    .line 106
    if-eqz p0, :cond_7

    .line 107
    .line 108
    iget-boolean p0, p0, Lot0;->b:Z

    .line 109
    .line 110
    if-eqz p0, :cond_7

    .line 111
    .line 112
    :goto_1
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 113
    .line 114
    if-lt p0, v5, :cond_6

    .line 115
    .line 116
    iget-object p0, v0, Lto;->i:Lot0;

    .line 117
    .line 118
    if-eqz p0, :cond_6

    .line 119
    .line 120
    iget-boolean v2, p0, Lot0;->b:Z

    .line 121
    .line 122
    if-eqz v2, :cond_6

    .line 123
    .line 124
    invoke-virtual {p0}, Lot0;->c()Z

    .line 125
    .line 126
    .line 127
    move-result p0

    .line 128
    if-eqz p0, :cond_6

    .line 129
    .line 130
    iget-object p0, v0, Lto;->i:Lot0;

    .line 131
    .line 132
    invoke-virtual {p0}, Lot0;->d()Z

    .line 133
    .line 134
    .line 135
    move-result p0

    .line 136
    if-eqz p0, :cond_6

    .line 137
    .line 138
    iget-object p0, v0, Lto;->i:Lot0;

    .line 139
    .line 140
    iget-object v0, v0, Lto;->j:Lz7;

    .line 141
    .line 142
    invoke-virtual {p0, v0, p1}, Lot0;->a(Lz7;Llw;)Z

    .line 143
    .line 144
    .line 145
    move-result p0

    .line 146
    if-eqz p0, :cond_6

    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_6
    return v4

    .line 150
    :cond_7
    :goto_2
    return v1

    .line 151
    :sswitch_data_0
    .sparse-switch
        -0x7e929daa -> :sswitch_3
        0xb269698 -> :sswitch_2
        0xb269699 -> :sswitch_1
        0x59ae0c65 -> :sswitch_0
    .end sparse-switch

    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public b(Ljava/lang/Object;)I
    .locals 4

    .line 1
    iget-object v0, p0, Lqm;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/content/Context;

    .line 4
    .line 5
    iget-object p0, p0, Lqm;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Llw;

    .line 8
    .line 9
    check-cast p1, Ldc0;

    .line 10
    .line 11
    iget-object v1, p1, Ldc0;->b:Ljava/lang/String;

    .line 12
    .line 13
    iget-object v2, p0, Llw;->o:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const/4 v3, 0x0

    .line 20
    if-nez v2, :cond_1

    .line 21
    .line 22
    invoke-static {p0}, Llc0;->c(Llw;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    return v3

    .line 34
    :cond_1
    :goto_0
    invoke-virtual {p1, v0, p0, v3}, Ldc0;->e(Landroid/content/Context;Llw;Z)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_2

    .line 39
    .line 40
    invoke-virtual {p1, p0}, Ldc0;->f(Llw;)Z

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    if-eqz p0, :cond_2

    .line 45
    .line 46
    const/4 p0, 0x1

    .line 47
    return p0

    .line 48
    :cond_2
    return v3
.end method

.method public invoke(Ljava/lang/Object;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lqm;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lx3;

    .line 4
    .line 5
    iget-object p0, p0, Lqm;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lbd0;

    .line 8
    .line 9
    check-cast p1, Ly3;

    .line 10
    .line 11
    check-cast p1, Lgd0;

    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    iget-object v1, v0, Lx3;->d:Lmd0;

    .line 17
    .line 18
    if-nez v1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    new-instance v2, La0;

    .line 22
    .line 23
    iget-object v3, p0, Lbd0;->c:Llw;

    .line 24
    .line 25
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iget v4, p0, Lbd0;->d:I

    .line 29
    .line 30
    iget-object v5, p1, Lgd0;->c:Lwn;

    .line 31
    .line 32
    iget-object v0, v0, Lx3;->b:Lzx0;

    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v5, v0, v1}, Lwn;->c(Lzx0;Lmd0;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-direct {v2, v3, v4, v0}, La0;-><init>(Ljava/lang/Object;ILjava/io/Serializable;)V

    .line 42
    .line 43
    .line 44
    iget p0, p0, Lbd0;->b:I

    .line 45
    .line 46
    if-eqz p0, :cond_3

    .line 47
    .line 48
    const/4 v0, 0x1

    .line 49
    if-eq p0, v0, :cond_2

    .line 50
    .line 51
    const/4 v0, 0x2

    .line 52
    if-eq p0, v0, :cond_3

    .line 53
    .line 54
    const/4 v0, 0x3

    .line 55
    if-eq p0, v0, :cond_1

    .line 56
    .line 57
    :goto_0
    return-void

    .line 58
    :cond_1
    iput-object v2, p1, Lgd0;->r:La0;

    .line 59
    .line 60
    return-void

    .line 61
    :cond_2
    iput-object v2, p1, Lgd0;->q:La0;

    .line 62
    .line 63
    return-void

    .line 64
    :cond_3
    iput-object v2, p1, Lgd0;->p:La0;

    .line 65
    .line 66
    return-void
.end method

.method public onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1
    iget v0, p0, Lqm;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lqm;->k:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lqm;->j:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lorg/mozilla/geckoview/WebExtensionController;

    .line 11
    .line 12
    check-cast v1, Ljava/lang/String;

    .line 13
    .line 14
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    .line 15
    .line 16
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController;->i(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0

    .line 21
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 22
    .line 23
    check-cast v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 26
    .line 27
    invoke-static {p0, v1, p1}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->a(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    return-object p0

    .line 32
    nop

    .line 33
    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method
