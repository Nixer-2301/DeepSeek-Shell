.class public final synthetic Ls52;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lyo2;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Ls52;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Ls52;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    iget v0, p0, Ls52;->c:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Ls52;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lpb2;

    .line 10
    .line 11
    check-cast p1, Lz22;

    .line 12
    .line 13
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskWrites()Landroid/os/StrictMode$ThreadPolicy;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    :try_start_0
    sget-object v2, Lpb2;->i:Ljava/lang/Object;

    .line 18
    .line 19
    monitor-enter v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 20
    :try_start_1
    iget-object v3, p0, Lpb2;->f:Lwp2;

    .line 21
    .line 22
    invoke-interface {v3}, Lwp2;->g()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    check-cast v3, Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p1}, Lz22;->s()Lj22;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    const-string v5, "ce-tmp"

    .line 33
    .line 34
    invoke-static {v3, v4, v5}, Lpb2;->c(Ljava/lang/String;Lcr1;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1}, Lz22;->s()Lj22;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    iput-object v3, p0, Lpb2;->g:Lj22;

    .line 42
    .line 43
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 44
    :try_start_2
    sget-object v2, Lpb2;->j:Ljava/lang/Object;

    .line 45
    .line 46
    monitor-enter v2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 47
    :try_start_3
    iget-object p0, p0, Lpb2;->h:Lwp2;

    .line 48
    .line 49
    invoke-interface {p0}, Lwp2;->g()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    check-cast p0, Ljava/lang/String;

    .line 54
    .line 55
    invoke-virtual {p1}, Lz22;->t()Lo22;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    const-string v4, "de-tmp"

    .line 60
    .line 61
    invoke-static {p0, v3, v4}, Lpb2;->c(Ljava/lang/String;Lcr1;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p1}, Lz22;->t()Lo22;

    .line 65
    .line 66
    .line 67
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 68
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 69
    .line 70
    .line 71
    return-object v1

    .line 72
    :catchall_0
    move-exception p0

    .line 73
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 74
    :try_start_5
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 75
    :catchall_1
    move-exception p0

    .line 76
    goto :goto_1

    .line 77
    :catch_0
    move-exception p0

    .line 78
    goto :goto_0

    .line 79
    :catchall_2
    move-exception p0

    .line 80
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 81
    :try_start_7
    throw p0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 82
    :goto_0
    :try_start_8
    new-instance p1, Ljava/lang/RuntimeException;

    .line 83
    .line 84
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 85
    .line 86
    .line 87
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 88
    :goto_1
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 89
    .line 90
    .line 91
    throw p0

    .line 92
    :pswitch_0
    check-cast p1, Lo32;

    .line 93
    .line 94
    sget-object v0, Lz72;->a:Lek2;

    .line 95
    .line 96
    iget-object p0, p0, Ls52;->j:Ljava/lang/Object;

    .line 97
    .line 98
    check-cast p0, Ljava/lang/String;

    .line 99
    .line 100
    invoke-static {}, Lh32;->t()Lh32;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-virtual {p1, p0, v0}, Lo32;->s(Ljava/lang/String;Lh32;)Lh32;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    invoke-virtual {v0}, Lcr1;->e()Lar1;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    check-cast v0, Le32;

    .line 113
    .line 114
    iget-object v1, v0, Lar1;->j:Lcr1;

    .line 115
    .line 116
    check-cast v1, Lh32;

    .line 117
    .line 118
    invoke-virtual {v1}, Lh32;->s()Ljava/util/List;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    const-string v2, ""

    .line 127
    .line 128
    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    if-nez v1, :cond_0

    .line 133
    .line 134
    invoke-virtual {v0}, Lar1;->a()V

    .line 135
    .line 136
    .line 137
    iget-object v1, v0, Lar1;->j:Lcr1;

    .line 138
    .line 139
    check-cast v1, Lh32;

    .line 140
    .line 141
    invoke-virtual {v1, v2}, Lh32;->u(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    :cond_0
    invoke-virtual {p1}, Lcr1;->e()Lar1;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    check-cast p1, Lm32;

    .line 149
    .line 150
    invoke-virtual {v0}, Lar1;->a()V

    .line 151
    .line 152
    .line 153
    iget-object v1, v0, Lar1;->j:Lcr1;

    .line 154
    .line 155
    check-cast v1, Lh32;

    .line 156
    .line 157
    invoke-virtual {v1}, Lh32;->v()V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v0}, Lar1;->c()Lcr1;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    check-cast v0, Lh32;

    .line 165
    .line 166
    invoke-virtual {p1}, Lar1;->a()V

    .line 167
    .line 168
    .line 169
    iget-object v1, p1, Lar1;->j:Lcr1;

    .line 170
    .line 171
    check-cast v1, Lo32;

    .line 172
    .line 173
    invoke-virtual {v1}, Lo32;->u()Lqr1;

    .line 174
    .line 175
    .line 176
    move-result-object v1

    .line 177
    invoke-virtual {v1, p0, v0}, Lqr1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    invoke-virtual {p1}, Lar1;->c()Lcr1;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    check-cast p0, Lo32;

    .line 185
    .line 186
    return-object p0

    .line 187
    :pswitch_1
    iget-object p0, p0, Ls52;->j:Ljava/lang/Object;

    .line 188
    .line 189
    check-cast p0, Lq62;

    .line 190
    .line 191
    check-cast p1, Ljava/lang/Throwable;

    .line 192
    .line 193
    iget-object p0, p0, Lq62;->c:Ljava/lang/String;

    .line 194
    .line 195
    const-string v0, "Failed to commit to updated flags for "

    .line 196
    .line 197
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object p0

    .line 201
    const-string v2, "FlagStore"

    .line 202
    .line 203
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    invoke-static {v2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 208
    .line 209
    .line 210
    return-object v1

    .line 211
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
