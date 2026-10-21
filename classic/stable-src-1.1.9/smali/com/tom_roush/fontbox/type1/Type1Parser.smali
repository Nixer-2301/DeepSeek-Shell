.class final Lcom/tom_roush/fontbox/type1/Type1Parser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

.field public b:Lcom/tom_roush/fontbox/type1/Type1Font;


# direct methods
.method public static a(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    const/4 v2, 0x1

    .line 11
    sub-int/2addr v1, v2

    .line 12
    :goto_0
    if-ge v2, v1, :cond_2

    .line 13
    .line 14
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    check-cast v3, Lcom/tom_roush/fontbox/type1/Token;

    .line 19
    .line 20
    iget-object v4, v3, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 21
    .line 22
    sget-object v5, Lcom/tom_roush/fontbox/type1/Token$Kind;->l:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 23
    .line 24
    if-ne v4, v5, :cond_0

    .line 25
    .line 26
    iget-object v3, v3, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 27
    .line 28
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_0
    sget-object v5, Lcom/tom_roush/fontbox/type1/Token$Kind;->m:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 41
    .line 42
    if-ne v4, v5, :cond_1

    .line 43
    .line 44
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 59
    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v1, "Expected INTEGER or REAL but got "

    .line 63
    .line 64
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string v1, " at array position "

    .line 71
    .line 72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw p0

    .line 86
    :cond_2
    return-object v0
.end method

.method public static b([BII)[B
    .locals 5

    .line 1
    const/4 v0, -0x1

    .line 2
    if-ne p2, v0, :cond_0

    .line 3
    .line 4
    return-object p0

    .line 5
    :cond_0
    array-length v0, p0

    .line 6
    const/4 v1, 0x0

    .line 7
    if-eqz v0, :cond_4

    .line 8
    .line 9
    array-length v0, p0

    .line 10
    if-le p2, v0, :cond_1

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_1
    array-length v0, p0

    .line 14
    sub-int/2addr v0, p2

    .line 15
    new-array v0, v0, [B

    .line 16
    .line 17
    :goto_0
    array-length v2, p0

    .line 18
    if-ge v1, v2, :cond_3

    .line 19
    .line 20
    aget-byte v2, p0, v1

    .line 21
    .line 22
    and-int/lit16 v2, v2, 0xff

    .line 23
    .line 24
    shr-int/lit8 v3, p1, 0x8

    .line 25
    .line 26
    xor-int/2addr v3, v2

    .line 27
    if-lt v1, p2, :cond_2

    .line 28
    .line 29
    sub-int v4, v1, p2

    .line 30
    .line 31
    int-to-byte v3, v3

    .line 32
    aput-byte v3, v0, v4

    .line 33
    .line 34
    :cond_2
    add-int/2addr v2, p1

    .line 35
    const p1, 0xce6d

    .line 36
    .line 37
    .line 38
    mul-int/2addr v2, p1

    .line 39
    add-int/lit16 v2, v2, 0x58bf

    .line 40
    .line 41
    const p1, 0xffff

    .line 42
    .line 43
    .line 44
    and-int/2addr p1, v2

    .line 45
    add-int/lit8 v1, v1, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_3
    return-object v0

    .line 49
    :cond_4
    :goto_1
    new-array p0, v1, [B

    .line 50
    .line 51
    return-object p0
.end method


# virtual methods
.method public final c([B[B)Lcom/tom_roush/fontbox/type1/Type1Font;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    new-instance v2, Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 6
    .line 7
    invoke-direct {v2}, Lcom/tom_roush/fontbox/type1/Type1Font;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v2, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 11
    .line 12
    :try_start_0
    invoke-virtual/range {p0 .. p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->d([B)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    .line 14
    .line 15
    array-length v2, v1

    .line 16
    if-lez v2, :cond_2c

    .line 17
    .line 18
    array-length v2, v1

    .line 19
    const v3, 0xd971

    .line 20
    .line 21
    .line 22
    const/4 v5, 0x4

    .line 23
    if-ge v2, v5, :cond_0

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_0
    const/4 v2, 0x0

    .line 27
    :goto_0
    const/4 v6, -0x1

    .line 28
    const/16 v7, 0x10

    .line 29
    .line 30
    if-ge v2, v5, :cond_2

    .line 31
    .line 32
    aget-byte v8, v1, v2

    .line 33
    .line 34
    const/16 v9, 0xa

    .line 35
    .line 36
    if-eq v8, v9, :cond_1

    .line 37
    .line 38
    const/16 v9, 0xd

    .line 39
    .line 40
    if-eq v8, v9, :cond_1

    .line 41
    .line 42
    const/16 v9, 0x20

    .line 43
    .line 44
    if-eq v8, v9, :cond_1

    .line 45
    .line 46
    const/16 v9, 0x9

    .line 47
    .line 48
    if-eq v8, v9, :cond_1

    .line 49
    .line 50
    int-to-char v8, v8

    .line 51
    invoke-static {v8, v7}, Ljava/lang/Character;->digit(CI)I

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    if-ne v7, v6, :cond_1

    .line 56
    .line 57
    :goto_1
    invoke-static {v1, v3, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->b([BII)[B

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    goto :goto_5

    .line 62
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_2
    array-length v2, v1

    .line 66
    const/4 v8, 0x0

    .line 67
    const/4 v9, 0x0

    .line 68
    :goto_2
    if-ge v8, v2, :cond_4

    .line 69
    .line 70
    aget-byte v10, v1, v8

    .line 71
    .line 72
    int-to-char v10, v10

    .line 73
    invoke-static {v10, v7}, Ljava/lang/Character;->digit(CI)I

    .line 74
    .line 75
    .line 76
    move-result v10

    .line 77
    if-eq v10, v6, :cond_3

    .line 78
    .line 79
    add-int/lit8 v9, v9, 0x1

    .line 80
    .line 81
    :cond_3
    add-int/lit8 v8, v8, 0x1

    .line 82
    .line 83
    goto :goto_2

    .line 84
    :cond_4
    div-int/lit8 v9, v9, 0x2

    .line 85
    .line 86
    new-array v2, v9, [B

    .line 87
    .line 88
    array-length v8, v1

    .line 89
    move v10, v6

    .line 90
    const/4 v9, 0x0

    .line 91
    const/4 v11, 0x0

    .line 92
    :goto_3
    if-ge v9, v8, :cond_7

    .line 93
    .line 94
    aget-byte v12, v1, v9

    .line 95
    .line 96
    int-to-char v12, v12

    .line 97
    invoke-static {v12, v7}, Ljava/lang/Character;->digit(CI)I

    .line 98
    .line 99
    .line 100
    move-result v12

    .line 101
    if-eq v12, v6, :cond_6

    .line 102
    .line 103
    if-ne v10, v6, :cond_5

    .line 104
    .line 105
    move v10, v12

    .line 106
    goto :goto_4

    .line 107
    :cond_5
    add-int/lit8 v13, v11, 0x1

    .line 108
    .line 109
    mul-int/lit8 v10, v10, 0x10

    .line 110
    .line 111
    add-int/2addr v10, v12

    .line 112
    int-to-byte v10, v10

    .line 113
    aput-byte v10, v2, v11

    .line 114
    .line 115
    move v10, v6

    .line 116
    move v11, v13

    .line 117
    :cond_6
    :goto_4
    add-int/lit8 v9, v9, 0x1

    .line 118
    .line 119
    goto :goto_3

    .line 120
    :cond_7
    invoke-static {v2, v3, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->b([BII)[B

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    :goto_5
    new-instance v2, Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 125
    .line 126
    invoke-direct {v2, v1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;-><init>([B)V

    .line 127
    .line 128
    .line 129
    iput-object v2, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 130
    .line 131
    iget-object v1, v2, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 132
    .line 133
    :goto_6
    const-string v2, "Private"

    .line 134
    .line 135
    if-eqz v1, :cond_8

    .line 136
    .line 137
    iget-object v3, v1, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 138
    .line 139
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    if-nez v3, :cond_8

    .line 144
    .line 145
    iget-object v1, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 146
    .line 147
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 148
    .line 149
    .line 150
    iget-object v1, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 151
    .line 152
    iget-object v1, v1, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 153
    .line 154
    goto :goto_6

    .line 155
    :cond_8
    const/4 v3, 0x0

    .line 156
    if-eqz v1, :cond_2b

    .line 157
    .line 158
    sget-object v1, Lcom/tom_roush/fontbox/type1/Token$Kind;->k:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 159
    .line 160
    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    sget-object v2, Lcom/tom_roush/fontbox/type1/Token$Kind;->m:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 164
    .line 165
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    invoke-virtual {v6}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 170
    .line 171
    .line 172
    move-result v6

    .line 173
    sget-object v7, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 174
    .line 175
    const-string v8, "dict"

    .line 176
    .line 177
    invoke-virtual {v0, v7, v8}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    const-string v9, "dup"

    .line 181
    .line 182
    invoke-virtual {v0, v9}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 183
    .line 184
    .line 185
    const-string v10, "begin"

    .line 186
    .line 187
    invoke-virtual {v0, v7, v10}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    const/4 v11, 0x0

    .line 191
    :goto_7
    sget-object v13, Lcom/tom_roush/fontbox/type1/Token$Kind;->t:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 192
    .line 193
    if-ge v11, v6, :cond_9

    .line 194
    .line 195
    iget-object v14, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 196
    .line 197
    invoke-virtual {v14, v1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 198
    .line 199
    .line 200
    move-result v14

    .line 201
    if-nez v14, :cond_a

    .line 202
    .line 203
    :cond_9
    const/4 v6, 0x0

    .line 204
    goto/16 :goto_12

    .line 205
    .line 206
    :cond_a
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 207
    .line 208
    .line 209
    move-result-object v14

    .line 210
    iget-object v14, v14, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 211
    .line 212
    const-string v15, "Subrs"

    .line 213
    .line 214
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    move-result v15

    .line 218
    const-string v4, "array"

    .line 219
    .line 220
    if-eqz v15, :cond_10

    .line 221
    .line 222
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 223
    .line 224
    .line 225
    move-result-object v14

    .line 226
    invoke-virtual {v14}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 227
    .line 228
    .line 229
    move-result v14

    .line 230
    const/4 v15, 0x0

    .line 231
    :goto_8
    if-ge v15, v14, :cond_b

    .line 232
    .line 233
    iget-object v12, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 234
    .line 235
    iget-object v12, v12, Lcom/tom_roush/fontbox/type1/Type1Font;->n:Ljava/util/ArrayList;

    .line 236
    .line 237
    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 238
    .line 239
    .line 240
    add-int/lit8 v15, v15, 0x1

    .line 241
    .line 242
    goto :goto_8

    .line 243
    :cond_b
    invoke-virtual {v0, v7, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 244
    .line 245
    .line 246
    const/4 v4, 0x0

    .line 247
    :goto_9
    if-ge v4, v14, :cond_c

    .line 248
    .line 249
    iget-object v12, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 250
    .line 251
    iget-object v15, v12, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 252
    .line 253
    if-nez v15, :cond_d

    .line 254
    .line 255
    :cond_c
    :goto_a
    move-object/from16 v16, v3

    .line 256
    .line 257
    goto :goto_c

    .line 258
    :cond_d
    invoke-virtual {v12, v7}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 259
    .line 260
    .line 261
    move-result v12

    .line 262
    if-eqz v12, :cond_c

    .line 263
    .line 264
    iget-object v12, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 265
    .line 266
    iget-object v12, v12, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 267
    .line 268
    iget-object v12, v12, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 269
    .line 270
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 271
    .line 272
    .line 273
    move-result v12

    .line 274
    if-nez v12, :cond_e

    .line 275
    .line 276
    goto :goto_a

    .line 277
    :cond_e
    invoke-virtual {v0, v7, v9}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 281
    .line 282
    .line 283
    move-result-object v12

    .line 284
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 285
    .line 286
    .line 287
    invoke-virtual {v0, v13}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 288
    .line 289
    .line 290
    move-result-object v15

    .line 291
    invoke-virtual {v12}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 292
    .line 293
    .line 294
    move-result v12

    .line 295
    move-object/from16 v16, v3

    .line 296
    .line 297
    iget-object v3, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 298
    .line 299
    iget-object v3, v3, Lcom/tom_roush/fontbox/type1/Type1Font;->n:Ljava/util/ArrayList;

    .line 300
    .line 301
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 302
    .line 303
    .line 304
    move-result v3

    .line 305
    if-ge v12, v3, :cond_f

    .line 306
    .line 307
    iget-object v3, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 308
    .line 309
    iget-object v3, v3, Lcom/tom_roush/fontbox/type1/Type1Font;->n:Ljava/util/ArrayList;

    .line 310
    .line 311
    iget-object v15, v15, Lcom/tom_roush/fontbox/type1/Token;->b:[B

    .line 312
    .line 313
    move/from16 v17, v4

    .line 314
    .line 315
    const/16 v4, 0x10ea

    .line 316
    .line 317
    invoke-static {v15, v4, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->b([BII)[B

    .line 318
    .line 319
    .line 320
    move-result-object v15

    .line 321
    invoke-virtual {v3, v12, v15}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    goto :goto_b

    .line 325
    :cond_f
    move/from16 v17, v4

    .line 326
    .line 327
    :goto_b
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->j()V

    .line 328
    .line 329
    .line 330
    add-int/lit8 v4, v17, 0x1

    .line 331
    .line 332
    move-object/from16 v3, v16

    .line 333
    .line 334
    goto :goto_9

    .line 335
    :goto_c
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 336
    .line 337
    .line 338
    goto :goto_e

    .line 339
    :cond_10
    move-object/from16 v16, v3

    .line 340
    .line 341
    const-string v3, "OtherSubrs"

    .line 342
    .line 343
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 344
    .line 345
    .line 346
    move-result v3

    .line 347
    if-eqz v3, :cond_14

    .line 348
    .line 349
    iget-object v3, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 350
    .line 351
    iget-object v12, v3, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 352
    .line 353
    if-eqz v12, :cond_13

    .line 354
    .line 355
    sget-object v12, Lcom/tom_roush/fontbox/type1/Token$Kind;->n:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 356
    .line 357
    invoke-virtual {v3, v12}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 358
    .line 359
    .line 360
    move-result v3

    .line 361
    if-eqz v3, :cond_11

    .line 362
    .line 363
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->l()Ljava/util/ArrayList;

    .line 364
    .line 365
    .line 366
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 367
    .line 368
    .line 369
    goto :goto_e

    .line 370
    :cond_11
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 371
    .line 372
    .line 373
    move-result-object v3

    .line 374
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 375
    .line 376
    .line 377
    move-result v3

    .line 378
    invoke-virtual {v0, v7, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 379
    .line 380
    .line 381
    const/4 v4, 0x0

    .line 382
    :goto_d
    if-ge v4, v3, :cond_12

    .line 383
    .line 384
    invoke-virtual {v0, v7, v9}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 388
    .line 389
    .line 390
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->l()Ljava/util/ArrayList;

    .line 391
    .line 392
    .line 393
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->j()V

    .line 394
    .line 395
    .line 396
    add-int/lit8 v4, v4, 0x1

    .line 397
    .line 398
    goto :goto_d

    .line 399
    :cond_12
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 400
    .line 401
    .line 402
    goto :goto_e

    .line 403
    :cond_13
    const-string v0, "Missing start token of OtherSubrs procedure"

    .line 404
    .line 405
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 406
    .line 407
    .line 408
    return-object v16

    .line 409
    :cond_14
    const-string v3, "lenIV"

    .line 410
    .line 411
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 412
    .line 413
    .line 414
    move-result v3

    .line 415
    if-eqz v3, :cond_15

    .line 416
    .line 417
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->l()Ljava/util/ArrayList;

    .line 418
    .line 419
    .line 420
    move-result-object v3

    .line 421
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 422
    .line 423
    .line 424
    const/4 v4, 0x0

    .line 425
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v3

    .line 429
    check-cast v3, Lcom/tom_roush/fontbox/type1/Token;

    .line 430
    .line 431
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 432
    .line 433
    .line 434
    move-result v3

    .line 435
    move v5, v3

    .line 436
    :goto_e
    move/from16 v17, v6

    .line 437
    .line 438
    :goto_f
    move/from16 v18, v11

    .line 439
    .line 440
    :goto_10
    const/4 v6, 0x0

    .line 441
    goto/16 :goto_11

    .line 442
    .line 443
    :cond_15
    const-string v3, "ND"

    .line 444
    .line 445
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 446
    .line 447
    .line 448
    move-result v3

    .line 449
    sget-object v4, Lcom/tom_roush/fontbox/type1/Token$Kind;->q:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 450
    .line 451
    const-string v12, "noaccess"

    .line 452
    .line 453
    const-string v13, "readonly"

    .line 454
    .line 455
    const-string v15, "executeonly"

    .line 456
    .line 457
    move/from16 p2, v3

    .line 458
    .line 459
    sget-object v3, Lcom/tom_roush/fontbox/type1/Token$Kind;->p:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 460
    .line 461
    move/from16 v17, v6

    .line 462
    .line 463
    const-string v6, "def"

    .line 464
    .line 465
    if-eqz p2, :cond_16

    .line 466
    .line 467
    invoke-virtual {v0, v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 468
    .line 469
    .line 470
    invoke-virtual {v0, v12}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 471
    .line 472
    .line 473
    invoke-virtual {v0, v7, v6}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 474
    .line 475
    .line 476
    invoke-virtual {v0, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 477
    .line 478
    .line 479
    invoke-virtual {v0, v15}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 480
    .line 481
    .line 482
    invoke-virtual {v0, v13}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 483
    .line 484
    .line 485
    invoke-virtual {v0, v7, v6}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 486
    .line 487
    .line 488
    goto :goto_f

    .line 489
    :cond_16
    move/from16 v18, v11

    .line 490
    .line 491
    const-string v11, "NP"

    .line 492
    .line 493
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 494
    .line 495
    .line 496
    move-result v11

    .line 497
    if-eqz v11, :cond_17

    .line 498
    .line 499
    invoke-virtual {v0, v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 500
    .line 501
    .line 502
    invoke-virtual {v0, v12}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 503
    .line 504
    .line 505
    invoke-virtual {v0, v7}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 506
    .line 507
    .line 508
    invoke-virtual {v0, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 509
    .line 510
    .line 511
    invoke-virtual {v0, v15}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 512
    .line 513
    .line 514
    invoke-virtual {v0, v13}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 515
    .line 516
    .line 517
    invoke-virtual {v0, v7, v6}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 518
    .line 519
    .line 520
    goto :goto_10

    .line 521
    :cond_17
    const-string v4, "RD"

    .line 522
    .line 523
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 524
    .line 525
    .line 526
    move-result v4

    .line 527
    if-eqz v4, :cond_18

    .line 528
    .line 529
    invoke-virtual {v0, v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 530
    .line 531
    .line 532
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->i()V

    .line 533
    .line 534
    .line 535
    const-string v3, "bind"

    .line 536
    .line 537
    invoke-virtual {v0, v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 538
    .line 539
    .line 540
    invoke-virtual {v0, v15}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 541
    .line 542
    .line 543
    invoke-virtual {v0, v13}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 544
    .line 545
    .line 546
    invoke-virtual {v0, v7, v6}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 547
    .line 548
    .line 549
    goto :goto_10

    .line 550
    :cond_18
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->l()Ljava/util/ArrayList;

    .line 551
    .line 552
    .line 553
    move-result-object v3

    .line 554
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 555
    .line 556
    .line 557
    const-string v4, "BlueValues"

    .line 558
    .line 559
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 560
    .line 561
    .line 562
    move-result v4

    .line 563
    if-eqz v4, :cond_19

    .line 564
    .line 565
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 566
    .line 567
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 568
    .line 569
    .line 570
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 571
    .line 572
    .line 573
    goto/16 :goto_10

    .line 574
    .line 575
    :cond_19
    const-string v4, "OtherBlues"

    .line 576
    .line 577
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 578
    .line 579
    .line 580
    move-result v4

    .line 581
    if-eqz v4, :cond_1a

    .line 582
    .line 583
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 584
    .line 585
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 586
    .line 587
    .line 588
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 589
    .line 590
    .line 591
    goto/16 :goto_10

    .line 592
    .line 593
    :cond_1a
    const-string v4, "FamilyBlues"

    .line 594
    .line 595
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 596
    .line 597
    .line 598
    move-result v4

    .line 599
    if-eqz v4, :cond_1b

    .line 600
    .line 601
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 602
    .line 603
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 604
    .line 605
    .line 606
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 607
    .line 608
    .line 609
    goto/16 :goto_10

    .line 610
    .line 611
    :cond_1b
    const-string v4, "FamilyOtherBlues"

    .line 612
    .line 613
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 614
    .line 615
    .line 616
    move-result v4

    .line 617
    if-eqz v4, :cond_1c

    .line 618
    .line 619
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 620
    .line 621
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 622
    .line 623
    .line 624
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 625
    .line 626
    .line 627
    goto/16 :goto_10

    .line 628
    .line 629
    :cond_1c
    const-string v4, "BlueScale"

    .line 630
    .line 631
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 632
    .line 633
    .line 634
    move-result v4

    .line 635
    if-eqz v4, :cond_1d

    .line 636
    .line 637
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 638
    .line 639
    const/4 v6, 0x0

    .line 640
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 641
    .line 642
    .line 643
    move-result-object v3

    .line 644
    check-cast v3, Lcom/tom_roush/fontbox/type1/Token;

    .line 645
    .line 646
    iget-object v3, v3, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 647
    .line 648
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 649
    .line 650
    .line 651
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 652
    .line 653
    .line 654
    goto/16 :goto_11

    .line 655
    .line 656
    :cond_1d
    const/4 v6, 0x0

    .line 657
    const-string v4, "BlueShift"

    .line 658
    .line 659
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 660
    .line 661
    .line 662
    move-result v4

    .line 663
    if-eqz v4, :cond_1e

    .line 664
    .line 665
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 666
    .line 667
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 668
    .line 669
    .line 670
    move-result-object v3

    .line 671
    check-cast v3, Lcom/tom_roush/fontbox/type1/Token;

    .line 672
    .line 673
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 674
    .line 675
    .line 676
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 677
    .line 678
    .line 679
    goto/16 :goto_11

    .line 680
    .line 681
    :cond_1e
    const-string v4, "BlueFuzz"

    .line 682
    .line 683
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 684
    .line 685
    .line 686
    move-result v4

    .line 687
    if-eqz v4, :cond_1f

    .line 688
    .line 689
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 690
    .line 691
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 692
    .line 693
    .line 694
    move-result-object v3

    .line 695
    check-cast v3, Lcom/tom_roush/fontbox/type1/Token;

    .line 696
    .line 697
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 698
    .line 699
    .line 700
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 701
    .line 702
    .line 703
    goto/16 :goto_10

    .line 704
    .line 705
    :cond_1f
    const-string v4, "StdHW"

    .line 706
    .line 707
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 708
    .line 709
    .line 710
    move-result v4

    .line 711
    if-eqz v4, :cond_20

    .line 712
    .line 713
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 714
    .line 715
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 716
    .line 717
    .line 718
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 719
    .line 720
    .line 721
    goto/16 :goto_10

    .line 722
    .line 723
    :cond_20
    const-string v4, "StdVW"

    .line 724
    .line 725
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 726
    .line 727
    .line 728
    move-result v4

    .line 729
    if-eqz v4, :cond_21

    .line 730
    .line 731
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 732
    .line 733
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 734
    .line 735
    .line 736
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 737
    .line 738
    .line 739
    goto/16 :goto_10

    .line 740
    .line 741
    :cond_21
    const-string v4, "StemSnapH"

    .line 742
    .line 743
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 744
    .line 745
    .line 746
    move-result v4

    .line 747
    if-eqz v4, :cond_22

    .line 748
    .line 749
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 750
    .line 751
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 752
    .line 753
    .line 754
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 755
    .line 756
    .line 757
    goto/16 :goto_10

    .line 758
    .line 759
    :cond_22
    const-string v4, "StemSnapV"

    .line 760
    .line 761
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 762
    .line 763
    .line 764
    move-result v4

    .line 765
    if-eqz v4, :cond_23

    .line 766
    .line 767
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 768
    .line 769
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 770
    .line 771
    .line 772
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 773
    .line 774
    .line 775
    goto/16 :goto_10

    .line 776
    .line 777
    :cond_23
    const-string v4, "ForceBold"

    .line 778
    .line 779
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 780
    .line 781
    .line 782
    move-result v4

    .line 783
    if-eqz v4, :cond_24

    .line 784
    .line 785
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 786
    .line 787
    const/4 v6, 0x0

    .line 788
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 789
    .line 790
    .line 791
    move-result-object v3

    .line 792
    check-cast v3, Lcom/tom_roush/fontbox/type1/Token;

    .line 793
    .line 794
    iget-object v3, v3, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 795
    .line 796
    const-string v11, "true"

    .line 797
    .line 798
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 799
    .line 800
    .line 801
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 802
    .line 803
    .line 804
    goto :goto_11

    .line 805
    :cond_24
    const/4 v6, 0x0

    .line 806
    const-string v4, "LanguageGroup"

    .line 807
    .line 808
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 809
    .line 810
    .line 811
    move-result v4

    .line 812
    if-eqz v4, :cond_25

    .line 813
    .line 814
    iget-object v4, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 815
    .line 816
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 817
    .line 818
    .line 819
    move-result-object v3

    .line 820
    check-cast v3, Lcom/tom_roush/fontbox/type1/Token;

    .line 821
    .line 822
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 823
    .line 824
    .line 825
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 826
    .line 827
    .line 828
    :cond_25
    :goto_11
    add-int/lit8 v11, v18, 0x1

    .line 829
    .line 830
    move-object/from16 v3, v16

    .line 831
    .line 832
    move/from16 v6, v17

    .line 833
    .line 834
    goto/16 :goto_7

    .line 835
    .line 836
    :goto_12
    iget-object v3, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 837
    .line 838
    invoke-virtual {v3, v1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 839
    .line 840
    .line 841
    move-result v3

    .line 842
    if-eqz v3, :cond_26

    .line 843
    .line 844
    iget-object v3, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 845
    .line 846
    iget-object v3, v3, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 847
    .line 848
    iget-object v3, v3, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 849
    .line 850
    const-string v4, "CharStrings"

    .line 851
    .line 852
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 853
    .line 854
    .line 855
    move-result v3

    .line 856
    if-nez v3, :cond_27

    .line 857
    .line 858
    :cond_26
    const/16 v11, 0x10ea

    .line 859
    .line 860
    goto :goto_15

    .line 861
    :cond_27
    invoke-virtual {v0, v1, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 862
    .line 863
    .line 864
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 865
    .line 866
    .line 867
    move-result-object v3

    .line 868
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 869
    .line 870
    .line 871
    move-result v3

    .line 872
    invoke-virtual {v0, v7, v8}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 873
    .line 874
    .line 875
    invoke-virtual {v0, v7, v9}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 876
    .line 877
    .line 878
    invoke-virtual {v0, v7, v10}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 879
    .line 880
    .line 881
    move v4, v6

    .line 882
    :goto_13
    const-string v6, "end"

    .line 883
    .line 884
    if-ge v4, v3, :cond_2a

    .line 885
    .line 886
    iget-object v8, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 887
    .line 888
    iget-object v9, v8, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 889
    .line 890
    if-nez v9, :cond_28

    .line 891
    .line 892
    goto :goto_14

    .line 893
    :cond_28
    invoke-virtual {v8, v7}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 894
    .line 895
    .line 896
    move-result v8

    .line 897
    if-eqz v8, :cond_29

    .line 898
    .line 899
    iget-object v8, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 900
    .line 901
    iget-object v8, v8, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 902
    .line 903
    iget-object v8, v8, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 904
    .line 905
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 906
    .line 907
    .line 908
    move-result v8

    .line 909
    if-eqz v8, :cond_29

    .line 910
    .line 911
    goto :goto_14

    .line 912
    :cond_29
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 913
    .line 914
    .line 915
    move-result-object v6

    .line 916
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 917
    .line 918
    invoke-virtual {v0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 919
    .line 920
    .line 921
    invoke-virtual {v0, v13}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 922
    .line 923
    .line 924
    move-result-object v8

    .line 925
    iget-object v9, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 926
    .line 927
    iget-object v9, v9, Lcom/tom_roush/fontbox/type1/Type1Font;->o:Ljava/util/LinkedHashMap;

    .line 928
    .line 929
    iget-object v8, v8, Lcom/tom_roush/fontbox/type1/Token;->b:[B

    .line 930
    .line 931
    const/16 v11, 0x10ea

    .line 932
    .line 933
    invoke-static {v8, v11, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->b([BII)[B

    .line 934
    .line 935
    .line 936
    move-result-object v8

    .line 937
    invoke-interface {v9, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 938
    .line 939
    .line 940
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 941
    .line 942
    .line 943
    add-int/lit8 v4, v4, 0x1

    .line 944
    .line 945
    goto :goto_13

    .line 946
    :cond_2a
    :goto_14
    invoke-virtual {v0, v7, v6}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 947
    .line 948
    .line 949
    goto :goto_16

    .line 950
    :goto_15
    iget-object v3, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 951
    .line 952
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 953
    .line 954
    .line 955
    goto :goto_12

    .line 956
    :cond_2b
    move-object/from16 v16, v3

    .line 957
    .line 958
    const-string v0, "/Private token not found"

    .line 959
    .line 960
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 961
    .line 962
    .line 963
    return-object v16

    .line 964
    :cond_2c
    :goto_16
    iget-object v0, v0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 965
    .line 966
    return-object v0

    .line 967
    :catch_0
    move-exception v0

    .line 968
    new-instance v1, Ljava/io/IOException;

    .line 969
    .line 970
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 971
    .line 972
    .line 973
    throw v1
.end method

.method public final d([B)V
    .locals 13

    .line 1
    array-length v0, p1

    .line 2
    if-eqz v0, :cond_21

    .line 3
    .line 4
    array-length v0, p1

    .line 5
    const/4 v1, 0x2

    .line 6
    if-lt v0, v1, :cond_20

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    aget-byte v1, p1, v0

    .line 10
    .line 11
    const/16 v2, 0x25

    .line 12
    .line 13
    if-eq v1, v2, :cond_0

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    aget-byte v1, p1, v1

    .line 17
    .line 18
    const/16 v2, 0x21

    .line 19
    .line 20
    if-ne v1, v2, :cond_20

    .line 21
    .line 22
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 23
    .line 24
    invoke-direct {v1, p1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;-><init>([B)V

    .line 25
    .line 26
    .line 27
    iput-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 28
    .line 29
    iget-object p1, v1, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 30
    .line 31
    iget-object p1, p1, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 32
    .line 33
    const-string v1, "FontDirectory"

    .line 34
    .line 35
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    sget-object v2, Lcom/tom_roush/fontbox/type1/Token$Kind;->k:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 40
    .line 41
    sget-object v3, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 42
    .line 43
    if-eqz p1, :cond_1

    .line 44
    .line 45
    invoke-virtual {p0, v3, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 49
    .line 50
    .line 51
    const-string p1, "known"

    .line 52
    .line 53
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    sget-object p1, Lcom/tom_roush/fontbox/type1/Token$Kind;->p:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 57
    .line 58
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->i()V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 65
    .line 66
    .line 67
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->i()V

    .line 68
    .line 69
    .line 70
    const-string p1, "ifelse"

    .line 71
    .line 72
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    :cond_1
    sget-object p1, Lcom/tom_roush/fontbox/type1/Token$Kind;->m:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 76
    .line 77
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    const-string v4, "dict"

    .line 86
    .line 87
    invoke-virtual {p0, v3, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    const-string v4, "dup"

    .line 91
    .line 92
    invoke-virtual {p0, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 93
    .line 94
    .line 95
    const-string v5, "begin"

    .line 96
    .line 97
    invoke-virtual {p0, v3, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    move v5, v0

    .line 101
    :goto_0
    const-string v6, "end"

    .line 102
    .line 103
    const-string v7, "currentdict"

    .line 104
    .line 105
    if-ge v5, v1, :cond_1f

    .line 106
    .line 107
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 108
    .line 109
    iget-object v8, v8, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 110
    .line 111
    if-nez v8, :cond_2

    .line 112
    .line 113
    goto/16 :goto_8

    .line 114
    .line 115
    :cond_2
    iget-object v9, v8, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 116
    .line 117
    iget-object v8, v8, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 118
    .line 119
    if-ne v8, v3, :cond_3

    .line 120
    .line 121
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v8

    .line 125
    if-nez v8, :cond_1f

    .line 126
    .line 127
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v8

    .line 131
    if-eqz v8, :cond_3

    .line 132
    .line 133
    goto/16 :goto_8

    .line 134
    .line 135
    :cond_3
    invoke-virtual {p0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 136
    .line 137
    .line 138
    move-result-object v6

    .line 139
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 140
    .line 141
    const-string v7, "FontInfo"

    .line 142
    .line 143
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result v7

    .line 147
    if-nez v7, :cond_14

    .line 148
    .line 149
    const-string v7, "Fontinfo"

    .line 150
    .line 151
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    move-result v7

    .line 155
    if-eqz v7, :cond_4

    .line 156
    .line 157
    goto/16 :goto_5

    .line 158
    .line 159
    :cond_4
    const-string v7, "Metrics"

    .line 160
    .line 161
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result v7

    .line 165
    if-eqz v7, :cond_5

    .line 166
    .line 167
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->k()Ljava/util/HashMap;

    .line 168
    .line 169
    .line 170
    goto/16 :goto_7

    .line 171
    .line 172
    :cond_5
    const-string v7, "Encoding"

    .line 173
    .line 174
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v7

    .line 178
    if-eqz v7, :cond_c

    .line 179
    .line 180
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 181
    .line 182
    invoke-virtual {v6, v3}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 183
    .line 184
    .line 185
    move-result v6

    .line 186
    const-string v7, "def"

    .line 187
    .line 188
    const-string v8, "readonly"

    .line 189
    .line 190
    if-eqz v6, :cond_7

    .line 191
    .line 192
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 193
    .line 194
    invoke-virtual {v6}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 195
    .line 196
    .line 197
    move-result-object v6

    .line 198
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 199
    .line 200
    const-string v9, "StandardEncoding"

    .line 201
    .line 202
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v9

    .line 206
    if-eqz v9, :cond_6

    .line 207
    .line 208
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 209
    .line 210
    sget-object v9, Lcom/tom_roush/fontbox/encoding/StandardEncoding;->d:Lcom/tom_roush/fontbox/encoding/StandardEncoding;

    .line 211
    .line 212
    iput-object v9, v6, Lcom/tom_roush/fontbox/type1/Type1Font;->j:Lcom/tom_roush/fontbox/encoding/Encoding;

    .line 213
    .line 214
    invoke-virtual {p0, v8}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 215
    .line 216
    .line 217
    invoke-virtual {p0, v3, v7}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 218
    .line 219
    .line 220
    goto/16 :goto_7

    .line 221
    .line 222
    :cond_6
    const-string p0, "Unknown encoding: "

    .line 223
    .line 224
    invoke-virtual {p0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object p0

    .line 228
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    return-void

    .line 232
    :cond_7
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 233
    .line 234
    .line 235
    move-result-object v6

    .line 236
    invoke-virtual {v6}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 237
    .line 238
    .line 239
    const-string v6, "array"

    .line 240
    .line 241
    invoke-virtual {p0, v6}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 242
    .line 243
    .line 244
    :goto_1
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 245
    .line 246
    invoke-virtual {v6, v3}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 247
    .line 248
    .line 249
    move-result v6

    .line 250
    if-eqz v6, :cond_b

    .line 251
    .line 252
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 253
    .line 254
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 255
    .line 256
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 257
    .line 258
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 259
    .line 260
    .line 261
    move-result v6

    .line 262
    if-nez v6, :cond_8

    .line 263
    .line 264
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 265
    .line 266
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 267
    .line 268
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 269
    .line 270
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 271
    .line 272
    .line 273
    move-result v6

    .line 274
    if-nez v6, :cond_8

    .line 275
    .line 276
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 277
    .line 278
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 279
    .line 280
    iget-object v6, v6, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 281
    .line 282
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 283
    .line 284
    .line 285
    move-result v6

    .line 286
    if-nez v6, :cond_8

    .line 287
    .line 288
    goto :goto_4

    .line 289
    :cond_8
    new-instance v6, Ljava/util/HashMap;

    .line 290
    .line 291
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 292
    .line 293
    .line 294
    :goto_2
    iget-object v9, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 295
    .line 296
    invoke-virtual {v9, v3}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 297
    .line 298
    .line 299
    move-result v9

    .line 300
    if-eqz v9, :cond_9

    .line 301
    .line 302
    iget-object v9, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 303
    .line 304
    iget-object v9, v9, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 305
    .line 306
    iget-object v9, v9, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 307
    .line 308
    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 309
    .line 310
    .line 311
    move-result v9

    .line 312
    if-eqz v9, :cond_9

    .line 313
    .line 314
    invoke-virtual {p0, v3, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 315
    .line 316
    .line 317
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 318
    .line 319
    .line 320
    move-result-object v9

    .line 321
    invoke-virtual {v9}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 322
    .line 323
    .line 324
    move-result v9

    .line 325
    invoke-virtual {p0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 326
    .line 327
    .line 328
    move-result-object v10

    .line 329
    iget-object v10, v10, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 330
    .line 331
    const-string v11, "put"

    .line 332
    .line 333
    invoke-virtual {p0, v3, v11}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 334
    .line 335
    .line 336
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 337
    .line 338
    .line 339
    move-result-object v9

    .line 340
    invoke-virtual {v6, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    .line 342
    .line 343
    goto :goto_2

    .line 344
    :cond_9
    iget-object v9, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 345
    .line 346
    new-instance v10, Lcom/tom_roush/fontbox/encoding/BuiltInEncoding;

    .line 347
    .line 348
    invoke-direct {v10}, Lcom/tom_roush/fontbox/encoding/Encoding;-><init>()V

    .line 349
    .line 350
    .line 351
    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 352
    .line 353
    .line 354
    move-result-object v6

    .line 355
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 356
    .line 357
    .line 358
    move-result-object v6

    .line 359
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 360
    .line 361
    .line 362
    move-result v11

    .line 363
    if-eqz v11, :cond_a

    .line 364
    .line 365
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 366
    .line 367
    .line 368
    move-result-object v11

    .line 369
    check-cast v11, Ljava/util/Map$Entry;

    .line 370
    .line 371
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 372
    .line 373
    .line 374
    move-result-object v12

    .line 375
    check-cast v12, Ljava/lang/Integer;

    .line 376
    .line 377
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    .line 378
    .line 379
    .line 380
    move-result v12

    .line 381
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 382
    .line 383
    .line 384
    move-result-object v11

    .line 385
    check-cast v11, Ljava/lang/String;

    .line 386
    .line 387
    invoke-virtual {v10, v12, v11}, Lcom/tom_roush/fontbox/encoding/Encoding;->a(ILjava/lang/String;)V

    .line 388
    .line 389
    .line 390
    goto :goto_3

    .line 391
    :cond_a
    iput-object v10, v9, Lcom/tom_roush/fontbox/type1/Type1Font;->j:Lcom/tom_roush/fontbox/encoding/Encoding;

    .line 392
    .line 393
    invoke-virtual {p0, v8}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 394
    .line 395
    .line 396
    invoke-virtual {p0, v3, v7}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 397
    .line 398
    .line 399
    goto/16 :goto_7

    .line 400
    .line 401
    :cond_b
    :goto_4
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 402
    .line 403
    invoke-virtual {v6}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 404
    .line 405
    .line 406
    goto/16 :goto_1

    .line 407
    .line 408
    :cond_c
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->l()Ljava/util/ArrayList;

    .line 409
    .line 410
    .line 411
    move-result-object v7

    .line 412
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 413
    .line 414
    .line 415
    const-string v8, "FontName"

    .line 416
    .line 417
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 418
    .line 419
    .line 420
    move-result v8

    .line 421
    if-eqz v8, :cond_d

    .line 422
    .line 423
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 424
    .line 425
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v7

    .line 429
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 430
    .line 431
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 432
    .line 433
    iput-object v7, v6, Lcom/tom_roush/fontbox/type1/Type1Font;->c:Ljava/lang/String;

    .line 434
    .line 435
    goto/16 :goto_7

    .line 436
    .line 437
    :cond_d
    const-string v8, "PaintType"

    .line 438
    .line 439
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 440
    .line 441
    .line 442
    move-result v8

    .line 443
    if-eqz v8, :cond_e

    .line 444
    .line 445
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 446
    .line 447
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 448
    .line 449
    .line 450
    move-result-object v7

    .line 451
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 452
    .line 453
    invoke-virtual {v7}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 454
    .line 455
    .line 456
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 457
    .line 458
    .line 459
    goto/16 :goto_7

    .line 460
    .line 461
    :cond_e
    const-string v8, "FontType"

    .line 462
    .line 463
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 464
    .line 465
    .line 466
    move-result v8

    .line 467
    if-eqz v8, :cond_f

    .line 468
    .line 469
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 470
    .line 471
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 472
    .line 473
    .line 474
    move-result-object v7

    .line 475
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 476
    .line 477
    invoke-virtual {v7}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 478
    .line 479
    .line 480
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 481
    .line 482
    .line 483
    goto/16 :goto_7

    .line 484
    .line 485
    :cond_f
    const-string v8, "FontMatrix"

    .line 486
    .line 487
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 488
    .line 489
    .line 490
    move-result v8

    .line 491
    if-eqz v8, :cond_10

    .line 492
    .line 493
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 494
    .line 495
    invoke-static {v7}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 496
    .line 497
    .line 498
    move-result-object v7

    .line 499
    iput-object v7, v6, Lcom/tom_roush/fontbox/type1/Type1Font;->k:Ljava/util/ArrayList;

    .line 500
    .line 501
    goto/16 :goto_7

    .line 502
    .line 503
    :cond_10
    const-string v8, "FontBBox"

    .line 504
    .line 505
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 506
    .line 507
    .line 508
    move-result v8

    .line 509
    if-eqz v8, :cond_11

    .line 510
    .line 511
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 512
    .line 513
    invoke-static {v7}, Lcom/tom_roush/fontbox/type1/Type1Parser;->a(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 514
    .line 515
    .line 516
    move-result-object v7

    .line 517
    iput-object v7, v6, Lcom/tom_roush/fontbox/type1/Type1Font;->l:Ljava/util/ArrayList;

    .line 518
    .line 519
    goto/16 :goto_7

    .line 520
    .line 521
    :cond_11
    const-string v8, "UniqueID"

    .line 522
    .line 523
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 524
    .line 525
    .line 526
    move-result v8

    .line 527
    if-eqz v8, :cond_12

    .line 528
    .line 529
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 530
    .line 531
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 532
    .line 533
    .line 534
    move-result-object v7

    .line 535
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 536
    .line 537
    invoke-virtual {v7}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 538
    .line 539
    .line 540
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 541
    .line 542
    .line 543
    goto/16 :goto_7

    .line 544
    .line 545
    :cond_12
    const-string v8, "StrokeWidth"

    .line 546
    .line 547
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 548
    .line 549
    .line 550
    move-result v8

    .line 551
    if-eqz v8, :cond_13

    .line 552
    .line 553
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 554
    .line 555
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 556
    .line 557
    .line 558
    move-result-object v7

    .line 559
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 560
    .line 561
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 562
    .line 563
    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 564
    .line 565
    .line 566
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 567
    .line 568
    .line 569
    goto/16 :goto_7

    .line 570
    .line 571
    :cond_13
    const-string v8, "FID"

    .line 572
    .line 573
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 574
    .line 575
    .line 576
    move-result v6

    .line 577
    if-eqz v6, :cond_1e

    .line 578
    .line 579
    iget-object v6, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 580
    .line 581
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 582
    .line 583
    .line 584
    move-result-object v7

    .line 585
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 586
    .line 587
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 588
    .line 589
    .line 590
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 591
    .line 592
    .line 593
    goto/16 :goto_7

    .line 594
    .line 595
    :cond_14
    :goto_5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->k()Ljava/util/HashMap;

    .line 596
    .line 597
    .line 598
    move-result-object v6

    .line 599
    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 600
    .line 601
    .line 602
    move-result-object v6

    .line 603
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 604
    .line 605
    .line 606
    move-result-object v6

    .line 607
    :cond_15
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 608
    .line 609
    .line 610
    move-result v7

    .line 611
    if-eqz v7, :cond_1e

    .line 612
    .line 613
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 614
    .line 615
    .line 616
    move-result-object v7

    .line 617
    check-cast v7, Ljava/util/Map$Entry;

    .line 618
    .line 619
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 620
    .line 621
    .line 622
    move-result-object v8

    .line 623
    check-cast v8, Ljava/lang/String;

    .line 624
    .line 625
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 626
    .line 627
    .line 628
    move-result-object v7

    .line 629
    check-cast v7, Ljava/util/List;

    .line 630
    .line 631
    const-string v9, "version"

    .line 632
    .line 633
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 634
    .line 635
    .line 636
    move-result v9

    .line 637
    if-eqz v9, :cond_16

    .line 638
    .line 639
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 640
    .line 641
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 642
    .line 643
    .line 644
    move-result-object v7

    .line 645
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 646
    .line 647
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 648
    .line 649
    .line 650
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 651
    .line 652
    .line 653
    goto :goto_6

    .line 654
    :cond_16
    const-string v9, "Notice"

    .line 655
    .line 656
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 657
    .line 658
    .line 659
    move-result v9

    .line 660
    if-eqz v9, :cond_17

    .line 661
    .line 662
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 663
    .line 664
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 665
    .line 666
    .line 667
    move-result-object v7

    .line 668
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 669
    .line 670
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 671
    .line 672
    .line 673
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 674
    .line 675
    .line 676
    goto :goto_6

    .line 677
    :cond_17
    const-string v9, "FullName"

    .line 678
    .line 679
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 680
    .line 681
    .line 682
    move-result v9

    .line 683
    if-eqz v9, :cond_18

    .line 684
    .line 685
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 686
    .line 687
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 688
    .line 689
    .line 690
    move-result-object v7

    .line 691
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 692
    .line 693
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 694
    .line 695
    iput-object v7, v8, Lcom/tom_roush/fontbox/type1/Type1Font;->m:Ljava/lang/String;

    .line 696
    .line 697
    goto :goto_6

    .line 698
    :cond_18
    const-string v9, "FamilyName"

    .line 699
    .line 700
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 701
    .line 702
    .line 703
    move-result v9

    .line 704
    if-eqz v9, :cond_19

    .line 705
    .line 706
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 707
    .line 708
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 709
    .line 710
    .line 711
    move-result-object v7

    .line 712
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 713
    .line 714
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 715
    .line 716
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 717
    .line 718
    .line 719
    goto :goto_6

    .line 720
    :cond_19
    const-string v9, "Weight"

    .line 721
    .line 722
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 723
    .line 724
    .line 725
    move-result v9

    .line 726
    if-eqz v9, :cond_1a

    .line 727
    .line 728
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 729
    .line 730
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 731
    .line 732
    .line 733
    move-result-object v7

    .line 734
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 735
    .line 736
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 737
    .line 738
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 739
    .line 740
    .line 741
    goto/16 :goto_6

    .line 742
    .line 743
    :cond_1a
    const-string v9, "ItalicAngle"

    .line 744
    .line 745
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 746
    .line 747
    .line 748
    move-result v9

    .line 749
    if-eqz v9, :cond_1b

    .line 750
    .line 751
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 752
    .line 753
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 754
    .line 755
    .line 756
    move-result-object v7

    .line 757
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 758
    .line 759
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 760
    .line 761
    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 762
    .line 763
    .line 764
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 765
    .line 766
    .line 767
    goto/16 :goto_6

    .line 768
    .line 769
    :cond_1b
    const-string v9, "isFixedPitch"

    .line 770
    .line 771
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 772
    .line 773
    .line 774
    move-result v9

    .line 775
    if-eqz v9, :cond_1c

    .line 776
    .line 777
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 778
    .line 779
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 780
    .line 781
    .line 782
    move-result-object v7

    .line 783
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 784
    .line 785
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 786
    .line 787
    const-string v9, "true"

    .line 788
    .line 789
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 790
    .line 791
    .line 792
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 793
    .line 794
    .line 795
    goto/16 :goto_6

    .line 796
    .line 797
    :cond_1c
    const-string v9, "UnderlinePosition"

    .line 798
    .line 799
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 800
    .line 801
    .line 802
    move-result v9

    .line 803
    if-eqz v9, :cond_1d

    .line 804
    .line 805
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 806
    .line 807
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 808
    .line 809
    .line 810
    move-result-object v7

    .line 811
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 812
    .line 813
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 814
    .line 815
    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 816
    .line 817
    .line 818
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 819
    .line 820
    .line 821
    goto/16 :goto_6

    .line 822
    .line 823
    :cond_1d
    const-string v9, "UnderlineThickness"

    .line 824
    .line 825
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 826
    .line 827
    .line 828
    move-result v8

    .line 829
    if-eqz v8, :cond_15

    .line 830
    .line 831
    iget-object v8, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->b:Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 832
    .line 833
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 834
    .line 835
    .line 836
    move-result-object v7

    .line 837
    check-cast v7, Lcom/tom_roush/fontbox/type1/Token;

    .line 838
    .line 839
    iget-object v7, v7, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 840
    .line 841
    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 842
    .line 843
    .line 844
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 845
    .line 846
    .line 847
    goto/16 :goto_6

    .line 848
    .line 849
    :cond_1e
    :goto_7
    add-int/lit8 v5, v5, 0x1

    .line 850
    .line 851
    goto/16 :goto_0

    .line 852
    .line 853
    :cond_1f
    :goto_8
    invoke-virtual {p0, v7}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 854
    .line 855
    .line 856
    invoke-virtual {p0, v3, v6}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 857
    .line 858
    .line 859
    const-string p1, "currentfile"

    .line 860
    .line 861
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 862
    .line 863
    .line 864
    const-string p1, "eexec"

    .line 865
    .line 866
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 867
    .line 868
    .line 869
    return-void

    .line 870
    :cond_20
    const-string p0, "Invalid start of ASCII segment of type 1 font"

    .line 871
    .line 872
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 873
    .line 874
    .line 875
    return-void

    .line 876
    :cond_21
    const-string p0, "ASCII segment of type 1 font is empty"

    .line 877
    .line 878
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 879
    .line 880
    .line 881
    return-void
.end method

.method public final e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 10
    .line 11
    if-ne v0, p1, :cond_0

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    const-string v0, "Found "

    .line 15
    .line 16
    const-string v1, " but expected "

    .line 17
    .line 18
    invoke-static {v0, p0, v1, p1}, Lw9;->f(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public final f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    iget-object p1, p0, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    const-string p1, "Found "

    .line 17
    .line 18
    const-string v0, " but expected "

    .line 19
    .line 20
    invoke-static {p1, p0, v0, p2}, Lw9;->f(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final g()V
    .locals 5

    .line 1
    const-string v0, "readonly"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 4
    .line 5
    .line 6
    const-string v0, "noaccess"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 9
    .line 10
    .line 11
    sget-object v1, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 12
    .line 13
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    iget-object v3, v2, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 18
    .line 19
    const-string v4, "ND"

    .line 20
    .line 21
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    if-nez v4, :cond_3

    .line 26
    .line 27
    const-string v4, "|-"

    .line 28
    .line 29
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    if-eqz v4, :cond_0

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-eqz v0, :cond_1

    .line 41
    .line 42
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    :cond_1
    iget-object p0, v2, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 47
    .line 48
    const-string v0, "def"

    .line 49
    .line 50
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    if-eqz p0, :cond_2

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 58
    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    const-string v1, "Found "

    .line 62
    .line 63
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    const-string v1, " but expected ND"

    .line 70
    .line 71
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    throw p0

    .line 82
    :cond_3
    :goto_0
    return-void
.end method

.method public final h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;
    .locals 2

    .line 1
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 12
    .line 13
    iget-object v0, v0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 14
    .line 15
    iget-object v0, v0, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_0

    .line 22
    .line 23
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0

    .line 30
    :cond_0
    const/4 p0, 0x0

    .line 31
    return-object p0
.end method

.method public final i()V
    .locals 3

    .line 1
    const/4 v0, 0x1

    .line 2
    :cond_0
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 3
    .line 4
    iget-object v2, v1, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 5
    .line 6
    if-eqz v2, :cond_2

    .line 7
    .line 8
    sget-object v2, Lcom/tom_roush/fontbox/type1/Token$Kind;->p:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 9
    .line 10
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_1

    .line 15
    .line 16
    add-int/lit8 v0, v0, 0x1

    .line 17
    .line 18
    :cond_1
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 19
    .line 20
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iget-object v1, v1, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 25
    .line 26
    sget-object v2, Lcom/tom_roush/fontbox/type1/Token$Kind;->q:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 27
    .line 28
    if-ne v1, v2, :cond_0

    .line 29
    .line 30
    add-int/lit8 v0, v0, -0x1

    .line 31
    .line 32
    if-nez v0, :cond_0

    .line 33
    .line 34
    const-string v0, "executeonly"

    .line 35
    .line 36
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :cond_2
    const-string p0, "Malformed procedure: missing token"

    .line 41
    .line 42
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public final j()V
    .locals 4

    .line 1
    const-string v0, "readonly"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 4
    .line 5
    .line 6
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    iget-object v2, v1, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 13
    .line 14
    const-string v3, "NP"

    .line 15
    .line 16
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    if-nez v3, :cond_3

    .line 21
    .line 22
    const-string v3, "|"

    .line 23
    .line 24
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    if-eqz v3, :cond_0

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const-string v3, "noaccess"

    .line 32
    .line 33
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-eqz v2, :cond_1

    .line 38
    .line 39
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    :cond_1
    iget-object p0, v1, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 44
    .line 45
    const-string v0, "put"

    .line 46
    .line 47
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    if-eqz p0, :cond_2

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 55
    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    const-string v2, "Found "

    .line 59
    .line 60
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    const-string v1, " but expected NP"

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    throw p0

    .line 79
    :cond_3
    :goto_0
    return-void
.end method

.method public final k()Ljava/util/HashMap;
    .locals 7

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Lcom/tom_roush/fontbox/type1/Token$Kind;->m:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    const-string v2, "dict"

    .line 17
    .line 18
    sget-object v3, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 19
    .line 20
    invoke-virtual {p0, v3, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const-string v2, "dup"

    .line 24
    .line 25
    invoke-virtual {p0, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 26
    .line 27
    .line 28
    const-string v2, "begin"

    .line 29
    .line 30
    invoke-virtual {p0, v3, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    const/4 v2, 0x0

    .line 34
    :goto_0
    const-string v4, "end"

    .line 35
    .line 36
    if-ge v2, v1, :cond_4

    .line 37
    .line 38
    iget-object v5, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 39
    .line 40
    iget-object v6, v5, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 41
    .line 42
    if-nez v6, :cond_0

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_0
    invoke-virtual {v5, v3}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 46
    .line 47
    .line 48
    move-result v5

    .line 49
    if-eqz v5, :cond_1

    .line 50
    .line 51
    iget-object v5, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 52
    .line 53
    iget-object v5, v5, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 54
    .line 55
    iget-object v5, v5, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 56
    .line 57
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    if-nez v5, :cond_1

    .line 62
    .line 63
    invoke-virtual {p0, v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 64
    .line 65
    .line 66
    :cond_1
    iget-object v5, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 67
    .line 68
    iget-object v6, v5, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 69
    .line 70
    if-nez v6, :cond_2

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_2
    invoke-virtual {v5, v3}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    if-eqz v5, :cond_3

    .line 78
    .line 79
    iget-object v5, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 80
    .line 81
    iget-object v5, v5, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 82
    .line 83
    iget-object v5, v5, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 84
    .line 85
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v5

    .line 89
    if-eqz v5, :cond_3

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_3
    sget-object v4, Lcom/tom_roush/fontbox/type1/Token$Kind;->k:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 93
    .line 94
    invoke-virtual {p0, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    iget-object v4, v4, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 99
    .line 100
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->l()Ljava/util/ArrayList;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->g()V

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    add-int/lit8 v2, v2, 0x1

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_4
    :goto_1
    invoke-virtual {p0, v3, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    const-string v1, "readonly"

    .line 117
    .line 118
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 119
    .line 120
    .line 121
    const-string v1, "def"

    .line 122
    .line 123
    invoke-virtual {p0, v3, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    return-object v0
.end method

.method public final l()Ljava/util/ArrayList;
    .locals 8

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 7
    .line 8
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    iget-object v2, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 13
    .line 14
    iget-object v2, v2, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 15
    .line 16
    if-nez v2, :cond_0

    .line 17
    .line 18
    goto/16 :goto_1

    .line 19
    .line 20
    :cond_0
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    iget-object v1, v1, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    sget-object v3, Lcom/tom_roush/fontbox/type1/Token$Kind;->q:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 27
    .line 28
    sget-object v4, Lcom/tom_roush/fontbox/type1/Token$Kind;->n:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 29
    .line 30
    sget-object v5, Lcom/tom_roush/fontbox/type1/Token$Kind;->p:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 31
    .line 32
    const/4 v6, 0x1

    .line 33
    if-ne v1, v4, :cond_4

    .line 34
    .line 35
    :cond_1
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 36
    .line 37
    iget-object v7, v1, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 38
    .line 39
    if-nez v7, :cond_2

    .line 40
    .line 41
    goto/16 :goto_1

    .line 42
    .line 43
    :cond_2
    invoke-virtual {v1, v4}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_3

    .line 48
    .line 49
    add-int/lit8 v6, v6, 0x1

    .line 50
    .line 51
    :cond_3
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 52
    .line 53
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    iget-object v1, v1, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 61
    .line 62
    sget-object v7, Lcom/tom_roush/fontbox/type1/Token$Kind;->o:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 63
    .line 64
    if-ne v1, v7, :cond_1

    .line 65
    .line 66
    add-int/lit8 v6, v6, -0x1

    .line 67
    .line 68
    if-nez v6, :cond_1

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_4
    if-ne v1, v5, :cond_9

    .line 72
    .line 73
    new-instance v1, Ljava/util/ArrayList;

    .line 74
    .line 75
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 76
    .line 77
    .line 78
    :cond_5
    iget-object v4, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 79
    .line 80
    iget-object v7, v4, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 81
    .line 82
    if-eqz v7, :cond_8

    .line 83
    .line 84
    invoke-virtual {v4, v5}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    if-eqz v4, :cond_6

    .line 89
    .line 90
    add-int/lit8 v6, v6, 0x1

    .line 91
    .line 92
    :cond_6
    iget-object v4, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 93
    .line 94
    invoke-virtual {v4}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b()Lcom/tom_roush/fontbox/type1/Token;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    iget-object v4, v4, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 102
    .line 103
    if-ne v4, v3, :cond_5

    .line 104
    .line 105
    add-int/lit8 v6, v6, -0x1

    .line 106
    .line 107
    if-nez v6, :cond_5

    .line 108
    .line 109
    const-string v4, "executeonly"

    .line 110
    .line 111
    invoke-virtual {p0, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->h(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token;

    .line 112
    .line 113
    .line 114
    move-result-object v4

    .line 115
    if-eqz v4, :cond_7

    .line 116
    .line 117
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    :cond_7
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 121
    .line 122
    .line 123
    goto :goto_0

    .line 124
    :cond_8
    const-string p0, "Malformed procedure: missing token"

    .line 125
    .line 126
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    return-object v2

    .line 130
    :cond_9
    sget-object v4, Lcom/tom_roush/fontbox/type1/Token$Kind;->r:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 131
    .line 132
    if-ne v1, v4, :cond_a

    .line 133
    .line 134
    sget-object v1, Lcom/tom_roush/fontbox/type1/Token$Kind;->s:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 135
    .line 136
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 137
    .line 138
    .line 139
    return-object v0

    .line 140
    :cond_a
    :goto_0
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Parser;->a:Lcom/tom_roush/fontbox/type1/Type1Lexer;

    .line 141
    .line 142
    iget-object v1, v1, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 143
    .line 144
    if-eqz v1, :cond_c

    .line 145
    .line 146
    iget-object v1, v1, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 147
    .line 148
    const-string v2, "systemdict"

    .line 149
    .line 150
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v1

    .line 154
    if-eqz v1, :cond_b

    .line 155
    .line 156
    sget-object v1, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 157
    .line 158
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    sget-object v2, Lcom/tom_roush/fontbox/type1/Token$Kind;->k:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 162
    .line 163
    const-string v4, "internaldict"

    .line 164
    .line 165
    invoke-virtual {p0, v2, v4}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    const-string v2, "known"

    .line 169
    .line 170
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {p0, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 174
    .line 175
    .line 176
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->i()V

    .line 177
    .line 178
    .line 179
    invoke-virtual {p0, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 180
    .line 181
    .line 182
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->i()V

    .line 183
    .line 184
    .line 185
    const-string v2, "ifelse"

    .line 186
    .line 187
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {p0, v5}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 191
    .line 192
    .line 193
    const-string v2, "pop"

    .line 194
    .line 195
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 199
    .line 200
    .line 201
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->l()Ljava/util/ArrayList;

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 206
    .line 207
    .line 208
    invoke-virtual {p0, v3}, Lcom/tom_roush/fontbox/type1/Type1Parser;->e(Lcom/tom_roush/fontbox/type1/Token$Kind;)Lcom/tom_roush/fontbox/type1/Token;

    .line 209
    .line 210
    .line 211
    const-string v2, "if"

    .line 212
    .line 213
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/type1/Type1Parser;->f(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 214
    .line 215
    .line 216
    :cond_b
    :goto_1
    return-object v0

    .line 217
    :cond_c
    const-string p0, "Missing start token for the system dictionary"

    .line 218
    .line 219
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 220
    .line 221
    .line 222
    return-object v2
.end method
