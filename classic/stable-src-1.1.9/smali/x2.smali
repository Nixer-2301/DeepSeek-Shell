.class public final synthetic Lx2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 12
    iput p2, p0, Lx2;->c:I

    iput-object p1, p0, Lx2;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lyu;I)V
    .locals 0

    .line 1
    const/16 p2, 0xe

    .line 2
    .line 3
    iput p2, p0, Lx2;->c:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Lx2;->j:Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method

.method public synthetic constructor <init>(Lyu;Luk0;)V
    .locals 0

    .line 11
    const/16 p1, 0xf

    iput p1, p0, Lx2;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lx2;->j:Ljava/lang/Object;

    return-void
.end method

.method private final a()V
    .locals 4

    .line 1
    iget-object p0, p0, Lx2;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Luk0;

    .line 4
    .line 5
    :try_start_0
    monitor-enter p0

    .line 6
    monitor-exit p0
    :try_end_0
    .catch Lzt; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    const/4 v0, 0x1

    .line 8
    :try_start_1
    iget-object v1, p0, Luk0;->a:Ltk0;

    .line 9
    .line 10
    iget v2, p0, Luk0;->c:I

    .line 11
    .line 12
    iget-object v3, p0, Luk0;->d:Ljava/lang/Object;

    .line 13
    .line 14
    invoke-interface {v1, v2, v3}, Ltk0;->g(ILjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    .line 16
    .line 17
    :try_start_2
    invoke-virtual {p0, v0}, Luk0;->a(Z)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :catchall_0
    move-exception v1

    .line 22
    invoke-virtual {p0, v0}, Luk0;->a(Z)V

    .line 23
    .line 24
    .line 25
    throw v1
    :try_end_2
    .catch Lzt; {:try_start_2 .. :try_end_2} :catch_0

    .line 26
    :catch_0
    move-exception p0

    .line 27
    const-string v0, "ExoPlayerImplInternal"

    .line 28
    .line 29
    const-string v1, "Unexpected error delivering message on external thread."

    .line 30
    .line 31
    invoke-static {v0, v1, p0}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 32
    .line 33
    .line 34
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method private final b()V
    .locals 5

    .line 1
    iget-object p0, p0, Lx2;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lzv;

    .line 4
    .line 5
    const-string v0, "fetchFonts result is not OK. ("

    .line 6
    .line 7
    iget-object v1, p0, Lzv;->l:Ljava/lang/Object;

    .line 8
    .line 9
    monitor-enter v1

    .line 10
    :try_start_0
    iget-object v2, p0, Lzv;->p:Lq02;

    .line 11
    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    monitor-exit v1

    .line 15
    return-void

    .line 16
    :catchall_0
    move-exception p0

    .line 17
    goto/16 :goto_7

    .line 18
    .line 19
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    :try_start_1
    invoke-virtual {p0}, Lzv;->c()Ljw;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iget v2, v1, Ljw;->f:I

    .line 25
    .line 26
    const/4 v3, 0x2

    .line 27
    if-ne v2, v3, :cond_1

    .line 28
    .line 29
    iget-object v3, p0, Lzv;->l:Ljava/lang/Object;

    .line 30
    .line 31
    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 32
    :try_start_2
    monitor-exit v3

    .line 33
    goto :goto_0

    .line 34
    :catchall_1
    move-exception v0

    .line 35
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 36
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 37
    :catchall_2
    move-exception v0

    .line 38
    goto/16 :goto_4

    .line 39
    .line 40
    :cond_1
    :goto_0
    if-nez v2, :cond_4

    .line 41
    .line 42
    :try_start_4
    const-string v0, "EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface"

    .line 43
    .line 44
    sget v2, Lty0;->a:I

    .line 45
    .line 46
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    iget-object v0, p0, Lzv;->k:Ly62;

    .line 50
    .line 51
    iget-object v2, p0, Lzv;->c:Landroid/content/Context;

    .line 52
    .line 53
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    filled-new-array {v1}, [Ljw;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    sget-object v3, Ld01;->a:Lmd2;

    .line 61
    .line 62
    const-string v3, "TypefaceCompat.createFromFontInfo"

    .line 63
    .line 64
    invoke-static {v3}, Landroidx/tracing/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 65
    .line 66
    .line 67
    :try_start_5
    sget-object v3, Ld01;->a:Lmd2;

    .line 68
    .line 69
    const/4 v4, 0x0

    .line 70
    invoke-virtual {v3, v2, v0, v4}, Lmd2;->b(Landroid/content/Context;[Ljw;I)Landroid/graphics/Typeface;

    .line 71
    .line 72
    .line 73
    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 74
    :try_start_6
    invoke-static {}, Landroidx/tracing/Trace;->endSection()V

    .line 75
    .line 76
    .line 77
    iget-object v2, p0, Lzv;->c:Landroid/content/Context;

    .line 78
    .line 79
    iget-object v1, v1, Ljw;->a:Landroid/net/Uri;

    .line 80
    .line 81
    invoke-static {v2, v1}, Lqd2;->c(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    .line 82
    .line 83
    .line 84
    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 85
    if-eqz v1, :cond_3

    .line 86
    .line 87
    if-eqz v0, :cond_3

    .line 88
    .line 89
    :try_start_7
    const-string v2, "EmojiCompat.MetadataRepo.create"

    .line 90
    .line 91
    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    new-instance v2, Lk9;

    .line 95
    .line 96
    invoke-static {v1}, La42;->a(Ljava/nio/MappedByteBuffer;)Lhf0;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-direct {v2, v0, v1}, Lk9;-><init>(Landroid/graphics/Typeface;Lhf0;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 101
    .line 102
    .line 103
    :try_start_8
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 104
    .line 105
    .line 106
    :try_start_9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 107
    .line 108
    .line 109
    iget-object v0, p0, Lzv;->l:Ljava/lang/Object;

    .line 110
    .line 111
    monitor-enter v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 112
    :try_start_a
    iget-object v1, p0, Lzv;->p:Lq02;

    .line 113
    .line 114
    if-eqz v1, :cond_2

    .line 115
    .line 116
    invoke-virtual {v1, v2}, Lq02;->b(Lk9;)V

    .line 117
    .line 118
    .line 119
    goto :goto_1

    .line 120
    :catchall_3
    move-exception v1

    .line 121
    goto :goto_2

    .line 122
    :cond_2
    :goto_1
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 123
    :try_start_b
    invoke-virtual {p0}, Lzv;->b()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 124
    .line 125
    .line 126
    return-void

    .line 127
    :goto_2
    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 128
    :try_start_d
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 129
    :catchall_4
    move-exception v0

    .line 130
    :try_start_e
    sget v1, Lty0;->a:I

    .line 131
    .line 132
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 133
    .line 134
    .line 135
    throw v0

    .line 136
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    .line 137
    .line 138
    const-string v1, "Unable to open file."

    .line 139
    .line 140
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    throw v0

    .line 144
    :catchall_5
    move-exception v0

    .line 145
    goto :goto_3

    .line 146
    :catchall_6
    move-exception v0

    .line 147
    invoke-static {}, Landroidx/tracing/Trace;->endSection()V

    .line 148
    .line 149
    .line 150
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 151
    :goto_3
    :try_start_f
    sget v1, Lty0;->a:I

    .line 152
    .line 153
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 154
    .line 155
    .line 156
    throw v0

    .line 157
    :cond_4
    new-instance v1, Ljava/lang/RuntimeException;

    .line 158
    .line 159
    new-instance v3, Ljava/lang/StringBuilder;

    .line 160
    .line 161
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    const-string v0, ")"

    .line 168
    .line 169
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 180
    :goto_4
    iget-object v2, p0, Lzv;->l:Ljava/lang/Object;

    .line 181
    .line 182
    monitor-enter v2

    .line 183
    :try_start_10
    iget-object v1, p0, Lzv;->p:Lq02;

    .line 184
    .line 185
    if-eqz v1, :cond_5

    .line 186
    .line 187
    invoke-virtual {v1, v0}, Lq02;->a(Ljava/lang/Throwable;)V

    .line 188
    .line 189
    .line 190
    goto :goto_5

    .line 191
    :catchall_7
    move-exception p0

    .line 192
    goto :goto_6

    .line 193
    :cond_5
    :goto_5
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 194
    invoke-virtual {p0}, Lzv;->b()V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :goto_6
    :try_start_11
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 199
    throw p0

    .line 200
    :goto_7
    :try_start_12
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 201
    throw p0
.end method

.method private final c()V
    .locals 9

    .line 1
    iget-object p0, p0, Lx2;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lnh0;

    .line 4
    .line 5
    iget-object v0, p0, Lnh0;->a:Ljava/lang/ref/WeakReference;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Ldn;

    .line 12
    .line 13
    if-eqz v0, :cond_7

    .line 14
    .line 15
    iget-object p0, p0, Lnh0;->c:Loh0;

    .line 16
    .line 17
    invoke-virtual {p0}, Loh0;->b()I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    iget-object v1, v0, Ldn;->a:Len;

    .line 22
    .line 23
    monitor-enter v1

    .line 24
    :try_start_0
    iget v0, v1, Len;->o:I

    .line 25
    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    iget-boolean v2, v1, Len;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    .line 30
    if-nez v2, :cond_0

    .line 31
    .line 32
    monitor-exit v1

    .line 33
    return-void

    .line 34
    :catchall_0
    move-exception v0

    .line 35
    move-object p0, v0

    .line 36
    goto/16 :goto_3

    .line 37
    .line 38
    :cond_0
    if-ne v0, p0, :cond_1

    .line 39
    .line 40
    :try_start_1
    iget-object v0, v1, Len;->p:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    .line 42
    if-eqz v0, :cond_1

    .line 43
    .line 44
    monitor-exit v1

    .line 45
    return-void

    .line 46
    :cond_1
    :try_start_2
    iput p0, v1, Len;->o:I

    .line 47
    .line 48
    const/4 v0, 0x1

    .line 49
    if-eq p0, v0, :cond_6

    .line 50
    .line 51
    if-eqz p0, :cond_6

    .line 52
    .line 53
    const/16 v0, 0x8

    .line 54
    .line 55
    if-ne p0, v0, :cond_2

    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_2
    iget-object v0, v1, Len;->p:Ljava/lang/String;

    .line 59
    .line 60
    if-nez v0, :cond_4

    .line 61
    .line 62
    iget-object v0, v1, Len;->b:Landroid/content/Context;

    .line 63
    .line 64
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 65
    .line 66
    if-eqz v0, :cond_3

    .line 67
    .line 68
    const-string v2, "phone"

    .line 69
    .line 70
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 75
    .line 76
    if-eqz v0, :cond_3

    .line 77
    .line 78
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    if-nez v2, :cond_3

    .line 87
    .line 88
    invoke-static {v0}, Lpw1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    goto :goto_0

    .line 93
    :cond_3
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-static {v0}, Lpw1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    :goto_0
    iput-object v0, v1, Len;->p:Ljava/lang/String;

    .line 106
    .line 107
    :cond_4
    invoke-virtual {v1, p0}, Len;->e(I)J

    .line 108
    .line 109
    .line 110
    move-result-wide v2

    .line 111
    iput-wide v2, v1, Len;->m:J

    .line 112
    .line 113
    iget-object p0, v1, Len;->e:Lrw0;

    .line 114
    .line 115
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 119
    .line 120
    .line 121
    move-result-wide v7

    .line 122
    iget p0, v1, Len;->h:I

    .line 123
    .line 124
    const/4 v0, 0x0

    .line 125
    if-lez p0, :cond_5

    .line 126
    .line 127
    iget-wide v2, v1, Len;->i:J

    .line 128
    .line 129
    sub-long v2, v7, v2

    .line 130
    .line 131
    long-to-int p0, v2

    .line 132
    move v2, p0

    .line 133
    goto :goto_1

    .line 134
    :cond_5
    move v2, v0

    .line 135
    :goto_1
    iget-wide v3, v1, Len;->j:J

    .line 136
    .line 137
    iget-wide v5, v1, Len;->m:J

    .line 138
    .line 139
    invoke-virtual/range {v1 .. v6}, Len;->f(IJJ)V

    .line 140
    .line 141
    .line 142
    iput-wide v7, v1, Len;->i:J

    .line 143
    .line 144
    const-wide/16 v2, 0x0

    .line 145
    .line 146
    iput-wide v2, v1, Len;->j:J

    .line 147
    .line 148
    iput-wide v2, v1, Len;->l:J

    .line 149
    .line 150
    iput-wide v2, v1, Len;->k:J

    .line 151
    .line 152
    iget-object p0, v1, Len;->g:Ldt0;

    .line 153
    .line 154
    iget-object v2, p0, Ldt0;->a:Ljava/util/ArrayList;

    .line 155
    .line 156
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 157
    .line 158
    .line 159
    const/4 v2, -0x1

    .line 160
    iput v2, p0, Ldt0;->c:I

    .line 161
    .line 162
    iput v0, p0, Ldt0;->d:I

    .line 163
    .line 164
    iput v0, p0, Ldt0;->e:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 165
    .line 166
    monitor-exit v1

    .line 167
    return-void

    .line 168
    :cond_6
    :goto_2
    monitor-exit v1

    .line 169
    return-void

    .line 170
    :goto_3
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 171
    throw p0

    .line 172
    :cond_7
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lx2;->c:I

    .line 4
    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    const/4 v4, -0x1

    .line 8
    const/4 v5, 0x1

    .line 9
    const/4 v6, 0x0

    .line 10
    packed-switch v1, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;

    .line 16
    .line 17
    iget-object v1, v0, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->p:Landroid/view/Surface;

    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    if-eqz v1, :cond_0

    .line 21
    .line 22
    iget-object v3, v0, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 23
    .line 24
    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-eqz v4, :cond_0

    .line 33
    .line 34
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    check-cast v4, Llu;

    .line 39
    .line 40
    iget-object v4, v4, Llu;->c:Lqu;

    .line 41
    .line 42
    invoke-virtual {v4, v2}, Lqu;->x(Landroid/view/Surface;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    iget-object v3, v0, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->o:Landroid/graphics/SurfaceTexture;

    .line 47
    .line 48
    if-eqz v3, :cond_1

    .line 49
    .line 50
    invoke-virtual {v3}, Landroid/graphics/SurfaceTexture;->release()V

    .line 51
    .line 52
    .line 53
    :cond_1
    if-eqz v1, :cond_2

    .line 54
    .line 55
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 56
    .line 57
    .line 58
    :cond_2
    iput-object v2, v0, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->o:Landroid/graphics/SurfaceTexture;

    .line 59
    .line 60
    iput-object v2, v0, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->p:Landroid/view/Surface;

    .line 61
    .line 62
    return-void

    .line 63
    :pswitch_0
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v0, Ljs0;

    .line 66
    .line 67
    iget-object v0, v0, Ljs0;->a:Lks0;

    .line 68
    .line 69
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 70
    .line 71
    .line 72
    iget-boolean v1, v0, Lks0;->g:Z

    .line 73
    .line 74
    if-eqz v1, :cond_3

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_3
    iput-boolean v5, v0, Lks0;->g:Z

    .line 78
    .line 79
    invoke-virtual {v0}, Lks0;->e()V

    .line 80
    .line 81
    .line 82
    :goto_1
    return-void

    .line 83
    :pswitch_1
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v0, Lkl0;

    .line 86
    .line 87
    iget-object v1, v0, Lkl0;->n:Ln70;

    .line 88
    .line 89
    iget v2, v0, Lkl0;->j:I

    .line 90
    .line 91
    if-nez v2, :cond_4

    .line 92
    .line 93
    iput-boolean v5, v0, Lkl0;->k:Z

    .line 94
    .line 95
    sget-object v2, Le70;->ON_PAUSE:Le70;

    .line 96
    .line 97
    invoke-virtual {v1, v2}, Ln70;->d(Le70;)V

    .line 98
    .line 99
    .line 100
    :cond_4
    iget v2, v0, Lkl0;->c:I

    .line 101
    .line 102
    if-nez v2, :cond_5

    .line 103
    .line 104
    iget-boolean v2, v0, Lkl0;->k:Z

    .line 105
    .line 106
    if-eqz v2, :cond_5

    .line 107
    .line 108
    sget-object v2, Le70;->ON_STOP:Le70;

    .line 109
    .line 110
    invoke-virtual {v1, v2}, Ln70;->d(Le70;)V

    .line 111
    .line 112
    .line 113
    iput-boolean v5, v0, Lkl0;->l:Z

    .line 114
    .line 115
    :cond_5
    return-void

    .line 116
    :pswitch_2
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast v0, Llk0;

    .line 119
    .line 120
    iget v1, v0, Llk0;->m:I

    .line 121
    .line 122
    sub-int/2addr v1, v5

    .line 123
    iput v1, v0, Llk0;->m:I

    .line 124
    .line 125
    return-void

    .line 126
    :pswitch_3
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v0, Lae;

    .line 129
    .line 130
    invoke-virtual {v0}, Lae;->c()V

    .line 131
    .line 132
    .line 133
    return-void

    .line 134
    :pswitch_4
    invoke-direct {v0}, Lx2;->c()V

    .line 135
    .line 136
    .line 137
    return-void

    .line 138
    :pswitch_5
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v0, Lup0;

    .line 141
    .line 142
    invoke-virtual {v0}, Lup0;->F()V

    .line 143
    .line 144
    .line 145
    return-void

    .line 146
    :pswitch_6
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 147
    .line 148
    check-cast v0, Lorg/mozilla/geckoview/GeckoView;

    .line 149
    .line 150
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->b(Lorg/mozilla/geckoview/GeckoView;)V

    .line 151
    .line 152
    .line 153
    return-void

    .line 154
    :pswitch_7
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 155
    .line 156
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 157
    .line 158
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorReady()V

    .line 159
    .line 160
    .line 161
    return-void

    .line 162
    :pswitch_8
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntime;

    .line 165
    .line 166
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->c(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 167
    .line 168
    .line 169
    return-void

    .line 170
    :pswitch_9
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast v0, Ljava/util/ArrayList;

    .line 173
    .line 174
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->k(Ljava/util/ArrayList;)V

    .line 175
    .line 176
    .line 177
    return-void

    .line 178
    :pswitch_a
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v0, Lk9;

    .line 181
    .line 182
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 183
    .line 184
    iget-object v0, v0, Lk9;->m:Ljava/lang/Object;

    .line 185
    .line 186
    move-object v1, v0

    .line 187
    check-cast v1, [Landroid/os/ParcelFileDescriptor;

    .line 188
    .line 189
    array-length v2, v1

    .line 190
    :goto_2
    if-ge v6, v2, :cond_6

    .line 191
    .line 192
    aget-object v0, v1, v6

    .line 193
    .line 194
    :try_start_0
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 195
    .line 196
    .line 197
    goto :goto_3

    .line 198
    :catch_0
    move-exception v0

    .line 199
    const-string v3, "GeckoProcessManager"

    .line 200
    .line 201
    const-string v4, "Failed to close fd"

    .line 202
    .line 203
    invoke-static {v3, v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 204
    .line 205
    .line 206
    :goto_3
    add-int/lit8 v6, v6, 0x1

    .line 207
    .line 208
    goto :goto_2

    .line 209
    :cond_6
    return-void

    .line 210
    :pswitch_b
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 213
    .line 214
    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->h(Lorg/mozilla/gecko/process/GeckoProcessManager;)V

    .line 215
    .line 216
    .line 217
    return-void

    .line 218
    :pswitch_c
    invoke-direct {v0}, Lx2;->b()V

    .line 219
    .line 220
    .line 221
    return-void

    .line 222
    :pswitch_d
    invoke-direct {v0}, Lx2;->a()V

    .line 223
    .line 224
    .line 225
    return-void

    .line 226
    :pswitch_e
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 227
    .line 228
    check-cast v0, Lyu;

    .line 229
    .line 230
    iget-object v0, v0, Lyu;->E:Ltm;

    .line 231
    .line 232
    invoke-virtual {v0}, Ltm;->g()Lx3;

    .line 233
    .line 234
    .line 235
    move-result-object v1

    .line 236
    new-instance v2, Lnm;

    .line 237
    .line 238
    invoke-direct {v2, v6}, Lnm;-><init>(I)V

    .line 239
    .line 240
    .line 241
    const/16 v3, 0x40a

    .line 242
    .line 243
    invoke-virtual {v0, v1, v3, v2}, Ltm;->l(Lx3;ILc80;)V

    .line 244
    .line 245
    .line 246
    return-void

    .line 247
    :pswitch_f
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 248
    .line 249
    check-cast v0, Lqu;

    .line 250
    .line 251
    iget-object v1, v0, Lqu;->B:Lq4;

    .line 252
    .line 253
    iget-object v2, v0, Lqu;->e:Landroid/content/Context;

    .line 254
    .line 255
    sget-object v3, Lb11;->a:Ljava/lang/String;

    .line 256
    .line 257
    invoke-static {v2}, Lo8;->a(Landroid/content/Context;)Landroid/media/AudioManager;

    .line 258
    .line 259
    .line 260
    move-result-object v2

    .line 261
    invoke-virtual {v2}, Landroid/media/AudioManager;->generateAudioSessionId()I

    .line 262
    .line 263
    .line 264
    move-result v2

    .line 265
    if-eq v2, v4, :cond_7

    .line 266
    .line 267
    goto :goto_4

    .line 268
    :cond_7
    move v2, v6

    .line 269
    :goto_4
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 270
    .line 271
    .line 272
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 273
    .line 274
    .line 275
    move-result-object v3

    .line 276
    iget-object v4, v1, Lq4;->c:Ljava/lang/Object;

    .line 277
    .line 278
    check-cast v4, Ltw0;

    .line 279
    .line 280
    iget-object v4, v4, Ltw0;->a:Landroid/os/Handler;

    .line 281
    .line 282
    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 283
    .line 284
    .line 285
    move-result-object v4

    .line 286
    if-ne v3, v4, :cond_8

    .line 287
    .line 288
    iget-object v3, v1, Lq4;->e:Ljava/lang/Object;

    .line 289
    .line 290
    goto :goto_6

    .line 291
    :cond_8
    iget-object v4, v1, Lq4;->b:Ljava/lang/Object;

    .line 292
    .line 293
    check-cast v4, Ltw0;

    .line 294
    .line 295
    iget-object v4, v4, Ltw0;->a:Landroid/os/Handler;

    .line 296
    .line 297
    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 298
    .line 299
    .line 300
    move-result-object v4

    .line 301
    if-ne v3, v4, :cond_9

    .line 302
    .line 303
    goto :goto_5

    .line 304
    :cond_9
    move v5, v6

    .line 305
    :goto_5
    invoke-static {v5}, Lza2;->p(Z)V

    .line 306
    .line 307
    .line 308
    iget-object v3, v1, Lq4;->f:Ljava/lang/Object;

    .line 309
    .line 310
    :goto_6
    check-cast v3, Ljava/lang/Integer;

    .line 311
    .line 312
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 313
    .line 314
    .line 315
    move-result v3

    .line 316
    if-eq v3, v2, :cond_b

    .line 317
    .line 318
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 319
    .line 320
    .line 321
    move-result-object v3

    .line 322
    iput-object v3, v1, Lq4;->f:Ljava/lang/Object;

    .line 323
    .line 324
    new-instance v4, Lec;

    .line 325
    .line 326
    invoke-direct {v4, v1, v3, v6}, Lec;-><init>(Lq4;Ljava/lang/Object;I)V

    .line 327
    .line 328
    .line 329
    iget-object v1, v1, Lq4;->c:Ljava/lang/Object;

    .line 330
    .line 331
    check-cast v1, Ltw0;

    .line 332
    .line 333
    iget-object v3, v1, Ltw0;->a:Landroid/os/Handler;

    .line 334
    .line 335
    invoke-virtual {v3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 336
    .line 337
    .line 338
    move-result-object v3

    .line 339
    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 340
    .line 341
    .line 342
    move-result-object v3

    .line 343
    invoke-virtual {v3}, Ljava/lang/Thread;->isAlive()Z

    .line 344
    .line 345
    .line 346
    move-result v3

    .line 347
    if-nez v3, :cond_a

    .line 348
    .line 349
    goto :goto_7

    .line 350
    :cond_a
    invoke-virtual {v1, v4}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 351
    .line 352
    .line 353
    :goto_7
    iget-object v0, v0, Lqu;->l:Lyu;

    .line 354
    .line 355
    iget-object v0, v0, Lyu;->o:Ltw0;

    .line 356
    .line 357
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 358
    .line 359
    .line 360
    invoke-static {}, Ltw0;->c()Lsw0;

    .line 361
    .line 362
    .line 363
    move-result-object v1

    .line 364
    iget-object v0, v0, Ltw0;->a:Landroid/os/Handler;

    .line 365
    .line 366
    const/16 v3, 0x28

    .line 367
    .line 368
    invoke-virtual {v0, v3, v2, v6}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    .line 369
    .line 370
    .line 371
    move-result-object v2

    .line 372
    iput-object v2, v1, Lsw0;->a:Landroid/os/Message;

    .line 373
    .line 374
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 375
    .line 376
    .line 377
    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 378
    .line 379
    .line 380
    invoke-virtual {v1}, Lsw0;->a()V

    .line 381
    .line 382
    .line 383
    :cond_b
    return-void

    .line 384
    :pswitch_10
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 385
    .line 386
    check-cast v0, Lbo;

    .line 387
    .line 388
    sget-object v1, Lorg/webrtc/b;->a:Ljava/lang/Object;

    .line 389
    .line 390
    monitor-enter v1

    .line 391
    :try_start_1
    iget-object v2, v0, Lbo;->k:Ljava/lang/Object;

    .line 392
    .line 393
    check-cast v2, Landroid/opengl/EGLDisplay;

    .line 394
    .line 395
    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 396
    .line 397
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    .line 398
    .line 399
    invoke-static {v2, v3, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 400
    .line 401
    .line 402
    iget-object v2, v0, Lbo;->k:Ljava/lang/Object;

    .line 403
    .line 404
    check-cast v2, Landroid/opengl/EGLDisplay;

    .line 405
    .line 406
    iget-object v3, v0, Lbo;->j:Ljava/lang/Object;

    .line 407
    .line 408
    check-cast v3, Landroid/opengl/EGLContext;

    .line 409
    .line 410
    invoke-static {v2, v3}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 411
    .line 412
    .line 413
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 414
    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    .line 415
    .line 416
    .line 417
    iget-object v1, v0, Lbo;->k:Ljava/lang/Object;

    .line 418
    .line 419
    check-cast v1, Landroid/opengl/EGLDisplay;

    .line 420
    .line 421
    invoke-static {v1}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    .line 422
    .line 423
    .line 424
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 425
    .line 426
    iput-object v1, v0, Lbo;->n:Ljava/lang/Object;

    .line 427
    .line 428
    return-void

    .line 429
    :catchall_0
    move-exception v0

    .line 430
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 431
    throw v0

    .line 432
    :pswitch_11
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 433
    .line 434
    check-cast v0, Lorg/webrtc/a;

    .line 435
    .line 436
    sget-object v1, Lorg/webrtc/b;->a:Ljava/lang/Object;

    .line 437
    .line 438
    monitor-enter v1

    .line 439
    :try_start_3
    iget-object v2, v0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 440
    .line 441
    iget-object v3, v0, Lorg/webrtc/a;->c:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 442
    .line 443
    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 444
    .line 445
    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    .line 446
    .line 447
    invoke-interface {v2, v3, v4, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 448
    .line 449
    .line 450
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 451
    iget-object v1, v0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 452
    .line 453
    iget-object v2, v0, Lorg/webrtc/a;->c:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 454
    .line 455
    iget-object v3, v0, Lorg/webrtc/a;->b:Ljavax/microedition/khronos/egl/EGLContext;

    .line 456
    .line 457
    invoke-interface {v1, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 458
    .line 459
    .line 460
    iget-object v1, v0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 461
    .line 462
    iget-object v2, v0, Lorg/webrtc/a;->c:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 463
    .line 464
    invoke-interface {v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 465
    .line 466
    .line 467
    iput-object v4, v0, Lorg/webrtc/a;->f:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 468
    .line 469
    return-void

    .line 470
    :catchall_1
    move-exception v0

    .line 471
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 472
    throw v0

    .line 473
    :pswitch_12
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 474
    .line 475
    check-cast v0, Lyo;

    .line 476
    .line 477
    iget-object v0, v0, Lyo;->i:Ld21;

    .line 478
    .line 479
    invoke-interface {v0}, Ld21;->c()V

    .line 480
    .line 481
    .line 482
    return-void

    .line 483
    :pswitch_13
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 484
    .line 485
    check-cast v0, Lto;

    .line 486
    .line 487
    invoke-virtual {v0}, Lto;->g()V

    .line 488
    .line 489
    .line 490
    return-void

    .line 491
    :pswitch_14
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 492
    .line 493
    check-cast v0, Lcn;

    .line 494
    .line 495
    iget-wide v6, v0, Lcn;->b0:J

    .line 496
    .line 497
    const-wide/32 v8, 0x493e0

    .line 498
    .line 499
    .line 500
    cmp-long v1, v6, v8

    .line 501
    .line 502
    if-ltz v1, :cond_c

    .line 503
    .line 504
    iget-object v1, v0, Lcn;->n:Lup0;

    .line 505
    .line 506
    iget-object v1, v1, Lup0;->j:Ljava/lang/Object;

    .line 507
    .line 508
    check-cast v1, Lac0;

    .line 509
    .line 510
    iput-boolean v5, v1, Lac0;->a1:Z

    .line 511
    .line 512
    iput-wide v2, v0, Lcn;->b0:J

    .line 513
    .line 514
    :cond_c
    return-void

    .line 515
    :pswitch_15
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 516
    .line 517
    check-cast v0, Ltm;

    .line 518
    .line 519
    invoke-virtual {v0}, Ltm;->g()Lx3;

    .line 520
    .line 521
    .line 522
    move-result-object v1

    .line 523
    new-instance v2, Lnm;

    .line 524
    .line 525
    const/4 v3, 0x6

    .line 526
    invoke-direct {v2, v3}, Lnm;-><init>(I)V

    .line 527
    .line 528
    .line 529
    const/16 v3, 0x404

    .line 530
    .line 531
    invoke-virtual {v0, v1, v3, v2}, Ltm;->l(Lx3;ILc80;)V

    .line 532
    .line 533
    .line 534
    iget-object v0, v0, Ltm;->f:Lf80;

    .line 535
    .line 536
    invoke-virtual {v0}, Lf80;->d()V

    .line 537
    .line 538
    .line 539
    return-void

    .line 540
    :pswitch_16
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 541
    .line 542
    check-cast v0, Lhi;

    .line 543
    .line 544
    invoke-static {v0}, Lhi;->b(Lhi;)V

    .line 545
    .line 546
    .line 547
    return-void

    .line 548
    :pswitch_17
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 549
    .line 550
    check-cast v0, Lf80;

    .line 551
    .line 552
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 553
    .line 554
    .line 555
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 556
    .line 557
    .line 558
    move-result-object v1

    .line 559
    iget-object v2, v0, Lf80;->a:Ljava/lang/Thread;

    .line 560
    .line 561
    if-ne v1, v2, :cond_d

    .line 562
    .line 563
    new-instance v1, Llq;

    .line 564
    .line 565
    const/16 v2, 0x1d

    .line 566
    .line 567
    invoke-direct {v1, v2}, Llq;-><init>(I)V

    .line 568
    .line 569
    .line 570
    invoke-virtual {v0, v4, v1}, Lf80;->e(ILc80;)V

    .line 571
    .line 572
    .line 573
    :cond_d
    return-void

    .line 574
    :pswitch_18
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 575
    .line 576
    check-cast v0, Lg8;

    .line 577
    .line 578
    invoke-virtual {v0}, Lg8;->c()V

    .line 579
    .line 580
    .line 581
    return-void

    .line 582
    :pswitch_19
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 583
    .line 584
    check-cast v0, La8;

    .line 585
    .line 586
    iget-object v1, v0, La8;->c:Lb8;

    .line 587
    .line 588
    iget-boolean v1, v1, Lb8;->j:Z

    .line 589
    .line 590
    if-eqz v1, :cond_e

    .line 591
    .line 592
    iget-object v0, v0, La8;->a:Llu;

    .line 593
    .line 594
    iget-object v0, v0, Llu;->c:Lqu;

    .line 595
    .line 596
    const/4 v1, 0x3

    .line 597
    invoke-virtual {v0, v1, v6}, Lqu;->z(IZ)V

    .line 598
    .line 599
    .line 600
    :cond_e
    return-void

    .line 601
    :pswitch_1a
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 602
    .line 603
    check-cast v0, Lb8;

    .line 604
    .line 605
    iget-object v1, v0, Lb8;->k:Ljava/lang/Object;

    .line 606
    .line 607
    check-cast v1, Landroid/content/Context;

    .line 608
    .line 609
    iget-object v0, v0, Lb8;->l:Ljava/lang/Object;

    .line 610
    .line 611
    check-cast v0, La8;

    .line 612
    .line 613
    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 614
    .line 615
    .line 616
    return-void

    .line 617
    :pswitch_1b
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 618
    .line 619
    check-cast v0, Lr7;

    .line 620
    .line 621
    iget-object v1, v0, Lr7;->a:Ljava/lang/Object;

    .line 622
    .line 623
    monitor-enter v1

    .line 624
    :try_start_5
    iget-boolean v4, v0, Lr7;->m:Z

    .line 625
    .line 626
    if-eqz v4, :cond_f

    .line 627
    .line 628
    monitor-exit v1

    .line 629
    goto :goto_8

    .line 630
    :catchall_2
    move-exception v0

    .line 631
    goto :goto_9

    .line 632
    :cond_f
    iget-wide v4, v0, Lr7;->l:J

    .line 633
    .line 634
    const-wide/16 v6, 0x1

    .line 635
    .line 636
    sub-long/2addr v4, v6

    .line 637
    iput-wide v4, v0, Lr7;->l:J

    .line 638
    .line 639
    cmp-long v2, v4, v2

    .line 640
    .line 641
    if-lez v2, :cond_10

    .line 642
    .line 643
    monitor-exit v1

    .line 644
    goto :goto_8

    .line 645
    :cond_10
    if-gez v2, :cond_11

    .line 646
    .line 647
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 648
    .line 649
    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    .line 650
    .line 651
    .line 652
    iget-object v3, v0, Lr7;->a:Ljava/lang/Object;

    .line 653
    .line 654
    monitor-enter v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 655
    :try_start_6
    iput-object v2, v0, Lr7;->n:Ljava/lang/IllegalStateException;

    .line 656
    .line 657
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 658
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 659
    goto :goto_8

    .line 660
    :catchall_3
    move-exception v0

    .line 661
    :try_start_8
    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 662
    :try_start_9
    throw v0

    .line 663
    :cond_11
    invoke-virtual {v0}, Lr7;->a()V

    .line 664
    .line 665
    .line 666
    monitor-exit v1

    .line 667
    :goto_8
    return-void

    .line 668
    :goto_9
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 669
    throw v0

    .line 670
    :pswitch_1c
    iget-object v0, v0, Lx2;->j:Ljava/lang/Object;

    .line 671
    .line 672
    move-object v1, v0

    .line 673
    check-cast v1, Landroid/app/Activity;

    .line 674
    .line 675
    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    .line 676
    .line 677
    .line 678
    move-result v0

    .line 679
    if-nez v0, :cond_1b

    .line 680
    .line 681
    sget-object v2, Lz2;->g:Landroid/os/Handler;

    .line 682
    .line 683
    sget-object v0, Lz2;->f:Ljava/lang/reflect/Method;

    .line 684
    .line 685
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 686
    .line 687
    const/16 v4, 0x1c

    .line 688
    .line 689
    if-lt v3, v4, :cond_12

    .line 690
    .line 691
    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V

    .line 692
    .line 693
    .line 694
    goto/16 :goto_e

    .line 695
    .line 696
    :cond_12
    const/16 v4, 0x1b

    .line 697
    .line 698
    const/16 v7, 0x1a

    .line 699
    .line 700
    if-eq v3, v7, :cond_13

    .line 701
    .line 702
    if-ne v3, v4, :cond_14

    .line 703
    .line 704
    :cond_13
    if-nez v0, :cond_14

    .line 705
    .line 706
    goto/16 :goto_d

    .line 707
    .line 708
    :cond_14
    sget-object v8, Lz2;->e:Ljava/lang/reflect/Method;

    .line 709
    .line 710
    if-nez v8, :cond_15

    .line 711
    .line 712
    sget-object v8, Lz2;->d:Ljava/lang/reflect/Method;

    .line 713
    .line 714
    if-nez v8, :cond_15

    .line 715
    .line 716
    goto/16 :goto_d

    .line 717
    .line 718
    :cond_15
    :try_start_a
    sget-object v8, Lz2;->c:Ljava/lang/reflect/Field;

    .line 719
    .line 720
    invoke-virtual {v8, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 721
    .line 722
    .line 723
    move-result-object v9

    .line 724
    if-nez v9, :cond_16

    .line 725
    .line 726
    goto :goto_d

    .line 727
    :cond_16
    sget-object v8, Lz2;->b:Ljava/lang/reflect/Field;

    .line 728
    .line 729
    invoke-virtual {v8, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 730
    .line 731
    .line 732
    move-result-object v8

    .line 733
    if-nez v8, :cond_17

    .line 734
    .line 735
    goto :goto_d

    .line 736
    :cond_17
    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 737
    .line 738
    .line 739
    move-result-object v10

    .line 740
    new-instance v11, Ly2;

    .line 741
    .line 742
    invoke-direct {v11, v1}, Ly2;-><init>(Landroid/app/Activity;)V

    .line 743
    .line 744
    .line 745
    invoke-virtual {v10, v11}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 746
    .line 747
    .line 748
    new-instance v12, Ll2;

    .line 749
    .line 750
    invoke-direct {v12, v11, v9, v5, v6}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 751
    .line 752
    .line 753
    invoke-virtual {v2, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 754
    .line 755
    .line 756
    if-eq v3, v7, :cond_19

    .line 757
    .line 758
    if-ne v3, v4, :cond_18

    .line 759
    .line 760
    goto :goto_a

    .line 761
    :cond_18
    move v5, v6

    .line 762
    :cond_19
    :goto_a
    const/4 v3, 0x2

    .line 763
    if-eqz v5, :cond_1a

    .line 764
    .line 765
    :try_start_b
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 766
    .line 767
    .line 768
    move-result-object v12

    .line 769
    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 770
    .line 771
    const/4 v14, 0x0

    .line 772
    const/4 v15, 0x0

    .line 773
    move-object v4, v10

    .line 774
    const/4 v10, 0x0

    .line 775
    move-object v5, v11

    .line 776
    const/4 v11, 0x0

    .line 777
    move-object/from16 v16, v13

    .line 778
    .line 779
    move-object/from16 v17, v13

    .line 780
    .line 781
    :try_start_c
    filled-new-array/range {v9 .. v17}, [Ljava/lang/Object;

    .line 782
    .line 783
    .line 784
    move-result-object v7

    .line 785
    invoke-virtual {v0, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 786
    .line 787
    .line 788
    goto :goto_b

    .line 789
    :catchall_4
    move-exception v0

    .line 790
    goto :goto_c

    .line 791
    :catchall_5
    move-exception v0

    .line 792
    move-object v4, v10

    .line 793
    move-object v5, v11

    .line 794
    goto :goto_c

    .line 795
    :cond_1a
    move-object v4, v10

    .line 796
    move-object v5, v11

    .line 797
    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 798
    .line 799
    .line 800
    :goto_b
    :try_start_d
    new-instance v0, Ll2;

    .line 801
    .line 802
    invoke-direct {v0, v4, v5, v3, v6}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 803
    .line 804
    .line 805
    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 806
    .line 807
    .line 808
    goto :goto_e

    .line 809
    :goto_c
    new-instance v7, Ll2;

    .line 810
    .line 811
    invoke-direct {v7, v4, v5, v3, v6}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 812
    .line 813
    .line 814
    invoke-virtual {v2, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 815
    .line 816
    .line 817
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 818
    :catchall_6
    :goto_d
    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V

    .line 819
    .line 820
    .line 821
    :cond_1b
    :goto_e
    return-void

    .line 822
    nop

    .line 823
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
