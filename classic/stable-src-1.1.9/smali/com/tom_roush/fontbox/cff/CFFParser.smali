.class public Lcom/tom_roush/fontbox/cff/CFFParser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Format2Charset;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Format0Charset;,
        Lcom/tom_roush/fontbox/cff/CFFParser$EmptyCharset;,
        Lcom/tom_roush/fontbox/cff/CFFParser$EmbeddedCharset;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Format1Encoding;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Format0Encoding;,
        Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding;,
        Lcom/tom_roush/fontbox/cff/CFFParser$DictData;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Format0FDSelect;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Range3;,
        Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;,
        Lcom/tom_roush/fontbox/cff/CFFParser$ByteSource;
    }
.end annotation


# instance fields
.field public a:[Ljava/lang/String;

.field public b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFParser;->a:[Ljava/lang/String;

    .line 6
    .line 7
    return-void
.end method

.method public static c(Lcom/tom_roush/fontbox/cff/CFFDataInput;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;
    .locals 13

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v1, v0, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a:Ljava/util/ArrayList;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    iput-object v1, v0, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b:Lcom/tom_roush/fontbox/cff/CFFOperator;

    .line 15
    .line 16
    :goto_0
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-ltz v2, :cond_1

    .line 21
    .line 22
    const/16 v3, 0x15

    .line 23
    .line 24
    if-gt v2, v3, :cond_1

    .line 25
    .line 26
    const/16 v1, 0xc

    .line 27
    .line 28
    if-ne v2, v1, :cond_0

    .line 29
    .line 30
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    new-instance v1, Lcom/tom_roush/fontbox/cff/CFFOperator$Key;

    .line 35
    .line 36
    invoke-direct {v1, v2, p0}, Lcom/tom_roush/fontbox/cff/CFFOperator$Key;-><init>(II)V

    .line 37
    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/cff/CFFOperator$Key;

    .line 41
    .line 42
    invoke-direct {v1, v2}, Lcom/tom_roush/fontbox/cff/CFFOperator$Key;-><init>(I)V

    .line 43
    .line 44
    .line 45
    :goto_1
    sget-object p0, Lcom/tom_roush/fontbox/cff/CFFOperator;->c:Ljava/util/LinkedHashMap;

    .line 46
    .line 47
    invoke-virtual {p0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lcom/tom_roush/fontbox/cff/CFFOperator;

    .line 52
    .line 53
    iput-object p0, v0, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b:Lcom/tom_roush/fontbox/cff/CFFOperator;

    .line 54
    .line 55
    return-object v0

    .line 56
    :cond_1
    const/16 v3, 0x1c

    .line 57
    .line 58
    if-eq v2, v3, :cond_b

    .line 59
    .line 60
    const/16 v3, 0x1d

    .line 61
    .line 62
    if-ne v2, v3, :cond_2

    .line 63
    .line 64
    goto/16 :goto_6

    .line 65
    .line 66
    :cond_2
    const/16 v3, 0x1e

    .line 67
    .line 68
    if-ne v2, v3, :cond_9

    .line 69
    .line 70
    iget-object v2, v0, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a:Ljava/util/ArrayList;

    .line 71
    .line 72
    new-instance v3, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 75
    .line 76
    .line 77
    const/4 v4, 0x0

    .line 78
    move v5, v4

    .line 79
    move v6, v5

    .line 80
    move v7, v6

    .line 81
    :cond_3
    if-nez v5, :cond_6

    .line 82
    .line 83
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 84
    .line 85
    .line 86
    move-result v8

    .line 87
    div-int/lit8 v9, v8, 0x10

    .line 88
    .line 89
    rem-int/lit8 v8, v8, 0x10

    .line 90
    .line 91
    filled-new-array {v9, v8}, [I

    .line 92
    .line 93
    .line 94
    move-result-object v8

    .line 95
    move v9, v4

    .line 96
    :goto_2
    const/4 v10, 0x2

    .line 97
    if-ge v9, v10, :cond_3

    .line 98
    .line 99
    aget v10, v8, v9

    .line 100
    .line 101
    const-string v11, "PdfBox-Android"

    .line 102
    .line 103
    const/4 v12, 0x1

    .line 104
    packed-switch v10, :pswitch_data_0

    .line 105
    .line 106
    .line 107
    const-string p0, "illegal nibble "

    .line 108
    .line 109
    invoke-static {v10, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    return-object v1

    .line 117
    :pswitch_0
    move v5, v12

    .line 118
    goto :goto_4

    .line 119
    :pswitch_1
    const-string v10, "-"

    .line 120
    .line 121
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    goto :goto_4

    .line 125
    :pswitch_2
    if-eqz v7, :cond_4

    .line 126
    .line 127
    new-instance v10, Ljava/lang/StringBuilder;

    .line 128
    .line 129
    const-string v12, "duplicate \'E-\' ignored after "

    .line 130
    .line 131
    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v10

    .line 141
    invoke-static {v11, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    goto :goto_4

    .line 145
    :cond_4
    const-string v6, "E-"

    .line 146
    .line 147
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    :goto_3
    move v6, v12

    .line 151
    move v7, v6

    .line 152
    goto :goto_4

    .line 153
    :pswitch_3
    if-eqz v7, :cond_5

    .line 154
    .line 155
    new-instance v10, Ljava/lang/StringBuilder;

    .line 156
    .line 157
    const-string v12, "duplicate \'E\' ignored after "

    .line 158
    .line 159
    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v10

    .line 169
    invoke-static {v11, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    .line 171
    .line 172
    goto :goto_4

    .line 173
    :cond_5
    const-string v6, "E"

    .line 174
    .line 175
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    goto :goto_3

    .line 179
    :pswitch_4
    const-string v10, "."

    .line 180
    .line 181
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    goto :goto_4

    .line 185
    :pswitch_5
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    move v6, v4

    .line 189
    :goto_4
    :pswitch_6
    add-int/lit8 v9, v9, 0x1

    .line 190
    .line 191
    goto :goto_2

    .line 192
    :cond_6
    if-eqz v6, :cond_7

    .line 193
    .line 194
    const-string v4, "0"

    .line 195
    .line 196
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    :cond_7
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    .line 200
    .line 201
    .line 202
    move-result v4

    .line 203
    if-nez v4, :cond_8

    .line 204
    .line 205
    const-wide/16 v3, 0x0

    .line 206
    .line 207
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 208
    .line 209
    .line 210
    move-result-object v3

    .line 211
    goto :goto_5

    .line 212
    :cond_8
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v3

    .line 216
    invoke-static {v3}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    .line 217
    .line 218
    .line 219
    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 220
    :goto_5
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    goto/16 :goto_0

    .line 224
    .line 225
    :catch_0
    move-exception p0

    .line 226
    new-instance v0, Ljava/io/IOException;

    .line 227
    .line 228
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 229
    .line 230
    .line 231
    throw v0

    .line 232
    :cond_9
    const/16 v3, 0x20

    .line 233
    .line 234
    if-lt v2, v3, :cond_a

    .line 235
    .line 236
    const/16 v3, 0xfe

    .line 237
    .line 238
    if-gt v2, v3, :cond_a

    .line 239
    .line 240
    iget-object v3, v0, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a:Ljava/util/ArrayList;

    .line 241
    .line 242
    invoke-static {p0, v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->f(Lcom/tom_roush/fontbox/cff/CFFDataInput;I)Ljava/lang/Integer;

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    goto/16 :goto_0

    .line 250
    .line 251
    :cond_a
    const-string p0, "invalid DICT data b0 byte: "

    .line 252
    .line 253
    invoke-static {v2, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object p0

    .line 257
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    return-object v1

    .line 261
    :cond_b
    :goto_6
    iget-object v3, v0, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a:Ljava/util/ArrayList;

    .line 262
    .line 263
    invoke-static {p0, v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->f(Lcom/tom_roush/fontbox/cff/CFFDataInput;I)Ljava/lang/Integer;

    .line 264
    .line 265
    .line 266
    move-result-object v2

    .line 267
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 268
    .line 269
    .line 270
    goto/16 :goto_0

    .line 271
    .line 272
    nop

    .line 273
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_6
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static d(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[[B
    .locals 7

    .line 1
    invoke-static {p0}, Lcom/tom_roush/fontbox/cff/CFFParser;->e(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[I

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    array-length v1, v0

    .line 10
    add-int/lit8 v1, v1, -0x1

    .line 11
    .line 12
    new-array v2, v1, [[B

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    :goto_0
    if-ge v3, v1, :cond_1

    .line 16
    .line 17
    add-int/lit8 v4, v3, 0x1

    .line 18
    .line 19
    aget v5, v0, v4

    .line 20
    .line 21
    aget v6, v0, v3

    .line 22
    .line 23
    sub-int/2addr v5, v6

    .line 24
    invoke-virtual {p0, v5}, Lcom/tom_roush/fontbox/cff/DataInput;->d(I)[B

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    aput-object v5, v2, v3

    .line 29
    .line 30
    move v3, v4

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    return-object v2
.end method

.method public static e(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[I
    .locals 9

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    return-object v1

    .line 9
    :cond_0
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/CFFDataInput;->h()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    add-int/lit8 v3, v0, 0x1

    .line 14
    .line 15
    new-array v3, v3, [I

    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    move v5, v4

    .line 19
    :goto_0
    if-gt v5, v0, :cond_3

    .line 20
    .line 21
    move v6, v4

    .line 22
    move v7, v6

    .line 23
    :goto_1
    if-ge v6, v2, :cond_1

    .line 24
    .line 25
    shl-int/lit8 v7, v7, 0x8

    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 28
    .line 29
    .line 30
    move-result v8

    .line 31
    or-int/2addr v7, v8

    .line 32
    add-int/lit8 v6, v6, 0x1

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_1
    iget-object v6, p0, Lcom/tom_roush/fontbox/cff/DataInput;->a:[B

    .line 36
    .line 37
    array-length v6, v6

    .line 38
    if-gt v7, v6, :cond_2

    .line 39
    .line 40
    aput v7, v3, v5

    .line 41
    .line 42
    add-int/lit8 v5, v5, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_2
    const-string p0, "illegal offset value "

    .line 46
    .line 47
    const-string v0, " in CFF font"

    .line 48
    .line 49
    invoke-static {v7, p0, v0}, Lyh;->i(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-object v1

    .line 57
    :cond_3
    return-object v3
.end method

.method public static f(Lcom/tom_roush/fontbox/cff/CFFDataInput;I)Ljava/lang/Integer;
    .locals 2

    .line 1
    const/16 v0, 0x1c

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    int-to-short p0, p0

    .line 10
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :cond_0
    const/16 v0, 0x1d

    .line 16
    .line 17
    if-ne p1, v0, :cond_1

    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->e()I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0

    .line 28
    :cond_1
    const/16 v0, 0x20

    .line 29
    .line 30
    if-lt p1, v0, :cond_2

    .line 31
    .line 32
    const/16 v0, 0xf6

    .line 33
    .line 34
    if-gt p1, v0, :cond_2

    .line 35
    .line 36
    add-int/lit16 p1, p1, -0x8b

    .line 37
    .line 38
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0

    .line 43
    :cond_2
    const/16 v0, 0xf7

    .line 44
    .line 45
    if-lt p1, v0, :cond_3

    .line 46
    .line 47
    const/16 v1, 0xfa

    .line 48
    .line 49
    if-gt p1, v1, :cond_3

    .line 50
    .line 51
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    sub-int/2addr p1, v0

    .line 56
    mul-int/lit16 p1, p1, 0x100

    .line 57
    .line 58
    add-int/2addr p1, p0

    .line 59
    add-int/lit8 p1, p1, 0x6c

    .line 60
    .line 61
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0

    .line 66
    :cond_3
    const/16 v0, 0xfb

    .line 67
    .line 68
    if-lt p1, v0, :cond_4

    .line 69
    .line 70
    const/16 v1, 0xfe

    .line 71
    .line 72
    if-gt p1, v1, :cond_4

    .line 73
    .line 74
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 75
    .line 76
    .line 77
    move-result p0

    .line 78
    sub-int/2addr p1, v0

    .line 79
    neg-int p1, p1

    .line 80
    mul-int/lit16 p1, p1, 0x100

    .line 81
    .line 82
    sub-int/2addr p1, p0

    .line 83
    add-int/lit8 p1, p1, -0x6c

    .line 84
    .line 85
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0

    .line 90
    :cond_4
    invoke-static {}, Lyf0;->d()V

    .line 91
    .line 92
    .line 93
    const/4 p0, 0x0

    .line 94
    return-object p0
.end method

.method public static g(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;)Ljava/util/LinkedHashMap;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    const/16 v1, 0x11

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 6
    .line 7
    .line 8
    const-string v1, "BlueValues"

    .line 9
    .line 10
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->c(Ljava/lang/String;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    const-string v1, "OtherBlues"

    .line 18
    .line 19
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->c(Ljava/lang/String;)Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    const-string v1, "FamilyBlues"

    .line 27
    .line 28
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->c(Ljava/lang/String;)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    const-string v1, "FamilyOtherBlues"

    .line 36
    .line 37
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->c(Ljava/lang/String;)Ljava/util/List;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    const-wide v1, 0x3fa449ba5e353f7dL    # 0.039625

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    const-string v2, "BlueScale"

    .line 54
    .line 55
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    const/4 v1, 0x7

    .line 63
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    const-string v2, "BlueShift"

    .line 68
    .line 69
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    const/4 v1, 0x1

    .line 77
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    const-string v2, "BlueFuzz"

    .line 82
    .line 83
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    const-string v1, "StdHW"

    .line 91
    .line 92
    const/4 v2, 0x0

    .line 93
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 94
    .line 95
    .line 96
    move-result-object v3

    .line 97
    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    const-string v1, "StdVW"

    .line 101
    .line 102
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    const-string v1, "StemSnapH"

    .line 110
    .line 111
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->c(Ljava/lang/String;)Ljava/util/List;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    const-string v1, "StemSnapV"

    .line 119
    .line 120
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->c(Ljava/lang/String;)Ljava/util/List;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    const/4 v1, 0x0

    .line 128
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    const-string v2, "ForceBold"

    .line 133
    .line 134
    invoke-virtual {p0, v2}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->b(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    const-string v2, "LanguageGroup"

    .line 142
    .line 143
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    const-wide v2, 0x3faeb851eb851eb8L    # 0.06

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 156
    .line 157
    .line 158
    move-result-object v2

    .line 159
    const-string v3, "ExpansionFactor"

    .line 160
    .line 161
    invoke-virtual {p0, v3, v2}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    const-string v2, "initialRandomSeed"

    .line 169
    .line 170
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    const-string v2, "defaultWidthX"

    .line 178
    .line 179
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 180
    .line 181
    .line 182
    move-result-object v3

    .line 183
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    const-string v2, "nominalWidthX"

    .line 187
    .line 188
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 189
    .line 190
    .line 191
    move-result-object p0

    .line 192
    invoke-interface {v0, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    return-object v0
.end method

.method public static i(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[Ljava/lang/String;
    .locals 8

    .line 1
    invoke-static {p0}, Lcom/tom_roush/fontbox/cff/CFFParser;->e(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[I

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    array-length v1, v0

    .line 10
    add-int/lit8 v1, v1, -0x1

    .line 11
    .line 12
    new-array v2, v1, [Ljava/lang/String;

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    :goto_0
    if-ge v3, v1, :cond_2

    .line 16
    .line 17
    add-int/lit8 v4, v3, 0x1

    .line 18
    .line 19
    aget v5, v0, v4

    .line 20
    .line 21
    aget v6, v0, v3

    .line 22
    .line 23
    sub-int/2addr v5, v6

    .line 24
    if-ltz v5, :cond_1

    .line 25
    .line 26
    new-instance v6, Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p0, v5}, Lcom/tom_roush/fontbox/cff/DataInput;->d(I)[B

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    sget-object v7, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 33
    .line 34
    invoke-direct {v6, v5, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 35
    .line 36
    .line 37
    aput-object v6, v2, v3

    .line 38
    .line 39
    move v3, v4

    .line 40
    goto :goto_0

    .line 41
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 42
    .line 43
    const-string v1, " at "

    .line 44
    .line 45
    const-string v2, ": offsets["

    .line 46
    .line 47
    const-string v6, "Negative index data length + "

    .line 48
    .line 49
    invoke-static {v5, v6, v1, v2, v3}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v2, "]="

    .line 57
    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    aget v4, v0, v4

    .line 62
    .line 63
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    const-string v4, ", offsets["

    .line 67
    .line 68
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    aget v0, v0, v3

    .line 78
    .line 79
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    throw p0

    .line 90
    :cond_2
    return-object v2
.end method


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p1, p2}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b()Z

    .line 8
    .line 9
    .line 10
    move-result p2

    .line 11
    if-eqz p2, :cond_0

    .line 12
    .line 13
    const/4 p2, 0x0

    .line 14
    invoke-virtual {p1, p2}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :cond_0
    const/4 p0, 0x0

    .line 28
    return-object p0
.end method

.method public final b([BLcom/tom_roush/fontbox/cff/CFFParser$ByteSource;)Ljava/util/ArrayList;
    .locals 45

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    new-instance v2, Lcom/tom_roush/fontbox/cff/CFFDataInput;

    .line 6
    .line 7
    invoke-direct {v2, v1}, Lcom/tom_roush/fontbox/cff/DataInput;-><init>([B)V

    .line 8
    .line 9
    .line 10
    const/4 v3, 0x4

    .line 11
    invoke-virtual {v2, v3}, Lcom/tom_roush/fontbox/cff/DataInput;->d(I)[B

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    new-instance v5, Ljava/lang/String;

    .line 16
    .line 17
    sget-object v6, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 18
    .line 19
    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 20
    .line 21
    .line 22
    const-string v4, "OTTO"

    .line 23
    .line 24
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    const/4 v6, 0x0

    .line 29
    const/4 v7, 0x0

    .line 30
    if-eqz v4, :cond_2

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    int-to-short v4, v4

    .line 37
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 41
    .line 42
    .line 43
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 44
    .line 45
    .line 46
    move v5, v7

    .line 47
    :goto_0
    if-ge v5, v4, :cond_1

    .line 48
    .line 49
    invoke-virtual {v2, v3}, Lcom/tom_roush/fontbox/cff/DataInput;->d(I)[B

    .line 50
    .line 51
    .line 52
    move-result-object v8

    .line 53
    new-instance v9, Ljava/lang/String;

    .line 54
    .line 55
    sget-object v10, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 56
    .line 57
    invoke-direct {v9, v8, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 64
    .line 65
    .line 66
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 67
    .line 68
    .line 69
    move-result v8

    .line 70
    shl-int/lit8 v8, v8, 0x10

    .line 71
    .line 72
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 73
    .line 74
    .line 75
    move-result v10

    .line 76
    or-int/2addr v8, v10

    .line 77
    int-to-long v10, v8

    .line 78
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 79
    .line 80
    .line 81
    move-result v8

    .line 82
    shl-int/lit8 v8, v8, 0x10

    .line 83
    .line 84
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 85
    .line 86
    .line 87
    move-result v12

    .line 88
    or-int/2addr v8, v12

    .line 89
    int-to-long v12, v8

    .line 90
    const-string v8, "CFF "

    .line 91
    .line 92
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    move-result v8

    .line 96
    if-eqz v8, :cond_0

    .line 97
    .line 98
    long-to-int v2, v10

    .line 99
    add-long/2addr v10, v12

    .line 100
    long-to-int v4, v10

    .line 101
    invoke-static {v1, v2, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    new-instance v2, Lcom/tom_roush/fontbox/cff/CFFDataInput;

    .line 106
    .line 107
    invoke-direct {v2, v1}, Lcom/tom_roush/fontbox/cff/DataInput;-><init>([B)V

    .line 108
    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 112
    .line 113
    goto :goto_0

    .line 114
    :cond_1
    const-string v0, "CFF tag not found in this OpenType font."

    .line 115
    .line 116
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    return-object v6

    .line 120
    :cond_2
    const-string v1, "ttcf"

    .line 121
    .line 122
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result v1

    .line 126
    if-nez v1, :cond_42

    .line 127
    .line 128
    const-string v1, "\u0000\u0001\u0000\u0000"

    .line 129
    .line 130
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    if-nez v1, :cond_41

    .line 135
    .line 136
    iput v7, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 137
    .line 138
    :goto_1
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 139
    .line 140
    .line 141
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 142
    .line 143
    .line 144
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 145
    .line 146
    .line 147
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/CFFDataInput;->h()I

    .line 148
    .line 149
    .line 150
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->i(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    if-eqz v1, :cond_40

    .line 155
    .line 156
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->d(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[[B

    .line 157
    .line 158
    .line 159
    move-result-object v4

    .line 160
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->i(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v5

    .line 164
    iput-object v5, v0, Lcom/tom_roush/fontbox/cff/CFFParser;->a:[Ljava/lang/String;

    .line 165
    .line 166
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->d(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[[B

    .line 167
    .line 168
    .line 169
    move-result-object v5

    .line 170
    new-instance v8, Ljava/util/ArrayList;

    .line 171
    .line 172
    array-length v9, v1

    .line 173
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 174
    .line 175
    .line 176
    move v9, v7

    .line 177
    :goto_2
    array-length v10, v1

    .line 178
    if-ge v9, v10, :cond_3f

    .line 179
    .line 180
    aget-object v10, v1, v9

    .line 181
    .line 182
    aget-object v11, v4, v9

    .line 183
    .line 184
    const-wide v12, 0x3f50624dd2f1a9fcL    # 0.001

    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 190
    .line 191
    .line 192
    move-result-object v12

    .line 193
    const-wide/16 v13, 0x0

    .line 194
    .line 195
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 196
    .line 197
    .line 198
    move-result-object v13

    .line 199
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 200
    .line 201
    .line 202
    move-result-object v14

    .line 203
    new-instance v15, Lcom/tom_roush/fontbox/cff/CFFDataInput;

    .line 204
    .line 205
    invoke-direct {v15, v11}, Lcom/tom_roush/fontbox/cff/DataInput;-><init>([B)V

    .line 206
    .line 207
    .line 208
    new-instance v11, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;

    .line 209
    .line 210
    invoke-direct {v11}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;-><init>()V

    .line 211
    .line 212
    .line 213
    move/from16 p2, v3

    .line 214
    .line 215
    :goto_3
    iget v3, v15, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 216
    .line 217
    move-object/from16 v16, v6

    .line 218
    .line 219
    iget-object v6, v15, Lcom/tom_roush/fontbox/cff/DataInput;->a:[B

    .line 220
    .line 221
    array-length v6, v6

    .line 222
    if-ge v3, v6, :cond_4

    .line 223
    .line 224
    invoke-static {v15}, Lcom/tom_roush/fontbox/cff/CFFParser;->c(Lcom/tom_roush/fontbox/cff/CFFDataInput;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 225
    .line 226
    .line 227
    move-result-object v3

    .line 228
    iget-object v6, v3, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b:Lcom/tom_roush/fontbox/cff/CFFOperator;

    .line 229
    .line 230
    if-eqz v6, :cond_3

    .line 231
    .line 232
    iget-object v7, v11, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a:Ljava/util/HashMap;

    .line 233
    .line 234
    iget-object v6, v6, Lcom/tom_roush/fontbox/cff/CFFOperator;->b:Ljava/lang/String;

    .line 235
    .line 236
    invoke-virtual {v7, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    :cond_3
    move-object/from16 v6, v16

    .line 240
    .line 241
    const/4 v7, 0x0

    .line 242
    goto :goto_3

    .line 243
    :cond_4
    const-string v3, "SyntheticBase"

    .line 244
    .line 245
    invoke-virtual {v11, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 246
    .line 247
    .line 248
    move-result-object v3

    .line 249
    if-nez v3, :cond_3e

    .line 250
    .line 251
    const-string v3, "ROS"

    .line 252
    .line 253
    invoke-virtual {v11, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 254
    .line 255
    .line 256
    move-result-object v6

    .line 257
    if-eqz v6, :cond_5

    .line 258
    .line 259
    const/4 v6, 0x1

    .line 260
    goto :goto_4

    .line 261
    :cond_5
    const/4 v6, 0x0

    .line 262
    :goto_4
    const/4 v15, 0x3

    .line 263
    if-eqz v6, :cond_7

    .line 264
    .line 265
    new-instance v7, Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 266
    .line 267
    invoke-direct {v7}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;-><init>()V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v11, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 271
    .line 272
    .line 273
    move-result-object v3

    .line 274
    if-eqz v3, :cond_6

    .line 275
    .line 276
    move-object/from16 v19, v1

    .line 277
    .line 278
    iget-object v1, v3, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a:Ljava/util/ArrayList;

    .line 279
    .line 280
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 281
    .line 282
    .line 283
    move-result v1

    .line 284
    if-lt v1, v15, :cond_6

    .line 285
    .line 286
    const/4 v1, 0x0

    .line 287
    invoke-virtual {v3, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 288
    .line 289
    .line 290
    move-result-object v20

    .line 291
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    .line 292
    .line 293
    .line 294
    move-result v1

    .line 295
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 296
    .line 297
    .line 298
    move-result-object v1

    .line 299
    iput-object v1, v7, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->n:Ljava/lang/String;

    .line 300
    .line 301
    const/4 v1, 0x1

    .line 302
    invoke-virtual {v3, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 303
    .line 304
    .line 305
    move-result-object v20

    .line 306
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    .line 307
    .line 308
    .line 309
    move-result v1

    .line 310
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v1

    .line 314
    iput-object v1, v7, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->o:Ljava/lang/String;

    .line 315
    .line 316
    const/4 v1, 0x2

    .line 317
    invoke-virtual {v3, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 318
    .line 319
    .line 320
    move-result-object v3

    .line 321
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 322
    .line 323
    .line 324
    move-result v1

    .line 325
    iput v1, v7, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->p:I

    .line 326
    .line 327
    goto :goto_5

    .line 328
    :cond_6
    const-string v0, "ROS entry must have 3 elements"

    .line 329
    .line 330
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    return-object v16

    .line 334
    :cond_7
    move-object/from16 v19, v1

    .line 335
    .line 336
    new-instance v7, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 337
    .line 338
    invoke-direct {v7}, Lcom/tom_roush/fontbox/cff/CFFType1Font;-><init>()V

    .line 339
    .line 340
    .line 341
    :goto_5
    iput-object v10, v0, Lcom/tom_roush/fontbox/cff/CFFParser;->b:Ljava/lang/String;

    .line 342
    .line 343
    iput-object v10, v7, Lcom/tom_roush/fontbox/cff/CFFFont;->c:Ljava/lang/String;

    .line 344
    .line 345
    const-string v1, "version"

    .line 346
    .line 347
    invoke-virtual {v0, v11, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;

    .line 348
    .line 349
    .line 350
    move-result-object v3

    .line 351
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 352
    .line 353
    .line 354
    const-string v1, "Notice"

    .line 355
    .line 356
    invoke-virtual {v0, v11, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v3

    .line 360
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    const-string v1, "Copyright"

    .line 364
    .line 365
    invoke-virtual {v0, v11, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    move-result-object v3

    .line 369
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    const-string v1, "FullName"

    .line 373
    .line 374
    invoke-virtual {v0, v11, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v3

    .line 378
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 379
    .line 380
    .line 381
    const-string v1, "FamilyName"

    .line 382
    .line 383
    invoke-virtual {v0, v11, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object v3

    .line 387
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 388
    .line 389
    .line 390
    const-string v1, "Weight"

    .line 391
    .line 392
    invoke-virtual {v0, v11, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;

    .line 393
    .line 394
    .line 395
    move-result-object v3

    .line 396
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 397
    .line 398
    .line 399
    const-string v1, "isFixedPitch"

    .line 400
    .line 401
    invoke-virtual {v11, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->b(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 402
    .line 403
    .line 404
    move-result-object v3

    .line 405
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 406
    .line 407
    .line 408
    const-string v1, "ItalicAngle"

    .line 409
    .line 410
    invoke-virtual {v11, v1, v14}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 411
    .line 412
    .line 413
    move-result-object v3

    .line 414
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 415
    .line 416
    .line 417
    const/16 v1, -0x64

    .line 418
    .line 419
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 420
    .line 421
    .line 422
    move-result-object v1

    .line 423
    const-string v3, "UnderlinePosition"

    .line 424
    .line 425
    invoke-virtual {v11, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 426
    .line 427
    .line 428
    move-result-object v1

    .line 429
    invoke-virtual {v7, v1, v3}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 430
    .line 431
    .line 432
    const/16 v1, 0x32

    .line 433
    .line 434
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 435
    .line 436
    .line 437
    move-result-object v1

    .line 438
    const-string v3, "UnderlineThickness"

    .line 439
    .line 440
    invoke-virtual {v11, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 441
    .line 442
    .line 443
    move-result-object v1

    .line 444
    invoke-virtual {v7, v1, v3}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 445
    .line 446
    .line 447
    const-string v1, "PaintType"

    .line 448
    .line 449
    invoke-virtual {v11, v1, v14}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 450
    .line 451
    .line 452
    move-result-object v3

    .line 453
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 454
    .line 455
    .line 456
    const/4 v1, 0x2

    .line 457
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 458
    .line 459
    .line 460
    move-result-object v3

    .line 461
    const-string v10, "CharstringType"

    .line 462
    .line 463
    invoke-virtual {v11, v10, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 464
    .line 465
    .line 466
    move-result-object v3

    .line 467
    invoke-virtual {v7, v3, v10}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 468
    .line 469
    .line 470
    const/4 v3, 0x6

    .line 471
    new-array v10, v3, [Ljava/lang/Number;

    .line 472
    .line 473
    const/16 v17, 0x0

    .line 474
    .line 475
    aput-object v12, v10, v17

    .line 476
    .line 477
    const/16 v18, 0x1

    .line 478
    .line 479
    aput-object v13, v10, v18

    .line 480
    .line 481
    aput-object v13, v10, v1

    .line 482
    .line 483
    aput-object v12, v10, v15

    .line 484
    .line 485
    aput-object v13, v10, p2

    .line 486
    .line 487
    const/4 v1, 0x5

    .line 488
    aput-object v13, v10, v1

    .line 489
    .line 490
    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 491
    .line 492
    .line 493
    move-result-object v10

    .line 494
    move/from16 v20, v1

    .line 495
    .line 496
    const-string v1, "FontMatrix"

    .line 497
    .line 498
    invoke-virtual {v11, v1, v10}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 499
    .line 500
    .line 501
    move-result-object v10

    .line 502
    invoke-virtual {v7, v10, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 503
    .line 504
    .line 505
    const-string v10, "UniqueID"

    .line 506
    .line 507
    move/from16 v22, v15

    .line 508
    .line 509
    move-object/from16 v3, v16

    .line 510
    .line 511
    invoke-virtual {v11, v10, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 512
    .line 513
    .line 514
    move-result-object v15

    .line 515
    invoke-virtual {v7, v15, v10}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 516
    .line 517
    .line 518
    move/from16 v3, p2

    .line 519
    .line 520
    new-array v10, v3, [Ljava/lang/Number;

    .line 521
    .line 522
    const/16 v17, 0x0

    .line 523
    .line 524
    aput-object v14, v10, v17

    .line 525
    .line 526
    const/16 v18, 0x1

    .line 527
    .line 528
    aput-object v14, v10, v18

    .line 529
    .line 530
    const/4 v3, 0x2

    .line 531
    aput-object v14, v10, v3

    .line 532
    .line 533
    aput-object v14, v10, v22

    .line 534
    .line 535
    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 536
    .line 537
    .line 538
    move-result-object v3

    .line 539
    const-string v10, "FontBBox"

    .line 540
    .line 541
    invoke-virtual {v11, v10, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 542
    .line 543
    .line 544
    move-result-object v3

    .line 545
    invoke-virtual {v7, v3, v10}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 546
    .line 547
    .line 548
    const-string v3, "StrokeWidth"

    .line 549
    .line 550
    invoke-virtual {v11, v3, v14}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 551
    .line 552
    .line 553
    move-result-object v15

    .line 554
    invoke-virtual {v7, v15, v3}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 555
    .line 556
    .line 557
    const-string v3, "XUID"

    .line 558
    .line 559
    move-object/from16 v23, v4

    .line 560
    .line 561
    const/4 v15, 0x0

    .line 562
    invoke-virtual {v11, v3, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 563
    .line 564
    .line 565
    move-result-object v4

    .line 566
    invoke-virtual {v7, v4, v3}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 567
    .line 568
    .line 569
    const-string v3, "CharStrings"

    .line 570
    .line 571
    invoke-virtual {v11, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 572
    .line 573
    .line 574
    move-result-object v3

    .line 575
    if-eqz v3, :cond_3d

    .line 576
    .line 577
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b()Z

    .line 578
    .line 579
    .line 580
    move-result v4

    .line 581
    if-eqz v4, :cond_3d

    .line 582
    .line 583
    const/4 v4, 0x0

    .line 584
    invoke-virtual {v3, v4}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 585
    .line 586
    .line 587
    move-result-object v3

    .line 588
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 589
    .line 590
    .line 591
    move-result v3

    .line 592
    iput v3, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 593
    .line 594
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->d(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[[B

    .line 595
    .line 596
    .line 597
    move-result-object v3

    .line 598
    if-eqz v3, :cond_3c

    .line 599
    .line 600
    const-string v15, "charset"

    .line 601
    .line 602
    invoke-virtual {v11, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 603
    .line 604
    .line 605
    move-result-object v15

    .line 606
    const-string v4, ".notdef"

    .line 607
    .line 608
    if-eqz v15, :cond_18

    .line 609
    .line 610
    invoke-virtual {v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b()Z

    .line 611
    .line 612
    .line 613
    move-result v24

    .line 614
    if-eqz v24, :cond_18

    .line 615
    .line 616
    move/from16 v24, v9

    .line 617
    .line 618
    const/4 v9, 0x0

    .line 619
    invoke-virtual {v15, v9}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 620
    .line 621
    .line 622
    move-result-object v15

    .line 623
    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    .line 624
    .line 625
    .line 626
    move-result v9

    .line 627
    if-nez v6, :cond_8

    .line 628
    .line 629
    if-nez v9, :cond_8

    .line 630
    .line 631
    sget-object v9, Lcom/tom_roush/fontbox/cff/CFFISOAdobeCharset;->h:Lcom/tom_roush/fontbox/cff/CFFISOAdobeCharset;

    .line 632
    .line 633
    :goto_6
    move-object/from16 v29, v1

    .line 634
    .line 635
    move-object/from16 v28, v5

    .line 636
    .line 637
    move-object/from16 v27, v8

    .line 638
    .line 639
    move-object/from16 v31, v10

    .line 640
    .line 641
    move-object/from16 v25, v12

    .line 642
    .line 643
    move-object/from16 v26, v13

    .line 644
    .line 645
    goto/16 :goto_12

    .line 646
    .line 647
    :cond_8
    if-nez v6, :cond_9

    .line 648
    .line 649
    const/4 v15, 0x1

    .line 650
    if-ne v9, v15, :cond_9

    .line 651
    .line 652
    sget-object v9, Lcom/tom_roush/fontbox/cff/CFFExpertCharset;->h:Lcom/tom_roush/fontbox/cff/CFFExpertCharset;

    .line 653
    .line 654
    goto :goto_6

    .line 655
    :cond_9
    const/4 v15, 0x2

    .line 656
    if-nez v6, :cond_a

    .line 657
    .line 658
    if-ne v9, v15, :cond_a

    .line 659
    .line 660
    sget-object v9, Lcom/tom_roush/fontbox/cff/CFFExpertSubsetCharset;->h:Lcom/tom_roush/fontbox/cff/CFFExpertSubsetCharset;

    .line 661
    .line 662
    goto :goto_6

    .line 663
    :cond_a
    iput v9, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 664
    .line 665
    array-length v9, v3

    .line 666
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 667
    .line 668
    .line 669
    move-result v15

    .line 670
    if-eqz v15, :cond_15

    .line 671
    .line 672
    move-object/from16 v25, v12

    .line 673
    .line 674
    const/4 v12, 0x1

    .line 675
    if-eq v15, v12, :cond_10

    .line 676
    .line 677
    const/4 v12, 0x2

    .line 678
    if-ne v15, v12, :cond_f

    .line 679
    .line 680
    new-instance v12, Lcom/tom_roush/fontbox/cff/CFFParser$Format2Charset;

    .line 681
    .line 682
    invoke-direct {v12, v6}, Lcom/tom_roush/fontbox/cff/CFFCharset;-><init>(Z)V

    .line 683
    .line 684
    .line 685
    iput v15, v12, Lcom/tom_roush/fontbox/cff/CFFParser$Format2Charset;->g:I

    .line 686
    .line 687
    if-eqz v6, :cond_b

    .line 688
    .line 689
    const/4 v15, 0x0

    .line 690
    invoke-virtual {v12, v15, v15}, Lcom/tom_roush/fontbox/cff/CFFCharset;->a(II)V

    .line 691
    .line 692
    .line 693
    new-instance v15, Ljava/util/ArrayList;

    .line 694
    .line 695
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 696
    .line 697
    .line 698
    iput-object v15, v12, Lcom/tom_roush/fontbox/cff/CFFParser$Format2Charset;->h:Ljava/util/ArrayList;

    .line 699
    .line 700
    goto :goto_7

    .line 701
    :cond_b
    const/4 v15, 0x0

    .line 702
    invoke-virtual {v12, v15, v15, v4}, Lcom/tom_roush/fontbox/cff/CFFCharset;->b(IILjava/lang/String;)V

    .line 703
    .line 704
    .line 705
    :goto_7
    const/4 v15, 0x1

    .line 706
    :goto_8
    if-ge v15, v9, :cond_e

    .line 707
    .line 708
    move-object/from16 v26, v13

    .line 709
    .line 710
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 711
    .line 712
    .line 713
    move-result v13

    .line 714
    move-object/from16 v27, v8

    .line 715
    .line 716
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 717
    .line 718
    .line 719
    move-result v8

    .line 720
    if-nez v6, :cond_d

    .line 721
    .line 722
    move-object/from16 v28, v5

    .line 723
    .line 724
    const/4 v5, 0x0

    .line 725
    :goto_9
    move-object/from16 v29, v1

    .line 726
    .line 727
    add-int/lit8 v1, v8, 0x1

    .line 728
    .line 729
    if-ge v5, v1, :cond_c

    .line 730
    .line 731
    add-int v1, v13, v5

    .line 732
    .line 733
    move/from16 v30, v5

    .line 734
    .line 735
    add-int v5, v15, v30

    .line 736
    .line 737
    move-object/from16 v31, v10

    .line 738
    .line 739
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 740
    .line 741
    .line 742
    move-result-object v10

    .line 743
    invoke-virtual {v12, v5, v1, v10}, Lcom/tom_roush/fontbox/cff/CFFCharset;->b(IILjava/lang/String;)V

    .line 744
    .line 745
    .line 746
    add-int/lit8 v5, v30, 0x1

    .line 747
    .line 748
    move-object/from16 v1, v29

    .line 749
    .line 750
    move-object/from16 v10, v31

    .line 751
    .line 752
    goto :goto_9

    .line 753
    :cond_c
    move-object/from16 v31, v10

    .line 754
    .line 755
    goto :goto_a

    .line 756
    :cond_d
    move-object/from16 v29, v1

    .line 757
    .line 758
    move-object/from16 v28, v5

    .line 759
    .line 760
    move-object/from16 v31, v10

    .line 761
    .line 762
    iget-object v1, v12, Lcom/tom_roush/fontbox/cff/CFFParser$Format2Charset;->h:Ljava/util/ArrayList;

    .line 763
    .line 764
    new-instance v5, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;

    .line 765
    .line 766
    invoke-direct {v5, v15, v13, v8}, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;-><init>(III)V

    .line 767
    .line 768
    .line 769
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 770
    .line 771
    .line 772
    :goto_a
    add-int/2addr v15, v8

    .line 773
    const/16 v18, 0x1

    .line 774
    .line 775
    add-int/lit8 v15, v15, 0x1

    .line 776
    .line 777
    move-object/from16 v13, v26

    .line 778
    .line 779
    move-object/from16 v8, v27

    .line 780
    .line 781
    move-object/from16 v5, v28

    .line 782
    .line 783
    move-object/from16 v1, v29

    .line 784
    .line 785
    move-object/from16 v10, v31

    .line 786
    .line 787
    goto :goto_8

    .line 788
    :cond_e
    move-object/from16 v29, v1

    .line 789
    .line 790
    move-object/from16 v28, v5

    .line 791
    .line 792
    move-object/from16 v27, v8

    .line 793
    .line 794
    move-object/from16 v31, v10

    .line 795
    .line 796
    move-object/from16 v26, v13

    .line 797
    .line 798
    move-object v9, v12

    .line 799
    goto/16 :goto_12

    .line 800
    .line 801
    :cond_f
    const-string v0, "Incorrect charset format "

    .line 802
    .line 803
    invoke-static {v15, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 804
    .line 805
    .line 806
    move-result-object v0

    .line 807
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 808
    .line 809
    .line 810
    const/16 v16, 0x0

    .line 811
    .line 812
    return-object v16

    .line 813
    :cond_10
    move-object/from16 v29, v1

    .line 814
    .line 815
    move-object/from16 v28, v5

    .line 816
    .line 817
    move-object/from16 v27, v8

    .line 818
    .line 819
    move-object/from16 v31, v10

    .line 820
    .line 821
    move-object/from16 v26, v13

    .line 822
    .line 823
    new-instance v1, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;

    .line 824
    .line 825
    invoke-direct {v1, v6}, Lcom/tom_roush/fontbox/cff/CFFCharset;-><init>(Z)V

    .line 826
    .line 827
    .line 828
    iput v15, v1, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;->g:I

    .line 829
    .line 830
    if-eqz v6, :cond_11

    .line 831
    .line 832
    const/4 v15, 0x0

    .line 833
    invoke-virtual {v1, v15, v15}, Lcom/tom_roush/fontbox/cff/CFFCharset;->a(II)V

    .line 834
    .line 835
    .line 836
    new-instance v5, Ljava/util/ArrayList;

    .line 837
    .line 838
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 839
    .line 840
    .line 841
    iput-object v5, v1, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;->h:Ljava/util/ArrayList;

    .line 842
    .line 843
    goto :goto_b

    .line 844
    :cond_11
    const/4 v15, 0x0

    .line 845
    invoke-virtual {v1, v15, v15, v4}, Lcom/tom_roush/fontbox/cff/CFFCharset;->b(IILjava/lang/String;)V

    .line 846
    .line 847
    .line 848
    :goto_b
    const/4 v5, 0x1

    .line 849
    :goto_c
    if-ge v5, v9, :cond_14

    .line 850
    .line 851
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 852
    .line 853
    .line 854
    move-result v8

    .line 855
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 856
    .line 857
    .line 858
    move-result v10

    .line 859
    if-nez v6, :cond_12

    .line 860
    .line 861
    const/4 v12, 0x0

    .line 862
    :goto_d
    add-int/lit8 v13, v10, 0x1

    .line 863
    .line 864
    if-ge v12, v13, :cond_13

    .line 865
    .line 866
    add-int v13, v8, v12

    .line 867
    .line 868
    add-int v15, v5, v12

    .line 869
    .line 870
    move/from16 v30, v12

    .line 871
    .line 872
    invoke-virtual {v0, v13}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 873
    .line 874
    .line 875
    move-result-object v12

    .line 876
    invoke-virtual {v1, v15, v13, v12}, Lcom/tom_roush/fontbox/cff/CFFCharset;->b(IILjava/lang/String;)V

    .line 877
    .line 878
    .line 879
    add-int/lit8 v12, v30, 0x1

    .line 880
    .line 881
    goto :goto_d

    .line 882
    :cond_12
    iget-object v12, v1, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;->h:Ljava/util/ArrayList;

    .line 883
    .line 884
    new-instance v13, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;

    .line 885
    .line 886
    invoke-direct {v13, v5, v8, v10}, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;-><init>(III)V

    .line 887
    .line 888
    .line 889
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 890
    .line 891
    .line 892
    :cond_13
    add-int/2addr v5, v10

    .line 893
    const/16 v18, 0x1

    .line 894
    .line 895
    add-int/lit8 v5, v5, 0x1

    .line 896
    .line 897
    goto :goto_c

    .line 898
    :cond_14
    move-object v9, v1

    .line 899
    goto :goto_12

    .line 900
    :cond_15
    move-object/from16 v29, v1

    .line 901
    .line 902
    move-object/from16 v28, v5

    .line 903
    .line 904
    move-object/from16 v27, v8

    .line 905
    .line 906
    move-object/from16 v31, v10

    .line 907
    .line 908
    move-object/from16 v25, v12

    .line 909
    .line 910
    move-object/from16 v26, v13

    .line 911
    .line 912
    new-instance v1, Lcom/tom_roush/fontbox/cff/CFFParser$Format0Charset;

    .line 913
    .line 914
    invoke-direct {v1, v6}, Lcom/tom_roush/fontbox/cff/CFFCharset;-><init>(Z)V

    .line 915
    .line 916
    .line 917
    iput v15, v1, Lcom/tom_roush/fontbox/cff/CFFParser$Format0Charset;->g:I

    .line 918
    .line 919
    if-eqz v6, :cond_16

    .line 920
    .line 921
    const/4 v15, 0x0

    .line 922
    invoke-virtual {v1, v15, v15}, Lcom/tom_roush/fontbox/cff/CFFCharset;->a(II)V

    .line 923
    .line 924
    .line 925
    goto :goto_e

    .line 926
    :cond_16
    const/4 v15, 0x0

    .line 927
    invoke-virtual {v1, v15, v15, v4}, Lcom/tom_roush/fontbox/cff/CFFCharset;->b(IILjava/lang/String;)V

    .line 928
    .line 929
    .line 930
    :goto_e
    const/4 v5, 0x1

    .line 931
    :goto_f
    if-ge v5, v9, :cond_14

    .line 932
    .line 933
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 934
    .line 935
    .line 936
    move-result v8

    .line 937
    if-eqz v6, :cond_17

    .line 938
    .line 939
    invoke-virtual {v1, v5, v8}, Lcom/tom_roush/fontbox/cff/CFFCharset;->a(II)V

    .line 940
    .line 941
    .line 942
    goto :goto_10

    .line 943
    :cond_17
    invoke-virtual {v0, v8}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 944
    .line 945
    .line 946
    move-result-object v10

    .line 947
    invoke-virtual {v1, v5, v8, v10}, Lcom/tom_roush/fontbox/cff/CFFCharset;->b(IILjava/lang/String;)V

    .line 948
    .line 949
    .line 950
    :goto_10
    add-int/lit8 v5, v5, 0x1

    .line 951
    .line 952
    goto :goto_f

    .line 953
    :cond_18
    move-object/from16 v29, v1

    .line 954
    .line 955
    move-object/from16 v28, v5

    .line 956
    .line 957
    move-object/from16 v27, v8

    .line 958
    .line 959
    move/from16 v24, v9

    .line 960
    .line 961
    move-object/from16 v31, v10

    .line 962
    .line 963
    move-object/from16 v25, v12

    .line 964
    .line 965
    move-object/from16 v26, v13

    .line 966
    .line 967
    if-eqz v6, :cond_19

    .line 968
    .line 969
    new-instance v9, Lcom/tom_roush/fontbox/cff/CFFParser$EmptyCharset;

    .line 970
    .line 971
    array-length v1, v3

    .line 972
    const/4 v15, 0x1

    .line 973
    invoke-direct {v9, v15}, Lcom/tom_roush/fontbox/cff/CFFCharset;-><init>(Z)V

    .line 974
    .line 975
    .line 976
    const/4 v15, 0x0

    .line 977
    invoke-virtual {v9, v15, v15}, Lcom/tom_roush/fontbox/cff/CFFCharset;->a(II)V

    .line 978
    .line 979
    .line 980
    const/4 v5, 0x1

    .line 981
    :goto_11
    if-gt v5, v1, :cond_1a

    .line 982
    .line 983
    invoke-virtual {v9, v5, v5}, Lcom/tom_roush/fontbox/cff/CFFCharset;->a(II)V

    .line 984
    .line 985
    .line 986
    add-int/lit8 v5, v5, 0x1

    .line 987
    .line 988
    goto :goto_11

    .line 989
    :cond_19
    sget-object v9, Lcom/tom_roush/fontbox/cff/CFFISOAdobeCharset;->h:Lcom/tom_roush/fontbox/cff/CFFISOAdobeCharset;

    .line 990
    .line 991
    :cond_1a
    :goto_12
    iput-object v9, v7, Lcom/tom_roush/fontbox/cff/CFFFont;->k:Lcom/tom_roush/fontbox/cff/CFFCharset;

    .line 992
    .line 993
    iput-object v3, v7, Lcom/tom_roush/fontbox/cff/CFFFont;->l:[[B

    .line 994
    .line 995
    const-string v1, "Private"

    .line 996
    .line 997
    const-string v5, "Subrs"

    .line 998
    .line 999
    if-eqz v6, :cond_2d

    .line 1000
    .line 1001
    move-object v4, v7

    .line 1002
    check-cast v4, Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 1003
    .line 1004
    array-length v3, v3

    .line 1005
    const-string v6, "FDArray"

    .line 1006
    .line 1007
    invoke-virtual {v11, v6}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1008
    .line 1009
    .line 1010
    move-result-object v6

    .line 1011
    if-eqz v6, :cond_2c

    .line 1012
    .line 1013
    invoke-virtual {v6}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b()Z

    .line 1014
    .line 1015
    .line 1016
    move-result v8

    .line 1017
    if-eqz v8, :cond_2c

    .line 1018
    .line 1019
    const/4 v15, 0x0

    .line 1020
    invoke-virtual {v6, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 1021
    .line 1022
    .line 1023
    move-result-object v6

    .line 1024
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    .line 1025
    .line 1026
    .line 1027
    move-result v6

    .line 1028
    iput v6, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1029
    .line 1030
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->d(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[[B

    .line 1031
    .line 1032
    .line 1033
    move-result-object v6

    .line 1034
    if-eqz v6, :cond_2b

    .line 1035
    .line 1036
    new-instance v8, Ljava/util/LinkedList;

    .line 1037
    .line 1038
    invoke-direct {v8}, Ljava/util/LinkedList;-><init>()V

    .line 1039
    .line 1040
    .line 1041
    new-instance v9, Ljava/util/LinkedList;

    .line 1042
    .line 1043
    invoke-direct {v9}, Ljava/util/LinkedList;-><init>()V

    .line 1044
    .line 1045
    .line 1046
    array-length v10, v6

    .line 1047
    const/4 v12, 0x0

    .line 1048
    :goto_13
    if-ge v12, v10, :cond_21

    .line 1049
    .line 1050
    aget-object v13, v6, v12

    .line 1051
    .line 1052
    new-instance v15, Lcom/tom_roush/fontbox/cff/CFFDataInput;

    .line 1053
    .line 1054
    invoke-direct {v15, v13}, Lcom/tom_roush/fontbox/cff/DataInput;-><init>([B)V

    .line 1055
    .line 1056
    .line 1057
    new-instance v13, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;

    .line 1058
    .line 1059
    invoke-direct {v13}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;-><init>()V

    .line 1060
    .line 1061
    .line 1062
    move-object/from16 v30, v6

    .line 1063
    .line 1064
    :goto_14
    iget v6, v15, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1065
    .line 1066
    move/from16 v32, v10

    .line 1067
    .line 1068
    iget-object v10, v15, Lcom/tom_roush/fontbox/cff/DataInput;->a:[B

    .line 1069
    .line 1070
    array-length v10, v10

    .line 1071
    if-ge v6, v10, :cond_1c

    .line 1072
    .line 1073
    invoke-static {v15}, Lcom/tom_roush/fontbox/cff/CFFParser;->c(Lcom/tom_roush/fontbox/cff/CFFDataInput;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1074
    .line 1075
    .line 1076
    move-result-object v6

    .line 1077
    iget-object v10, v6, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b:Lcom/tom_roush/fontbox/cff/CFFOperator;

    .line 1078
    .line 1079
    if-eqz v10, :cond_1b

    .line 1080
    .line 1081
    move/from16 v33, v12

    .line 1082
    .line 1083
    iget-object v12, v13, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a:Ljava/util/HashMap;

    .line 1084
    .line 1085
    iget-object v10, v10, Lcom/tom_roush/fontbox/cff/CFFOperator;->b:Ljava/lang/String;

    .line 1086
    .line 1087
    invoke-virtual {v12, v10, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1088
    .line 1089
    .line 1090
    goto :goto_15

    .line 1091
    :cond_1b
    move/from16 v33, v12

    .line 1092
    .line 1093
    :goto_15
    move/from16 v10, v32

    .line 1094
    .line 1095
    move/from16 v12, v33

    .line 1096
    .line 1097
    goto :goto_14

    .line 1098
    :cond_1c
    move/from16 v33, v12

    .line 1099
    .line 1100
    invoke-virtual {v13, v1}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1101
    .line 1102
    .line 1103
    move-result-object v6

    .line 1104
    if-eqz v6, :cond_20

    .line 1105
    .line 1106
    iget-object v10, v6, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a:Ljava/util/ArrayList;

    .line 1107
    .line 1108
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 1109
    .line 1110
    .line 1111
    move-result v10

    .line 1112
    const/4 v15, 0x2

    .line 1113
    if-lt v10, v15, :cond_20

    .line 1114
    .line 1115
    new-instance v10, Ljava/util/LinkedHashMap;

    .line 1116
    .line 1117
    const/4 v12, 0x4

    .line 1118
    invoke-direct {v10, v12}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 1119
    .line 1120
    .line 1121
    const-string v12, "FontName"

    .line 1122
    .line 1123
    invoke-virtual {v0, v13, v12}, Lcom/tom_roush/fontbox/cff/CFFParser;->a(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;Ljava/lang/String;)Ljava/lang/String;

    .line 1124
    .line 1125
    .line 1126
    move-result-object v15

    .line 1127
    invoke-interface {v10, v12, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1128
    .line 1129
    .line 1130
    const-string v12, "FontType"

    .line 1131
    .line 1132
    invoke-virtual {v13, v12, v14}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 1133
    .line 1134
    .line 1135
    move-result-object v15

    .line 1136
    invoke-interface {v10, v12, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1137
    .line 1138
    .line 1139
    move-object/from16 v12, v31

    .line 1140
    .line 1141
    const/4 v15, 0x0

    .line 1142
    move-object/from16 v31, v1

    .line 1143
    .line 1144
    invoke-virtual {v13, v12, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 1145
    .line 1146
    .line 1147
    move-result-object v1

    .line 1148
    invoke-interface {v10, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1149
    .line 1150
    .line 1151
    move-object/from16 v1, v29

    .line 1152
    .line 1153
    invoke-virtual {v13, v1, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 1154
    .line 1155
    .line 1156
    move-result-object v13

    .line 1157
    invoke-interface {v10, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1158
    .line 1159
    .line 1160
    invoke-virtual {v9, v10}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1161
    .line 1162
    .line 1163
    const/4 v15, 0x1

    .line 1164
    invoke-virtual {v6, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 1165
    .line 1166
    .line 1167
    move-result-object v10

    .line 1168
    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    .line 1169
    .line 1170
    .line 1171
    move-result v10

    .line 1172
    iput v10, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1173
    .line 1174
    const/4 v15, 0x0

    .line 1175
    invoke-virtual {v6, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 1176
    .line 1177
    .line 1178
    move-result-object v6

    .line 1179
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    .line 1180
    .line 1181
    .line 1182
    move-result v6

    .line 1183
    new-instance v13, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;

    .line 1184
    .line 1185
    invoke-direct {v13}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;-><init>()V

    .line 1186
    .line 1187
    .line 1188
    iget v15, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1189
    .line 1190
    add-int/2addr v15, v6

    .line 1191
    :goto_16
    iget v6, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1192
    .line 1193
    if-ge v6, v15, :cond_1e

    .line 1194
    .line 1195
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->c(Lcom/tom_roush/fontbox/cff/CFFDataInput;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1196
    .line 1197
    .line 1198
    move-result-object v6

    .line 1199
    move/from16 v29, v10

    .line 1200
    .line 1201
    iget-object v10, v6, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b:Lcom/tom_roush/fontbox/cff/CFFOperator;

    .line 1202
    .line 1203
    if-eqz v10, :cond_1d

    .line 1204
    .line 1205
    move-object/from16 v34, v12

    .line 1206
    .line 1207
    iget-object v12, v13, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a:Ljava/util/HashMap;

    .line 1208
    .line 1209
    iget-object v10, v10, Lcom/tom_roush/fontbox/cff/CFFOperator;->b:Ljava/lang/String;

    .line 1210
    .line 1211
    invoke-virtual {v12, v10, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1212
    .line 1213
    .line 1214
    goto :goto_17

    .line 1215
    :cond_1d
    move-object/from16 v34, v12

    .line 1216
    .line 1217
    :goto_17
    move/from16 v10, v29

    .line 1218
    .line 1219
    move-object/from16 v12, v34

    .line 1220
    .line 1221
    goto :goto_16

    .line 1222
    :cond_1e
    move/from16 v29, v10

    .line 1223
    .line 1224
    move-object/from16 v34, v12

    .line 1225
    .line 1226
    invoke-static {v13}, Lcom/tom_roush/fontbox/cff/CFFParser;->g(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;)Ljava/util/LinkedHashMap;

    .line 1227
    .line 1228
    .line 1229
    move-result-object v6

    .line 1230
    invoke-virtual {v8, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1231
    .line 1232
    .line 1233
    invoke-virtual {v13, v5, v14}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 1234
    .line 1235
    .line 1236
    move-result-object v10

    .line 1237
    instance-of v12, v10, Ljava/lang/Integer;

    .line 1238
    .line 1239
    if-eqz v12, :cond_1f

    .line 1240
    .line 1241
    check-cast v10, Ljava/lang/Integer;

    .line 1242
    .line 1243
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 1244
    .line 1245
    .line 1246
    move-result v12

    .line 1247
    if-lez v12, :cond_1f

    .line 1248
    .line 1249
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 1250
    .line 1251
    .line 1252
    move-result v10

    .line 1253
    add-int v10, v10, v29

    .line 1254
    .line 1255
    iput v10, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1256
    .line 1257
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->d(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[[B

    .line 1258
    .line 1259
    .line 1260
    move-result-object v10

    .line 1261
    invoke-interface {v6, v5, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1262
    .line 1263
    .line 1264
    :cond_1f
    add-int/lit8 v12, v33, 0x1

    .line 1265
    .line 1266
    move-object/from16 v29, v1

    .line 1267
    .line 1268
    move-object/from16 v6, v30

    .line 1269
    .line 1270
    move-object/from16 v1, v31

    .line 1271
    .line 1272
    move/from16 v10, v32

    .line 1273
    .line 1274
    move-object/from16 v31, v34

    .line 1275
    .line 1276
    goto/16 :goto_13

    .line 1277
    .line 1278
    :cond_20
    const-string v0, "Font DICT invalid without \"Private\" entry"

    .line 1279
    .line 1280
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 1281
    .line 1282
    .line 1283
    const/16 v16, 0x0

    .line 1284
    .line 1285
    return-object v16

    .line 1286
    :cond_21
    move-object/from16 v1, v29

    .line 1287
    .line 1288
    const-string v5, "FDSelect"

    .line 1289
    .line 1290
    invoke-virtual {v11, v5}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1291
    .line 1292
    .line 1293
    move-result-object v5

    .line 1294
    if-eqz v5, :cond_2a

    .line 1295
    .line 1296
    invoke-virtual {v5}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b()Z

    .line 1297
    .line 1298
    .line 1299
    move-result v6

    .line 1300
    if-eqz v6, :cond_2a

    .line 1301
    .line 1302
    const/4 v15, 0x0

    .line 1303
    invoke-virtual {v5, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v5

    .line 1307
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    .line 1308
    .line 1309
    .line 1310
    move-result v5

    .line 1311
    iput v5, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1312
    .line 1313
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1314
    .line 1315
    .line 1316
    move-result v5

    .line 1317
    if-eqz v5, :cond_24

    .line 1318
    .line 1319
    move/from16 v6, v22

    .line 1320
    .line 1321
    if-ne v5, v6, :cond_23

    .line 1322
    .line 1323
    new-instance v3, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;

    .line 1324
    .line 1325
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1326
    .line 1327
    .line 1328
    iput v5, v3, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->a:I

    .line 1329
    .line 1330
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 1331
    .line 1332
    .line 1333
    move-result v5

    .line 1334
    iput v5, v3, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->b:I

    .line 1335
    .line 1336
    new-array v5, v5, [Lcom/tom_roush/fontbox/cff/CFFParser$Range3;

    .line 1337
    .line 1338
    iput-object v5, v3, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->c:[Lcom/tom_roush/fontbox/cff/CFFParser$Range3;

    .line 1339
    .line 1340
    const/4 v5, 0x0

    .line 1341
    :goto_18
    iget v6, v3, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->b:I

    .line 1342
    .line 1343
    if-ge v5, v6, :cond_22

    .line 1344
    .line 1345
    new-instance v6, Lcom/tom_roush/fontbox/cff/CFFParser$Range3;

    .line 1346
    .line 1347
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 1348
    .line 1349
    .line 1350
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 1351
    .line 1352
    .line 1353
    move-result v10

    .line 1354
    iput v10, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Range3;->a:I

    .line 1355
    .line 1356
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1357
    .line 1358
    .line 1359
    move-result v10

    .line 1360
    iput v10, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Range3;->b:I

    .line 1361
    .line 1362
    iget-object v10, v3, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->c:[Lcom/tom_roush/fontbox/cff/CFFParser$Range3;

    .line 1363
    .line 1364
    aput-object v6, v10, v5

    .line 1365
    .line 1366
    add-int/lit8 v5, v5, 0x1

    .line 1367
    .line 1368
    goto :goto_18

    .line 1369
    :cond_22
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 1370
    .line 1371
    .line 1372
    move-result v5

    .line 1373
    iput v5, v3, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->d:I

    .line 1374
    .line 1375
    goto :goto_1a

    .line 1376
    :cond_23
    invoke-static {}, Lyf0;->d()V

    .line 1377
    .line 1378
    .line 1379
    const/16 v16, 0x0

    .line 1380
    .line 1381
    return-object v16

    .line 1382
    :cond_24
    new-instance v5, Lcom/tom_roush/fontbox/cff/CFFParser$Format0FDSelect;

    .line 1383
    .line 1384
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1385
    .line 1386
    .line 1387
    new-array v3, v3, [I

    .line 1388
    .line 1389
    iput-object v3, v5, Lcom/tom_roush/fontbox/cff/CFFParser$Format0FDSelect;->a:[I

    .line 1390
    .line 1391
    const/4 v3, 0x0

    .line 1392
    :goto_19
    iget-object v6, v5, Lcom/tom_roush/fontbox/cff/CFFParser$Format0FDSelect;->a:[I

    .line 1393
    .line 1394
    array-length v10, v6

    .line 1395
    if-ge v3, v10, :cond_25

    .line 1396
    .line 1397
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1398
    .line 1399
    .line 1400
    move-result v10

    .line 1401
    aput v10, v6, v3

    .line 1402
    .line 1403
    add-int/lit8 v3, v3, 0x1

    .line 1404
    .line 1405
    goto :goto_19

    .line 1406
    :cond_25
    move-object v3, v5

    .line 1407
    :goto_1a
    iput-object v8, v4, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->q:Ljava/util/LinkedList;

    .line 1408
    .line 1409
    iput-object v3, v4, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->r:Lcom/tom_roush/fontbox/cff/FDSelect;

    .line 1410
    .line 1411
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    .line 1412
    .line 1413
    .line 1414
    move-result v3

    .line 1415
    if-nez v3, :cond_26

    .line 1416
    .line 1417
    const/4 v15, 0x0

    .line 1418
    invoke-virtual {v9, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 1419
    .line 1420
    .line 1421
    move-result-object v3

    .line 1422
    check-cast v3, Ljava/util/Map;

    .line 1423
    .line 1424
    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 1425
    .line 1426
    .line 1427
    move-result v3

    .line 1428
    if-eqz v3, :cond_26

    .line 1429
    .line 1430
    invoke-virtual {v9, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 1431
    .line 1432
    .line 1433
    move-result-object v3

    .line 1434
    check-cast v3, Ljava/util/Map;

    .line 1435
    .line 1436
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1437
    .line 1438
    .line 1439
    move-result-object v3

    .line 1440
    check-cast v3, Ljava/util/List;

    .line 1441
    .line 1442
    :goto_1b
    const/4 v15, 0x0

    .line 1443
    goto :goto_1c

    .line 1444
    :cond_26
    const/4 v3, 0x0

    .line 1445
    goto :goto_1b

    .line 1446
    :goto_1c
    invoke-virtual {v11, v1, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 1447
    .line 1448
    .line 1449
    move-result-object v4

    .line 1450
    if-nez v4, :cond_29

    .line 1451
    .line 1452
    if-eqz v3, :cond_27

    .line 1453
    .line 1454
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1455
    .line 1456
    .line 1457
    :goto_1d
    move-object/from16 v3, v28

    .line 1458
    .line 1459
    const/4 v15, 0x0

    .line 1460
    goto/16 :goto_26

    .line 1461
    .line 1462
    :cond_27
    const/4 v3, 0x6

    .line 1463
    new-array v3, v3, [Ljava/lang/Number;

    .line 1464
    .line 1465
    const/4 v15, 0x0

    .line 1466
    aput-object v25, v3, v15

    .line 1467
    .line 1468
    const/16 v18, 0x1

    .line 1469
    .line 1470
    aput-object v26, v3, v18

    .line 1471
    .line 1472
    const/4 v12, 0x2

    .line 1473
    aput-object v26, v3, v12

    .line 1474
    .line 1475
    const/16 v22, 0x3

    .line 1476
    .line 1477
    aput-object v25, v3, v22

    .line 1478
    .line 1479
    const/4 v12, 0x4

    .line 1480
    aput-object v26, v3, v12

    .line 1481
    .line 1482
    aput-object v26, v3, v20

    .line 1483
    .line 1484
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 1485
    .line 1486
    .line 1487
    move-result-object v3

    .line 1488
    invoke-virtual {v11, v1, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 1489
    .line 1490
    .line 1491
    move-result-object v3

    .line 1492
    invoke-virtual {v7, v3, v1}, Lcom/tom_roush/fontbox/cff/CFFFont;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1493
    .line 1494
    .line 1495
    :cond_28
    :goto_1e
    move-object/from16 v3, v28

    .line 1496
    .line 1497
    goto/16 :goto_26

    .line 1498
    .line 1499
    :cond_29
    const/4 v15, 0x0

    .line 1500
    if-eqz v3, :cond_28

    .line 1501
    .line 1502
    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1503
    .line 1504
    .line 1505
    move-result-object v1

    .line 1506
    check-cast v1, Ljava/lang/Number;

    .line 1507
    .line 1508
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    .line 1509
    .line 1510
    .line 1511
    move-result-wide v5

    .line 1512
    const/4 v15, 0x1

    .line 1513
    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1514
    .line 1515
    .line 1516
    move-result-object v1

    .line 1517
    check-cast v1, Ljava/lang/Number;

    .line 1518
    .line 1519
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    .line 1520
    .line 1521
    .line 1522
    move-result-wide v8

    .line 1523
    const/4 v15, 0x2

    .line 1524
    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1525
    .line 1526
    .line 1527
    move-result-object v1

    .line 1528
    check-cast v1, Ljava/lang/Number;

    .line 1529
    .line 1530
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    .line 1531
    .line 1532
    .line 1533
    move-result-wide v10

    .line 1534
    const/4 v1, 0x3

    .line 1535
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1536
    .line 1537
    .line 1538
    move-result-object v12

    .line 1539
    check-cast v12, Ljava/lang/Number;

    .line 1540
    .line 1541
    invoke-virtual {v12}, Ljava/lang/Number;->doubleValue()D

    .line 1542
    .line 1543
    .line 1544
    move-result-wide v12

    .line 1545
    const/4 v1, 0x4

    .line 1546
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1547
    .line 1548
    .line 1549
    move-result-object v14

    .line 1550
    check-cast v14, Ljava/lang/Number;

    .line 1551
    .line 1552
    invoke-virtual {v14}, Ljava/lang/Number;->doubleValue()D

    .line 1553
    .line 1554
    .line 1555
    move-result-wide v14

    .line 1556
    move/from16 v1, v20

    .line 1557
    .line 1558
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1559
    .line 1560
    .line 1561
    move-result-object v21

    .line 1562
    check-cast v21, Ljava/lang/Number;

    .line 1563
    .line 1564
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->doubleValue()D

    .line 1565
    .line 1566
    .line 1567
    move-result-wide v25

    .line 1568
    const/4 v1, 0x0

    .line 1569
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1570
    .line 1571
    .line 1572
    move-result-object v21

    .line 1573
    check-cast v21, Ljava/lang/Number;

    .line 1574
    .line 1575
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->doubleValue()D

    .line 1576
    .line 1577
    .line 1578
    move-result-wide v29

    .line 1579
    const/4 v1, 0x1

    .line 1580
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1581
    .line 1582
    .line 1583
    move-result-object v21

    .line 1584
    check-cast v21, Ljava/lang/Number;

    .line 1585
    .line 1586
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->doubleValue()D

    .line 1587
    .line 1588
    .line 1589
    move-result-wide v31

    .line 1590
    const/4 v1, 0x2

    .line 1591
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1592
    .line 1593
    .line 1594
    move-result-object v21

    .line 1595
    check-cast v21, Ljava/lang/Number;

    .line 1596
    .line 1597
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->doubleValue()D

    .line 1598
    .line 1599
    .line 1600
    move-result-wide v33

    .line 1601
    const/4 v1, 0x3

    .line 1602
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1603
    .line 1604
    .line 1605
    move-result-object v21

    .line 1606
    check-cast v21, Ljava/lang/Number;

    .line 1607
    .line 1608
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->doubleValue()D

    .line 1609
    .line 1610
    .line 1611
    move-result-wide v35

    .line 1612
    const/4 v1, 0x4

    .line 1613
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1614
    .line 1615
    .line 1616
    move-result-object v21

    .line 1617
    check-cast v21, Ljava/lang/Number;

    .line 1618
    .line 1619
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->doubleValue()D

    .line 1620
    .line 1621
    .line 1622
    move-result-wide v37

    .line 1623
    const/4 v1, 0x5

    .line 1624
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1625
    .line 1626
    .line 1627
    move-result-object v3

    .line 1628
    check-cast v3, Ljava/lang/Number;

    .line 1629
    .line 1630
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    .line 1631
    .line 1632
    .line 1633
    move-result-wide v39

    .line 1634
    mul-double v41, v5, v29

    .line 1635
    .line 1636
    mul-double v43, v8, v33

    .line 1637
    .line 1638
    add-double v43, v43, v41

    .line 1639
    .line 1640
    invoke-static/range {v43 .. v44}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 1641
    .line 1642
    .line 1643
    move-result-object v1

    .line 1644
    const/4 v3, 0x0

    .line 1645
    invoke-interface {v4, v3, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1646
    .line 1647
    .line 1648
    mul-double v5, v5, v31

    .line 1649
    .line 1650
    mul-double/2addr v8, v12

    .line 1651
    add-double/2addr v8, v5

    .line 1652
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 1653
    .line 1654
    .line 1655
    move-result-object v1

    .line 1656
    const/4 v3, 0x1

    .line 1657
    invoke-interface {v4, v3, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1658
    .line 1659
    .line 1660
    mul-double v5, v10, v29

    .line 1661
    .line 1662
    mul-double v8, v12, v33

    .line 1663
    .line 1664
    add-double/2addr v8, v5

    .line 1665
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 1666
    .line 1667
    .line 1668
    move-result-object v1

    .line 1669
    const/4 v3, 0x2

    .line 1670
    invoke-interface {v4, v3, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1671
    .line 1672
    .line 1673
    mul-double v10, v10, v31

    .line 1674
    .line 1675
    mul-double v12, v12, v35

    .line 1676
    .line 1677
    add-double/2addr v12, v10

    .line 1678
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 1679
    .line 1680
    .line 1681
    move-result-object v1

    .line 1682
    const/4 v6, 0x3

    .line 1683
    invoke-interface {v4, v6, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1684
    .line 1685
    .line 1686
    mul-double v29, v29, v14

    .line 1687
    .line 1688
    mul-double v33, v33, v25

    .line 1689
    .line 1690
    add-double v33, v33, v29

    .line 1691
    .line 1692
    add-double v33, v33, v37

    .line 1693
    .line 1694
    invoke-static/range {v33 .. v34}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 1695
    .line 1696
    .line 1697
    move-result-object v1

    .line 1698
    const/4 v12, 0x4

    .line 1699
    invoke-interface {v4, v12, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1700
    .line 1701
    .line 1702
    mul-double v14, v14, v31

    .line 1703
    .line 1704
    mul-double v25, v25, v35

    .line 1705
    .line 1706
    add-double v25, v25, v14

    .line 1707
    .line 1708
    add-double v25, v25, v39

    .line 1709
    .line 1710
    invoke-static/range {v25 .. v26}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 1711
    .line 1712
    .line 1713
    move-result-object v1

    .line 1714
    const/4 v3, 0x5

    .line 1715
    invoke-interface {v4, v3, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1716
    .line 1717
    .line 1718
    goto/16 :goto_1d

    .line 1719
    .line 1720
    :cond_2a
    const-string v0, "FDSelect is missing or empty"

    .line 1721
    .line 1722
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 1723
    .line 1724
    .line 1725
    const/16 v16, 0x0

    .line 1726
    .line 1727
    return-object v16

    .line 1728
    :cond_2b
    const/16 v16, 0x0

    .line 1729
    .line 1730
    const-string v0, "Font dict index is missing for a CIDKeyed Font"

    .line 1731
    .line 1732
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 1733
    .line 1734
    .line 1735
    return-object v16

    .line 1736
    :cond_2c
    const/16 v16, 0x0

    .line 1737
    .line 1738
    const-string v0, "FDArray is missing for a CIDKeyed Font."

    .line 1739
    .line 1740
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 1741
    .line 1742
    .line 1743
    return-object v16

    .line 1744
    :cond_2d
    move-object/from16 v31, v1

    .line 1745
    .line 1746
    const/4 v12, 0x4

    .line 1747
    move-object v1, v7

    .line 1748
    check-cast v1, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 1749
    .line 1750
    const-string v3, "Encoding"

    .line 1751
    .line 1752
    invoke-virtual {v11, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1753
    .line 1754
    .line 1755
    move-result-object v3

    .line 1756
    if-eqz v3, :cond_2e

    .line 1757
    .line 1758
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b()Z

    .line 1759
    .line 1760
    .line 1761
    move-result v6

    .line 1762
    if-eqz v6, :cond_2e

    .line 1763
    .line 1764
    const/4 v15, 0x0

    .line 1765
    invoke-virtual {v3, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 1766
    .line 1767
    .line 1768
    move-result-object v3

    .line 1769
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 1770
    .line 1771
    .line 1772
    move-result v3

    .line 1773
    goto :goto_1f

    .line 1774
    :cond_2e
    const/4 v3, 0x0

    .line 1775
    :goto_1f
    if-eqz v3, :cond_35

    .line 1776
    .line 1777
    const/4 v15, 0x1

    .line 1778
    if-eq v3, v15, :cond_34

    .line 1779
    .line 1780
    iput v3, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1781
    .line 1782
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1783
    .line 1784
    .line 1785
    move-result v3

    .line 1786
    and-int/lit8 v6, v3, 0x7f

    .line 1787
    .line 1788
    if-eqz v6, :cond_32

    .line 1789
    .line 1790
    if-ne v6, v15, :cond_31

    .line 1791
    .line 1792
    new-instance v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Encoding;

    .line 1793
    .line 1794
    invoke-direct {v6}, Lcom/tom_roush/fontbox/encoding/Encoding;-><init>()V

    .line 1795
    .line 1796
    .line 1797
    iput v3, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Encoding;->d:I

    .line 1798
    .line 1799
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1800
    .line 1801
    .line 1802
    move-result v8

    .line 1803
    iput v8, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Encoding;->e:I

    .line 1804
    .line 1805
    const/4 v15, 0x0

    .line 1806
    invoke-virtual {v6, v15, v4}, Lcom/tom_roush/fontbox/encoding/Encoding;->a(ILjava/lang/String;)V

    .line 1807
    .line 1808
    .line 1809
    const/4 v4, 0x1

    .line 1810
    const/4 v8, 0x0

    .line 1811
    :goto_20
    iget v10, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Encoding;->e:I

    .line 1812
    .line 1813
    if-ge v8, v10, :cond_30

    .line 1814
    .line 1815
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1816
    .line 1817
    .line 1818
    move-result v10

    .line 1819
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1820
    .line 1821
    .line 1822
    move-result v13

    .line 1823
    const/4 v15, 0x0

    .line 1824
    :goto_21
    if-gt v15, v13, :cond_2f

    .line 1825
    .line 1826
    invoke-virtual {v9, v4}, Lcom/tom_roush/fontbox/cff/CFFCharset;->e(I)I

    .line 1827
    .line 1828
    .line 1829
    move-result v12

    .line 1830
    move/from16 v20, v4

    .line 1831
    .line 1832
    add-int v4, v10, v15

    .line 1833
    .line 1834
    invoke-virtual {v0, v12}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 1835
    .line 1836
    .line 1837
    move-result-object v12

    .line 1838
    invoke-virtual {v6, v4, v12}, Lcom/tom_roush/fontbox/encoding/Encoding;->a(ILjava/lang/String;)V

    .line 1839
    .line 1840
    .line 1841
    add-int/lit8 v4, v20, 0x1

    .line 1842
    .line 1843
    add-int/lit8 v15, v15, 0x1

    .line 1844
    .line 1845
    const/4 v12, 0x4

    .line 1846
    goto :goto_21

    .line 1847
    :cond_2f
    move/from16 v20, v4

    .line 1848
    .line 1849
    add-int/lit8 v8, v8, 0x1

    .line 1850
    .line 1851
    const/4 v12, 0x4

    .line 1852
    goto :goto_20

    .line 1853
    :cond_30
    and-int/lit16 v3, v3, 0x80

    .line 1854
    .line 1855
    if-eqz v3, :cond_36

    .line 1856
    .line 1857
    invoke-virtual {v0, v2, v6}, Lcom/tom_roush/fontbox/cff/CFFParser;->j(Lcom/tom_roush/fontbox/cff/CFFDataInput;Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding;)V

    .line 1858
    .line 1859
    .line 1860
    goto :goto_23

    .line 1861
    :cond_31
    const-string v0, "Invalid encoding base format "

    .line 1862
    .line 1863
    invoke-static {v6, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 1864
    .line 1865
    .line 1866
    move-result-object v0

    .line 1867
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 1868
    .line 1869
    .line 1870
    const/16 v16, 0x0

    .line 1871
    .line 1872
    return-object v16

    .line 1873
    :cond_32
    new-instance v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format0Encoding;

    .line 1874
    .line 1875
    invoke-direct {v6}, Lcom/tom_roush/fontbox/encoding/Encoding;-><init>()V

    .line 1876
    .line 1877
    .line 1878
    iput v3, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format0Encoding;->d:I

    .line 1879
    .line 1880
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1881
    .line 1882
    .line 1883
    move-result v8

    .line 1884
    iput v8, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format0Encoding;->e:I

    .line 1885
    .line 1886
    const/4 v15, 0x0

    .line 1887
    invoke-virtual {v6, v15, v4}, Lcom/tom_roush/fontbox/encoding/Encoding;->a(ILjava/lang/String;)V

    .line 1888
    .line 1889
    .line 1890
    const/4 v4, 0x1

    .line 1891
    :goto_22
    iget v8, v6, Lcom/tom_roush/fontbox/cff/CFFParser$Format0Encoding;->e:I

    .line 1892
    .line 1893
    if-gt v4, v8, :cond_33

    .line 1894
    .line 1895
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 1896
    .line 1897
    .line 1898
    move-result v8

    .line 1899
    invoke-virtual {v9, v4}, Lcom/tom_roush/fontbox/cff/CFFCharset;->e(I)I

    .line 1900
    .line 1901
    .line 1902
    move-result v10

    .line 1903
    invoke-virtual {v0, v10}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 1904
    .line 1905
    .line 1906
    move-result-object v10

    .line 1907
    invoke-virtual {v6, v8, v10}, Lcom/tom_roush/fontbox/encoding/Encoding;->a(ILjava/lang/String;)V

    .line 1908
    .line 1909
    .line 1910
    add-int/lit8 v4, v4, 0x1

    .line 1911
    .line 1912
    goto :goto_22

    .line 1913
    :cond_33
    and-int/lit16 v3, v3, 0x80

    .line 1914
    .line 1915
    if-eqz v3, :cond_36

    .line 1916
    .line 1917
    invoke-virtual {v0, v2, v6}, Lcom/tom_roush/fontbox/cff/CFFParser;->j(Lcom/tom_roush/fontbox/cff/CFFDataInput;Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding;)V

    .line 1918
    .line 1919
    .line 1920
    goto :goto_23

    .line 1921
    :cond_34
    sget-object v6, Lcom/tom_roush/fontbox/cff/CFFExpertEncoding;->c:Lcom/tom_roush/fontbox/cff/CFFExpertEncoding;

    .line 1922
    .line 1923
    goto :goto_23

    .line 1924
    :cond_35
    sget-object v6, Lcom/tom_roush/fontbox/cff/CFFStandardEncoding;->c:Lcom/tom_roush/fontbox/cff/CFFStandardEncoding;

    .line 1925
    .line 1926
    :cond_36
    :goto_23
    iput-object v6, v1, Lcom/tom_roush/fontbox/cff/CFFType1Font;->o:Lcom/tom_roush/fontbox/cff/CFFEncoding;

    .line 1927
    .line 1928
    move-object/from16 v3, v31

    .line 1929
    .line 1930
    invoke-virtual {v11, v3}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->d(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1931
    .line 1932
    .line 1933
    move-result-object v3

    .line 1934
    if-eqz v3, :cond_3b

    .line 1935
    .line 1936
    iget-object v4, v3, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a:Ljava/util/ArrayList;

    .line 1937
    .line 1938
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1939
    .line 1940
    .line 1941
    move-result v4

    .line 1942
    const/4 v15, 0x2

    .line 1943
    if-lt v4, v15, :cond_3b

    .line 1944
    .line 1945
    const/4 v15, 0x1

    .line 1946
    invoke-virtual {v3, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 1947
    .line 1948
    .line 1949
    move-result-object v4

    .line 1950
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 1951
    .line 1952
    .line 1953
    move-result v4

    .line 1954
    iput v4, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1955
    .line 1956
    const/4 v15, 0x0

    .line 1957
    invoke-virtual {v3, v15}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->a(I)Ljava/lang/Number;

    .line 1958
    .line 1959
    .line 1960
    move-result-object v3

    .line 1961
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 1962
    .line 1963
    .line 1964
    move-result v3

    .line 1965
    new-instance v6, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;

    .line 1966
    .line 1967
    invoke-direct {v6}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;-><init>()V

    .line 1968
    .line 1969
    .line 1970
    iget v8, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1971
    .line 1972
    add-int/2addr v8, v3

    .line 1973
    :cond_37
    :goto_24
    iget v3, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 1974
    .line 1975
    if-ge v3, v8, :cond_38

    .line 1976
    .line 1977
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->c(Lcom/tom_roush/fontbox/cff/CFFDataInput;)Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;

    .line 1978
    .line 1979
    .line 1980
    move-result-object v3

    .line 1981
    iget-object v9, v3, Lcom/tom_roush/fontbox/cff/CFFParser$DictData$Entry;->b:Lcom/tom_roush/fontbox/cff/CFFOperator;

    .line 1982
    .line 1983
    if-eqz v9, :cond_37

    .line 1984
    .line 1985
    iget-object v10, v6, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->a:Ljava/util/HashMap;

    .line 1986
    .line 1987
    iget-object v9, v9, Lcom/tom_roush/fontbox/cff/CFFOperator;->b:Ljava/lang/String;

    .line 1988
    .line 1989
    invoke-virtual {v10, v9, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1990
    .line 1991
    .line 1992
    goto :goto_24

    .line 1993
    :cond_38
    invoke-static {v6}, Lcom/tom_roush/fontbox/cff/CFFParser;->g(Lcom/tom_roush/fontbox/cff/CFFParser$DictData;)Ljava/util/LinkedHashMap;

    .line 1994
    .line 1995
    .line 1996
    move-result-object v3

    .line 1997
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 1998
    .line 1999
    .line 2000
    move-result-object v3

    .line 2001
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 2002
    .line 2003
    .line 2004
    move-result-object v3

    .line 2005
    :cond_39
    :goto_25
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 2006
    .line 2007
    .line 2008
    move-result v8

    .line 2009
    iget-object v9, v1, Lcom/tom_roush/fontbox/cff/CFFType1Font;->n:Ljava/util/LinkedHashMap;

    .line 2010
    .line 2011
    if-eqz v8, :cond_3a

    .line 2012
    .line 2013
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2014
    .line 2015
    .line 2016
    move-result-object v8

    .line 2017
    check-cast v8, Ljava/util/Map$Entry;

    .line 2018
    .line 2019
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 2020
    .line 2021
    .line 2022
    move-result-object v10

    .line 2023
    check-cast v10, Ljava/lang/String;

    .line 2024
    .line 2025
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 2026
    .line 2027
    .line 2028
    move-result-object v8

    .line 2029
    if-eqz v8, :cond_39

    .line 2030
    .line 2031
    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2032
    .line 2033
    .line 2034
    goto :goto_25

    .line 2035
    :cond_3a
    invoke-virtual {v6, v5, v14}, Lcom/tom_roush/fontbox/cff/CFFParser$DictData;->e(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    .line 2036
    .line 2037
    .line 2038
    move-result-object v1

    .line 2039
    instance-of v3, v1, Ljava/lang/Integer;

    .line 2040
    .line 2041
    if-eqz v3, :cond_28

    .line 2042
    .line 2043
    check-cast v1, Ljava/lang/Integer;

    .line 2044
    .line 2045
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 2046
    .line 2047
    .line 2048
    move-result v3

    .line 2049
    if-lez v3, :cond_28

    .line 2050
    .line 2051
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 2052
    .line 2053
    .line 2054
    move-result v1

    .line 2055
    add-int/2addr v1, v4

    .line 2056
    iput v1, v2, Lcom/tom_roush/fontbox/cff/DataInput;->b:I

    .line 2057
    .line 2058
    invoke-static {v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->d(Lcom/tom_roush/fontbox/cff/CFFDataInput;)[[B

    .line 2059
    .line 2060
    .line 2061
    move-result-object v1

    .line 2062
    if-eqz v1, :cond_28

    .line 2063
    .line 2064
    invoke-interface {v9, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2065
    .line 2066
    .line 2067
    goto/16 :goto_1e

    .line 2068
    .line 2069
    :goto_26
    iput-object v3, v7, Lcom/tom_roush/fontbox/cff/CFFFont;->m:[[B

    .line 2070
    .line 2071
    move-object/from16 v4, v27

    .line 2072
    .line 2073
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2074
    .line 2075
    .line 2076
    add-int/lit8 v9, v24, 0x1

    .line 2077
    .line 2078
    move-object v5, v3

    .line 2079
    move-object v8, v4

    .line 2080
    move v7, v15

    .line 2081
    move-object/from16 v1, v19

    .line 2082
    .line 2083
    move-object/from16 v4, v23

    .line 2084
    .line 2085
    const/4 v3, 0x4

    .line 2086
    const/4 v6, 0x0

    .line 2087
    goto/16 :goto_2

    .line 2088
    .line 2089
    :cond_3b
    const-string v0, "Private dictionary entry missing for font "

    .line 2090
    .line 2091
    iget-object v1, v1, Lcom/tom_roush/fontbox/cff/CFFFont;->c:Ljava/lang/String;

    .line 2092
    .line 2093
    invoke-static {v1, v0}, Lw9;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2094
    .line 2095
    .line 2096
    const/16 v16, 0x0

    .line 2097
    .line 2098
    return-object v16

    .line 2099
    :cond_3c
    const/16 v16, 0x0

    .line 2100
    .line 2101
    const-string v0, "CharStringsIndex is missing"

    .line 2102
    .line 2103
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 2104
    .line 2105
    .line 2106
    return-object v16

    .line 2107
    :cond_3d
    const/16 v16, 0x0

    .line 2108
    .line 2109
    const-string v0, "CharStrings is missing or empty"

    .line 2110
    .line 2111
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 2112
    .line 2113
    .line 2114
    return-object v16

    .line 2115
    :cond_3e
    const-string v0, "Synthetic Fonts are not supported"

    .line 2116
    .line 2117
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 2118
    .line 2119
    .line 2120
    return-object v16

    .line 2121
    :cond_3f
    move-object v4, v8

    .line 2122
    return-object v4

    .line 2123
    :cond_40
    move-object/from16 v16, v6

    .line 2124
    .line 2125
    const-string v0, "Name index missing in CFF font"

    .line 2126
    .line 2127
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 2128
    .line 2129
    .line 2130
    return-object v16

    .line 2131
    :cond_41
    move-object/from16 v16, v6

    .line 2132
    .line 2133
    const-string v0, "OpenType fonts containing a true type font are not supported."

    .line 2134
    .line 2135
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 2136
    .line 2137
    .line 2138
    return-object v16

    .line 2139
    :cond_42
    move-object/from16 v16, v6

    .line 2140
    .line 2141
    const-string v0, "True Type Collection fonts are not supported."

    .line 2142
    .line 2143
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 2144
    .line 2145
    .line 2146
    return-object v16
.end method

.method public final h(I)Ljava/lang/String;
    .locals 2

    .line 1
    if-ltz p1, :cond_2

    .line 2
    .line 3
    const/16 v0, 0x186

    .line 4
    .line 5
    if-gt p1, v0, :cond_0

    .line 6
    .line 7
    sget-object p0, Lcom/tom_roush/fontbox/cff/CFFStandardString;->a:[Ljava/lang/String;

    .line 8
    .line 9
    aget-object p0, p0, p1

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/fontbox/cff/CFFParser;->a:[Ljava/lang/String;

    .line 13
    .line 14
    if-eqz p0, :cond_1

    .line 15
    .line 16
    add-int/lit16 v0, p1, -0x187

    .line 17
    .line 18
    array-length v1, p0

    .line 19
    if-ge v0, v1, :cond_1

    .line 20
    .line 21
    aget-object p0, p0, v0

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_1
    const-string p0, "SID"

    .line 25
    .line 26
    invoke-static {p1, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0

    .line 31
    :cond_2
    const-string p0, "Invalid negative index when reading a string"

    .line 32
    .line 33
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const/4 p0, 0x0

    .line 37
    return-object p0
.end method

.method public final j(Lcom/tom_roush/fontbox/cff/CFFDataInput;Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-array v0, v0, [Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;

    .line 6
    .line 7
    iput-object v0, p2, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding;->c:[Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    :goto_0
    iget-object v1, p2, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding;->c:[Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;

    .line 11
    .line 12
    array-length v1, v1

    .line 13
    if-ge v0, v1, :cond_0

    .line 14
    .line 15
    new-instance v1, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;

    .line 16
    .line 17
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/cff/DataInput;->f()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    iput v2, v1, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;->a:I

    .line 25
    .line 26
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/cff/DataInput;->g()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    iput v2, v1, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;->b:I

    .line 31
    .line 32
    invoke-virtual {p0, v2}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    iget-object v2, p2, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding;->c:[Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;

    .line 36
    .line 37
    aput-object v1, v2, v0

    .line 38
    .line 39
    iget v2, v1, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;->a:I

    .line 40
    .line 41
    iget v1, v1, Lcom/tom_roush/fontbox/cff/CFFParser$CFFBuiltInEncoding$Supplement;->b:I

    .line 42
    .line 43
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cff/CFFParser;->h(I)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-virtual {p2, v2, v1}, Lcom/tom_roush/fontbox/encoding/Encoding;->a(ILjava/lang/String;)V

    .line 48
    .line 49
    .line 50
    add-int/lit8 v0, v0, 0x1

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v1, "["

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lcom/tom_roush/fontbox/cff/CFFParser;->b:Ljava/lang/String;

    .line 23
    .line 24
    const-string v1, "]"

    .line 25
    .line 26
    invoke-static {v0, p0, v1}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method
