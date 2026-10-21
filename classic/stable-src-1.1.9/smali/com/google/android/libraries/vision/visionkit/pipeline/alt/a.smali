.class public abstract Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lp3;

.field public final b:La81;

.field public c:J

.field public final d:J

.field public final e:J

.field public final f:J

.field public final g:J

.field public final h:Lxm1;


# direct methods
.method public constructor <init>(Lke1;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    sget-object v1, Lxm1;->b:Lxm1;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    goto :goto_1

    .line 8
    :cond_0
    const-class v1, Lxm1;

    .line 9
    .line 10
    monitor-enter v1

    .line 11
    :try_start_0
    sget-object v2, Lxm1;->b:Lxm1;

    .line 12
    .line 13
    if-eqz v2, :cond_1

    .line 14
    .line 15
    monitor-exit v1

    .line 16
    :goto_0
    move-object v1, v2

    .line 17
    goto :goto_1

    .line 18
    :catchall_0
    move-exception v0

    .line 19
    goto/16 :goto_4

    .line 20
    .line 21
    :cond_1
    sget-object v2, Leo1;->c:Leo1;

    .line 22
    .line 23
    invoke-static {}, Lcn1;->g()Lxm1;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    sput-object v2, Lxm1;->b:Lxm1;

    .line 28
    .line 29
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    goto :goto_0

    .line 31
    :goto_1
    if-nez v1, :cond_2

    .line 32
    .line 33
    sget-object v1, Leo1;->c:Leo1;

    .line 34
    .line 35
    sget-object v1, Lxm1;->c:Lxm1;

    .line 36
    .line 37
    :cond_2
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    invoke-virtual/range {p1 .. p1}, Lke1;->t()Z

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    if-eqz v2, :cond_3

    .line 45
    .line 46
    new-instance v2, Luf0;

    .line 47
    .line 48
    const/16 v3, 0xe

    .line 49
    .line 50
    invoke-direct {v2, v3}, Luf0;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iput-object v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 54
    .line 55
    goto :goto_2

    .line 56
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lke1;->s()Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_4

    .line 61
    .line 62
    new-instance v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;

    .line 63
    .line 64
    invoke-direct {v2, v0, v0, v0, v1}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;-><init>(Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;Lxm1;)V

    .line 65
    .line 66
    .line 67
    iput-object v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_4
    new-instance v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;

    .line 71
    .line 72
    invoke-direct {v2, v0, v0, v0, v1}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/NativePipelineImpl;-><init>(Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;Lxm1;)V

    .line 73
    .line 74
    .line 75
    const-string v3, "mlkit_google_ocr_pipeline"

    .line 76
    .line 77
    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    iput-object v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 81
    .line 82
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lke1;->u()Z

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    if-eqz v2, :cond_5

    .line 87
    .line 88
    new-instance v2, Lp3;

    .line 89
    .line 90
    invoke-virtual/range {p1 .. p1}, Lke1;->o()I

    .line 91
    .line 92
    .line 93
    move-result v3

    .line 94
    invoke-direct {v2, v3}, Lp3;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput-object v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->a:Lp3;

    .line 98
    .line 99
    goto :goto_3

    .line 100
    :cond_5
    new-instance v2, Lp3;

    .line 101
    .line 102
    const/16 v3, 0xa

    .line 103
    .line 104
    invoke-direct {v2, v3}, Lp3;-><init>(I)V

    .line 105
    .line 106
    .line 107
    iput-object v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->a:Lp3;

    .line 108
    .line 109
    :goto_3
    iput-object v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->h:Lxm1;

    .line 110
    .line 111
    iget-object v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 112
    .line 113
    invoke-interface {v1}, La81;->initializeFrameManager()J

    .line 114
    .line 115
    .line 116
    move-result-wide v1

    .line 117
    iput-wide v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->d:J

    .line 118
    .line 119
    iget-object v3, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 120
    .line 121
    invoke-interface {v3, v1, v2}, La81;->initializeFrameBufferReleaseCallback(J)J

    .line 122
    .line 123
    .line 124
    move-result-wide v6

    .line 125
    iput-wide v6, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->e:J

    .line 126
    .line 127
    iget-object v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 128
    .line 129
    invoke-interface {v1}, La81;->initializeResultsCallback()J

    .line 130
    .line 131
    .line 132
    move-result-wide v8

    .line 133
    iput-wide v8, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->f:J

    .line 134
    .line 135
    iget-object v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 136
    .line 137
    invoke-interface {v1}, La81;->initializeIsolationCallback()J

    .line 138
    .line 139
    .line 140
    move-result-wide v10

    .line 141
    iput-wide v10, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->g:J

    .line 142
    .line 143
    iget-object v4, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 144
    .line 145
    invoke-virtual/range {p1 .. p1}, Llm1;->b()[B

    .line 146
    .line 147
    .line 148
    move-result-object v5

    .line 149
    const-wide/16 v12, 0x0

    .line 150
    .line 151
    const-wide/16 v14, 0x0

    .line 152
    .line 153
    invoke-interface/range {v4 .. v15}, La81;->initialize([BJJJJJ)J

    .line 154
    .line 155
    .line 156
    move-result-wide v1

    .line 157
    iput-wide v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 158
    .line 159
    return-void

    .line 160
    :goto_4
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 161
    throw v0
.end method


# virtual methods
.method public final a(Lud1;)Lri1;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-wide v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 6
    .line 7
    const-wide/16 v4, 0x0

    .line 8
    .line 9
    cmp-long v2, v2, v4

    .line 10
    .line 11
    if-eqz v2, :cond_3

    .line 12
    .line 13
    iget-object v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->a:Lp3;

    .line 14
    .line 15
    iget-wide v3, v1, Lud1;->b:J

    .line 16
    .line 17
    const-string v5, "Buffer is full. Drop frame "

    .line 18
    .line 19
    monitor-enter v2

    .line 20
    :try_start_0
    iget-object v6, v2, Lp3;->k:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v6, Ljava/util/HashMap;

    .line 23
    .line 24
    invoke-virtual {v6}, Ljava/util/HashMap;->size()I

    .line 25
    .line 26
    .line 27
    move-result v6

    .line 28
    iget v7, v2, Lp3;->j:I

    .line 29
    .line 30
    if-ne v6, v7, :cond_1

    .line 31
    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const-string v1, "VisionKit"

    .line 45
    .line 46
    const/4 v3, 0x5

    .line 47
    invoke-static {v1, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    if-eqz v1, :cond_0

    .line 52
    .line 53
    const-string v1, "VisionKit"

    .line 54
    .line 55
    invoke-static {v2, v0}, Lze2;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    .line 61
    .line 62
    :cond_0
    monitor-exit v2

    .line 63
    goto :goto_0

    .line 64
    :catchall_0
    move-exception v0

    .line 65
    goto :goto_1

    .line 66
    :cond_1
    :try_start_1
    iget-object v5, v2, Lp3;->k:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v5, Ljava/util/HashMap;

    .line 69
    .line 70
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    invoke-virtual {v5, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    .line 76
    .line 77
    monitor-exit v2

    .line 78
    iget-object v6, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 79
    .line 80
    iget-wide v7, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 81
    .line 82
    iget-wide v9, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->d:J

    .line 83
    .line 84
    iget-wide v11, v1, Lud1;->b:J

    .line 85
    .line 86
    iget-object v13, v1, Lud1;->a:[B

    .line 87
    .line 88
    iget-object v2, v1, Lud1;->c:Lwe1;

    .line 89
    .line 90
    iget v14, v2, Lwe1;->a:I

    .line 91
    .line 92
    iget v15, v2, Lwe1;->b:I

    .line 93
    .line 94
    iget v1, v1, Lud1;->d:I

    .line 95
    .line 96
    add-int/lit8 v17, v1, -0x1

    .line 97
    .line 98
    const/16 v16, 0x1

    .line 99
    .line 100
    invoke-interface/range {v6 .. v17}, La81;->process(JJJ[BIIII)[B

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    if-nez v1, :cond_2

    .line 105
    .line 106
    :goto_0
    sget-object v0, Lpi1;->c:Lpi1;

    .line 107
    .line 108
    return-object v0

    .line 109
    :cond_2
    :try_start_2
    iget-object v0, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->h:Lxm1;

    .line 110
    .line 111
    invoke-static {v1, v0}, Lcf1;->p([BLxm1;)Lcf1;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-static {v0}, Lri1;->d(Ljava/lang/Object;)Lsi1;

    .line 116
    .line 117
    .line 118
    move-result-object v0
    :try_end_2
    .catch Lsn1; {:try_start_2 .. :try_end_2} :catch_0

    .line 119
    return-object v0

    .line 120
    :catch_0
    move-exception v0

    .line 121
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 122
    .line 123
    const-string v2, "Could not parse results"

    .line 124
    .line 125
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 126
    .line 127
    .line 128
    throw v1

    .line 129
    :goto_1
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 130
    throw v0

    .line 131
    :cond_3
    const-string v0, "Pipeline has been closed or was not initialized"

    .line 132
    .line 133
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    const/4 v0, 0x0

    .line 137
    return-object v0
.end method

.method public final b(JLandroid/graphics/Bitmap;I)Lri1;
    .locals 13

    .line 1
    iget-wide v0, p0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 2
    .line 3
    const-wide/16 v2, 0x0

    .line 4
    .line 5
    cmp-long v0, v0, v2

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_2

    .line 9
    .line 10
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 15
    .line 16
    if-ne v0, v2, :cond_1

    .line 17
    .line 18
    iget-wide v4, p0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 19
    .line 20
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    .line 21
    .line 22
    .line 23
    move-result v9

    .line 24
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    .line 25
    .line 26
    .line 27
    move-result v10

    .line 28
    add-int/lit8 v12, p4, -0x1

    .line 29
    .line 30
    iget-object v3, p0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 31
    .line 32
    const/4 v11, 0x0

    .line 33
    move-wide v6, p1

    .line 34
    move-object/from16 v8, p3

    .line 35
    .line 36
    invoke-interface/range {v3 .. v12}, La81;->processBitmap(JJLandroid/graphics/Bitmap;IIII)[B

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    if-nez v0, :cond_0

    .line 41
    .line 42
    sget-object p0, Lpi1;->c:Lpi1;

    .line 43
    .line 44
    return-object p0

    .line 45
    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->h:Lxm1;

    .line 46
    .line 47
    invoke-static {v0, p0}, Lcf1;->p([BLxm1;)Lcf1;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-static {p0}, Lri1;->d(Ljava/lang/Object;)Lsi1;

    .line 52
    .line 53
    .line 54
    move-result-object p0
    :try_end_0
    .catch Lsn1; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    return-object p0

    .line 56
    :catch_0
    move-exception v0

    .line 57
    move-object p0, v0

    .line 58
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 59
    .line 60
    const-string v1, "Could not parse results"

    .line 61
    .line 62
    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    .line 64
    .line 65
    throw v0

    .line 66
    :cond_1
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    const-string v0, "Unsupported bitmap config "

    .line 75
    .line 76
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    return-object v1

    .line 84
    :cond_2
    const-string p0, "Pipeline has been closed or was not initialized"

    .line 85
    .line 86
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    return-object v1
.end method

.method public final c(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)Lri1;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-wide v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 4
    .line 5
    const-wide/16 v3, 0x0

    .line 6
    .line 7
    cmp-long v1, v1, v3

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_2

    .line 11
    .line 12
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    invoke-virtual/range {p4 .. p4}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-virtual/range {p5 .. p5}, Ljava/nio/ByteBuffer;->isDirect()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_1

    .line 29
    .line 30
    iget-wide v4, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 31
    .line 32
    add-int/lit8 v16, p11, -0x1

    .line 33
    .line 34
    iget-object v3, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 35
    .line 36
    move-wide/from16 v6, p1

    .line 37
    .line 38
    move-object/from16 v8, p3

    .line 39
    .line 40
    move-object/from16 v9, p4

    .line 41
    .line 42
    move-object/from16 v10, p5

    .line 43
    .line 44
    move/from16 v11, p6

    .line 45
    .line 46
    move/from16 v12, p7

    .line 47
    .line 48
    move/from16 v13, p8

    .line 49
    .line 50
    move/from16 v14, p9

    .line 51
    .line 52
    move/from16 v15, p10

    .line 53
    .line 54
    invoke-interface/range {v3 .. v16}, La81;->processYuvFrame(JJLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)[B

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    if-nez v1, :cond_0

    .line 59
    .line 60
    sget-object v0, Lpi1;->c:Lpi1;

    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_0
    :try_start_0
    iget-object v0, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->h:Lxm1;

    .line 64
    .line 65
    invoke-static {v1, v0}, Lcf1;->p([BLxm1;)Lcf1;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-static {v0}, Lri1;->d(Ljava/lang/Object;)Lsi1;

    .line 70
    .line 71
    .line 72
    move-result-object v0
    :try_end_0
    .catch Lsn1; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    return-object v0

    .line 74
    :catch_0
    move-exception v0

    .line 75
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 76
    .line 77
    const-string v2, "Could not parse results"

    .line 78
    .line 79
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 80
    .line 81
    .line 82
    throw v1

    .line 83
    :cond_1
    const-string v0, "Byte buffers are not direct."

    .line 84
    .line 85
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    return-object v2

    .line 89
    :cond_2
    const-string v0, "Pipeline has been closed or was not initialized"

    .line 90
    .line 91
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    return-object v2
.end method
