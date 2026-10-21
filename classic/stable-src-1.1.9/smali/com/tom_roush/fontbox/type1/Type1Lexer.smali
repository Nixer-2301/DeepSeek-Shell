.class Lcom/tom_roush/fontbox/type1/Type1Lexer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/nio/ByteBuffer;

.field public b:Lcom/tom_roush/fontbox/type1/Token;

.field public c:I


# direct methods
.method public constructor <init>([B)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c:I

    .line 6
    .line 7
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    iput-object p1, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a:Ljava/nio/ByteBuffer;

    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->e(Lcom/tom_roush/fontbox/type1/Token;)Lcom/tom_roush/fontbox/type1/Token;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iput-object p1, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final a()C
    .locals 0

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a:Ljava/nio/ByteBuffer;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    .line 4
    .line 5
    .line 6
    move-result p0
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    int-to-char p0, p0

    .line 8
    return p0

    .line 9
    :catch_0
    const-string p0, "Premature end of buffer reached"

    .line 10
    .line 11
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return p0
.end method

.method public final b()Lcom/tom_roush/fontbox/type1/Token;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->e(Lcom/tom_roush/fontbox/type1/Token;)Lcom/tom_roush/fontbox/type1/Token;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iput-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 8
    .line 9
    return-object v0
.end method

.method public final c(Lcom/tom_roush/fontbox/type1/Token$Kind;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->b:Lcom/tom_roush/fontbox/type1/Token;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 6
    .line 7
    if-ne p0, p1, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final d()Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    :goto_0
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a:Ljava/nio/ByteBuffer;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_2

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    if-nez v3, :cond_1

    .line 26
    .line 27
    const/16 v3, 0x28

    .line 28
    .line 29
    if-eq v2, v3, :cond_1

    .line 30
    .line 31
    const/16 v3, 0x29

    .line 32
    .line 33
    if-eq v2, v3, :cond_1

    .line 34
    .line 35
    const/16 v3, 0x3c

    .line 36
    .line 37
    if-eq v2, v3, :cond_1

    .line 38
    .line 39
    const/16 v3, 0x3e

    .line 40
    .line 41
    if-eq v2, v3, :cond_1

    .line 42
    .line 43
    const/16 v3, 0x5b

    .line 44
    .line 45
    if-eq v2, v3, :cond_1

    .line 46
    .line 47
    const/16 v3, 0x5d

    .line 48
    .line 49
    if-eq v2, v3, :cond_1

    .line 50
    .line 51
    const/16 v3, 0x7b

    .line 52
    .line 53
    if-eq v2, v3, :cond_1

    .line 54
    .line 55
    const/16 v3, 0x7d

    .line 56
    .line 57
    if-eq v2, v3, :cond_1

    .line 58
    .line 59
    const/16 v3, 0x2f

    .line 60
    .line 61
    if-eq v2, v3, :cond_1

    .line 62
    .line 63
    const/16 v3, 0x25

    .line 64
    .line 65
    if-ne v2, v3, :cond_0

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_1
    :goto_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 73
    .line 74
    .line 75
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    if-nez p0, :cond_3

    .line 80
    .line 81
    const/4 p0, 0x0

    .line 82
    return-object p0

    .line 83
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    return-object p0
.end method

.method public final e(Lcom/tom_roush/fontbox/type1/Token;)Lcom/tom_roush/fontbox/type1/Token;
    .locals 14

    .line 1
    :cond_0
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a:Ljava/nio/ByteBuffer;

    .line 4
    .line 5
    invoke-virtual {v2}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 6
    .line 7
    .line 8
    move-result v3

    .line 9
    const/4 v4, 0x0

    .line 10
    if-eqz v3, :cond_34

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    const/16 v5, 0x25

    .line 17
    .line 18
    const/16 v6, 0xa

    .line 19
    .line 20
    const/16 v7, 0xd

    .line 21
    .line 22
    if-ne v3, v5, :cond_3

    .line 23
    .line 24
    :cond_2
    invoke-virtual {v2}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    if-eqz v3, :cond_1

    .line 29
    .line 30
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    if-eq v3, v7, :cond_1

    .line 35
    .line 36
    if-ne v3, v6, :cond_2

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_3
    const/16 v1, 0x29

    .line 40
    .line 41
    const/16 v5, 0x28

    .line 42
    .line 43
    const/4 v8, 0x1

    .line 44
    if-ne v3, v5, :cond_11

    .line 45
    .line 46
    new-instance p1, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 49
    .line 50
    .line 51
    :cond_4
    :goto_1
    invoke-virtual {v2}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_35

    .line 56
    .line 57
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    const-string v9, "\n"

    .line 62
    .line 63
    if-eq v3, v6, :cond_10

    .line 64
    .line 65
    if-eq v3, v7, :cond_10

    .line 66
    .line 67
    const/16 v10, 0x5c

    .line 68
    .line 69
    if-eq v3, v10, :cond_8

    .line 70
    .line 71
    if-eq v3, v5, :cond_7

    .line 72
    .line 73
    if-eq v3, v1, :cond_5

    .line 74
    .line 75
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    goto :goto_1

    .line 79
    :cond_5
    iget v3, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c:I

    .line 80
    .line 81
    if-nez v3, :cond_6

    .line 82
    .line 83
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 84
    .line 85
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 90
    .line 91
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    return-object p0

    .line 95
    :cond_6
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    iget v3, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c:I

    .line 99
    .line 100
    sub-int/2addr v3, v8

    .line 101
    iput v3, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c:I

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :cond_7
    iget v3, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c:I

    .line 105
    .line 106
    add-int/2addr v3, v8

    .line 107
    iput v3, p0, Lcom/tom_roush/fontbox/type1/Type1Lexer;->c:I

    .line 108
    .line 109
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    goto :goto_1

    .line 113
    :cond_8
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 114
    .line 115
    .line 116
    move-result v3

    .line 117
    const/16 v11, 0x8

    .line 118
    .line 119
    if-eq v3, v5, :cond_f

    .line 120
    .line 121
    if-eq v3, v1, :cond_e

    .line 122
    .line 123
    if-eq v3, v10, :cond_d

    .line 124
    .line 125
    const/16 v10, 0x62

    .line 126
    .line 127
    if-eq v3, v10, :cond_c

    .line 128
    .line 129
    const/16 v10, 0x66

    .line 130
    .line 131
    if-eq v3, v10, :cond_b

    .line 132
    .line 133
    const/16 v10, 0x6e

    .line 134
    .line 135
    if-eq v3, v10, :cond_a

    .line 136
    .line 137
    const/16 v10, 0x72

    .line 138
    .line 139
    if-eq v3, v10, :cond_a

    .line 140
    .line 141
    const/16 v9, 0x74

    .line 142
    .line 143
    if-eq v3, v9, :cond_9

    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_9
    const/16 v9, 0x9

    .line 147
    .line 148
    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    goto :goto_2

    .line 152
    :cond_a
    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    goto :goto_2

    .line 156
    :cond_b
    const/16 v9, 0xc

    .line 157
    .line 158
    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    goto :goto_2

    .line 162
    :cond_c
    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    goto :goto_2

    .line 166
    :cond_d
    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    goto :goto_2

    .line 170
    :cond_e
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    goto :goto_2

    .line 174
    :cond_f
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 175
    .line 176
    .line 177
    :goto_2
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    .line 178
    .line 179
    .line 180
    move-result v9

    .line 181
    if-eqz v9, :cond_4

    .line 182
    .line 183
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 184
    .line 185
    .line 186
    move-result v9

    .line 187
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 188
    .line 189
    .line 190
    move-result v10

    .line 191
    const/4 v12, 0x3

    .line 192
    new-array v12, v12, [C

    .line 193
    .line 194
    aput-char v3, v12, v0

    .line 195
    .line 196
    aput-char v9, v12, v8

    .line 197
    .line 198
    const/4 v3, 0x2

    .line 199
    aput-char v10, v12, v3

    .line 200
    .line 201
    invoke-static {v12}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v3

    .line 205
    :try_start_0
    invoke-static {v3, v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 206
    .line 207
    .line 208
    move-result v3

    .line 209
    int-to-char v3, v3

    .line 210
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 211
    .line 212
    .line 213
    goto/16 :goto_1

    .line 214
    .line 215
    :catch_0
    move-exception p0

    .line 216
    new-instance p1, Ljava/io/IOException;

    .line 217
    .line 218
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 219
    .line 220
    .line 221
    throw p1

    .line 222
    :cond_10
    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    .line 224
    .line 225
    goto/16 :goto_1

    .line 226
    .line 227
    :cond_11
    if-eq v3, v1, :cond_33

    .line 228
    .line 229
    const/16 v1, 0x5b

    .line 230
    .line 231
    if-ne v3, v1, :cond_12

    .line 232
    .line 233
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 234
    .line 235
    sget-object p1, Lcom/tom_roush/fontbox/type1/Token$Kind;->n:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 236
    .line 237
    invoke-direct {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(CLcom/tom_roush/fontbox/type1/Token$Kind;)V

    .line 238
    .line 239
    .line 240
    return-object p0

    .line 241
    :cond_12
    const/16 v1, 0x7b

    .line 242
    .line 243
    if-ne v3, v1, :cond_13

    .line 244
    .line 245
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 246
    .line 247
    sget-object p1, Lcom/tom_roush/fontbox/type1/Token$Kind;->p:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 248
    .line 249
    invoke-direct {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(CLcom/tom_roush/fontbox/type1/Token$Kind;)V

    .line 250
    .line 251
    .line 252
    return-object p0

    .line 253
    :cond_13
    const/16 v1, 0x5d

    .line 254
    .line 255
    if-ne v3, v1, :cond_14

    .line 256
    .line 257
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 258
    .line 259
    sget-object p1, Lcom/tom_roush/fontbox/type1/Token$Kind;->o:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 260
    .line 261
    invoke-direct {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(CLcom/tom_roush/fontbox/type1/Token$Kind;)V

    .line 262
    .line 263
    .line 264
    return-object p0

    .line 265
    :cond_14
    const/16 v1, 0x7d

    .line 266
    .line 267
    if-ne v3, v1, :cond_15

    .line 268
    .line 269
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 270
    .line 271
    sget-object p1, Lcom/tom_roush/fontbox/type1/Token$Kind;->q:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 272
    .line 273
    invoke-direct {p0, v3, p1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(CLcom/tom_roush/fontbox/type1/Token$Kind;)V

    .line 274
    .line 275
    .line 276
    return-object p0

    .line 277
    :cond_15
    const/16 v1, 0x2f

    .line 278
    .line 279
    const-string v5, "Could not read token at position "

    .line 280
    .line 281
    if-ne v3, v1, :cond_17

    .line 282
    .line 283
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->d()Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object p0

    .line 287
    if-eqz p0, :cond_16

    .line 288
    .line 289
    new-instance p1, Lcom/tom_roush/fontbox/type1/Token;

    .line 290
    .line 291
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->k:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 292
    .line 293
    invoke-direct {p1, v0, p0}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 294
    .line 295
    .line 296
    return-object p1

    .line 297
    :cond_16
    new-instance p0, Lcom/tom_roush/fontbox/type1/DamagedFontException;

    .line 298
    .line 299
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    .line 300
    .line 301
    .line 302
    move-result p1

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    .line 304
    .line 305
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 306
    .line 307
    .line 308
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 309
    .line 310
    .line 311
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object p1

    .line 315
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 316
    .line 317
    .line 318
    throw p0

    .line 319
    :cond_17
    const/16 v1, 0x3c

    .line 320
    .line 321
    sget-object v6, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 322
    .line 323
    if-ne v3, v1, :cond_19

    .line 324
    .line 325
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 326
    .line 327
    .line 328
    move-result p0

    .line 329
    if-ne p0, v3, :cond_18

    .line 330
    .line 331
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 332
    .line 333
    const-string p1, "<<"

    .line 334
    .line 335
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->r:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 336
    .line 337
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    return-object p0

    .line 341
    :cond_18
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    .line 342
    .line 343
    .line 344
    move-result p0

    .line 345
    sub-int/2addr p0, v8

    .line 346
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 347
    .line 348
    .line 349
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 350
    .line 351
    invoke-direct {p0, v3, v6}, Lcom/tom_roush/fontbox/type1/Token;-><init>(CLcom/tom_roush/fontbox/type1/Token$Kind;)V

    .line 352
    .line 353
    .line 354
    return-object p0

    .line 355
    :cond_19
    const/16 v1, 0x3e

    .line 356
    .line 357
    if-ne v3, v1, :cond_1b

    .line 358
    .line 359
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 360
    .line 361
    .line 362
    move-result p0

    .line 363
    if-ne p0, v3, :cond_1a

    .line 364
    .line 365
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 366
    .line 367
    const-string p1, ">>"

    .line 368
    .line 369
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->s:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 370
    .line 371
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    return-object p0

    .line 375
    :cond_1a
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    .line 376
    .line 377
    .line 378
    move-result p0

    .line 379
    sub-int/2addr p0, v8

    .line 380
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 381
    .line 382
    .line 383
    new-instance p0, Lcom/tom_roush/fontbox/type1/Token;

    .line 384
    .line 385
    invoke-direct {p0, v3, v6}, Lcom/tom_roush/fontbox/type1/Token;-><init>(CLcom/tom_roush/fontbox/type1/Token$Kind;)V

    .line 386
    .line 387
    .line 388
    return-object p0

    .line 389
    :cond_1b
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    .line 390
    .line 391
    .line 392
    move-result v1

    .line 393
    if-eqz v1, :cond_1c

    .line 394
    .line 395
    :goto_3
    move v1, v8

    .line 396
    goto/16 :goto_0

    .line 397
    .line 398
    :cond_1c
    if-nez v3, :cond_1d

    .line 399
    .line 400
    const-string v1, "PdfBox-Android"

    .line 401
    .line 402
    const-string v2, "NULL byte in font, skipped"

    .line 403
    .line 404
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    .line 406
    .line 407
    goto :goto_3

    .line 408
    :cond_1d
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    .line 409
    .line 410
    .line 411
    move-result v1

    .line 412
    sub-int/2addr v1, v8

    .line 413
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 414
    .line 415
    .line 416
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 417
    .line 418
    .line 419
    new-instance v1, Ljava/lang/StringBuilder;

    .line 420
    .line 421
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 422
    .line 423
    .line 424
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 425
    .line 426
    .line 427
    move-result v3

    .line 428
    const/16 v7, 0x2b

    .line 429
    .line 430
    const/16 v9, 0x2d

    .line 431
    .line 432
    if-eq v3, v7, :cond_1e

    .line 433
    .line 434
    if-ne v3, v9, :cond_1f

    .line 435
    .line 436
    :cond_1e
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 437
    .line 438
    .line 439
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 440
    .line 441
    .line 442
    move-result v3

    .line 443
    :cond_1f
    :goto_4
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    .line 444
    .line 445
    .line 446
    move-result v7

    .line 447
    if-eqz v7, :cond_20

    .line 448
    .line 449
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 450
    .line 451
    .line 452
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 453
    .line 454
    .line 455
    move-result v3

    .line 456
    move v0, v8

    .line 457
    goto :goto_4

    .line 458
    :cond_20
    const/16 v7, 0x2e

    .line 459
    .line 460
    sget-object v10, Lcom/tom_roush/fontbox/type1/Token$Kind;->m:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 461
    .line 462
    const/16 v11, 0x45

    .line 463
    .line 464
    const/16 v12, 0x65

    .line 465
    .line 466
    if-ne v3, v7, :cond_22

    .line 467
    .line 468
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 469
    .line 470
    .line 471
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 472
    .line 473
    .line 474
    move-result v3

    .line 475
    :cond_21
    move-object v0, v4

    .line 476
    goto :goto_5

    .line 477
    :cond_22
    const/16 v7, 0x23

    .line 478
    .line 479
    if-ne v3, v7, :cond_23

    .line 480
    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    .line 482
    .line 483
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 484
    .line 485
    .line 486
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 487
    .line 488
    .line 489
    move-result v3

    .line 490
    move-object v13, v1

    .line 491
    move-object v1, v0

    .line 492
    move-object v0, v13

    .line 493
    goto :goto_5

    .line 494
    :cond_23
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 495
    .line 496
    .line 497
    move-result v7

    .line 498
    if-eqz v7, :cond_2d

    .line 499
    .line 500
    if-nez v0, :cond_24

    .line 501
    .line 502
    goto/16 :goto_9

    .line 503
    .line 504
    :cond_24
    if-eq v3, v12, :cond_21

    .line 505
    .line 506
    if-eq v3, v11, :cond_21

    .line 507
    .line 508
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    .line 509
    .line 510
    .line 511
    move-result v0

    .line 512
    sub-int/2addr v0, v8

    .line 513
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 514
    .line 515
    .line 516
    new-instance v0, Lcom/tom_roush/fontbox/type1/Token;

    .line 517
    .line 518
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 519
    .line 520
    .line 521
    move-result-object v1

    .line 522
    invoke-direct {v0, v10, v1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 523
    .line 524
    .line 525
    goto/16 :goto_a

    .line 526
    .line 527
    :goto_5
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    .line 528
    .line 529
    .line 530
    move-result v7

    .line 531
    if-eqz v7, :cond_25

    .line 532
    .line 533
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 534
    .line 535
    .line 536
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 537
    .line 538
    .line 539
    move-result v3

    .line 540
    goto :goto_7

    .line 541
    :cond_25
    if-eq v3, v12, :cond_26

    .line 542
    .line 543
    if-eq v3, v11, :cond_26

    .line 544
    .line 545
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 546
    .line 547
    .line 548
    :goto_6
    move-object v0, v4

    .line 549
    goto/16 :goto_a

    .line 550
    .line 551
    :cond_26
    :goto_7
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    .line 552
    .line 553
    .line 554
    move-result v7

    .line 555
    if-eqz v7, :cond_27

    .line 556
    .line 557
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 558
    .line 559
    .line 560
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 561
    .line 562
    .line 563
    move-result v3

    .line 564
    goto :goto_7

    .line 565
    :cond_27
    if-eq v3, v11, :cond_28

    .line 566
    .line 567
    if-ne v3, v12, :cond_2a

    .line 568
    .line 569
    :cond_28
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 570
    .line 571
    .line 572
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 573
    .line 574
    .line 575
    move-result v3

    .line 576
    if-ne v3, v9, :cond_29

    .line 577
    .line 578
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 579
    .line 580
    .line 581
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 582
    .line 583
    .line 584
    move-result v3

    .line 585
    :cond_29
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    .line 586
    .line 587
    .line 588
    move-result v7

    .line 589
    if-eqz v7, :cond_2c

    .line 590
    .line 591
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 592
    .line 593
    .line 594
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 595
    .line 596
    .line 597
    move-result v3

    .line 598
    :goto_8
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    .line 599
    .line 600
    .line 601
    move-result v7

    .line 602
    if-eqz v7, :cond_2a

    .line 603
    .line 604
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 605
    .line 606
    .line 607
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->a()C

    .line 608
    .line 609
    .line 610
    move-result v3

    .line 611
    goto :goto_8

    .line 612
    :cond_2a
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    .line 613
    .line 614
    .line 615
    move-result v3

    .line 616
    sub-int/2addr v3, v8

    .line 617
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 618
    .line 619
    .line 620
    if-eqz v0, :cond_2b

    .line 621
    .line 622
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 623
    .line 624
    .line 625
    move-result-object v3

    .line 626
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 627
    .line 628
    .line 629
    move-result-object v0

    .line 630
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 631
    .line 632
    .line 633
    move-result v0

    .line 634
    invoke-static {v3, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 635
    .line 636
    .line 637
    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 638
    new-instance v1, Lcom/tom_roush/fontbox/type1/Token;

    .line 639
    .line 640
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 641
    .line 642
    .line 643
    move-result-object v0

    .line 644
    invoke-direct {v1, v10, v0}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 645
    .line 646
    .line 647
    move-object v0, v1

    .line 648
    goto :goto_a

    .line 649
    :catch_1
    move-exception p0

    .line 650
    new-instance p1, Ljava/io/IOException;

    .line 651
    .line 652
    new-instance v0, Ljava/lang/StringBuilder;

    .line 653
    .line 654
    const-string v2, "Invalid number \'"

    .line 655
    .line 656
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 657
    .line 658
    .line 659
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 660
    .line 661
    .line 662
    move-result-object v1

    .line 663
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 664
    .line 665
    .line 666
    const-string v1, "\'"

    .line 667
    .line 668
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 669
    .line 670
    .line 671
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 672
    .line 673
    .line 674
    move-result-object v0

    .line 675
    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 676
    .line 677
    .line 678
    throw p1

    .line 679
    :cond_2b
    new-instance v0, Lcom/tom_roush/fontbox/type1/Token;

    .line 680
    .line 681
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 682
    .line 683
    .line 684
    move-result-object v1

    .line 685
    sget-object v3, Lcom/tom_roush/fontbox/type1/Token$Kind;->l:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 686
    .line 687
    invoke-direct {v0, v3, v1}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 688
    .line 689
    .line 690
    goto :goto_a

    .line 691
    :cond_2c
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 692
    .line 693
    .line 694
    goto/16 :goto_6

    .line 695
    .line 696
    :cond_2d
    :goto_9
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 697
    .line 698
    .line 699
    goto/16 :goto_6

    .line 700
    .line 701
    :goto_a
    if-eqz v0, :cond_2e

    .line 702
    .line 703
    return-object v0

    .line 704
    :cond_2e
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/type1/Type1Lexer;->d()Ljava/lang/String;

    .line 705
    .line 706
    .line 707
    move-result-object p0

    .line 708
    if-eqz p0, :cond_32

    .line 709
    .line 710
    const-string v0, "RD"

    .line 711
    .line 712
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 713
    .line 714
    .line 715
    move-result v0

    .line 716
    if-nez v0, :cond_30

    .line 717
    .line 718
    const-string v0, "-|"

    .line 719
    .line 720
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 721
    .line 722
    .line 723
    move-result v0

    .line 724
    if-eqz v0, :cond_2f

    .line 725
    .line 726
    goto :goto_b

    .line 727
    :cond_2f
    new-instance p1, Lcom/tom_roush/fontbox/type1/Token;

    .line 728
    .line 729
    invoke-direct {p1, v6, p0}, Lcom/tom_roush/fontbox/type1/Token;-><init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V

    .line 730
    .line 731
    .line 732
    return-object p1

    .line 733
    :cond_30
    :goto_b
    if-eqz p1, :cond_31

    .line 734
    .line 735
    iget-object p0, p1, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 736
    .line 737
    if-ne p0, v10, :cond_31

    .line 738
    .line 739
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/type1/Token;->a()I

    .line 740
    .line 741
    .line 742
    move-result p0

    .line 743
    :try_start_2
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    .line 744
    .line 745
    .line 746
    new-array p0, p0, [B

    .line 747
    .line 748
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 749
    .line 750
    .line 751
    new-instance p1, Lcom/tom_roush/fontbox/type1/Token;

    .line 752
    .line 753
    invoke-direct {p1, p0}, Lcom/tom_roush/fontbox/type1/Token;-><init>([B)V
    :try_end_2
    .catch Ljava/nio/BufferUnderflowException; {:try_start_2 .. :try_end_2} :catch_2

    .line 754
    .line 755
    .line 756
    return-object p1

    .line 757
    :catch_2
    const-string p0, "Premature end of buffer reached"

    .line 758
    .line 759
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 760
    .line 761
    .line 762
    return-object v4

    .line 763
    :cond_31
    const-string p0, "expected INTEGER before -| or RD"

    .line 764
    .line 765
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 766
    .line 767
    .line 768
    return-object v4

    .line 769
    :cond_32
    new-instance p0, Lcom/tom_roush/fontbox/type1/DamagedFontException;

    .line 770
    .line 771
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    .line 772
    .line 773
    .line 774
    move-result p1

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    .line 776
    .line 777
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 778
    .line 779
    .line 780
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 781
    .line 782
    .line 783
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 784
    .line 785
    .line 786
    move-result-object p1

    .line 787
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 788
    .line 789
    .line 790
    throw p0

    .line 791
    :cond_33
    const-string p0, "unexpected closing parenthesis"

    .line 792
    .line 793
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 794
    .line 795
    .line 796
    return-object v4

    .line 797
    :cond_34
    if-nez v1, :cond_0

    .line 798
    .line 799
    :cond_35
    return-object v4
.end method
