.class public final Lkt;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ljava/lang/Object;

.field public final synthetic n:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 18
    iput p6, p0, Lkt;->c:I

    iput-object p1, p0, Lkt;->j:Ljava/lang/Object;

    iput-object p2, p0, Lkt;->k:Ljava/lang/Object;

    iput-object p3, p0, Lkt;->l:Ljava/lang/Object;

    iput-object p4, p0, Lkt;->m:Ljava/lang/Object;

    iput-object p5, p0, Lkt;->n:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/EventDispatcher;Lzd;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lkt;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lkt;->n:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lkt;->j:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p3, p0, Lkt;->k:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p4, p0, Lkt;->l:Ljava/lang/Object;

    .line 14
    .line 15
    iput-object p5, p0, Lkt;->m:Ljava/lang/Object;

    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget v0, p0, Lkt;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lkt;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lo23;

    .line 9
    .line 10
    invoke-virtual {v0}, Lx03;->isDone()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    iget-object v0, p0, Lkt;->l:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Lg23;

    .line 19
    .line 20
    iget-object p0, p0, Lkt;->k:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lm23;

    .line 23
    .line 24
    invoke-virtual {p0, v0}, Lx03;->h(Lg23;)Z

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    iget-object v1, p0, Lkt;->m:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v1, Lg23;

    .line 31
    .line 32
    invoke-interface {v1}, Ljava/util/concurrent/Future;->isCancelled()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_1

    .line 37
    .line 38
    iget-object p0, p0, Lkt;->n:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p0, Lu13;

    .line 41
    .line 42
    sget-object v1, Ls13;->c:Ls13;

    .line 43
    .line 44
    sget-object v2, Ls13;->j:Ls13;

    .line 45
    .line 46
    invoke-virtual {p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    if-eqz p0, :cond_1

    .line 51
    .line 52
    const/4 p0, 0x0

    .line 53
    invoke-virtual {v0, p0}, Lx03;->cancel(Z)Z

    .line 54
    .line 55
    .line 56
    :cond_1
    :goto_0
    return-void

    .line 57
    :pswitch_0
    iget-object v0, p0, Lkt;->j:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v0, Lmx0;

    .line 60
    .line 61
    iget-object v1, p0, Lkt;->k:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v1, Ly71;

    .line 64
    .line 65
    iget-object v2, p0, Lkt;->l:Ljava/lang/Object;

    .line 66
    .line 67
    check-cast v2, Ly31;

    .line 68
    .line 69
    iget-object v3, p0, Lkt;->m:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast v3, Ljava/util/concurrent/Callable;

    .line 72
    .line 73
    iget-object p0, p0, Lkt;->n:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast p0, Lyw0;

    .line 76
    .line 77
    iget-object v4, v1, Ly71;->j:Ljava/lang/Object;

    .line 78
    .line 79
    check-cast v4, Lwz2;

    .line 80
    .line 81
    invoke-virtual {v4}, Lwz2;->f()Z

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    if-eqz v4, :cond_2

    .line 86
    .line 87
    invoke-virtual {v2}, Ly31;->f()V

    .line 88
    .line 89
    .line 90
    goto :goto_4

    .line 91
    :cond_2
    :try_start_0
    iget-object v4, v0, Lmx0;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 92
    .line 93
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    if-nez v4, :cond_3

    .line 98
    .line 99
    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    :try_start_1
    iget-object v4, v0, Lmx0;->d:Lcl2;

    .line 101
    .line 102
    invoke-interface {v4}, Lcl2;->zzb()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 103
    .line 104
    .line 105
    :try_start_2
    monitor-exit v0

    .line 106
    iget-object v0, v0, Lmx0;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 107
    .line 108
    const/4 v4, 0x1

    .line 109
    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 110
    .line 111
    .line 112
    goto :goto_1

    .line 113
    :catch_0
    move-exception v0

    .line 114
    goto :goto_3

    .line 115
    :catch_1
    move-exception v0

    .line 116
    goto :goto_2

    .line 117
    :catchall_0
    move-exception v3

    .line 118
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 119
    :try_start_4
    throw v3

    .line 120
    :cond_3
    :goto_1
    iget-object v0, v1, Ly71;->j:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast v0, Lwz2;

    .line 123
    .line 124
    invoke-virtual {v0}, Lwz2;->f()Z

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    if-eqz v0, :cond_4

    .line 129
    .line 130
    invoke-virtual {v2}, Ly31;->f()V

    .line 131
    .line 132
    .line 133
    goto :goto_4

    .line 134
    :cond_4
    invoke-interface {v3}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 138
    :try_start_5
    iget-object v3, v1, Ly71;->j:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v3, Lwz2;

    .line 141
    .line 142
    invoke-virtual {v3}, Lwz2;->f()Z

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    if-eqz v3, :cond_5

    .line 147
    .line 148
    invoke-virtual {v2}, Ly31;->f()V

    .line 149
    .line 150
    .line 151
    goto :goto_4

    .line 152
    :cond_5
    invoke-virtual {p0, v0}, Lyw0;->b(Ljava/lang/Object;)V

    .line 153
    .line 154
    .line 155
    goto :goto_4

    .line 156
    :goto_2
    new-instance v3, Lpf0;

    .line 157
    .line 158
    const-string v4, "Internal error has occurred when executing ML Kit tasks"

    .line 159
    .line 160
    invoke-direct {v3, v4, v0}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 161
    .line 162
    .line 163
    throw v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 164
    :goto_3
    iget-object v1, v1, Ly71;->j:Ljava/lang/Object;

    .line 165
    .line 166
    check-cast v1, Lwz2;

    .line 167
    .line 168
    invoke-virtual {v1}, Lwz2;->f()Z

    .line 169
    .line 170
    .line 171
    move-result v1

    .line 172
    if-eqz v1, :cond_6

    .line 173
    .line 174
    invoke-virtual {v2}, Ly31;->f()V

    .line 175
    .line 176
    .line 177
    goto :goto_4

    .line 178
    :cond_6
    invoke-virtual {p0, v0}, Lyw0;->a(Ljava/lang/Exception;)V

    .line 179
    .line 180
    .line 181
    :goto_4
    return-void

    .line 182
    :pswitch_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->h()Ljava/lang/Double;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    iget-object v1, p0, Lkt;->j:Ljava/lang/Object;

    .line 187
    .line 188
    check-cast v1, Lzd;

    .line 189
    .line 190
    iget-object v2, p0, Lkt;->k:Ljava/lang/Object;

    .line 191
    .line 192
    check-cast v2, Ljava/lang/String;

    .line 193
    .line 194
    iget-object v3, p0, Lkt;->l:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast v3, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 197
    .line 198
    iget-object p0, p0, Lkt;->m:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast p0, Lorg/mozilla/gecko/util/EventCallback;

    .line 201
    .line 202
    invoke-interface {v1, v2, v3, p0}, Lzd;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 203
    .line 204
    .line 205
    const-string p0, "EventDispatcher handleMessage"

    .line 206
    .line 207
    const/4 v1, 0x0

    .line 208
    invoke-static {p0, v0, v1, v2}, Lorg/mozilla/gecko/GeckoJavaSampler;->b(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    return-void

    .line 212
    nop

    .line 213
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
