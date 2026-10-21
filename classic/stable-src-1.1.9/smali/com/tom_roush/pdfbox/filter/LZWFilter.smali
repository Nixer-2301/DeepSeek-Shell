.class public Lcom/tom_roush/pdfbox/filter/LZWFilter;
.super Lcom/tom_roush/pdfbox/filter/Filter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static e(II)I
    .locals 1

    .line 1
    rsub-int v0, p1, 0x800

    .line 2
    .line 3
    if-lt p0, v0, :cond_0

    .line 4
    .line 5
    const/16 p0, 0xc

    .line 6
    .line 7
    return p0

    .line 8
    :cond_0
    rsub-int v0, p1, 0x400

    .line 9
    .line 10
    if-lt p0, v0, :cond_1

    .line 11
    .line 12
    const/16 p0, 0xb

    .line 13
    .line 14
    return p0

    .line 15
    :cond_1
    rsub-int p1, p1, 0x200

    .line 16
    .line 17
    if-lt p0, p1, :cond_2

    .line 18
    .line 19
    const/16 p0, 0xa

    .line 20
    .line 21
    return p0

    .line 22
    :cond_2
    const/16 p0, 0x9

    .line 23
    .line 24
    return p0
.end method

.method public static f(Ljava/util/ArrayList;JLbe0;)V
    .locals 5

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    const-string v1, " near offset "

    .line 6
    .line 7
    if-ltz v0, :cond_1

    .line 8
    .line 9
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    int-to-long v2, v0

    .line 14
    cmp-long v0, p1, v2

    .line 15
    .line 16
    if-gez v0, :cond_0

    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 20
    .line 21
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    invoke-virtual {p3}, Lf40;->a()V

    .line 26
    .line 27
    .line 28
    iget-wide v2, p3, Lf40;->j:J

    .line 29
    .line 30
    new-instance p3, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-string v4, "array index overflow: "

    .line 33
    .line 34
    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string p1, " >= "

    .line 41
    .line 42
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    throw v0

    .line 62
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 63
    .line 64
    invoke-virtual {p3}, Lf40;->a()V

    .line 65
    .line 66
    .line 67
    iget-wide v2, p3, Lf40;->j:J

    .line 68
    .line 69
    new-instance p3, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string v0, "negative array index: "

    .line 72
    .line 73
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    throw p0
.end method

