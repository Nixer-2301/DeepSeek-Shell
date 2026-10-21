.class public final synthetic Lk52;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lq62;

.field public final synthetic k:Li13;


# direct methods
.method public synthetic constructor <init>(Lq62;Li13;I)V
    .locals 0

    .line 1
    iput p3, p0, Lk52;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lk52;->j:Lq62;

    .line 4
    .line 5
    iput-object p2, p0, Lk52;->k:Li13;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget v0, p0, Lk52;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lk52;->j:Lq62;

    .line 7
    .line 8
    iget-object p0, p0, Lk52;->k:Li13;

    .line 9
    .line 10
    :try_start_0
    invoke-static {p0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lqa2;

    .line 15
    .line 16
    new-instance v1, Lih;

    .line 17
    .line 18
    const/4 v2, 0x6

    .line 19
    const/4 v3, 0x2

    .line 20
    const/4 v4, 0x0

    .line 21
    invoke-direct {v1, v2, v3, v4}, Lih;-><init>(IIZ)V

    .line 22
    .line 23
    .line 24
    new-instance v2, Lae;

    .line 25
    .line 26
    invoke-direct {v2, p0, v1}, Lae;-><init>(Lqa2;Lih;)V

    .line 27
    .line 28
    .line 29
    iget-boolean v1, v0, Lq62;->e:Z

    .line 30
    .line 31
    if-nez v1, :cond_0

    .line 32
    .line 33
    iget-object v3, v0, Lq62;->a:Lae;

    .line 34
    .line 35
    if-nez v3, :cond_2

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catch_0
    move-exception p0

    .line 39
    goto/16 :goto_3

    .line 40
    .line 41
    :catch_1
    move-exception p0

    .line 42
    goto/16 :goto_3

    .line 43
    .line 44
    :cond_0
    :goto_0
    monitor-enter v0
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    if-nez v1, :cond_3

    .line 46
    .line 47
    :try_start_1
    iget-object v3, v0, Lq62;->a:Lae;

    .line 48
    .line 49
    if-nez v3, :cond_1

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    :cond_2
    :try_start_2
    iget-object v1, v3, Lae;->d:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast v1, Lht2;

    .line 56
    .line 57
    iget-object v2, v2, Lae;->d:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v2, Lht2;

    .line 60
    .line 61
    invoke-virtual {v1, v2}, Lkr2;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-nez v1, :cond_4

    .line 66
    .line 67
    iget-object p0, v0, Lq62;->b:Lhy1;

    .line 68
    .line 69
    iget-object p0, p0, Lhy1;->e:Lwp2;

    .line 70
    .line 71
    invoke-interface {p0}, Lwp2;->g()Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    check-cast p0, Lu92;

    .line 76
    .line 77
    if-eqz p0, :cond_5

    .line 78
    .line 79
    invoke-interface {p0}, Lu92;->zza()V
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0

    .line 80
    .line 81
    .line 82
    goto :goto_4

    .line 83
    :catchall_0
    move-exception p0

    .line 84
    goto :goto_2

    .line 85
    :cond_3
    :goto_1
    :try_start_3
    iput-object v2, v0, Lq62;->a:Lae;

    .line 86
    .line 87
    iget-object v1, v0, Lq62;->g:Lor1;

    .line 88
    .line 89
    iget-object v1, v1, Lor1;->j:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 92
    .line 93
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 94
    .line 95
    .line 96
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 97
    :cond_4
    :try_start_4
    iget-boolean v1, v0, Lq62;->e:Z

    .line 98
    .line 99
    if-eqz v1, :cond_5

    .line 100
    .line 101
    iget-object v1, v0, Lq62;->b:Lhy1;

    .line 102
    .line 103
    iget-object v2, v1, Lhy1;->d:Lwp2;

    .line 104
    .line 105
    invoke-interface {v2}, Lwp2;->g()Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    check-cast v2, Li02;

    .line 110
    .line 111
    invoke-virtual {p0}, Lqa2;->s()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    .line 120
    .line 121
    iget-object v2, v2, Li02;->a:Lnw1;

    .line 122
    .line 123
    invoke-virtual {v2, p0}, Lnw1;->c(Ljava/lang/String;)Lwz2;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    invoke-static {p0}, Li02;->b(Lwz2;)Lm03;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    const-class v2, Ljava/lang/Throwable;

    .line 132
    .line 133
    new-instance v3, Ls52;

    .line 134
    .line 135
    invoke-direct {v3, v0, v4}, Ls52;-><init>(Ljava/lang/Object;I)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v1}, Lhy1;->a()Lk23;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    sget v4, Lo03;->t:I

    .line 143
    .line 144
    new-instance v4, Ln03;

    .line 145
    .line 146
    invoke-direct {v4, p0, v2, v3}, Lo03;-><init>(Lg23;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 147
    .line 148
    .line 149
    invoke-static {v1, v4}, Lpm2;->a(Ljava/util/concurrent/Executor;Lw13;)Ljava/util/concurrent/Executor;

    .line 150
    .line 151
    .line 152
    move-result-object v1

    .line 153
    invoke-interface {p0, v4, v1}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_4 .. :try_end_4} :catch_0

    .line 154
    .line 155
    .line 156
    goto :goto_4

    .line 157
    :goto_2
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 158
    :try_start_6
    throw p0
    :try_end_6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6 .. :try_end_6} :catch_0

    .line 159
    :goto_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 160
    .line 161
    .line 162
    move-result-object v1

    .line 163
    instance-of v1, v1, Ljava/lang/SecurityException;

    .line 164
    .line 165
    if-nez v1, :cond_5

    .line 166
    .line 167
    iget-object v0, v0, Lq62;->c:Ljava/lang/String;

    .line 168
    .line 169
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v1

    .line 173
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 174
    .line 175
    .line 176
    move-result v1

    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    .line 178
    .line 179
    add-int/lit8 v1, v1, 0x40

    .line 180
    .line 181
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 182
    .line 183
    .line 184
    const-string v1, "Unable to update local snapshot for "

    .line 185
    .line 186
    const-string v3, ", may result in stale flags."

    .line 187
    .line 188
    invoke-static {v2, v1, v0, v3}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    const-string v1, "FlagStore"

    .line 193
    .line 194
    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 195
    .line 196
    .line 197
    :cond_5
    :goto_4
    return-void

    .line 198
    :pswitch_0
    iget-object v0, p0, Lk52;->j:Lq62;

    .line 199
    .line 200
    iget-object p0, p0, Lk52;->k:Li13;

    .line 201
    .line 202
    :try_start_7
    invoke-static {p0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    .line 203
    .line 204
    .line 205
    goto :goto_5

    .line 206
    :catch_2
    move-exception p0

    .line 207
    iget-object v0, v0, Lq62;->c:Ljava/lang/String;

    .line 208
    .line 209
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v1

    .line 213
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 214
    .line 215
    .line 216
    move-result v1

    .line 217
    new-instance v2, Ljava/lang/StringBuilder;

    .line 218
    .line 219
    add-int/lit8 v1, v1, 0x49

    .line 220
    .line 221
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 222
    .line 223
    .line 224
    const-string v1, "Failed to store account on flag read for: "

    .line 225
    .line 226
    const-string v3, " which may lead to stale flags."

    .line 227
    .line 228
    invoke-static {v2, v1, v0, v3}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    const-string v1, "FlagStore"

    .line 233
    .line 234
    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    .line 236
    .line 237
    :goto_5
    return-void

    .line 238
    nop

    .line 239
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
