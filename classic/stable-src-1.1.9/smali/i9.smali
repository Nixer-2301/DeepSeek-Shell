.class public final synthetic Li9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    .line 12
    iput p2, p0, Li9;->c:I

    iput-object p3, p0, Li9;->k:Ljava/lang/Object;

    iput p1, p0, Li9;->j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lyu;IZ)V
    .locals 0

    .line 1
    const/4 p3, 0x1

    .line 2
    iput p3, p0, Li9;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Li9;->k:Ljava/lang/Object;

    .line 8
    .line 9
    iput p2, p0, Li9;->j:I

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget v0, p0, Li9;->c:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x1

    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Li9;->k:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lvx;

    .line 11
    .line 12
    iget p0, p0, Li9;->j:I

    .line 13
    .line 14
    iget-object v0, v0, Lvx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 15
    .line 16
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-object v3, v0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 21
    .line 22
    invoke-static {v3}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->q(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    invoke-static {v3}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->s(Z)V

    .line 27
    .line 28
    .line 29
    iget-object v3, v0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 30
    .line 31
    monitor-enter v3

    .line 32
    :try_start_0
    iget-object v4, v0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 33
    .line 34
    invoke-static {v4}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->m(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-nez v4, :cond_0

    .line 39
    .line 40
    monitor-exit v3

    .line 41
    goto :goto_1

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    goto :goto_2

    .line 44
    :cond_0
    iget-object v4, v0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 45
    .line 46
    invoke-static {v4}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->p(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lxx;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    if-ne p0, v1, :cond_1

    .line 51
    .line 52
    iput-boolean v2, v4, Lxx;->e:Z

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    if-ne p0, v2, :cond_2

    .line 56
    .line 57
    iput-boolean v2, v4, Lxx;->f:Z

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_2
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    :goto_0
    iget-object p0, v0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 64
    .line 65
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->n(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    if-nez p0, :cond_3

    .line 70
    .line 71
    iget-object p0, v0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 72
    .line 73
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->o(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-interface {p0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onDataArrived()V

    .line 78
    .line 79
    .line 80
    :cond_3
    iget-object p0, v0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 81
    .line 82
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->checkInitDone()V

    .line 83
    .line 84
    .line 85
    monitor-exit v3

    .line 86
    :goto_1
    return-void

    .line 87
    :goto_2
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    throw p0

    .line 89
    :pswitch_0
    iget-object v0, p0, Li9;->k:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v0, Lyu;

    .line 92
    .line 93
    iget p0, p0, Li9;->j:I

    .line 94
    .line 95
    iget-object v1, v0, Lyu;->E:Ltm;

    .line 96
    .line 97
    iget-object v0, v0, Lyu;->c:[Luo0;

    .line 98
    .line 99
    aget-object p0, v0, p0

    .line 100
    .line 101
    invoke-virtual {p0}, Luo0;->e()I

    .line 102
    .line 103
    .line 104
    invoke-virtual {v1}, Ltm;->k()Lx3;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    new-instance v0, Lw9;

    .line 109
    .line 110
    const/16 v2, 0x1d

    .line 111
    .line 112
    invoke-direct {v0, v2}, Lw9;-><init>(I)V

    .line 113
    .line 114
    .line 115
    const/16 v2, 0x409

    .line 116
    .line 117
    invoke-virtual {v1, p0, v2, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 118
    .line 119
    .line 120
    return-void

    .line 121
    :pswitch_1
    iget-object v0, p0, Li9;->k:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v0, Lm5;

    .line 124
    .line 125
    iget p0, p0, Li9;->j:I

    .line 126
    .line 127
    iget-object v0, v0, Lm5;->k:Ljava/lang/Object;

    .line 128
    .line 129
    check-cast v0, Llu;

    .line 130
    .line 131
    sget-object v3, Lb11;->a:Ljava/lang/String;

    .line 132
    .line 133
    iget-object v0, v0, Llu;->c:Lqu;

    .line 134
    .line 135
    iget-object v0, v0, Lqu;->B:Lq4;

    .line 136
    .line 137
    new-instance v3, Lom;

    .line 138
    .line 139
    invoke-direct {v3, p0, v1}, Lom;-><init>(II)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 143
    .line 144
    .line 145
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 146
    .line 147
    .line 148
    move-result-object v1

    .line 149
    iget-object v4, v0, Lq4;->c:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast v4, Ltw0;

    .line 152
    .line 153
    iget-object v4, v4, Ltw0;->a:Landroid/os/Handler;

    .line 154
    .line 155
    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    if-ne v1, v4, :cond_4

    .line 160
    .line 161
    move v1, v2

    .line 162
    goto :goto_3

    .line 163
    :cond_4
    const/4 v1, 0x0

    .line 164
    :goto_3
    invoke-static {v1}, Lza2;->p(Z)V

    .line 165
    .line 166
    .line 167
    iget v1, v0, Lq4;->a:I

    .line 168
    .line 169
    add-int/2addr v1, v2

    .line 170
    iput v1, v0, Lq4;->a:I

    .line 171
    .line 172
    new-instance v1, Ll7;

    .line 173
    .line 174
    const/4 v2, 0x6

    .line 175
    invoke-direct {v1, v2, v0, v3}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v0, v1}, Lq4;->i(Ljava/lang/Runnable;)V

    .line 179
    .line 180
    .line 181
    iget-object v1, v0, Lq4;->e:Ljava/lang/Object;

    .line 182
    .line 183
    check-cast v1, Ljava/lang/Integer;

    .line 184
    .line 185
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 186
    .line 187
    .line 188
    move-result-object p0

    .line 189
    invoke-virtual {v0, p0}, Lq4;->n(Ljava/lang/Object;)V

    .line 190
    .line 191
    .line 192
    return-void

    .line 193
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
