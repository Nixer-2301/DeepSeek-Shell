.class public final Lun;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final r:Lzn0;


# instance fields
.field public final a:Lyx0;

.field public final b:Lxx0;

.field public final c:Llm;

.field public final d:J

.field public final e:J

.field public final f:J

.field public final g:J

.field public final h:J

.field public final i:J

.field public final j:J

.field public final k:J

.field public final l:I

.field public final m:Z

.field public final n:J

.field public final o:Lz40;

.field public final p:Ljava/util/concurrent/ConcurrentHashMap;

.field public q:J


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    sget-object v0, Lv40;->j:Ls40;

    .line 2
    .line 3
    const-string v1, "file"

    .line 4
    .line 5
    const-string v2, "content"

    .line 6
    .line 7
    const-string v3, "data"

    .line 8
    .line 9
    const-string v4, "android.resource"

    .line 10
    .line 11
    const-string v5, "rawresource"

    .line 12
    .line 13
    const-string v6, "asset"

    .line 14
    .line 15
    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const/4 v1, 0x6

    .line 20
    invoke-static {v1, v0}, Lfa2;->a(I[Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    invoke-static {v1, v0}, Lv40;->h(I[Ljava/lang/Object;)Lzn0;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    sput-object v0, Lun;->r:Lzn0;

    .line 28
    .line 29
    return-void
.end method

.method public constructor <init>(Llm;IIIIIZLjava/util/Map;)V
    .locals 14

    .line 1
    move/from16 v0, p2

    .line 2
    .line 3
    move/from16 v1, p3

    .line 4
    .line 5
    move/from16 v2, p4

    .line 6
    .line 7
    move/from16 v3, p5

    .line 8
    .line 9
    move/from16 v4, p6

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    const-string v5, "bufferForPlaybackMs"

    .line 15
    .line 16
    const/16 v6, 0x3e8

    .line 17
    .line 18
    const/4 v7, 0x0

    .line 19
    const-string v8, "0"

    .line 20
    .line 21
    invoke-static {v5, v6, v7, v8}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const-string v9, "bufferForPlaybackForLocalPlaybackMs"

    .line 25
    .line 26
    invoke-static {v9, v6, v7, v8}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const-string v10, "bufferForPlaybackAfterRebufferMs"

    .line 30
    .line 31
    const/16 v11, 0x7d0

    .line 32
    .line 33
    invoke-static {v10, v11, v7, v8}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const-string v12, "bufferForPlaybackAfterRebufferForLocalPlaybackMs"

    .line 37
    .line 38
    invoke-static {v12, v4, v7, v8}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const-string v13, "minBufferMs"

    .line 42
    .line 43
    invoke-static {v13, v0, v6, v5}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const-string v5, "minBufferForLocalPlaybackMs"

    .line 47
    .line 48
    invoke-static {v5, v1, v6, v9}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-static {v13, v0, v11, v10}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-static {v5, v1, v4, v12}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 55
    .line 56
    .line 57
    const-string v6, "maxBufferMs"

    .line 58
    .line 59
    invoke-static {v6, v2, v0, v13}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 60
    .line 61
    .line 62
    const-string v6, "maxBufferForLocalPlaybackMs"

    .line 63
    .line 64
    invoke-static {v6, v3, v1, v5}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 65
    .line 66
    .line 67
    const-string v5, "backBufferDurationMs"

    .line 68
    .line 69
    invoke-static {v5, v7, v7, v8}, Lun;->a(Ljava/lang/String;IILjava/lang/String;)V

    .line 70
    .line 71
    .line 72
    new-instance v5, Lyx0;

    .line 73
    .line 74
    invoke-direct {v5}, Lyx0;-><init>()V

    .line 75
    .line 76
    .line 77
    iput-object v5, p0, Lun;->a:Lyx0;

    .line 78
    .line 79
    new-instance v5, Lxx0;

    .line 80
    .line 81
    invoke-direct {v5}, Lxx0;-><init>()V

    .line 82
    .line 83
    .line 84
    iput-object v5, p0, Lun;->b:Lxx0;

    .line 85
    .line 86
    iput-object p1, p0, Lun;->c:Llm;

    .line 87
    .line 88
    int-to-long v5, v0

    .line 89
    invoke-static {v5, v6}, Lb11;->I(J)J

    .line 90
    .line 91
    .line 92
    move-result-wide v5

    .line 93
    iput-wide v5, p0, Lun;->d:J

    .line 94
    .line 95
    int-to-long v0, v1

    .line 96
    invoke-static {v0, v1}, Lb11;->I(J)J

    .line 97
    .line 98
    .line 99
    move-result-wide v0

    .line 100
    iput-wide v0, p0, Lun;->e:J

    .line 101
    .line 102
    int-to-long v0, v2

    .line 103
    invoke-static {v0, v1}, Lb11;->I(J)J

    .line 104
    .line 105
    .line 106
    move-result-wide v0

    .line 107
    iput-wide v0, p0, Lun;->f:J

    .line 108
    .line 109
    int-to-long v0, v3

    .line 110
    invoke-static {v0, v1}, Lb11;->I(J)J

    .line 111
    .line 112
    .line 113
    move-result-wide v0

    .line 114
    iput-wide v0, p0, Lun;->g:J

    .line 115
    .line 116
    const-wide/16 v0, 0x3e8

    .line 117
    .line 118
    invoke-static {v0, v1}, Lb11;->I(J)J

    .line 119
    .line 120
    .line 121
    move-result-wide v0

    .line 122
    iput-wide v0, p0, Lun;->h:J

    .line 123
    .line 124
    iput-wide v0, p0, Lun;->i:J

    .line 125
    .line 126
    const-wide/16 v0, 0x7d0

    .line 127
    .line 128
    invoke-static {v0, v1}, Lb11;->I(J)J

    .line 129
    .line 130
    .line 131
    move-result-wide v0

    .line 132
    iput-wide v0, p0, Lun;->j:J

    .line 133
    .line 134
    int-to-long v0, v4

    .line 135
    invoke-static {v0, v1}, Lb11;->I(J)J

    .line 136
    .line 137
    .line 138
    move-result-wide v0

    .line 139
    iput-wide v0, p0, Lun;->k:J

    .line 140
    .line 141
    const/4 p1, -0x1

    .line 142
    iput p1, p0, Lun;->l:I

    .line 143
    .line 144
    move/from16 p1, p7

    .line 145
    .line 146
    iput-boolean p1, p0, Lun;->m:Z

    .line 147
    .line 148
    const-wide/16 v0, 0x0

    .line 149
    .line 150
    invoke-static {v0, v1}, Lb11;->I(J)J

    .line 151
    .line 152
    .line 153
    move-result-wide v0

    .line 154
    iput-wide v0, p0, Lun;->n:J

    .line 155
    .line 156
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 157
    .line 158
    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 159
    .line 160
    .line 161
    iput-object p1, p0, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 162
    .line 163
    invoke-static/range {p8 .. p8}, Lz40;->a(Ljava/util/Map;)Lz40;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    iput-object p1, p0, Lun;->o:Lz40;

    .line 168
    .line 169
    const-wide/16 v0, -0x1

    .line 170
    .line 171
    iput-wide v0, p0, Lun;->q:J

    .line 172
    .line 173
    return-void
.end method

.method public static a(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    .line 1
    if-lt p1, p2, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    goto :goto_0

    .line 5
    :cond_0
    const/4 p1, 0x0

    .line 6
    :goto_0
    const-string p2, "%s cannot be less than %s"

    .line 7
    .line 8
    invoke-static {p1, p2, p0, p3}, Lza2;->i(ZLjava/lang/String;Ljava/lang/Object;Ljava/lang/Comparable;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final b(Lj80;)Z
    .locals 14

    .line 1
    iget-object v0, p1, Lj80;->a:Lsk0;

    .line 2
    .line 3
    iget-object v1, p0, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    check-cast v1, Ltn;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-object v2, p0, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 15
    .line 16
    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    check-cast v2, Ltn;

    .line 21
    .line 22
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    monitor-enter v2

    .line 26
    :try_start_0
    iget v3, v2, Ltn;->d:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 27
    .line 28
    monitor-exit v2

    .line 29
    iget-object v2, p0, Lun;->c:Llm;

    .line 30
    .line 31
    iget v2, v2, Llm;->b:I

    .line 32
    .line 33
    mul-int/2addr v3, v2

    .line 34
    iget-object v2, p0, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 35
    .line 36
    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    check-cast v2, Ltn;

    .line 41
    .line 42
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    iget v2, v2, Ltn;->c:I

    .line 46
    .line 47
    const/4 v4, 0x0

    .line 48
    const/4 v5, 0x1

    .line 49
    if-lt v3, v2, :cond_0

    .line 50
    .line 51
    move v2, v5

    .line 52
    goto :goto_0

    .line 53
    :cond_0
    move v2, v4

    .line 54
    :goto_0
    sget-object v3, Lsk0;->c:Lsk0;

    .line 55
    .line 56
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_1

    .line 61
    .line 62
    xor-int/lit8 p0, v2, 0x1

    .line 63
    .line 64
    return p0

    .line 65
    :cond_1
    iget-object v0, p1, Lj80;->b:Lzx0;

    .line 66
    .line 67
    iget-object v3, p1, Lj80;->c:Lmd0;

    .line 68
    .line 69
    iget-object v3, v3, Lmd0;->a:Ljava/lang/Object;

    .line 70
    .line 71
    iget-object v6, p0, Lun;->b:Lxx0;

    .line 72
    .line 73
    invoke-virtual {v0, v3, v6}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    iget v3, v3, Lxx0;->c:I

    .line 78
    .line 79
    iget-object v6, p0, Lun;->a:Lyx0;

    .line 80
    .line 81
    const-wide/16 v7, 0x0

    .line 82
    .line 83
    invoke-virtual {v0, v3, v6, v7, v8}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    iget-object v0, v0, Lyx0;->b:Lzc0;

    .line 88
    .line 89
    iget-object v0, v0, Lzc0;->b:Lwc0;

    .line 90
    .line 91
    if-nez v0, :cond_2

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_2
    iget-object v0, v0, Lwc0;->a:Landroid/net/Uri;

    .line 95
    .line 96
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 101
    .line 102
    .line 103
    move-result v3

    .line 104
    if-nez v3, :cond_4

    .line 105
    .line 106
    sget-object v3, Lun;->r:Lzn0;

    .line 107
    .line 108
    invoke-virtual {v3, v0}, Lv40;->contains(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result v0

    .line 112
    if-eqz v0, :cond_3

    .line 113
    .line 114
    goto :goto_2

    .line 115
    :cond_3
    :goto_1
    move v0, v4

    .line 116
    goto :goto_3

    .line 117
    :cond_4
    :goto_2
    move v0, v5

    .line 118
    :goto_3
    if-eqz v0, :cond_5

    .line 119
    .line 120
    iget-wide v6, p0, Lun;->e:J

    .line 121
    .line 122
    goto :goto_4

    .line 123
    :cond_5
    iget-wide v6, p0, Lun;->d:J

    .line 124
    .line 125
    :goto_4
    if-eqz v0, :cond_6

    .line 126
    .line 127
    iget-wide v8, p0, Lun;->g:J

    .line 128
    .line 129
    goto :goto_5

    .line 130
    :cond_6
    iget-wide v8, p0, Lun;->f:J

    .line 131
    .line 132
    :goto_5
    iget v3, p1, Lj80;->e:F

    .line 133
    .line 134
    const/high16 v10, 0x3f800000    # 1.0f

    .line 135
    .line 136
    cmpl-float v10, v3, v10

    .line 137
    .line 138
    if-lez v10, :cond_7

    .line 139
    .line 140
    invoke-static {v6, v7, v3}, Lb11;->y(JF)J

    .line 141
    .line 142
    .line 143
    move-result-wide v6

    .line 144
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    .line 145
    .line 146
    .line 147
    move-result-wide v6

    .line 148
    :cond_7
    const-wide/32 v10, 0x7a120

    .line 149
    .line 150
    .line 151
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->max(JJ)J

    .line 152
    .line 153
    .line 154
    move-result-wide v6

    .line 155
    iget-wide v12, p1, Lj80;->d:J

    .line 156
    .line 157
    cmp-long v3, v12, v6

    .line 158
    .line 159
    if-gez v3, :cond_f

    .line 160
    .line 161
    if-eqz v0, :cond_8

    .line 162
    .line 163
    iget-boolean v0, p0, Lun;->m:Z

    .line 164
    .line 165
    goto :goto_6

    .line 166
    :cond_8
    move v0, v4

    .line 167
    :goto_6
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 168
    .line 169
    .line 170
    move-result-object v3

    .line 171
    invoke-virtual {v3}, Ljava/lang/Runtime;->maxMemory()J

    .line 172
    .line 173
    .line 174
    move-result-wide v6

    .line 175
    invoke-virtual {v3}, Ljava/lang/Runtime;->totalMemory()J

    .line 176
    .line 177
    .line 178
    move-result-wide v8

    .line 179
    cmp-long v8, v8, v6

    .line 180
    .line 181
    if-ltz v8, :cond_a

    .line 182
    .line 183
    invoke-virtual {v3}, Ljava/lang/Runtime;->freeMemory()J

    .line 184
    .line 185
    .line 186
    move-result-wide v8

    .line 187
    iget-object p0, p0, Lun;->c:Llm;

    .line 188
    .line 189
    monitor-enter p0

    .line 190
    :try_start_1
    iget v3, p0, Llm;->e:I

    .line 191
    .line 192
    iget v12, p0, Llm;->b:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 193
    .line 194
    mul-int/2addr v3, v12

    .line 195
    monitor-exit p0

    .line 196
    int-to-long v12, v3

    .line 197
    add-long/2addr v8, v12

    .line 198
    const-wide/16 v12, 0x19

    .line 199
    .line 200
    div-long/2addr v6, v12

    .line 201
    cmp-long p0, v8, v6

    .line 202
    .line 203
    if-ltz p0, :cond_9

    .line 204
    .line 205
    goto :goto_7

    .line 206
    :cond_9
    move p0, v4

    .line 207
    goto :goto_8

    .line 208
    :catchall_0
    move-exception p1

    .line 209
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 210
    throw p1

    .line 211
    :cond_a
    :goto_7
    move p0, v5

    .line 212
    :goto_8
    if-eqz v0, :cond_b

    .line 213
    .line 214
    if-nez p0, :cond_c

    .line 215
    .line 216
    :cond_b
    if-nez v2, :cond_d

    .line 217
    .line 218
    :cond_c
    move v4, v5

    .line 219
    :cond_d
    iput-boolean v4, v1, Ltn;->b:Z

    .line 220
    .line 221
    if-nez v4, :cond_e

    .line 222
    .line 223
    if-eqz v0, :cond_e

    .line 224
    .line 225
    if-nez p0, :cond_e

    .line 226
    .line 227
    const-string p0, "DefaultLoadControl"

    .line 228
    .line 229
    const-string v0, "Stopped loading before minBufferUs reached due to memory pressure, despite prioritizeTimeOverSizeThresholds=true."

    .line 230
    .line 231
    invoke-static {p0, v0}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    :cond_e
    iget-boolean p0, v1, Ltn;->b:Z

    .line 235
    .line 236
    if-nez p0, :cond_11

    .line 237
    .line 238
    iget-wide p0, p1, Lj80;->d:J

    .line 239
    .line 240
    cmp-long p0, p0, v10

    .line 241
    .line 242
    if-gez p0, :cond_11

    .line 243
    .line 244
    const-string p0, "DefaultLoadControl"

    .line 245
    .line 246
    const-string p1, "Target buffer size reached with less than 500ms of buffered media data."

    .line 247
    .line 248
    invoke-static {p0, p1}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    .line 250
    .line 251
    goto :goto_9

    .line 252
    :cond_f
    cmp-long p0, v12, v8

    .line 253
    .line 254
    if-gez p0, :cond_10

    .line 255
    .line 256
    if-eqz v2, :cond_11

    .line 257
    .line 258
    :cond_10
    iput-boolean v4, v1, Ltn;->b:Z

    .line 259
    .line 260
    :cond_11
    :goto_9
    iget-boolean p0, v1, Ltn;->b:Z

    .line 261
    .line 262
    return p0

    .line 263
    :catchall_1
    move-exception p0

    .line 264
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 265
    throw p0
.end method

.method public final c()V
    .locals 3

    .line 1
    iget-object v0, p0, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Lun;->c:Llm;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    monitor-enter v1

    .line 13
    :try_start_0
    iget-boolean p0, v1, Llm;->a:Z

    .line 14
    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    invoke-virtual {v1, v2}, Llm;->c(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catchall_0
    move-exception p0

    .line 22
    goto :goto_1

    .line 23
    :cond_0
    :goto_0
    monitor-exit v1

    .line 24
    return-void

    .line 25
    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    throw p0

    .line 27
    :cond_1
    iget-object p0, p0, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_2

    .line 42
    .line 43
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    check-cast v0, Ltn;

    .line 48
    .line 49
    iget v0, v0, Ltn;->c:I

    .line 50
    .line 51
    add-int/2addr v2, v0

    .line 52
    goto :goto_2

    .line 53
    :cond_2
    invoke-virtual {v1, v2}, Llm;->c(I)V

    .line 54
    .line 55
    .line 56
    return-void
.end method
