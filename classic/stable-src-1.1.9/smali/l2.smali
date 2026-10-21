.class public final Ll2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 17
    iput p1, p0, Ll2;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 15
    iput p1, p0, Ll2;->c:I

    iput-object p2, p0, Ll2;->k:Ljava/lang/Object;

    iput-object p3, p0, Ll2;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ldy2;Lkx1;)V
    .locals 1

    .line 1
    const/16 v0, 0x18

    .line 2
    .line 3
    iput v0, p0, Ll2;->c:I

    .line 4
    .line 5
    sget-object v0, Lup2;->j:Lup2;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Ll2;->j:Ljava/lang/Object;

    .line 11
    .line 12
    iput-object p2, p0, Ll2;->k:Ljava/lang/Object;

    .line 13
    .line 14
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .locals 0

    .line 16
    iput p3, p0, Ll2;->c:I

    iput-object p1, p0, Ll2;->j:Ljava/lang/Object;

    iput-object p2, p0, Ll2;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ll23;)V
    .locals 1

    const/16 v0, 0x1b

    iput v0, p0, Ll2;->c:I

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll2;->k:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lq13;ILg23;)V
    .locals 0

    const/16 p2, 0x19

    iput p2, p0, Ll2;->c:I

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll2;->j:Ljava/lang/Object;

    iput-object p3, p0, Ll2;->k:Ljava/lang/Object;

    return-void
.end method