.method public static g()Ljava/util/ArrayList;
    .locals 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    const/16 v1, 0x1000

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    move v2, v1

    .line 10
    :goto_0
    const/16 v3, 0x100

    .line 11
    .line 12
    if-ge v2, v3, :cond_0

    .line 13
    .line 14
    and-int/lit16 v3, v2, 0xff

    .line 15
    .line 16
    int-to-byte v3, v3

    .line 17
    const/4 v4, 0x1

    .line 18
    new-array v4, v4, [B

    .line 19
    .line 20
    aput-byte v3, v4, v1

    .line 21
    .line 22
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    add-int/lit8 v2, v2, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 v1, 0x0

    .line 29
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    return-object v0
.end method


# virtual methods
.method public final a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 11

    .line 1
    invoke-static {p3, p4}, Lcom/tom_roush/pdfbox/filter/Filter;->d(Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    sget-object p4, Lcom/tom_roush/pdfbox/cos/COSName;->s1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-virtual {p0, p4, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 10
    .line 11
    .line 12
    move-result p4

    .line 13
    if-eqz p4, :cond_0

    .line 14
    .line 15
    if-eq p4, v1, :cond_0

    .line 16
    .line 17
    move p4, v1

    .line 18
    :cond_0
    invoke-static {p2, p0}, Lcom/tom_roush/pdfbox/filter/Predictor;->a(Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)Ljava/io/OutputStream;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    new-instance p2, Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 25
    .line 26
    .line 27
    new-instance v0, Lbe0;

    .line 28
    .line 29
    invoke-direct {v0, p1}, Lbe0;-><init>(Ljava/io/InputStream;)V

    .line 30
    .line 31
    .line 32
    const/16 p1, 0x9

    .line 33
    .line 34
    const-wide/16 v2, -0x1

    .line 35
    .line 36
    :goto_0
    move v4, p1

    .line 37
    move-wide v5, v2

    .line 38
    :goto_1
    :try_start_0
    invoke-virtual {v0, v4}, Lf40;->c(I)J

    .line 39
    .line 40
    .line 41
    move-result-wide v7

    .line 42
    const-wide/16 v9, 0x101

    .line 43
    .line 44
    cmp-long v4, v7, v9

    .line 45
    .line 46
    if-eqz v4, :cond_4

    .line 47
    .line 48
    const-wide/16 v9, 0x100

    .line 49
    .line 50
    cmp-long v4, v7, v9

    .line 51
    .line 52
    if-nez v4, :cond_1

    .line 53
    .line 54
    invoke-static {}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->g()Ljava/util/ArrayList;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    goto :goto_0

    .line 59
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    int-to-long v9, v4

    .line 64
    cmp-long v4, v7, v9

    .line 65
    .line 66
    const/4 v9, 0x0

    .line 67
    if-gez v4, :cond_2

    .line 68
    .line 69
    long-to-int v4, v7

    .line 70
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v4

    .line 74
    check-cast v4, [B

    .line 75
    .line 76
    aget-byte v9, v4, v9

    .line 77
    .line 78
    invoke-virtual {p0, v4}, Ljava/io/OutputStream;->write([B)V

    .line 79
    .line 80
    .line 81
    cmp-long v4, v5, v2

    .line 82
    .line 83
    if-eqz v4, :cond_3

    .line 84
    .line 85
    invoke-static {p2, v5, v6, v0}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->f(Ljava/util/ArrayList;JLbe0;)V

    .line 86
    .line 87
    .line 88
    long-to-int v4, v5

    .line 89
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    check-cast v4, [B

    .line 94
    .line 95
    array-length v5, v4

    .line 96
    add-int/2addr v5, v1

    .line 97
    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 98
    .line 99
    .line 100
    move-result-object v5

    .line 101
    array-length v4, v4

    .line 102
    aput-byte v9, v5, v4

    .line 103
    .line 104
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    goto :goto_2

    .line 108
    :cond_2
    invoke-static {p2, v5, v6, v0}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->f(Ljava/util/ArrayList;JLbe0;)V

    .line 109
    .line 110
    .line 111
    long-to-int v4, v5

    .line 112
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v4

    .line 116
    check-cast v4, [B

    .line 117
    .line 118
    array-length v5, v4

    .line 119
    add-int/2addr v5, v1

    .line 120
    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    array-length v6, v4

    .line 125
    aget-byte v4, v4, v9

    .line 126
    .line 127
    aput-byte v4, v5, v6

    .line 128
    .line 129
    invoke-virtual {p0, v5}, Ljava/io/OutputStream;->write([B)V

    .line 130
    .line 131
    .line 132
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    :cond_3
    :goto_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 136
    .line 137
    .line 138
    move-result v4

    .line 139
    invoke-static {v4, p4}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->e(II)I

    .line 140
    .line 141
    .line 142
    move-result v4
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    move-wide v5, v7

    .line 144
    goto :goto_1

    .line 145
    :catch_0
    const-string p1, "PdfBox-Android"

    .line 146
    .line 147
    const-string p2, "Premature EOF in LZW stream, EOD code missing"

    .line 148
    .line 149
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    .line 151
    .line 152
    :cond_4
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 153
    .line 154
    .line 155
    new-instance p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 156
    .line 157
    invoke-direct {p0, p3}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 158
    .line 159
    .line 160
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 15

    .line 1
    invoke-static {}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->g()Ljava/util/ArrayList;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lce0;

    .line 6
    .line 7
    move-object/from16 v2, p2

    .line 8
    .line 9
    invoke-direct {v1, v2}, Lce0;-><init>(Ljava/io/OutputStream;)V

    .line 10
    .line 11
    .line 12
    const/16 v2, 0x9

    .line 13
    .line 14
    const-wide/16 v3, 0x100

    .line 15
    .line 16
    invoke-virtual {v1, v2, v3, v4}, Lce0;->f(IJ)V

    .line 17
    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    const/4 v5, -0x1

    .line 21
    move v6, v5

    .line 22
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;->read()I

    .line 23
    .line 24
    .line 25
    move-result v7

    .line 26
    const/4 v10, 0x1

    .line 27
    if-eq v7, v5, :cond_8

    .line 28
    .line 29
    int-to-byte v7, v7

    .line 30
    const/4 v11, 0x0

    .line 31
    if-nez v2, :cond_0

    .line 32
    .line 33
    new-array v2, v10, [B

    .line 34
    .line 35
    aput-byte v7, v2, v11

    .line 36
    .line 37
    :goto_1
    and-int/lit16 v6, v7, 0xff

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    array-length v12, v2

    .line 41
    add-int/2addr v12, v10

    .line 42
    invoke-static {v2, v12}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    array-length v12, v2

    .line 47
    sub-int/2addr v12, v10

    .line 48
    aput-byte v7, v2, v12

    .line 49
    .line 50
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 51
    .line 52
    .line 53
    move-result v12

    .line 54
    sub-int/2addr v12, v10

    .line 55
    move v13, v5

    .line 56
    move v14, v11

    .line 57
    :goto_2
    if-ltz v12, :cond_5

    .line 58
    .line 59
    const-wide/16 p2, 0x101

    .line 60
    .line 61
    int-to-long v8, v12

    .line 62
    cmp-long v8, v8, p2

    .line 63
    .line 64
    if-gtz v8, :cond_2

    .line 65
    .line 66
    if-eq v13, v5, :cond_1

    .line 67
    .line 68
    goto :goto_3

    .line 69
    :cond_1
    array-length v8, v2

    .line 70
    if-le v8, v10, :cond_2

    .line 71
    .line 72
    move v13, v5

    .line 73
    goto :goto_3

    .line 74
    :cond_2
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v8

    .line 78
    check-cast v8, [B

    .line 79
    .line 80
    if-ne v13, v5, :cond_3

    .line 81
    .line 82
    array-length v9, v8

    .line 83
    if-le v9, v14, :cond_4

    .line 84
    .line 85
    :cond_3
    invoke-static {v8, v2}, Ljava/util/Arrays;->equals([B[B)Z

    .line 86
    .line 87
    .line 88
    move-result v9

    .line 89
    if-eqz v9, :cond_4

    .line 90
    .line 91
    array-length v14, v8

    .line 92
    move v13, v12

    .line 93
    :cond_4
    add-int/lit8 v12, v12, -0x1

    .line 94
    .line 95
    goto :goto_2

    .line 96
    :cond_5
    :goto_3
    if-ne v13, v5, :cond_7

    .line 97
    .line 98
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 99
    .line 100
    .line 101
    move-result v8

    .line 102
    sub-int/2addr v8, v10

    .line 103
    invoke-static {v8, v10}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->e(II)I

    .line 104
    .line 105
    .line 106
    move-result v8

    .line 107
    int-to-long v12, v6

    .line 108
    invoke-virtual {v1, v8, v12, v13}, Lce0;->f(IJ)V

    .line 109
    .line 110
    .line 111
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    const/16 v6, 0x1000

    .line 119
    .line 120
    if-ne v2, v6, :cond_6

    .line 121
    .line 122
    invoke-virtual {v1, v8, v3, v4}, Lce0;->f(IJ)V

    .line 123
    .line 124
    .line 125
    invoke-static {}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->g()Ljava/util/ArrayList;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    :cond_6
    new-array v2, v10, [B

    .line 130
    .line 131
    aput-byte v7, v2, v11

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_7
    move v6, v13

    .line 135
    goto :goto_0

    .line 136
    :cond_8
    const-wide/16 p2, 0x101

    .line 137
    .line 138
    if-eq v6, v5, :cond_9

    .line 139
    .line 140
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    sub-int/2addr v2, v10

    .line 145
    invoke-static {v2, v10}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->e(II)I

    .line 146
    .line 147
    .line 148
    move-result v2

    .line 149
    int-to-long v3, v6

    .line 150
    invoke-virtual {v1, v2, v3, v4}, Lce0;->f(IJ)V

    .line 151
    .line 152
    .line 153
    :cond_9
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 154
    .line 155
    .line 156
    move-result v0

    .line 157
    invoke-static {v0, v10}, Lcom/tom_roush/pdfbox/filter/LZWFilter;->e(II)I

    .line 158
    .line 159
    .line 160
    move-result v0

    .line 161
    move-wide/from16 v2, p2

    .line 162
    .line 163
    invoke-virtual {v1, v0, v2, v3}, Lce0;->f(IJ)V

    .line 164
    .line 165
    .line 166
    const-wide/16 v2, 0x0

    .line 167
    .line 168
    const/4 v0, 0x7

    .line 169
    invoke-virtual {v1, v0, v2, v3}, Lce0;->f(IJ)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v1}, Lf40;->a()V

    .line 173
    .line 174
    .line 175
    iget-wide v2, v1, Lf40;->j:J

    .line 176
    .line 177
    invoke-virtual {v1, v2, v3}, Lce0;->b(J)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v1}, Lce0;->close()V

    .line 181
    .line 182
    .line 183
    return-void
.end method
