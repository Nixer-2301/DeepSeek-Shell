.class public final Lvb0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcf0;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:[B

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(IILjava/lang/String;[B)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x4

    .line 12
    const/4 v2, 0x0

    .line 13
    const/4 v3, 0x1

    .line 14
    const/4 v4, -0x1

    .line 15
    sparse-switch v0, :sswitch_data_0

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :sswitch_0
    const-string v0, "auxiliary.tracks.map"

    .line 20
    .line 21
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    move v4, v1

    .line 29
    goto :goto_0

    .line 30
    :sswitch_1
    const-string v0, "auxiliary.tracks.offset"

    .line 31
    .line 32
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    const/4 v4, 0x3

    .line 40
    goto :goto_0

    .line 41
    :sswitch_2
    const-string v0, "auxiliary.tracks.length"

    .line 42
    .line 43
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-nez v0, :cond_2

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_2
    const/4 v4, 0x2

    .line 51
    goto :goto_0

    .line 52
    :sswitch_3
    const-string v0, "auxiliary.tracks.interleaved"

    .line 53
    .line 54
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-nez v0, :cond_3

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_3
    move v4, v3

    .line 62
    goto :goto_0

    .line 63
    :sswitch_4
    const-string v0, "com.android.capture.fps"

    .line 64
    .line 65
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    if-nez v0, :cond_4

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_4
    move v4, v2

    .line 73
    :goto_0
    packed-switch v4, :pswitch_data_0

    .line 74
    .line 75
    .line 76
    goto :goto_1

    .line 77
    :pswitch_0
    if-nez p2, :cond_5

    .line 78
    .line 79
    move v2, v3

    .line 80
    :cond_5
    invoke-static {v2}, Lza2;->f(Z)V

    .line 81
    .line 82
    .line 83
    goto :goto_1

    .line 84
    :pswitch_1
    const/16 v0, 0x4e

    .line 85
    .line 86
    if-ne p2, v0, :cond_6

    .line 87
    .line 88
    array-length v0, p4

    .line 89
    const/16 v1, 0x8

    .line 90
    .line 91
    if-ne v0, v1, :cond_6

    .line 92
    .line 93
    move v2, v3

    .line 94
    :cond_6
    invoke-static {v2}, Lza2;->f(Z)V

    .line 95
    .line 96
    .line 97
    goto :goto_1

    .line 98
    :pswitch_2
    const/16 v0, 0x4b

    .line 99
    .line 100
    if-ne p2, v0, :cond_8

    .line 101
    .line 102
    array-length v0, p4

    .line 103
    if-ne v0, v3, :cond_8

    .line 104
    .line 105
    aget-byte v0, p4, v2

    .line 106
    .line 107
    if-eqz v0, :cond_7

    .line 108
    .line 109
    if-ne v0, v3, :cond_8

    .line 110
    .line 111
    :cond_7
    move v2, v3

    .line 112
    :cond_8
    invoke-static {v2}, Lza2;->f(Z)V

    .line 113
    .line 114
    .line 115
    goto :goto_1

    .line 116
    :pswitch_3
    const/16 v0, 0x17

    .line 117
    .line 118
    if-ne p2, v0, :cond_9

    .line 119
    .line 120
    array-length v0, p4

    .line 121
    if-ne v0, v1, :cond_9

    .line 122
    .line 123
    move v2, v3

    .line 124
    :cond_9
    invoke-static {v2}, Lza2;->f(Z)V

    .line 125
    .line 126
    .line 127
    :goto_1
    iput-object p3, p0, Lvb0;->a:Ljava/lang/String;

    .line 128
    .line 129
    iput-object p4, p0, Lvb0;->b:[B

    .line 130
    .line 131
    iput p1, p0, Lvb0;->c:I

    .line 132
    .line 133
    iput p2, p0, Lvb0;->d:I

    .line 134
    .line 135
    return-void

    .line 136
    nop

    .line 137
    :sswitch_data_0
    .sparse-switch
        -0x7438daab -> :sswitch_4
        -0x100eb5d5 -> :sswitch_3
        0x3c4d37e4 -> :sswitch_2
        0x41766191 -> :sswitch_1
        0x7755f91e -> :sswitch_0
    .end sparse-switch

    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    const/4 v1, 0x0

    .line 6
    if-eqz p1, :cond_2

    .line 7
    .line 8
    const-class v2, Lvb0;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    if-eq v2, v3, :cond_1

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_1
    check-cast p1, Lvb0;

    .line 18
    .line 19
    iget-object v2, p0, Lvb0;->a:Ljava/lang/String;

    .line 20
    .line 21
    iget-object v3, p1, Lvb0;->a:Ljava/lang/String;

    .line 22
    .line 23
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_2

    .line 28
    .line 29
    iget-object v2, p0, Lvb0;->b:[B

    .line 30
    .line 31
    iget-object v3, p1, Lvb0;->b:[B

    .line 32
    .line 33
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-eqz v2, :cond_2

    .line 38
    .line 39
    iget v2, p0, Lvb0;->c:I

    .line 40
    .line 41
    iget v3, p1, Lvb0;->c:I

    .line 42
    .line 43
    if-ne v2, v3, :cond_2

    .line 44
    .line 45
    iget p0, p0, Lvb0;->d:I

    .line 46
    .line 47
    iget p1, p1, Lvb0;->d:I

    .line 48
    .line 49
    if-ne p0, p1, :cond_2

    .line 50
    .line 51
    return v0

    .line 52
    :cond_2
    :goto_0
    return v1
.end method

.method public final hashCode()I
    .locals 3

    .line 1
    const/16 v0, 0x20f

    .line 2
    .line 3
    const/16 v1, 0x1f

    .line 4
    .line 5
    iget-object v2, p0, Lvb0;->a:Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Lyh;->b(IILjava/lang/String;)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object v2, p0, Lvb0;->b:[B

    .line 12
    .line 13
    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    add-int/2addr v2, v0

    .line 18
    mul-int/2addr v2, v1

    .line 19
    iget v0, p0, Lvb0;->c:I

    .line 20
    .line 21
    add-int/2addr v2, v0

    .line 22
    mul-int/2addr v2, v1

    .line 23
    iget p0, p0, Lvb0;->d:I

    .line 24
    .line 25
    add-int/2addr v2, p0

    .line 26
    return v2
.end method

.method public final toString()Ljava/lang/String;
    .locals 15

    .line 1
    iget v0, p0, Lvb0;->d:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    if-eq v0, v2, :cond_6

    .line 8
    .line 9
    const/16 v3, 0x17

    .line 10
    .line 11
    const/4 v4, 0x3

    .line 12
    const-string v5, "array too small: %s < %s"

    .line 13
    .line 14
    const/4 v6, 0x4

    .line 15
    const/4 v7, 0x2

    .line 16
    if-eq v0, v3, :cond_4

    .line 17
    .line 18
    const/16 v3, 0x43

    .line 19
    .line 20
    if-eq v0, v3, :cond_2

    .line 21
    .line 22
    const/16 v3, 0x4b

    .line 23
    .line 24
    if-eq v0, v3, :cond_1

    .line 25
    .line 26
    const/16 v3, 0x4e

    .line 27
    .line 28
    if-eq v0, v3, :cond_0

    .line 29
    .line 30
    goto/16 :goto_3

    .line 31
    .line 32
    :cond_0
    new-instance v0, Lij0;

    .line 33
    .line 34
    iget-object v1, p0, Lvb0;->b:[B

    .line 35
    .line 36
    invoke-direct {v0, v1}, Lij0;-><init>([B)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lij0;->z()J

    .line 40
    .line 41
    .line 42
    move-result-wide v0

    .line 43
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    goto/16 :goto_e

    .line 48
    .line 49
    :cond_1
    iget-object v0, p0, Lvb0;->b:[B

    .line 50
    .line 51
    aget-byte v0, v0, v1

    .line 52
    .line 53
    invoke-static {v0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    goto/16 :goto_e

    .line 62
    .line 63
    :cond_2
    iget-object v0, p0, Lvb0;->b:[B

    .line 64
    .line 65
    array-length v3, v0

    .line 66
    if-lt v3, v6, :cond_3

    .line 67
    .line 68
    move v3, v2

    .line 69
    goto :goto_0

    .line 70
    :cond_3
    move v3, v1

    .line 71
    :goto_0
    array-length v8, v0

    .line 72
    invoke-static {v8, v5, v3, v6}, Lza2;->b(ILjava/lang/String;ZI)V

    .line 73
    .line 74
    .line 75
    aget-byte v1, v0, v1

    .line 76
    .line 77
    aget-byte v2, v0, v2

    .line 78
    .line 79
    aget-byte v3, v0, v7

    .line 80
    .line 81
    aget-byte v0, v0, v4

    .line 82
    .line 83
    invoke-static {v1, v2, v3, v0}, Ld22;->c(BBBB)I

    .line 84
    .line 85
    .line 86
    move-result v0

    .line 87
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    goto/16 :goto_e

    .line 92
    .line 93
    :cond_4
    iget-object v0, p0, Lvb0;->b:[B

    .line 94
    .line 95
    array-length v3, v0

    .line 96
    if-lt v3, v6, :cond_5

    .line 97
    .line 98
    move v3, v2

    .line 99
    goto :goto_1

    .line 100
    :cond_5
    move v3, v1

    .line 101
    :goto_1
    array-length v8, v0

    .line 102
    invoke-static {v8, v5, v3, v6}, Lza2;->b(ILjava/lang/String;ZI)V

    .line 103
    .line 104
    .line 105
    aget-byte v1, v0, v1

    .line 106
    .line 107
    aget-byte v2, v0, v2

    .line 108
    .line 109
    aget-byte v3, v0, v7

    .line 110
    .line 111
    aget-byte v0, v0, v4

    .line 112
    .line 113
    invoke-static {v1, v2, v3, v0}, Ld22;->c(BBBB)I

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 118
    .line 119
    .line 120
    move-result v0

    .line 121
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    goto/16 :goto_e

    .line 126
    .line 127
    :cond_6
    iget-object v0, p0, Lvb0;->b:[B

    .line 128
    .line 129
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 130
    .line 131
    new-instance v1, Ljava/lang/String;

    .line 132
    .line 133
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 134
    .line 135
    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 136
    .line 137
    .line 138
    move-object v0, v1

    .line 139
    goto/16 :goto_e

    .line 140
    .line 141
    :cond_7
    iget-object v0, p0, Lvb0;->a:Ljava/lang/String;

    .line 142
    .line 143
    const-string v3, "auxiliary.tracks.map"

    .line 144
    .line 145
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v0

    .line 149
    if-eqz v0, :cond_9

    .line 150
    .line 151
    iget-object v0, p0, Lvb0;->a:Ljava/lang/String;

    .line 152
    .line 153
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result v0

    .line 157
    const-string v3, "Metadata is not an auxiliary tracks map"

    .line 158
    .line 159
    invoke-static {v3, v0}, Lza2;->o(Ljava/lang/String;Z)V

    .line 160
    .line 161
    .line 162
    iget-object v0, p0, Lvb0;->b:[B

    .line 163
    .line 164
    aget-byte v2, v0, v2

    .line 165
    .line 166
    new-instance v3, Ljava/util/ArrayList;

    .line 167
    .line 168
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 169
    .line 170
    .line 171
    move v4, v1

    .line 172
    :goto_2
    if-ge v4, v2, :cond_8

    .line 173
    .line 174
    add-int/lit8 v5, v4, 0x2

    .line 175
    .line 176
    aget-byte v5, v0, v5

    .line 177
    .line 178
    and-int/lit16 v5, v5, 0xff

    .line 179
    .line 180
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 181
    .line 182
    .line 183
    move-result-object v5

    .line 184
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 185
    .line 186
    .line 187
    add-int/lit8 v4, v4, 0x1

    .line 188
    .line 189
    goto :goto_2

    .line 190
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    .line 191
    .line 192
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 193
    .line 194
    .line 195
    const-string v2, "track types = "

    .line 196
    .line 197
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    new-instance v2, Ld60;

    .line 201
    .line 202
    const/16 v4, 0x2c

    .line 203
    .line 204
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v4

    .line 208
    invoke-direct {v2, v4, v1}, Ld60;-><init>(Ljava/lang/String;I)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    invoke-virtual {v2, v0, v1}, Ld60;->a(Ljava/lang/StringBuilder;Ljava/util/Iterator;)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    goto/16 :goto_e

    .line 223
    .line 224
    :cond_9
    :goto_3
    iget-object v0, p0, Lvb0;->b:[B

    .line 225
    .line 226
    sget-object v3, Lb11;->a:Ljava/lang/String;

    .line 227
    .line 228
    array-length v3, v0

    .line 229
    sget-object v4, Lrc;->d:Lpc;

    .line 230
    .line 231
    iget-object v5, v4, Lrc;->c:Lrc;

    .line 232
    .line 233
    const/4 v6, 0x0

    .line 234
    if-nez v5, :cond_17

    .line 235
    .line 236
    iget-object v5, v4, Lrc;->a:Loc;

    .line 237
    .line 238
    iget-object v7, v5, Loc;->b:[C

    .line 239
    .line 240
    array-length v8, v7

    .line 241
    move v9, v1

    .line 242
    :goto_4
    if-ge v9, v8, :cond_15

    .line 243
    .line 244
    aget-char v10, v7, v9

    .line 245
    .line 246
    invoke-static {v10}, Lpw1;->b(C)Z

    .line 247
    .line 248
    .line 249
    move-result v10

    .line 250
    if-eqz v10, :cond_14

    .line 251
    .line 252
    array-length v8, v7

    .line 253
    move v9, v1

    .line 254
    :goto_5
    if-ge v9, v8, :cond_b

    .line 255
    .line 256
    aget-char v10, v7, v9

    .line 257
    .line 258
    const/16 v11, 0x61

    .line 259
    .line 260
    if-lt v10, v11, :cond_a

    .line 261
    .line 262
    const/16 v11, 0x7a

    .line 263
    .line 264
    if-gt v10, v11, :cond_a

    .line 265
    .line 266
    move v8, v2

    .line 267
    goto :goto_6

    .line 268
    :cond_a
    add-int/lit8 v9, v9, 0x1

    .line 269
    .line 270
    goto :goto_5

    .line 271
    :cond_b
    move v8, v1

    .line 272
    :goto_6
    xor-int/2addr v8, v2

    .line 273
    const-string v9, "Cannot call lowerCase() on a mixed-case alphabet"

    .line 274
    .line 275
    invoke-static {v9, v8}, Lza2;->o(Ljava/lang/String;Z)V

    .line 276
    .line 277
    .line 278
    array-length v8, v7

    .line 279
    new-array v8, v8, [C

    .line 280
    .line 281
    move v9, v1

    .line 282
    :goto_7
    array-length v10, v7

    .line 283
    if-ge v9, v10, :cond_d

    .line 284
    .line 285
    aget-char v10, v7, v9

    .line 286
    .line 287
    invoke-static {v10}, Lpw1;->b(C)Z

    .line 288
    .line 289
    .line 290
    move-result v11

    .line 291
    if-eqz v11, :cond_c

    .line 292
    .line 293
    xor-int/lit8 v10, v10, 0x20

    .line 294
    .line 295
    int-to-char v10, v10

    .line 296
    :cond_c
    aput-char v10, v8, v9

    .line 297
    .line 298
    add-int/lit8 v9, v9, 0x1

    .line 299
    .line 300
    goto :goto_7

    .line 301
    :cond_d
    new-instance v7, Loc;

    .line 302
    .line 303
    new-instance v9, Ljava/lang/StringBuilder;

    .line 304
    .line 305
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 306
    .line 307
    .line 308
    iget-object v10, v5, Loc;->a:Ljava/lang/String;

    .line 309
    .line 310
    const-string v11, ".lowerCase()"

    .line 311
    .line 312
    invoke-static {v9, v10, v11}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v9

    .line 316
    invoke-direct {v7, v9, v8}, Loc;-><init>(Ljava/lang/String;[C)V

    .line 317
    .line 318
    .line 319
    iget-boolean v5, v5, Loc;->h:Z

    .line 320
    .line 321
    if-eqz v5, :cond_13

    .line 322
    .line 323
    iget-object v5, v7, Loc;->g:[B

    .line 324
    .line 325
    iget-boolean v8, v7, Loc;->h:Z

    .line 326
    .line 327
    if-eqz v8, :cond_e

    .line 328
    .line 329
    goto :goto_b

    .line 330
    :cond_e
    array-length v8, v5

    .line 331
    invoke-static {v5, v8}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 332
    .line 333
    .line 334
    move-result-object v8

    .line 335
    const/16 v9, 0x41

    .line 336
    .line 337
    :goto_8
    const/16 v10, 0x5a

    .line 338
    .line 339
    if-gt v9, v10, :cond_12

    .line 340
    .line 341
    or-int/lit8 v10, v9, 0x20

    .line 342
    .line 343
    aget-byte v11, v5, v9

    .line 344
    .line 345
    aget-byte v12, v5, v10

    .line 346
    .line 347
    const/4 v13, -0x1

    .line 348
    if-ne v11, v13, :cond_f

    .line 349
    .line 350
    aput-byte v12, v8, v9

    .line 351
    .line 352
    goto :goto_a

    .line 353
    :cond_f
    if-ne v12, v13, :cond_10

    .line 354
    .line 355
    move v12, v2

    .line 356
    goto :goto_9

    .line 357
    :cond_10
    move v12, v1

    .line 358
    :goto_9
    int-to-char v13, v9

    .line 359
    int-to-char v14, v10

    .line 360
    if-eqz v12, :cond_11

    .line 361
    .line 362
    aput-byte v11, v8, v10

    .line 363
    .line 364
    :goto_a
    add-int/lit8 v9, v9, 0x1

    .line 365
    .line 366
    goto :goto_8

    .line 367
    :cond_11
    invoke-static {v13}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 368
    .line 369
    .line 370
    move-result-object p0

    .line 371
    invoke-static {v14}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 372
    .line 373
    .line 374
    move-result-object v0

    .line 375
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    .line 376
    .line 377
    .line 378
    move-result-object p0

    .line 379
    const-string v0, "Can\'t ignoreCase() since \'%s\' and \'%s\' encode different values"

    .line 380
    .line 381
    invoke-static {v0, p0}, Lic2;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 382
    .line 383
    .line 384
    move-result-object p0

    .line 385
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 386
    .line 387
    .line 388
    return-object v6

    .line 389
    :cond_12
    new-instance v5, Loc;

    .line 390
    .line 391
    new-instance v9, Ljava/lang/StringBuilder;

    .line 392
    .line 393
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 394
    .line 395
    .line 396
    iget-object v10, v7, Loc;->a:Ljava/lang/String;

    .line 397
    .line 398
    const-string v11, ".ignoreCase()"

    .line 399
    .line 400
    invoke-static {v9, v10, v11}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 401
    .line 402
    .line 403
    move-result-object v9

    .line 404
    iget-object v7, v7, Loc;->b:[C

    .line 405
    .line 406
    invoke-direct {v5, v9, v7, v8, v2}, Loc;-><init>(Ljava/lang/String;[C[BZ)V

    .line 407
    .line 408
    .line 409
    goto :goto_c

    .line 410
    :cond_13
    :goto_b
    move-object v5, v7

    .line 411
    goto :goto_c

    .line 412
    :cond_14
    add-int/lit8 v9, v9, 0x1

    .line 413
    .line 414
    goto/16 :goto_4

    .line 415
    .line 416
    :cond_15
    :goto_c
    iget-object v2, v4, Lrc;->a:Loc;

    .line 417
    .line 418
    if-ne v5, v2, :cond_16

    .line 419
    .line 420
    move-object v5, v4

    .line 421
    goto :goto_d

    .line 422
    :cond_16
    new-instance v2, Lpc;

    .line 423
    .line 424
    invoke-direct {v2, v5}, Lpc;-><init>(Loc;)V

    .line 425
    .line 426
    .line 427
    move-object v5, v2

    .line 428
    :goto_d
    iput-object v5, v4, Lrc;->c:Lrc;

    .line 429
    .line 430
    :cond_17
    array-length v2, v0

    .line 431
    invoke-static {v1, v3, v2}, Lza2;->n(III)V

    .line 432
    .line 433
    .line 434
    new-instance v1, Ljava/lang/StringBuilder;

    .line 435
    .line 436
    iget-object v2, v5, Lrc;->a:Loc;

    .line 437
    .line 438
    iget v4, v2, Loc;->e:I

    .line 439
    .line 440
    iget v2, v2, Loc;->f:I

    .line 441
    .line 442
    sget-object v7, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    .line 443
    .line 444
    invoke-static {v3, v2}, La22;->b(II)I

    .line 445
    .line 446
    .line 447
    move-result v2

    .line 448
    mul-int/2addr v2, v4

    .line 449
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 450
    .line 451
    .line 452
    :try_start_0
    invoke-virtual {v5, v1, v0, v3}, Lrc;->b(Ljava/lang/StringBuilder;[BI)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 453
    .line 454
    .line 455
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 456
    .line 457
    .line 458
    move-result-object v0

    .line 459
    :goto_e
    new-instance v1, Ljava/lang/StringBuilder;

    .line 460
    .line 461
    const-string v2, "mdta: key="

    .line 462
    .line 463
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 464
    .line 465
    .line 466
    iget-object p0, p0, Lvb0;->a:Ljava/lang/String;

    .line 467
    .line 468
    const-string v2, ", value="

    .line 469
    .line 470
    invoke-static {v1, p0, v2, v0}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 471
    .line 472
    .line 473
    move-result-object p0

    .line 474
    return-object p0

    .line 475
    :catch_0
    move-exception p0

    .line 476
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 477
    .line 478
    .line 479
    return-object v6
.end method
