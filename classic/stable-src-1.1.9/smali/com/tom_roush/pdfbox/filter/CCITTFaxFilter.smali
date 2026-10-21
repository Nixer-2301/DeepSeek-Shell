.class final Lcom/tom_roush/pdfbox/filter/CCITTFaxFilter;
.super Lcom/tom_roush/pdfbox/filter/Filter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 16

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    invoke-static/range {p3 .. p4}, Lcom/tom_roush/pdfbox/filter/Filter;->d(Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->G0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    const/4 v4, 0x0

    .line 12
    const/16 v5, 0x6c0

    .line 13
    .line 14
    invoke-virtual {v2, v3, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 15
    .line 16
    .line 17
    move-result v8

    .line 18
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->o4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 19
    .line 20
    const/4 v5, 0x0

    .line 21
    invoke-virtual {v2, v3, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->e2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 26
    .line 27
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->c2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 28
    .line 29
    invoke-virtual {v1, v6, v7, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 30
    .line 31
    .line 32
    move-result v6

    .line 33
    if-lez v3, :cond_0

    .line 34
    .line 35
    if-lez v6, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    .line 39
    .line 40
    .line 41
    move-result v6

    .line 42
    :goto_0
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->B2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 43
    .line 44
    invoke-virtual {v2, v3, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->u1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 49
    .line 50
    invoke-virtual {v2, v7, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 51
    .line 52
    .line 53
    move-result v12

    .line 54
    add-int/lit8 v7, v8, 0x7

    .line 55
    .line 56
    div-int/lit8 v7, v7, 0x8

    .line 57
    .line 58
    mul-int v13, v7, v6

    .line 59
    .line 60
    new-array v14, v13, [B

    .line 61
    .line 62
    if-nez v3, :cond_5

    .line 63
    .line 64
    const/16 v3, 0x14

    .line 65
    .line 66
    new-array v11, v3, [B

    .line 67
    .line 68
    invoke-virtual {v0, v11}, Ljava/io/InputStream;->read([B)I

    .line 69
    .line 70
    .line 71
    move-result v15

    .line 72
    const/16 p0, 0x4

    .line 73
    .line 74
    new-instance v6, Ljava/io/PushbackInputStream;

    .line 75
    .line 76
    invoke-direct {v6, v0, v3}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v6, v11, v5, v15}, Ljava/io/PushbackInputStream;->unread([BII)V

    .line 80
    .line 81
    .line 82
    aget-byte v0, v11, v5

    .line 83
    .line 84
    const/4 v3, 0x1

    .line 85
    if-nez v0, :cond_2

    .line 86
    .line 87
    aget-byte v7, v11, v3

    .line 88
    .line 89
    shr-int/lit8 v9, v7, 0x4

    .line 90
    .line 91
    if-eq v9, v3, :cond_1

    .line 92
    .line 93
    if-eq v7, v3, :cond_1

    .line 94
    .line 95
    goto :goto_2

    .line 96
    :cond_1
    :goto_1
    const/4 v0, 0x3

    .line 97
    goto :goto_4

    .line 98
    :cond_2
    :goto_2
    shl-int/lit8 v0, v0, 0x8

    .line 99
    .line 100
    aget-byte v7, v11, v3

    .line 101
    .line 102
    and-int/lit16 v7, v7, 0xff

    .line 103
    .line 104
    add-int/2addr v0, v7

    .line 105
    shr-int/lit8 v0, v0, 0x4

    .line 106
    .line 107
    int-to-short v0, v0

    .line 108
    const/16 v7, 0xc

    .line 109
    .line 110
    :goto_3
    mul-int/lit8 v9, v15, 0x8

    .line 111
    .line 112
    if-ge v7, v9, :cond_4

    .line 113
    .line 114
    shl-int/2addr v0, v3

    .line 115
    div-int/lit8 v9, v7, 0x8

    .line 116
    .line 117
    aget-byte v9, v11, v9

    .line 118
    .line 119
    rem-int/lit8 v10, v7, 0x8

    .line 120
    .line 121
    rsub-int/lit8 v10, v10, 0x7

    .line 122
    .line 123
    shr-int/2addr v9, v10

    .line 124
    and-int/2addr v9, v3

    .line 125
    add-int/2addr v0, v9

    .line 126
    int-to-short v0, v0

    .line 127
    and-int/lit16 v9, v0, 0xfff

    .line 128
    .line 129
    if-ne v9, v3, :cond_3

    .line 130
    .line 131
    goto :goto_1

    .line 132
    :cond_3
    add-int/lit8 v7, v7, 0x1

    .line 133
    .line 134
    goto :goto_3

    .line 135
    :cond_4
    const/4 v0, 0x2

    .line 136
    :goto_4
    move v9, v0

    .line 137
    move-object v7, v6

    .line 138
    :goto_5
    const-wide/16 v10, 0x0

    .line 139
    .line 140
    goto :goto_6

    .line 141
    :cond_5
    const/16 p0, 0x4

    .line 142
    .line 143
    if-lez v3, :cond_6

    .line 144
    .line 145
    const-wide/16 v9, 0x1

    .line 146
    .line 147
    move-object v7, v0

    .line 148
    move-wide v10, v9

    .line 149
    const/4 v9, 0x3

    .line 150
    goto :goto_6

    .line 151
    :cond_6
    move/from16 v9, p0

    .line 152
    .line 153
    move-object v7, v0

    .line 154
    goto :goto_5

    .line 155
    :goto_6
    new-instance v6, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream;

    .line 156
    .line 157
    invoke-direct/range {v6 .. v12}, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream;-><init>(Ljava/io/InputStream;IIJZ)V

    .line 158
    .line 159
    .line 160
    move v0, v5

    .line 161
    :cond_7
    sub-int v3, v13, v0

    .line 162
    .line 163
    invoke-virtual {v6, v14, v0, v3}, Lcom/tom_roush/pdfbox/filter/CCITTFaxDecoderStream;->read([BII)I

    .line 164
    .line 165
    .line 166
    move-result v3

    .line 167
    const/4 v7, -0x1

    .line 168
    if-le v3, v7, :cond_8

    .line 169
    .line 170
    add-int/2addr v0, v3

    .line 171
    if-lt v0, v13, :cond_7

    .line 172
    .line 173
    :cond_8
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 174
    .line 175
    invoke-virtual {v2, v0, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 176
    .line 177
    .line 178
    move-result v0

    .line 179
    if-nez v0, :cond_9

    .line 180
    .line 181
    :goto_7
    if-ge v5, v13, :cond_9

    .line 182
    .line 183
    aget-byte v0, v14, v5

    .line 184
    .line 185
    not-int v0, v0

    .line 186
    and-int/lit16 v0, v0, 0xff

    .line 187
    .line 188
    int-to-byte v0, v0

    .line 189
    aput-byte v0, v14, v5

    .line 190
    .line 191
    add-int/lit8 v5, v5, 0x1

    .line 192
    .line 193
    goto :goto_7

    .line 194
    :cond_9
    move-object/from16 v0, p2

    .line 195
    .line 196
    invoke-virtual {v0, v14}, Ljava/io/OutputStream;->write([B)V

    .line 197
    .line 198
    .line 199
    new-instance v0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 200
    .line 201
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 202
    .line 203
    .line 204
    return-object v0
.end method

.method public final c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 3

    .line 1
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->G0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const/4 v1, -0x1

    .line 5
    invoke-virtual {p3, p0, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->o4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    invoke-virtual {p3, v2, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 12
    .line 13
    .line 14
    move-result p3

    .line 15
    new-instance v0, Lcom/tom_roush/pdfbox/filter/CCITTFaxEncoderStream;

    .line 16
    .line 17
    invoke-direct {v0, p2, p0, p3}, Lcom/tom_roush/pdfbox/filter/CCITTFaxEncoderStream;-><init>(Ljava/io/OutputStream;II)V

    .line 18
    .line 19
    .line 20
    invoke-static {p1, v0}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method