.method private final a()V
    .locals 12

    .line 1
    iget-object v0, p0, Ll2;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lpg0;

    .line 4
    .line 5
    iget-object p0, p0, Ll2;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lie;

    .line 8
    .line 9
    iget-object v0, v0, Lpg0;->b:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lqz0;

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    :try_start_0
    iget-object p0, p0, Lie;->a:[B

    .line 17
    .line 18
    sget-object v1, Ltq1;->b:Ltq1;

    .line 19
    .line 20
    sget v1, Lt23;->a:I

    .line 21
    .line 22
    sget-object v1, Ltq1;->c:Ltq1;

    .line 23
    .line 24
    invoke-static {p0, v1}, Lf72;->t([BLtq1;)Lf72;

    .line 25
    .line 26
    .line 27
    move-result-object p0
    :try_end_0
    .catch Llr1; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    iget-object v1, v0, Lqz0;->k:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v1, Lv82;

    .line 31
    .line 32
    iget-object v1, v1, Lv82;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    const/4 v2, 0x0

    .line 39
    move v3, v2

    .line 40
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    if-eqz v4, :cond_d

    .line 45
    .line 46
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    check-cast v4, Ln52;

    .line 51
    .line 52
    invoke-virtual {p0}, Lf72;->s()Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    sget-object v4, Lq62;->i:Ly31;

    .line 60
    .line 61
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    const/4 v6, 0x1

    .line 65
    if-eqz v5, :cond_b

    .line 66
    .line 67
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    .line 68
    .line 69
    .line 70
    move-result v7

    .line 71
    if-eqz v7, :cond_2

    .line 72
    .line 73
    goto/16 :goto_7

    .line 74
    .line 75
    :cond_2
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 76
    .line 77
    .line 78
    move-result-object v5

    .line 79
    move v7, v2

    .line 80
    :cond_3
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 81
    .line 82
    .line 83
    move-result v8

    .line 84
    if-eqz v8, :cond_c

    .line 85
    .line 86
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v8

    .line 90
    check-cast v8, Ljava/lang/String;

    .line 91
    .line 92
    iget-object v9, v4, Ly31;->j:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v9, Ljava/util/concurrent/ConcurrentHashMap;

    .line 95
    .line 96
    invoke-virtual {v9, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v8

    .line 100
    check-cast v8, Lx42;

    .line 101
    .line 102
    if-eqz v8, :cond_3

    .line 103
    .line 104
    iget-object v8, v8, Lx42;->a:Lq62;

    .line 105
    .line 106
    iget-boolean v9, v8, Lq62;->e:Z

    .line 107
    .line 108
    if-nez v9, :cond_4

    .line 109
    .line 110
    move v8, v6

    .line 111
    goto :goto_6

    .line 112
    :cond_4
    iget-object v9, v8, Lq62;->a:Lae;

    .line 113
    .line 114
    if-eqz v9, :cond_a

    .line 115
    .line 116
    iget-boolean v10, v9, Lae;->a:Z

    .line 117
    .line 118
    const/4 v11, 0x3

    .line 119
    if-nez v10, :cond_6

    .line 120
    .line 121
    iget-object v9, v9, Lae;->e:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v9, Lih;

    .line 124
    .line 125
    iget v9, v9, Lih;->a:I

    .line 126
    .line 127
    if-ne v9, v11, :cond_5

    .line 128
    .line 129
    goto :goto_2

    .line 130
    :cond_5
    iget-object v9, v8, Lq62;->h:Liw1;

    .line 131
    .line 132
    invoke-virtual {v9}, Liw1;->e()Z

    .line 133
    .line 134
    .line 135
    move-result v9

    .line 136
    if-eqz v9, :cond_a

    .line 137
    .line 138
    :cond_6
    :goto_2
    monitor-enter v8

    .line 139
    :try_start_1
    iget-object v9, v8, Lq62;->a:Lae;

    .line 140
    .line 141
    if-eqz v9, :cond_9

    .line 142
    .line 143
    iget-boolean v10, v9, Lae;->a:Z

    .line 144
    .line 145
    if-nez v10, :cond_8

    .line 146
    .line 147
    iget-object v9, v9, Lae;->e:Ljava/lang/Object;

    .line 148
    .line 149
    check-cast v9, Lih;

    .line 150
    .line 151
    iget v9, v9, Lih;->a:I

    .line 152
    .line 153
    if-ne v9, v11, :cond_7

    .line 154
    .line 155
    move v9, v6

    .line 156
    goto :goto_3

    .line 157
    :cond_7
    move v9, v2

    .line 158
    :goto_3
    if-nez v9, :cond_8

    .line 159
    .line 160
    iget-object v9, v8, Lq62;->h:Liw1;

    .line 161
    .line 162
    invoke-virtual {v9}, Liw1;->e()Z

    .line 163
    .line 164
    .line 165
    move-result v9

    .line 166
    if-eqz v9, :cond_9

    .line 167
    .line 168
    goto :goto_4

    .line 169
    :catchall_0
    move-exception p0

    .line 170
    goto :goto_5

    .line 171
    :cond_8
    :goto_4
    const/4 v9, 0x0

    .line 172
    iput-object v9, v8, Lq62;->a:Lae;

    .line 173
    .line 174
    iget-object v9, v8, Lq62;->g:Lor1;

    .line 175
    .line 176
    iget-object v9, v9, Lor1;->j:Ljava/lang/Object;

    .line 177
    .line 178
    check-cast v9, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 179
    .line 180
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 181
    .line 182
    .line 183
    :cond_9
    monitor-exit v8

    .line 184
    :cond_a
    move v8, v2

    .line 185
    goto :goto_6

    .line 186
    :goto_5
    monitor-exit v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    throw p0

    .line 188
    :goto_6
    or-int/2addr v7, v8

    .line 189
    goto :goto_1

    .line 190
    :cond_b
    :goto_7
    move v7, v2

    .line 191
    :cond_c
    if-eqz v7, :cond_1

    .line 192
    .line 193
    if-nez v3, :cond_1

    .line 194
    .line 195
    iget-object v3, v0, Lqz0;->j:Ljava/lang/Object;

    .line 196
    .line 197
    check-cast v3, Lu92;

    .line 198
    .line 199
    invoke-interface {v3}, Lu92;->zza()V

    .line 200
    .line 201
    .line 202
    move v3, v6

    .line 203
    goto/16 :goto_0

    .line 204
    .line 205
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 206
    .line 207
    .line 208
    :cond_d
    return-void
.end method

.method private final b()V
    .locals 14

    .line 1
    iget-object v0, p0, Ll2;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lhy1;

    .line 4
    .line 5
    iget-object v0, v0, Lhy1;->b:Landroid/content/Context;

    .line 6
    .line 7
    const-string v1, "Unable to read Phenotype PackageMetadata for "

    .line 8
    .line 9
    const-string v2, "phenotype/"

    .line 10
    .line 11
    sget-object v3, Lup0;->p:Lht2;

    .line 12
    .line 13
    if-nez v3, :cond_5

    .line 14
    .line 15
    sget-object v4, Lup0;->o:Ljava/lang/Object;

    .line 16
    .line 17
    monitor-enter v4

    .line 18
    :try_start_0
    sget-object v3, Lup0;->p:Lht2;

    .line 19
    .line 20
    if-nez v3, :cond_4

    .line 21
    .line 22
    new-instance v3, La0;

    .line 23
    .line 24
    const/4 v5, 0x4

    .line 25
    const/16 v6, 0xa

    .line 26
    .line 27
    invoke-direct {v3, v5, v6}, La0;-><init>(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .line 29
    .line 30
    :try_start_1
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 31
    .line 32
    .line 33
    move-result-object v5

    .line 34
    const-string v7, "phenotype"

    .line 35
    .line 36
    invoke-virtual {v5, v7}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    if-eqz v5, :cond_3

    .line 41
    .line 42
    array-length v7, v5

    .line 43
    const/4 v8, 0x0

    .line 44
    :goto_0
    if-ge v8, v7, :cond_3

    .line 45
    .line 46
    aget-object v9, v5, v8

    .line 47
    .line 48
    const-string v10, "_package_metadata.binarypb"

    .line 49
    .line 50
    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 51
    .line 52
    .line 53
    move-result v10
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    if-nez v10, :cond_0

    .line 55
    .line 56
    goto :goto_3

    .line 57
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 58
    .line 59
    .line 60
    move-result-object v10

    .line 61
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 62
    .line 63
    .line 64
    move-result v11

    .line 65
    add-int/2addr v11, v6

    .line 66
    new-instance v12, Ljava/lang/StringBuilder;

    .line 67
    .line 68
    invoke-direct {v12, v11}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v11

    .line 81
    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    .line 82
    .line 83
    .line 84
    move-result-object v10
    :try_end_2
    .catch Llr1; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 85
    :try_start_3
    new-instance v11, Lup0;

    .line 86
    .line 87
    sget-object v12, Ltq1;->b:Ltq1;

    .line 88
    .line 89
    sget v12, Lt23;->a:I

    .line 90
    .line 91
    sget-object v12, Ltq1;->c:Ltq1;

    .line 92
    .line 93
    invoke-static {v10, v12}, Ls72;->u(Ljava/io/InputStream;Ltq1;)Ls72;

    .line 94
    .line 95
    .line 96
    move-result-object v12

    .line 97
    invoke-direct {v11, v0, v12}, Lup0;-><init>(Landroid/content/Context;Ls72;)V

    .line 98
    .line 99
    .line 100
    iget-object v12, v11, Lup0;->j:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast v12, Ljava/lang/String;

    .line 103
    .line 104
    invoke-virtual {v3, v12, v11}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 105
    .line 106
    .line 107
    if-eqz v10, :cond_2

    .line 108
    .line 109
    :try_start_4
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Llr1; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 110
    .line 111
    .line 112
    goto :goto_3

    .line 113
    :catchall_0
    move-exception p0

    .line 114
    goto :goto_5

    .line 115
    :catch_0
    move-exception v0

    .line 116
    goto :goto_4

    .line 117
    :catch_1
    move-exception v10

    .line 118
    goto :goto_2

    .line 119
    :catchall_1
    move-exception v11

    .line 120
    if-eqz v10, :cond_1

    .line 121
    .line 122
    :try_start_5
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 123
    .line 124
    .line 125
    goto :goto_1

    .line 126
    :catchall_2
    move-exception v10

    .line 127
    :try_start_6
    invoke-virtual {v11, v10}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 128
    .line 129
    .line 130
    :cond_1
    :goto_1
    throw v11
    :try_end_6
    .catch Llr1; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 131
    :goto_2
    :try_start_7
    const-string v11, "PackageInfo"

    .line 132
    .line 133
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 134
    .line 135
    .line 136
    move-result v12

    .line 137
    add-int/lit8 v12, v12, 0x2d

    .line 138
    .line 139
    new-instance v13, Ljava/lang/StringBuilder;

    .line 140
    .line 141
    invoke-direct {v13, v12}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v9

    .line 154
    invoke-static {v11, v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 155
    .line 156
    .line 157
    :cond_2
    :goto_3
    add-int/lit8 v8, v8, 0x1

    .line 158
    .line 159
    goto :goto_0

    .line 160
    :goto_4
    :try_start_8
    const-string v1, "PackageInfo"

    .line 161
    .line 162
    const-string v2, "Unable to read Phenotype PackageMetadata from assets."

    .line 163
    .line 164
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 165
    .line 166
    .line 167
    :cond_3
    const/4 v0, 0x1

    .line 168
    invoke-virtual {v3, v0}, La0;->p(Z)Lht2;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    sput-object v0, Lup0;->p:Lht2;

    .line 173
    .line 174
    move-object v3, v0

    .line 175
    :cond_4
    monitor-exit v4

    .line 176
    goto :goto_6

    .line 177
    :goto_5
    monitor-exit v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 178
    throw p0

    .line 179
    :cond_5
    :goto_6
    iget-object p0, p0, Ll2;->k:Ljava/lang/Object;

    .line 180
    .line 181
    check-cast p0, Ljava/lang/String;

    .line 182
    .line 183
    invoke-virtual {v3, p0}, Lkr2;->containsKey(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result v0

    .line 187
    if-nez v0, :cond_6

    .line 188
    .line 189
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 194
    .line 195
    .line 196
    move-result v0

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    .line 198
    .line 199
    add-int/lit16 v0, v0, 0xad

    .line 200
    .line 201
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 202
    .line 203
    .line 204
    const-string v0, "Config package "

    .line 205
    .line 206
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    .line 208
    .line 209
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    .line 211
    .line 212
    const-string p0, " cannot use FILE backing without declarative registration. See go/phenotype-android-integration#phenotype for more information. This will lead to stale flags."

    .line 213
    .line 214
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object p0

    .line 221
    const-string v0, "FilePhenotypeFlags"

    .line 222
    .line 223
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    .line 225
    .line 226
    :cond_6
    return-void
.end method

.method private final c()V
    .locals 2

    .line 1
    iget-object v0, p0, Ll2;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ll92;

    .line 4
    .line 5
    iget-object v1, v0, Ll92;->k:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_0
    iget-object v0, v0, Ll92;->l:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lii0;

    .line 11
    .line 12
    iget-object p0, p0, Ll2;->j:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Lwz2;

    .line 15
    .line 16
    invoke-interface {v0, p0}, Lii0;->l(Lwz2;)V

    .line 17
    .line 18
    .line 19
    monitor-exit v1

    .line 20
    return-void

    .line 21
    :catchall_0
    move-exception p0

    .line 22
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    throw p0
.end method

.method private final d()V
    .locals 2

    .line 1
    iget-object v0, p0, Ll2;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ll92;

    .line 4
    .line 5
    iget-object v1, v0, Ll92;->k:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_0
    iget-object v0, v0, Ll92;->l:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lji0;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    iget-object p0, p0, Ll2;->j:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lwz2;

    .line 17
    .line 18
    invoke-virtual {p0}, Lwz2;->d()Ljava/lang/Exception;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-static {p0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    invoke-interface {v0, p0}, Lji0;->k(Ljava/lang/Exception;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    goto :goto_1

    .line 31
    :cond_0
    :goto_0
    monitor-exit v1

    .line 32
    return-void

    .line 33
    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    throw p0
.end method

.method private final e()V
    .locals 2

    .line 1
    iget-object v0, p0, Ll2;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lmx0;

    .line 4
    .line 5
    iget-object p0, p0, Ll2;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lyw0;

    .line 8
    .line 9
    iget-object v1, v0, Lmx0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-ltz v1, :cond_1

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    monitor-enter v0

    .line 20
    const/4 v1, 0x1

    .line 21
    :try_start_0
    sput-boolean v1, Lmx0;->i:Z

    .line 22
    .line 23
    iget-object v1, v0, Lmx0;->d:Lcl2;

    .line 24
    .line 25
    invoke-interface {v1}, Lcl2;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    .line 27
    .line 28
    monitor-exit v0

    .line 29
    iget-object v0, v0, Lmx0;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 30
    .line 31
    const/4 v1, 0x0

    .line 32
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :catchall_0
    move-exception p0

    .line 37
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    throw p0

    .line 39
    :cond_0
    :goto_0
    sget-object v0, Lnu2;->c:Ljava/util/HashMap;

    .line 40
    .line 41
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 42
    .line 43
    .line 44
    sget-object v0, Lhw2;->a:Ljava/util/HashMap;

    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 47
    .line 48
    .line 49
    const/4 v0, 0x0

    .line 50
    invoke-virtual {p0, v0}, Lyw0;->b(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_1
    invoke-static {}, Lyf0;->n()V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method private final f()V
    .locals 2

    .line 1
    iget-object v0, p0, Ll2;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ll92;

    .line 4
    .line 5
    iget-object v1, v0, Ll92;->k:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_0
    iget-object v0, v0, Ll92;->l:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lmi0;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    iget-object p0, p0, Ll2;->j:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lwz2;

    .line 17
    .line 18
    invoke-virtual {p0}, Lwz2;->e()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {v0, p0}, Lmi0;->m(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :catchall_0
    move-exception p0

    .line 27
    goto :goto_1

    .line 28
    :cond_0
    :goto_0
    monitor-exit v1

    .line 29
    return-void

    .line 30
    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    throw p0
.end method


# virtual methods
.method public final run()V
    .locals 18

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget v0, v1, Ll2;->c:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x4

    .line 7
    const/4 v4, 0x2

    .line 8
    const/4 v5, 0x0

    .line 9
    const/4 v6, 0x0

    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    :try_start_0
    const-string v4, "Exception while executing runnable "
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    .line 15
    move v7, v5

    .line 16
    :goto_0
    :try_start_1
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Ll23;

    .line 19
    .line 20
    iget-object v8, v0, Ll23;->j:Ljava/util/ArrayDeque;

    .line 21
    .line 22
    monitor-enter v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 23
    if-nez v5, :cond_1

    .line 24
    .line 25
    :try_start_2
    iget v5, v0, Ll23;->m:I

    .line 26
    .line 27
    if-ne v5, v3, :cond_0

    .line 28
    .line 29
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 30
    if-eqz v7, :cond_2

    .line 31
    .line 32
    :goto_1
    :try_start_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_3
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_0

    .line 37
    .line 38
    .line 39
    goto :goto_2

    .line 40
    :catch_0
    move-exception v0

    .line 41
    goto/16 :goto_7

    .line 42
    .line 43
    :catchall_0
    move-exception v0

    .line 44
    goto :goto_5

    .line 45
    :cond_0
    :try_start_4
    iget-wide v9, v0, Ll23;->k:J

    .line 46
    .line 47
    const-wide/16 v11, 0x1

    .line 48
    .line 49
    add-long/2addr v9, v11

    .line 50
    iput-wide v9, v0, Ll23;->k:J

    .line 51
    .line 52
    iput v3, v0, Ll23;->m:I

    .line 53
    .line 54
    :cond_1
    iget-object v0, v0, Ll23;->j:Ljava/util/ArrayDeque;

    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    check-cast v0, Ljava/lang/Runnable;

    .line 61
    .line 62
    iput-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 63
    .line 64
    if-nez v0, :cond_3

    .line 65
    .line 66
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v0, Ll23;

    .line 69
    .line 70
    iput v2, v0, Ll23;->m:I

    .line 71
    .line 72
    monitor-exit v8

    .line 73
    if-eqz v7, :cond_2

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_2
    :goto_2
    return-void

    .line 77
    :cond_3
    monitor-exit v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 78
    :try_start_5
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 79
    .line 80
    .line 81
    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 82
    or-int/2addr v7, v0

    .line 83
    :try_start_6
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v0, Ljava/lang/Runnable;

    .line 86
    .line 87
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 88
    .line 89
    .line 90
    :try_start_7
    iput-object v6, v1, Ll2;->j:Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 91
    .line 92
    :goto_3
    move v5, v2

    .line 93
    goto :goto_0

    .line 94
    :catchall_1
    move-exception v0

    .line 95
    goto :goto_6

    .line 96
    :catchall_2
    move-exception v0

    .line 97
    goto :goto_4

    .line 98
    :catch_1
    move-exception v0

    .line 99
    move-object v13, v0

    .line 100
    :try_start_8
    sget-object v0, Ll23;->n:Lf23;

    .line 101
    .line 102
    invoke-virtual {v0}, Lf23;->a()Ljava/util/logging/Logger;

    .line 103
    .line 104
    .line 105
    move-result-object v8

    .line 106
    sget-object v9, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    .line 107
    .line 108
    const-string v10, "com.google.common.util.concurrent.SequentialExecutor$QueueWorker"

    .line 109
    .line 110
    const-string v11, "workOnQueue"

    .line 111
    .line 112
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v0, Ljava/lang/Runnable;

    .line 115
    .line 116
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 121
    .line 122
    .line 123
    move-result v5

    .line 124
    add-int/lit8 v5, v5, 0x23

    .line 125
    .line 126
    new-instance v12, Ljava/lang/StringBuilder;

    .line 127
    .line 128
    invoke-direct {v12, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v12

    .line 141
    invoke-virtual/range {v8 .. v13}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 142
    .line 143
    .line 144
    :try_start_9
    iput-object v6, v1, Ll2;->j:Ljava/lang/Object;

    .line 145
    .line 146
    goto :goto_3

    .line 147
    :goto_4
    iput-object v6, v1, Ll2;->j:Ljava/lang/Object;

    .line 148
    .line 149
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 150
    :goto_5
    :try_start_a
    monitor-exit v8
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 151
    :try_start_b
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 152
    :goto_6
    if-eqz v7, :cond_4

    .line 153
    .line 154
    :try_start_c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 155
    .line 156
    .line 157
    move-result-object v3

    .line 158
    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    .line 159
    .line 160
    .line 161
    :cond_4
    throw v0
    :try_end_c
    .catch Ljava/lang/Error; {:try_start_c .. :try_end_c} :catch_0

    .line 162
    :goto_7
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v1, Ll23;

    .line 165
    .line 166
    iget-object v3, v1, Ll23;->j:Ljava/util/ArrayDeque;

    .line 167
    .line 168
    monitor-enter v3

    .line 169
    :try_start_d
    iput v2, v1, Ll23;->m:I

    .line 170
    .line 171
    monitor-exit v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 172
    throw v0

    .line 173
    :catchall_3
    move-exception v0

    .line 174
    :try_start_e
    monitor-exit v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    .line 175
    throw v0

    .line 176
    :pswitch_0
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 177
    .line 178
    check-cast v0, Lg23;

    .line 179
    .line 180
    iget-object v2, v1, Ll2;->k:Ljava/lang/Object;

    .line 181
    .line 182
    check-cast v2, Lx03;

    .line 183
    .line 184
    instance-of v3, v0, Lx03;

    .line 185
    .line 186
    if-eqz v3, :cond_5

    .line 187
    .line 188
    check-cast v0, Lx03;

    .line 189
    .line 190
    invoke-virtual {v0, v2}, Lx03;->n(Ljava/util/concurrent/Future;)V

    .line 191
    .line 192
    .line 193
    goto :goto_8

    .line 194
    :cond_5
    if-eqz v0, :cond_6

    .line 195
    .line 196
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isCancelled()Z

    .line 197
    .line 198
    .line 199
    move-result v0

    .line 200
    if-eqz v0, :cond_6

    .line 201
    .line 202
    if-eqz v2, :cond_6

    .line 203
    .line 204
    invoke-interface {v2, v5}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 205
    .line 206
    .line 207
    :cond_6
    :goto_8
    iput-object v6, v1, Ll2;->j:Ljava/lang/Object;

    .line 208
    .line 209
    iput-object v6, v1, Ll2;->k:Ljava/lang/Object;

    .line 210
    .line 211
    return-void

    .line 212
    :pswitch_1
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 213
    .line 214
    check-cast v0, Lq13;

    .line 215
    .line 216
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 217
    .line 218
    check-cast v1, Lg23;

    .line 219
    .line 220
    invoke-virtual {v0, v1}, Lq13;->r(Lg23;)V

    .line 221
    .line 222
    .line 223
    return-void

    .line 224
    :pswitch_2
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 225
    .line 226
    move-object v9, v0

    .line 227
    check-cast v9, Ldy2;

    .line 228
    .line 229
    sget-object v11, Lup2;->r1:Lup2;

    .line 230
    .line 231
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 232
    .line 233
    check-cast v0, Lkx1;

    .line 234
    .line 235
    iget-object v1, v9, Ldy2;->j:Ljava/util/HashMap;

    .line 236
    .line 237
    invoke-virtual {v1, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v2

    .line 241
    check-cast v2, Lmu1;

    .line 242
    .line 243
    if-eqz v2, :cond_d

    .line 244
    .line 245
    iget-object v3, v2, Lmu1;->k:Lqv1;

    .line 246
    .line 247
    iget-object v7, v2, Liu1;->c:Luq1;

    .line 248
    .line 249
    if-nez v7, :cond_7

    .line 250
    .line 251
    new-instance v7, Luq1;

    .line 252
    .line 253
    invoke-direct {v7, v2, v3}, Luq1;-><init>(Lmu1;Ljava/util/Map;)V

    .line 254
    .line 255
    .line 256
    iput-object v7, v2, Liu1;->c:Luq1;

    .line 257
    .line 258
    :cond_7
    invoke-virtual {v7}, Luq1;->iterator()Ljava/util/Iterator;

    .line 259
    .line 260
    .line 261
    move-result-object v13

    .line 262
    :goto_9
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    .line 263
    .line 264
    .line 265
    move-result v7

    .line 266
    if-eqz v7, :cond_c

    .line 267
    .line 268
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 269
    .line 270
    .line 271
    move-result-object v7

    .line 272
    new-instance v8, Ljava/util/ArrayList;

    .line 273
    .line 274
    invoke-virtual {v3, v7}, Lqv1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    .line 276
    .line 277
    move-result-object v10

    .line 278
    check-cast v10, Ljava/util/Collection;

    .line 279
    .line 280
    if-nez v10, :cond_8

    .line 281
    .line 282
    new-instance v10, Ljava/util/ArrayList;

    .line 283
    .line 284
    const/4 v12, 0x3

    .line 285
    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 286
    .line 287
    .line 288
    :cond_8
    check-cast v10, Ljava/util/List;

    .line 289
    .line 290
    instance-of v12, v10, Ljava/util/RandomAccess;

    .line 291
    .line 292
    if-eqz v12, :cond_9

    .line 293
    .line 294
    new-instance v12, Lst1;

    .line 295
    .line 296
    invoke-direct {v12, v2, v7, v10, v6}, Lx0;-><init>(Lmu1;Ljava/lang/Object;Ljava/util/List;Lx0;)V

    .line 297
    .line 298
    .line 299
    goto :goto_a

    .line 300
    :cond_9
    new-instance v12, Lx0;

    .line 301
    .line 302
    invoke-direct {v12, v2, v7, v10, v6}, Lx0;-><init>(Lmu1;Ljava/lang/Object;Ljava/util/List;Lx0;)V

    .line 303
    .line 304
    .line 305
    :goto_a
    invoke-direct {v8, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 306
    .line 307
    .line 308
    invoke-static {v8}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 309
    .line 310
    .line 311
    new-instance v10, Lh5;

    .line 312
    .line 313
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 314
    .line 315
    .line 316
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 317
    .line 318
    .line 319
    move-result v12

    .line 320
    const-wide/16 v14, 0x0

    .line 321
    .line 322
    move v6, v5

    .line 323
    :goto_b
    if-ge v6, v12, :cond_a

    .line 324
    .line 325
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 326
    .line 327
    .line 328
    move-result-object v16

    .line 329
    add-int/lit8 v6, v6, 0x1

    .line 330
    .line 331
    check-cast v16, Ljava/lang/Long;

    .line 332
    .line 333
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Long;->longValue()J

    .line 334
    .line 335
    .line 336
    move-result-wide v16

    .line 337
    add-long v14, v16, v14

    .line 338
    .line 339
    goto :goto_b

    .line 340
    :cond_a
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 341
    .line 342
    .line 343
    move-result v6

    .line 344
    int-to-long v5, v6

    .line 345
    div-long/2addr v14, v5

    .line 346
    const-wide v5, 0x7fffffffffffffffL

    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    and-long/2addr v14, v5

    .line 352
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 353
    .line 354
    .line 355
    move-result-object v12

    .line 356
    iput-object v12, v10, Lh5;->k:Ljava/lang/Object;

    .line 357
    .line 358
    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    .line 359
    .line 360
    invoke-static {v8, v14, v15}, Ldy2;->a(Ljava/util/ArrayList;D)J

    .line 361
    .line 362
    .line 363
    move-result-wide v14

    .line 364
    and-long/2addr v14, v5

    .line 365
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 366
    .line 367
    .line 368
    move-result-object v12

    .line 369
    iput-object v12, v10, Lh5;->c:Ljava/lang/Object;

    .line 370
    .line 371
    const-wide v14, 0x4052c00000000000L    # 75.0

    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    invoke-static {v8, v14, v15}, Ldy2;->a(Ljava/util/ArrayList;D)J

    .line 377
    .line 378
    .line 379
    move-result-wide v14

    .line 380
    and-long/2addr v14, v5

    .line 381
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 382
    .line 383
    .line 384
    move-result-object v12

    .line 385
    iput-object v12, v10, Lh5;->n:Ljava/lang/Object;

    .line 386
    .line 387
    const-wide/high16 v14, 0x4049000000000000L    # 50.0

    .line 388
    .line 389
    invoke-static {v8, v14, v15}, Ldy2;->a(Ljava/util/ArrayList;D)J

    .line 390
    .line 391
    .line 392
    move-result-wide v14

    .line 393
    and-long/2addr v14, v5

    .line 394
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 395
    .line 396
    .line 397
    move-result-object v12

    .line 398
    iput-object v12, v10, Lh5;->m:Ljava/lang/Object;

    .line 399
    .line 400
    const-wide/high16 v14, 0x4039000000000000L    # 25.0

    .line 401
    .line 402
    invoke-static {v8, v14, v15}, Ldy2;->a(Ljava/util/ArrayList;D)J

    .line 403
    .line 404
    .line 405
    move-result-wide v14

    .line 406
    and-long/2addr v14, v5

    .line 407
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 408
    .line 409
    .line 410
    move-result-object v12

    .line 411
    iput-object v12, v10, Lh5;->l:Ljava/lang/Object;

    .line 412
    .line 413
    const-wide/16 v14, 0x0

    .line 414
    .line 415
    invoke-static {v8, v14, v15}, Ldy2;->a(Ljava/util/ArrayList;D)J

    .line 416
    .line 417
    .line 418
    move-result-wide v14

    .line 419
    and-long/2addr v5, v14

    .line 420
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 421
    .line 422
    .line 423
    move-result-object v5

    .line 424
    iput-object v5, v10, Lh5;->j:Ljava/lang/Object;

    .line 425
    .line 426
    new-instance v5, Llo2;

    .line 427
    .line 428
    invoke-direct {v5, v10}, Llo2;-><init>(Lh5;)V

    .line 429
    .line 430
    .line 431
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 432
    .line 433
    .line 434
    move-result v6

    .line 435
    iget-object v8, v0, Lkx1;->j:Ljava/lang/Object;

    .line 436
    .line 437
    check-cast v8, Lmx0;

    .line 438
    .line 439
    check-cast v7, Lr32;

    .line 440
    .line 441
    new-instance v10, Lh5;

    .line 442
    .line 443
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 444
    .line 445
    .line 446
    iget-object v8, v8, Lmx0;->g:Lmg;

    .line 447
    .line 448
    invoke-virtual {v8}, Lmg;->a()Z

    .line 449
    .line 450
    .line 451
    move-result v8

    .line 452
    if-eqz v8, :cond_b

    .line 453
    .line 454
    sget-object v8, Lsp2;->k:Lsp2;

    .line 455
    .line 456
    goto :goto_c

    .line 457
    :cond_b
    sget-object v8, Lsp2;->j:Lsp2;

    .line 458
    .line 459
    :goto_c
    iput-object v8, v10, Lh5;->k:Ljava/lang/Object;

    .line 460
    .line 461
    new-instance v8, Liw1;

    .line 462
    .line 463
    invoke-direct {v8, v4}, Liw1;-><init>(I)V

    .line 464
    .line 465
    .line 466
    const v12, 0x7fffffff

    .line 467
    .line 468
    .line 469
    and-int/2addr v6, v12

    .line 470
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 471
    .line 472
    .line 473
    move-result-object v6

    .line 474
    iput-object v6, v8, Liw1;->k:Ljava/lang/Object;

    .line 475
    .line 476
    iput-object v7, v8, Liw1;->j:Ljava/lang/Object;

    .line 477
    .line 478
    iput-object v5, v8, Liw1;->l:Ljava/lang/Object;

    .line 479
    .line 480
    new-instance v5, Lv32;

    .line 481
    .line 482
    invoke-direct {v5, v8}, Lv32;-><init>(Liw1;)V

    .line 483
    .line 484
    .line 485
    iput-object v5, v10, Lh5;->n:Ljava/lang/Object;

    .line 486
    .line 487
    new-instance v5, La0;

    .line 488
    .line 489
    const/4 v6, 0x0

    .line 490
    invoke-direct {v5, v10, v6}, La0;-><init>(Lh5;I)V

    .line 491
    .line 492
    .line 493
    invoke-virtual {v9}, Ldy2;->c()Ljava/lang/String;

    .line 494
    .line 495
    .line 496
    move-result-object v12

    .line 497
    sget-object v6, Lm92;->c:Lm92;

    .line 498
    .line 499
    new-instance v7, Lqf;

    .line 500
    .line 501
    const/4 v8, 0x5

    .line 502
    move-object v10, v5

    .line 503
    invoke-direct/range {v7 .. v12}, Lqf;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 504
    .line 505
    .line 506
    invoke-virtual {v6, v7}, Lm92;->execute(Ljava/lang/Runnable;)V

    .line 507
    .line 508
    .line 509
    const/4 v5, 0x0

    .line 510
    const/4 v6, 0x0

    .line 511
    goto/16 :goto_9

    .line 512
    .line 513
    :cond_c
    invoke-virtual {v1, v11}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    .line 515
    .line 516
    :cond_d
    return-void

    .line 517
    :pswitch_3
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 518
    .line 519
    move-object v2, v0

    .line 520
    check-cast v2, Lb8;

    .line 521
    .line 522
    iget-object v0, v2, Lb8;->m:Ljava/lang/Object;

    .line 523
    .line 524
    move-object v3, v0

    .line 525
    check-cast v3, Ljava/util/concurrent/atomic/AtomicReference;

    .line 526
    .line 527
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 528
    .line 529
    .line 530
    move-result-object v0

    .line 531
    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    .line 533
    .line 534
    move-result-object v0

    .line 535
    check-cast v0, Ljava/lang/Thread;

    .line 536
    .line 537
    if-nez v0, :cond_e

    .line 538
    .line 539
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 540
    .line 541
    check-cast v0, Ljava/lang/Runnable;

    .line 542
    .line 543
    :try_start_f
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 544
    .line 545
    .line 546
    const/4 v1, 0x0

    .line 547
    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 548
    .line 549
    .line 550
    invoke-virtual {v2}, Lb8;->a()V

    .line 551
    .line 552
    .line 553
    goto :goto_e

    .line 554
    :catchall_4
    move-exception v0

    .line 555
    const/4 v1, 0x0

    .line 556
    move-object v4, v0

    .line 557
    :try_start_10
    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 558
    .line 559
    .line 560
    invoke-virtual {v2}, Lb8;->a()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    .line 561
    .line 562
    .line 563
    goto :goto_d

    .line 564
    :catchall_5
    move-exception v0

    .line 565
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 566
    .line 567
    .line 568
    :goto_d
    throw v4

    .line 569
    :cond_e
    invoke-static {}, Lyf0;->n()V

    .line 570
    .line 571
    .line 572
    :goto_e
    return-void

    .line 573
    :pswitch_4
    invoke-direct {v1}, Ll2;->f()V

    .line 574
    .line 575
    .line 576
    return-void

    .line 577
    :pswitch_5
    move-object v2, v6

    .line 578
    iput-object v2, v1, Ll2;->j:Ljava/lang/Object;

    .line 579
    .line 580
    iput-object v2, v1, Ll2;->k:Ljava/lang/Object;

    .line 581
    .line 582
    return-void

    .line 583
    :pswitch_6
    invoke-direct {v1}, Ll2;->e()V

    .line 584
    .line 585
    .line 586
    return-void

    .line 587
    :pswitch_7
    invoke-direct {v1}, Ll2;->d()V

    .line 588
    .line 589
    .line 590
    return-void

    .line 591
    :pswitch_8
    invoke-direct {v1}, Ll2;->c()V

    .line 592
    .line 593
    .line 594
    return-void

    .line 595
    :pswitch_9
    invoke-direct {v1}, Ll2;->b()V

    .line 596
    .line 597
    .line 598
    return-void

    .line 599
    :pswitch_a
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 600
    .line 601
    check-cast v0, Ljava/util/concurrent/Callable;

    .line 602
    .line 603
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 604
    .line 605
    check-cast v1, Lyw0;

    .line 606
    .line 607
    :try_start_11
    invoke-interface {v0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    .line 608
    .line 609
    .line 610
    move-result-object v0
    :try_end_11
    .catch Lpf0; {:try_start_11 .. :try_end_11} :catch_3
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_2

    .line 611
    invoke-virtual {v1, v0}, Lyw0;->b(Ljava/lang/Object;)V

    .line 612
    .line 613
    .line 614
    goto :goto_f

    .line 615
    :catch_2
    move-exception v0

    .line 616
    new-instance v2, Lpf0;

    .line 617
    .line 618
    const-string v3, "Internal error has occurred when executing ML Kit tasks"

    .line 619
    .line 620
    invoke-direct {v2, v3, v0}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 621
    .line 622
    .line 623
    invoke-virtual {v1, v2}, Lyw0;->a(Ljava/lang/Exception;)V

    .line 624
    .line 625
    .line 626
    goto :goto_f

    .line 627
    :catch_3
    move-exception v0

    .line 628
    invoke-virtual {v1, v0}, Lyw0;->a(Ljava/lang/Exception;)V

    .line 629
    .line 630
    .line 631
    :goto_f
    return-void

    .line 632
    :pswitch_b
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 633
    .line 634
    move-object v2, v0

    .line 635
    check-cast v2, Lfz1;

    .line 636
    .line 637
    :try_start_12
    iget-object v0, v2, Lfz1;->k:Lzj;

    .line 638
    .line 639
    check-cast v0, Lqz0;

    .line 640
    .line 641
    iget-object v1, v1, Ll2;->j:Ljava/lang/Object;

    .line 642
    .line 643
    check-cast v1, Lwz2;

    .line 644
    .line 645
    invoke-virtual {v0, v1}, Lqz0;->e(Lwz2;)Ljava/lang/Object;

    .line 646
    .line 647
    .line 648
    move-result-object v0

    .line 649
    check-cast v0, Lwz2;
    :try_end_12
    .catch Laq0; {:try_start_12 .. :try_end_12} :catch_5
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4

    .line 650
    .line 651
    if-nez v0, :cond_f

    .line 652
    .line 653
    new-instance v0, Ljava/lang/NullPointerException;

    .line 654
    .line 655
    const-string v1, "Continuation returned null"

    .line 656
    .line 657
    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 658
    .line 659
    .line 660
    invoke-virtual {v2, v0}, Lfz1;->k(Ljava/lang/Exception;)V

    .line 661
    .line 662
    .line 663
    goto :goto_12

    .line 664
    :cond_f
    sget-object v1, Lzw0;->b:Luw2;

    .line 665
    .line 666
    invoke-virtual {v0, v1, v2}, Lwz2;->c(Ljava/util/concurrent/Executor;Lmi0;)V

    .line 667
    .line 668
    .line 669
    invoke-virtual {v0, v1, v2}, Lwz2;->b(Ljava/util/concurrent/Executor;Lji0;)V

    .line 670
    .line 671
    .line 672
    new-instance v3, Ll92;

    .line 673
    .line 674
    invoke-direct {v3, v1, v2}, Ll92;-><init>(Ljava/util/concurrent/Executor;Lhi0;)V

    .line 675
    .line 676
    .line 677
    iget-object v1, v0, Lwz2;->b:Ln7;

    .line 678
    .line 679
    invoke-virtual {v1, v3}, Ln7;->c(Ltr2;)V

    .line 680
    .line 681
    .line 682
    invoke-virtual {v0}, Lwz2;->m()V

    .line 683
    .line 684
    .line 685
    goto :goto_12

    .line 686
    :catch_4
    move-exception v0

    .line 687
    goto :goto_10

    .line 688
    :catch_5
    move-exception v0

    .line 689
    goto :goto_11

    .line 690
    :goto_10
    iget-object v1, v2, Lfz1;->j:Lwz2;

    .line 691
    .line 692
    invoke-virtual {v1, v0}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 693
    .line 694
    .line 695
    goto :goto_12

    .line 696
    :goto_11
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 697
    .line 698
    .line 699
    move-result-object v1

    .line 700
    instance-of v1, v1, Ljava/lang/Exception;

    .line 701
    .line 702
    if-eqz v1, :cond_10

    .line 703
    .line 704
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 705
    .line 706
    .line 707
    move-result-object v0

    .line 708
    check-cast v0, Ljava/lang/Exception;

    .line 709
    .line 710
    iget-object v1, v2, Lfz1;->j:Lwz2;

    .line 711
    .line 712
    invoke-virtual {v1, v0}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 713
    .line 714
    .line 715
    goto :goto_12

    .line 716
    :cond_10
    iget-object v1, v2, Lfz1;->j:Lwz2;

    .line 717
    .line 718
    invoke-virtual {v1, v0}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 719
    .line 720
    .line 721
    :goto_12
    return-void

    .line 722
    :pswitch_c
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 723
    .line 724
    check-cast v0, Ljava/lang/ref/ReferenceQueue;

    .line 725
    .line 726
    :catch_6
    :goto_13
    iget-object v2, v1, Ll2;->k:Ljava/lang/Object;

    .line 727
    .line 728
    check-cast v2, Ljava/util/Set;

    .line 729
    .line 730
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    .line 731
    .line 732
    .line 733
    move-result v2

    .line 734
    if-nez v2, :cond_12

    .line 735
    .line 736
    :try_start_13
    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->remove()Ljava/lang/ref/Reference;

    .line 737
    .line 738
    .line 739
    move-result-object v2

    .line 740
    check-cast v2, Lgz1;

    .line 741
    .line 742
    iget-object v3, v2, Lgz1;->a:Ljava/util/Set;

    .line 743
    .line 744
    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 745
    .line 746
    .line 747
    move-result v3

    .line 748
    if-nez v3, :cond_11

    .line 749
    .line 750
    goto :goto_13

    .line 751
    :cond_11
    invoke-virtual {v2}, Ljava/lang/ref/Reference;->clear()V

    .line 752
    .line 753
    .line 754
    iget-object v2, v2, Lgz1;->b:Lj3;

    .line 755
    .line 756
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_13} :catch_6

    .line 757
    .line 758
    .line 759
    goto :goto_13

    .line 760
    :cond_12
    return-void

    .line 761
    :pswitch_d
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 762
    .line 763
    check-cast v0, Ld71;

    .line 764
    .line 765
    iget-object v1, v1, Ll2;->j:Ljava/lang/Object;

    .line 766
    .line 767
    check-cast v1, Lo71;

    .line 768
    .line 769
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 770
    .line 771
    .line 772
    iget-object v2, v1, Lo71;->j:Lyi;

    .line 773
    .line 774
    iget v5, v2, Lyi;->j:I

    .line 775
    .line 776
    if-nez v5, :cond_18

    .line 777
    .line 778
    iget-object v1, v1, Lo71;->k:Lw71;

    .line 779
    .line 780
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 781
    .line 782
    .line 783
    iget-object v2, v1, Lw71;->k:Lyi;

    .line 784
    .line 785
    iget v5, v2, Lyi;->j:I

    .line 786
    .line 787
    if-nez v5, :cond_17

    .line 788
    .line 789
    iget-object v2, v0, Ld71;->p:Lt61;

    .line 790
    .line 791
    iget-object v1, v1, Lw71;->j:Landroid/os/IBinder;

    .line 792
    .line 793
    if-nez v1, :cond_13

    .line 794
    .line 795
    const/4 v1, 0x0

    .line 796
    goto :goto_14

    .line 797
    :cond_13
    sget v5, La2;->j:I

    .line 798
    .line 799
    const-string v5, "com.google.android.gms.common.internal.IAccountAccessor"

    .line 800
    .line 801
    invoke-interface {v1, v5}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 802
    .line 803
    .line 804
    move-result-object v6

    .line 805
    instance-of v7, v6, Lu20;

    .line 806
    .line 807
    if-eqz v7, :cond_14

    .line 808
    .line 809
    move-object v1, v6

    .line 810
    check-cast v1, Lu20;

    .line 811
    .line 812
    goto :goto_14

    .line 813
    :cond_14
    new-instance v6, Lvw2;

    .line 814
    .line 815
    invoke-direct {v6, v1, v5, v4}, Ll61;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 816
    .line 817
    .line 818
    move-object v1, v6

    .line 819
    :goto_14
    iget-object v4, v0, Ld71;->m:Ljava/util/Set;

    .line 820
    .line 821
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 822
    .line 823
    .line 824
    if-eqz v1, :cond_16

    .line 825
    .line 826
    if-nez v4, :cond_15

    .line 827
    .line 828
    goto :goto_15

    .line 829
    :cond_15
    iput-object v1, v2, Lt61;->k:Lu20;

    .line 830
    .line 831
    iput-object v4, v2, Lt61;->l:Ljava/util/Set;

    .line 832
    .line 833
    iget-boolean v3, v2, Lt61;->m:Z

    .line 834
    .line 835
    if-eqz v3, :cond_19

    .line 836
    .line 837
    iget-object v2, v2, Lt61;->c:Lzz;

    .line 838
    .line 839
    check-cast v2, Ltc;

    .line 840
    .line 841
    invoke-virtual {v2, v1, v4}, Ltc;->g(Lu20;Ljava/util/Set;)V

    .line 842
    .line 843
    .line 844
    goto :goto_16

    .line 845
    :cond_16
    :goto_15
    new-instance v1, Ljava/lang/Exception;

    .line 846
    .line 847
    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    .line 848
    .line 849
    .line 850
    const-string v4, "GoogleApiManager"

    .line 851
    .line 852
    const-string v5, "Received null response from onSignInSuccess"

    .line 853
    .line 854
    invoke-static {v4, v5, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 855
    .line 856
    .line 857
    new-instance v1, Lyi;

    .line 858
    .line 859
    const/4 v4, 0x0

    .line 860
    invoke-direct {v1, v3, v4, v4}, Lyi;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 861
    .line 862
    .line 863
    invoke-virtual {v2, v1}, Lt61;->a(Lyi;)V

    .line 864
    .line 865
    .line 866
    goto :goto_16

    .line 867
    :cond_17
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 868
    .line 869
    .line 870
    move-result-object v1

    .line 871
    new-instance v3, Ljava/lang/Exception;

    .line 872
    .line 873
    invoke-direct {v3}, Ljava/lang/Exception;-><init>()V

    .line 874
    .line 875
    .line 876
    const-string v4, "Sign-in succeeded with resolve account failure: "

    .line 877
    .line 878
    const-string v5, "SignInCoordinator"

    .line 879
    .line 880
    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 881
    .line 882
    .line 883
    move-result-object v1

    .line 884
    invoke-static {v5, v1, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 885
    .line 886
    .line 887
    iget-object v1, v0, Ld71;->p:Lt61;

    .line 888
    .line 889
    invoke-virtual {v1, v2}, Lt61;->a(Lyi;)V

    .line 890
    .line 891
    .line 892
    iget-object v0, v0, Ld71;->o:Lss0;

    .line 893
    .line 894
    invoke-virtual {v0}, Ltc;->b()V

    .line 895
    .line 896
    .line 897
    goto :goto_17

    .line 898
    :cond_18
    iget-object v1, v0, Ld71;->p:Lt61;

    .line 899
    .line 900
    invoke-virtual {v1, v2}, Lt61;->a(Lyi;)V

    .line 901
    .line 902
    .line 903
    :cond_19
    :goto_16
    iget-object v0, v0, Ld71;->o:Lss0;

    .line 904
    .line 905
    invoke-virtual {v0}, Ltc;->b()V

    .line 906
    .line 907
    .line 908
    :goto_17
    return-void

    .line 909
    :pswitch_e
    invoke-direct {v1}, Ll2;->a()V

    .line 910
    .line 911
    .line 912
    return-void

    .line 913
    :pswitch_f
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 914
    .line 915
    check-cast v0, Lyi;

    .line 916
    .line 917
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 918
    .line 919
    check-cast v1, Lt61;

    .line 920
    .line 921
    iget-object v3, v1, Lt61;->n:Lg00;

    .line 922
    .line 923
    iget-object v4, v1, Lt61;->c:Lzz;

    .line 924
    .line 925
    iget-object v3, v3, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 926
    .line 927
    iget-object v5, v1, Lt61;->j:Ln4;

    .line 928
    .line 929
    invoke-virtual {v3, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 930
    .line 931
    .line 932
    move-result-object v3

    .line 933
    check-cast v3, Lr61;

    .line 934
    .line 935
    if-nez v3, :cond_1a

    .line 936
    .line 937
    goto :goto_19

    .line 938
    :cond_1a
    iget v5, v0, Lyi;->j:I

    .line 939
    .line 940
    if-nez v5, :cond_1d

    .line 941
    .line 942
    iput-boolean v2, v1, Lt61;->m:Z

    .line 943
    .line 944
    invoke-virtual {v4}, Ltc;->n()Z

    .line 945
    .line 946
    .line 947
    move-result v0

    .line 948
    if-nez v0, :cond_1c

    .line 949
    .line 950
    :try_start_14
    invoke-virtual {v4}, Ltc;->n()Z

    .line 951
    .line 952
    .line 953
    move-result v0

    .line 954
    if-eqz v0, :cond_1b

    .line 955
    .line 956
    iget-object v0, v4, Lzz;->y:Ljava/util/Set;

    .line 957
    .line 958
    goto :goto_18

    .line 959
    :cond_1b
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 960
    .line 961
    :goto_18
    move-object v1, v4

    .line 962
    check-cast v1, Ltc;

    .line 963
    .line 964
    const/4 v2, 0x0

    .line 965
    invoke-virtual {v1, v2, v0}, Ltc;->g(Lu20;Ljava/util/Set;)V
    :try_end_14
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_14} :catch_7

    .line 966
    .line 967
    .line 968
    goto :goto_19

    .line 969
    :catch_7
    move-exception v0

    .line 970
    const-string v1, "GoogleApiManager"

    .line 971
    .line 972
    const-string v2, "Failed to get service from broker. "

    .line 973
    .line 974
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 975
    .line 976
    .line 977
    const-string v0, "Failed to get service from broker."

    .line 978
    .line 979
    check-cast v4, Ltc;

    .line 980
    .line 981
    invoke-virtual {v4, v0}, Ltc;->c(Ljava/lang/String;)V

    .line 982
    .line 983
    .line 984
    new-instance v0, Lyi;

    .line 985
    .line 986
    const/16 v1, 0xa

    .line 987
    .line 988
    const/4 v2, 0x0

    .line 989
    invoke-direct {v0, v1, v2, v2}, Lyi;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 990
    .line 991
    .line 992
    invoke-virtual {v3, v0, v2}, Lr61;->o(Lyi;Ljava/lang/RuntimeException;)V

    .line 993
    .line 994
    .line 995
    goto :goto_19

    .line 996
    :cond_1c
    iget-boolean v0, v1, Lt61;->m:Z

    .line 997
    .line 998
    if-eqz v0, :cond_1e

    .line 999
    .line 1000
    iget-object v0, v1, Lt61;->k:Lu20;

    .line 1001
    .line 1002
    if-eqz v0, :cond_1e

    .line 1003
    .line 1004
    iget-object v1, v1, Lt61;->l:Ljava/util/Set;

    .line 1005
    .line 1006
    check-cast v4, Ltc;

    .line 1007
    .line 1008
    invoke-virtual {v4, v0, v1}, Ltc;->g(Lu20;Ljava/util/Set;)V

    .line 1009
    .line 1010
    .line 1011
    goto :goto_19

    .line 1012
    :cond_1d
    const/4 v2, 0x0

    .line 1013
    invoke-virtual {v3, v0, v2}, Lr61;->o(Lyi;Ljava/lang/RuntimeException;)V

    .line 1014
    .line 1015
    .line 1016
    :cond_1e
    :goto_19
    return-void

    .line 1017
    :pswitch_10
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1018
    .line 1019
    check-cast v0, Landroid/view/View;

    .line 1020
    .line 1021
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    .line 1022
    .line 1023
    .line 1024
    move-result v2

    .line 1025
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1026
    .line 1027
    check-cast v1, Landroidx/appcompat/widget/ScrollingTabContainerView;

    .line 1028
    .line 1029
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    .line 1030
    .line 1031
    .line 1032
    move-result v3

    .line 1033
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 1034
    .line 1035
    .line 1036
    move-result v0

    .line 1037
    sub-int/2addr v3, v0

    .line 1038
    div-int/2addr v3, v4

    .line 1039
    sub-int/2addr v2, v3

    .line 1040
    const/4 v6, 0x0

    .line 1041
    invoke-virtual {v1, v2, v6}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    .line 1042
    .line 1043
    .line 1044
    const/4 v2, 0x0

    .line 1045
    iput-object v2, v1, Landroidx/appcompat/widget/ScrollingTabContainerView;->c:Ll2;

    .line 1046
    .line 1047
    return-void

    .line 1048
    :pswitch_11
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1049
    .line 1050
    check-cast v0, Lcw;

    .line 1051
    .line 1052
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1053
    .line 1054
    invoke-virtual {v0, v1}, Lcw;->accept(Ljava/lang/Object;)V

    .line 1055
    .line 1056
    .line 1057
    return-void

    .line 1058
    :pswitch_12
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1059
    .line 1060
    check-cast v0, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;

    .line 1061
    .line 1062
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1063
    .line 1064
    check-cast v1, Landroid/app/job/JobParameters;

    .line 1065
    .line 1066
    sget v2, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;->c:I

    .line 1067
    .line 1068
    const/4 v6, 0x0

    .line 1069
    invoke-virtual {v0, v1, v6}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 1070
    .line 1071
    .line 1072
    return-void

    .line 1073
    :pswitch_13
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1074
    .line 1075
    move-object v2, v0

    .line 1076
    check-cast v2, La70;

    .line 1077
    .line 1078
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 1079
    .line 1080
    check-cast v0, Lcm0;

    .line 1081
    .line 1082
    monitor-enter v2

    .line 1083
    :try_start_15
    iget-object v1, v2, La70;->b:Ljava/util/Set;

    .line 1084
    .line 1085
    if-nez v1, :cond_1f

    .line 1086
    .line 1087
    iget-object v1, v2, La70;->a:Ljava/util/Set;

    .line 1088
    .line 1089
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1090
    .line 1091
    .line 1092
    goto :goto_1a

    .line 1093
    :catchall_6
    move-exception v0

    .line 1094
    goto :goto_1b

    .line 1095
    :cond_1f
    iget-object v1, v2, La70;->b:Ljava/util/Set;

    .line 1096
    .line 1097
    invoke-interface {v0}, Lcm0;->get()Ljava/lang/Object;

    .line 1098
    .line 1099
    .line 1100
    move-result-object v0

    .line 1101
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    .line 1102
    .line 1103
    .line 1104
    :goto_1a
    monitor-exit v2

    .line 1105
    return-void

    .line 1106
    :goto_1b
    :try_start_16
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    .line 1107
    throw v0

    .line 1108
    :pswitch_14
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1109
    .line 1110
    move-object v2, v0

    .line 1111
    check-cast v2, Lti0;

    .line 1112
    .line 1113
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 1114
    .line 1115
    check-cast v0, Lcm0;

    .line 1116
    .line 1117
    iget-object v1, v2, Lti0;->b:Lcm0;

    .line 1118
    .line 1119
    sget-object v3, Lli;->c:Lli;

    .line 1120
    .line 1121
    if-ne v1, v3, :cond_20

    .line 1122
    .line 1123
    monitor-enter v2

    .line 1124
    :try_start_17
    iget-object v1, v2, Lti0;->a:Lkw2;

    .line 1125
    .line 1126
    const/4 v4, 0x0

    .line 1127
    iput-object v4, v2, Lti0;->a:Lkw2;

    .line 1128
    .line 1129
    iput-object v0, v2, Lti0;->b:Lcm0;

    .line 1130
    .line 1131
    monitor-exit v2
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    .line 1132
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1133
    .line 1134
    .line 1135
    goto :goto_1c

    .line 1136
    :catchall_7
    move-exception v0

    .line 1137
    :try_start_18
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_7

    .line 1138
    throw v0

    .line 1139
    :cond_20
    const-string v0, "provide() can be called only once."

    .line 1140
    .line 1141
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 1142
    .line 1143
    .line 1144
    :goto_1c
    return-void

    .line 1145
    :pswitch_15
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1146
    .line 1147
    check-cast v0, Ly31;

    .line 1148
    .line 1149
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1150
    .line 1151
    check-cast v1, Landroid/graphics/Typeface;

    .line 1152
    .line 1153
    iget-object v0, v0, Ly31;->j:Ljava/lang/Object;

    .line 1154
    .line 1155
    check-cast v0, Lb6;

    .line 1156
    .line 1157
    invoke-virtual {v0, v1}, Lb6;->e(Landroid/graphics/Typeface;)V

    .line 1158
    .line 1159
    .line 1160
    return-void

    .line 1161
    :pswitch_16
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1162
    .line 1163
    check-cast v0, Landroid/view/InputDevice;

    .line 1164
    .line 1165
    invoke-virtual {v0}, Landroid/view/InputDevice;->getId()I

    .line 1166
    .line 1167
    .line 1168
    move-result v0

    .line 1169
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1170
    .line 1171
    check-cast v1, [B

    .line 1172
    .line 1173
    sget-boolean v2, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 1174
    .line 1175
    invoke-static {}, Lux0;->c()V

    .line 1176
    .line 1177
    .line 1178
    sget-boolean v2, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 1179
    .line 1180
    if-nez v2, :cond_21

    .line 1181
    .line 1182
    goto/16 :goto_1f

    .line 1183
    .line 1184
    :cond_21
    sget-object v2, Lorg/mozilla/gecko/AndroidGamepadManager;->c:Landroid/util/SparseArray;

    .line 1185
    .line 1186
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1187
    .line 1188
    .line 1189
    move-result-object v5

    .line 1190
    check-cast v5, Ljava/util/List;

    .line 1191
    .line 1192
    if-nez v5, :cond_22

    .line 1193
    .line 1194
    invoke-static {v0}, Lorg/mozilla/gecko/AndroidGamepadManager;->e(I)V

    .line 1195
    .line 1196
    .line 1197
    goto :goto_1f

    .line 1198
    :cond_22
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 1199
    .line 1200
    .line 1201
    sget-object v2, Lorg/mozilla/gecko/AndroidGamepadManager;->b:Landroid/util/SparseArray;

    .line 1202
    .line 1203
    new-instance v6, Le4;

    .line 1204
    .line 1205
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 1206
    .line 1207
    .line 1208
    iput-object v1, v6, Le4;->a:[B

    .line 1209
    .line 1210
    invoke-static {v3}, Lqt0;->y(I)[I

    .line 1211
    .line 1212
    .line 1213
    move-result-object v1

    .line 1214
    array-length v1, v1

    .line 1215
    new-array v1, v1, [F

    .line 1216
    .line 1217
    iput-object v1, v6, Le4;->b:[F

    .line 1218
    .line 1219
    new-array v1, v3, [Z

    .line 1220
    .line 1221
    iput-object v1, v6, Le4;->c:[Z

    .line 1222
    .line 1223
    new-array v1, v4, [F

    .line 1224
    .line 1225
    iput-object v1, v6, Le4;->e:[F

    .line 1226
    .line 1227
    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    .line 1228
    .line 1229
    .line 1230
    move-result-object v1

    .line 1231
    if-eqz v1, :cond_25

    .line 1232
    .line 1233
    const/16 v3, 0x11

    .line 1234
    .line 1235
    invoke-virtual {v1, v3}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    .line 1236
    .line 1237
    .line 1238
    move-result-object v4

    .line 1239
    if-eqz v4, :cond_23

    .line 1240
    .line 1241
    const/16 v4, 0x12

    .line 1242
    .line 1243
    invoke-virtual {v1, v4}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    .line 1244
    .line 1245
    .line 1246
    move-result-object v7

    .line 1247
    if-eqz v7, :cond_23

    .line 1248
    .line 1249
    filled-new-array {v3, v4}, [I

    .line 1250
    .line 1251
    .line 1252
    move-result-object v1

    .line 1253
    iput-object v1, v6, Le4;->d:[I

    .line 1254
    .line 1255
    goto :goto_1d

    .line 1256
    :cond_23
    const/16 v3, 0x17

    .line 1257
    .line 1258
    invoke-virtual {v1, v3}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    .line 1259
    .line 1260
    .line 1261
    move-result-object v4

    .line 1262
    if-eqz v4, :cond_24

    .line 1263
    .line 1264
    const/16 v4, 0x16

    .line 1265
    .line 1266
    invoke-virtual {v1, v4}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    .line 1267
    .line 1268
    .line 1269
    move-result-object v1

    .line 1270
    if-eqz v1, :cond_24

    .line 1271
    .line 1272
    filled-new-array {v3, v4}, [I

    .line 1273
    .line 1274
    .line 1275
    move-result-object v1

    .line 1276
    iput-object v1, v6, Le4;->d:[I

    .line 1277
    .line 1278
    goto :goto_1d

    .line 1279
    :cond_24
    const/4 v4, 0x0

    .line 1280
    iput-object v4, v6, Le4;->d:[I

    .line 1281
    .line 1282
    :cond_25
    :goto_1d
    invoke-virtual {v2, v0, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1283
    .line 1284
    .line 1285
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1286
    .line 1287
    .line 1288
    move-result-object v0

    .line 1289
    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1290
    .line 1291
    .line 1292
    move-result v1

    .line 1293
    if-eqz v1, :cond_26

    .line 1294
    .line 1295
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1296
    .line 1297
    .line 1298
    move-result-object v1

    .line 1299
    check-cast v1, Landroid/view/KeyEvent;

    .line 1300
    .line 1301
    invoke-static {v1}, Lorg/mozilla/gecko/AndroidGamepadManager;->c(Landroid/view/KeyEvent;)Z

    .line 1302
    .line 1303
    .line 1304
    goto :goto_1e

    .line 1305
    :cond_26
    :goto_1f
    return-void

    .line 1306
    :pswitch_17
    iget-object v0, v1, Ll2;->k:Ljava/lang/Object;

    .line 1307
    .line 1308
    iget-object v1, v1, Ll2;->j:Ljava/lang/Object;

    .line 1309
    .line 1310
    :try_start_19
    sget-object v2, Lz2;->d:Ljava/lang/reflect/Method;

    .line 1311
    .line 1312
    if-eqz v2, :cond_27

    .line 1313
    .line 1314
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 1315
    .line 1316
    const-string v4, "AppCompat recreation"

    .line 1317
    .line 1318
    filled-new-array {v0, v3, v4}, [Ljava/lang/Object;

    .line 1319
    .line 1320
    .line 1321
    move-result-object v0

    .line 1322
    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1323
    .line 1324
    .line 1325
    goto :goto_20

    .line 1326
    :cond_27
    sget-object v2, Lz2;->e:Ljava/lang/reflect/Method;

    .line 1327
    .line 1328
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 1329
    .line 1330
    filled-new-array {v0, v3}, [Ljava/lang/Object;

    .line 1331
    .line 1332
    .line 1333
    move-result-object v0

    .line 1334
    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_19} :catch_8
    .catchall {:try_start_19 .. :try_end_19} :catchall_8

    .line 1335
    .line 1336
    .line 1337
    goto :goto_20

    .line 1338
    :catchall_8
    move-exception v0

    .line 1339
    const-string v1, "ActivityRecreator"

    .line 1340
    .line 1341
    const-string v2, "Exception while invoking performStopActivity"

    .line 1342
    .line 1343
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1344
    .line 1345
    .line 1346
    goto :goto_20

    .line 1347
    :catch_8
    move-exception v0

    .line 1348
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1349
    .line 1350
    .line 1351
    move-result-object v1

    .line 1352
    const-class v2, Ljava/lang/RuntimeException;

    .line 1353
    .line 1354
    if-ne v1, v2, :cond_29

    .line 1355
    .line 1356
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1357
    .line 1358
    .line 1359
    move-result-object v1

    .line 1360
    if-eqz v1, :cond_29

    .line 1361
    .line 1362
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v1

    .line 1366
    const-string v2, "Unable to stop"

    .line 1367
    .line 1368
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 1369
    .line 1370
    .line 1371
    move-result v1

    .line 1372
    if-nez v1, :cond_28

    .line 1373
    .line 1374
    goto :goto_20

    .line 1375
    :cond_28
    throw v0

    .line 1376
    :cond_29
    :goto_20
    return-void

    .line 1377
    :pswitch_18
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1378
    .line 1379
    check-cast v0, Landroid/app/Application;

    .line 1380
    .line 1381
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1382
    .line 1383
    check-cast v1, Ly2;

    .line 1384
    .line 1385
    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 1386
    .line 1387
    .line 1388
    return-void

    .line 1389
    :pswitch_19
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1390
    .line 1391
    check-cast v0, Ly2;

    .line 1392
    .line 1393
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1394
    .line 1395
    iput-object v1, v0, Ly2;->c:Ljava/lang/Object;

    .line 1396
    .line 1397
    return-void

    .line 1398
    :pswitch_1a
    iget-object v0, v1, Ll2;->j:Ljava/lang/Object;

    .line 1399
    .line 1400
    check-cast v0, Lj2;

    .line 1401
    .line 1402
    iget-object v1, v1, Ll2;->k:Ljava/lang/Object;

    .line 1403
    .line 1404
    check-cast v1, Landroidx/appcompat/widget/a;

    .line 1405
    .line 1406
    iget-object v2, v1, Lwc;->k:Lhe0;

    .line 1407
    .line 1408
    if-eqz v2, :cond_2a

    .line 1409
    .line 1410
    iget-object v3, v2, Lhe0;->e:Lfe0;

    .line 1411
    .line 1412
    if-eqz v3, :cond_2a

    .line 1413
    .line 1414
    invoke-interface {v3, v2}, Lfe0;->i(Lhe0;)V

    .line 1415
    .line 1416
    .line 1417
    :cond_2a
    iget-object v2, v1, Lwc;->p:Lze0;

    .line 1418
    .line 1419
    check-cast v2, Landroid/view/View;

    .line 1420
    .line 1421
    if-eqz v2, :cond_2c

    .line 1422
    .line 1423
    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 1424
    .line 1425
    .line 1426
    move-result-object v2

    .line 1427
    if-eqz v2, :cond_2c

    .line 1428
    .line 1429
    invoke-virtual {v0}, Lse0;->b()Z

    .line 1430
    .line 1431
    .line 1432
    move-result v2

    .line 1433
    if-eqz v2, :cond_2b

    .line 1434
    .line 1435
    goto :goto_22

    .line 1436
    :cond_2b
    iget-object v2, v0, Lse0;->e:Landroid/view/View;

    .line 1437
    .line 1438
    if-nez v2, :cond_2d

    .line 1439
    .line 1440
    :cond_2c
    :goto_21
    const/4 v2, 0x0

    .line 1441
    goto :goto_23

    .line 1442
    :cond_2d
    const/4 v6, 0x0

    .line 1443
    invoke-virtual {v0, v6, v6, v6, v6}, Lse0;->d(IIZZ)V

    .line 1444
    .line 1445
    .line 1446
    :goto_22
    iput-object v0, v1, Landroidx/appcompat/widget/a;->A:Lj2;

    .line 1447
    .line 1448
    goto :goto_21

    .line 1449
    :goto_23
    iput-object v2, v1, Landroidx/appcompat/widget/a;->C:Ll2;

    .line 1450
    .line 1451
    return-void

    .line 1452
    nop

    .line 1453
    :pswitch_data_0
    .packed-switch 0x0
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

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    iget v0, p0, Ll2;->c:I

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
    iget-object v0, p0, Ll2;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Ljava/lang/Runnable;

    .line 14
    .line 15
    const-string v1, "}"

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    add-int/lit8 v0, v0, 0x22

    .line 30
    .line 31
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 32
    .line 33
    .line 34
    const-string v0, "SequentialExecutorWorker{running="

    .line 35
    .line 36
    invoke-static {v2, v0, p0, v1}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    goto :goto_1

    .line 41
    :cond_0
    iget-object p0, p0, Ll2;->k:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast p0, Ll23;

    .line 44
    .line 45
    iget p0, p0, Ll23;->m:I

    .line 46
    .line 47
    const/4 v0, 0x1

    .line 48
    if-eq p0, v0, :cond_4

    .line 49
    .line 50
    const/4 v0, 0x2

    .line 51
    if-eq p0, v0, :cond_3

    .line 52
    .line 53
    const/4 v0, 0x3

    .line 54
    if-eq p0, v0, :cond_2

    .line 55
    .line 56
    const/4 v0, 0x4

    .line 57
    if-eq p0, v0, :cond_1

    .line 58
    .line 59
    const-string p0, "null"

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    const-string p0, "RUNNING"

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_2
    const-string p0, "QUEUED"

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_3
    const-string p0, "QUEUING"

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_4
    const-string p0, "IDLE"

    .line 72
    .line 73
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    new-instance v2, Ljava/lang/StringBuilder;

    .line 78
    .line 79
    add-int/lit8 v0, v0, 0x20

    .line 80
    .line 81
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 82
    .line 83
    .line 84
    const-string v0, "SequentialExecutorWorker{state="

    .line 85
    .line 86
    invoke-static {v2, v0, p0, v1}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    :goto_1
    return-object p0

    .line 91
    :pswitch_data_0
    .packed-switch 0x1b
        :pswitch_0
    .end packed-switch
.end method
