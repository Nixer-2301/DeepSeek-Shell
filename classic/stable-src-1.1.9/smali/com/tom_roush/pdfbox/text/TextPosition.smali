.class public final Lcom/tom_roush/pdfbox/text/TextPosition;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final r:Ljava/util/HashMap;


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/util/Matrix;

.field public final b:F

.field public final c:F

.field public final d:F

.field public final e:I

.field public final f:F

.field public final g:F

.field public final h:F

.field public final i:F

.field public final j:F

.field public final k:[I

.field public final l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

.field public final m:F

.field public final n:I

.field public o:[F

.field public p:Ljava/lang/String;

.field public q:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    const/16 v1, 0x1f

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 6
    .line 7
    .line 8
    const/16 v1, 0x60

    .line 9
    .line 10
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    const-string v2, "\u0300"

    .line 15
    .line 16
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    const/16 v1, 0x2cb

    .line 20
    .line 21
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    const/16 v1, 0x27

    .line 29
    .line 30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    const-string v2, "\u0301"

    .line 35
    .line 36
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    const/16 v1, 0x2b9

    .line 40
    .line 41
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    const/16 v1, 0x2ca

    .line 49
    .line 50
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    const/16 v1, 0x5e

    .line 58
    .line 59
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    const-string v2, "\u0302"

    .line 64
    .line 65
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    const/16 v1, 0x2c6

    .line 69
    .line 70
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    const/16 v1, 0x7e

    .line 78
    .line 79
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    const-string v2, "\u0303"

    .line 84
    .line 85
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    const/16 v1, 0x2c9

    .line 89
    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    const-string v2, "\u0304"

    .line 95
    .line 96
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    const/16 v1, 0xb0

    .line 100
    .line 101
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    const-string v2, "\u030a"

    .line 106
    .line 107
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    const/16 v1, 0x2ba

    .line 111
    .line 112
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    const-string v2, "\u030b"

    .line 117
    .line 118
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    const/16 v1, 0x2c7

    .line 122
    .line 123
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    const-string v2, "\u030c"

    .line 128
    .line 129
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    const/16 v1, 0x2c8

    .line 133
    .line 134
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    const-string v2, "\u030d"

    .line 139
    .line 140
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    const/16 v1, 0x22

    .line 144
    .line 145
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 146
    .line 147
    .line 148
    move-result-object v1

    .line 149
    const-string v2, "\u030e"

    .line 150
    .line 151
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    const/16 v1, 0x2bb

    .line 155
    .line 156
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    const-string v2, "\u0312"

    .line 161
    .line 162
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    const/16 v1, 0x2bc

    .line 166
    .line 167
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    const-string v2, "\u0313"

    .line 172
    .line 173
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    const/16 v1, 0x486

    .line 177
    .line 178
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 179
    .line 180
    .line 181
    move-result-object v1

    .line 182
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    const/16 v1, 0x55a

    .line 186
    .line 187
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    const/16 v1, 0x2bd

    .line 195
    .line 196
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 197
    .line 198
    .line 199
    move-result-object v1

    .line 200
    const-string v2, "\u0314"

    .line 201
    .line 202
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    const/16 v1, 0x485

    .line 206
    .line 207
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    const/16 v1, 0x559

    .line 215
    .line 216
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    const/16 v1, 0x2d4

    .line 224
    .line 225
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 226
    .line 227
    .line 228
    move-result-object v1

    .line 229
    const-string v2, "\u031d"

    .line 230
    .line 231
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    const/16 v1, 0x2d5

    .line 235
    .line 236
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 237
    .line 238
    .line 239
    move-result-object v1

    .line 240
    const-string v2, "\u031e"

    .line 241
    .line 242
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    const/16 v1, 0x2d6

    .line 246
    .line 247
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    const-string v2, "\u031f"

    .line 252
    .line 253
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    const/16 v1, 0x2d7

    .line 257
    .line 258
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 259
    .line 260
    .line 261
    move-result-object v1

    .line 262
    const-string v2, "\u0320"

    .line 263
    .line 264
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    const/16 v1, 0x2b2

    .line 268
    .line 269
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 270
    .line 271
    .line 272
    move-result-object v1

    .line 273
    const-string v2, "\u0321"

    .line 274
    .line 275
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    const/16 v1, 0x2cc

    .line 279
    .line 280
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 281
    .line 282
    .line 283
    move-result-object v1

    .line 284
    const-string v2, "\u0329"

    .line 285
    .line 286
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    const/16 v1, 0x2b7

    .line 290
    .line 291
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 292
    .line 293
    .line 294
    move-result-object v1

    .line 295
    const-string v2, "\u032b"

    .line 296
    .line 297
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    const/16 v1, 0x2cd

    .line 301
    .line 302
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 303
    .line 304
    .line 305
    move-result-object v1

    .line 306
    const-string v2, "\u0331"

    .line 307
    .line 308
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    const/16 v1, 0x5f

    .line 312
    .line 313
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 314
    .line 315
    .line 316
    move-result-object v1

    .line 317
    const-string v2, "\u0332"

    .line 318
    .line 319
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    const/16 v1, 0x204e

    .line 323
    .line 324
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 325
    .line 326
    .line 327
    move-result-object v1

    .line 328
    const-string v2, "\u0359"

    .line 329
    .line 330
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    sput-object v0, Lcom/tom_roush/pdfbox/text/TextPosition;->r:Ljava/util/HashMap;

    .line 334
    .line 335
    return-void
.end method

.method public constructor <init>(IFFLcom/tom_roush/pdfbox/util/Matrix;FFFFFLjava/lang/String;[ILcom/tom_roush/pdfbox/pdmodel/font/PDFont;FI)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/high16 v0, -0x40800000    # -1.0f

    .line 5
    .line 6
    iput v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 7
    .line 8
    iput-object p4, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 9
    .line 10
    iput p5, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->b:F

    .line 11
    .line 12
    iput p6, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->c:F

    .line 13
    .line 14
    iput p1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->e:I

    .line 15
    .line 16
    iput p7, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->d:F

    .line 17
    .line 18
    iput p3, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->h:F

    .line 19
    .line 20
    iput p2, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->i:F

    .line 21
    .line 22
    const/4 p4, 0x1

    .line 23
    new-array p4, p4, [F

    .line 24
    .line 25
    const/4 p5, 0x0

    .line 26
    aput p8, p4, p5

    .line 27
    .line 28
    iput-object p4, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 29
    .line 30
    iput p9, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->j:F

    .line 31
    .line 32
    iput-object p10, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 33
    .line 34
    iput-object p11, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->k:[I

    .line 35
    .line 36
    iput-object p12, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 37
    .line 38
    iput p13, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->m:F

    .line 39
    .line 40
    iput p14, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->n:I

    .line 41
    .line 42
    int-to-float p4, p1

    .line 43
    invoke-virtual {p0, p4}, Lcom/tom_roush/pdfbox/text/TextPosition;->e(F)F

    .line 44
    .line 45
    .line 46
    move-result p5

    .line 47
    iput p5, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->f:F

    .line 48
    .line 49
    if-eqz p1, :cond_1

    .line 50
    .line 51
    const/16 p5, 0xb4

    .line 52
    .line 53
    if-ne p1, p5, :cond_0

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_0
    invoke-virtual {p0, p4}, Lcom/tom_roush/pdfbox/text/TextPosition;->g(F)F

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    sub-float/2addr p2, p1

    .line 61
    iput p2, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->g:F

    .line 62
    .line 63
    return-void

    .line 64
    :cond_1
    :goto_0
    invoke-virtual {p0, p4}, Lcom/tom_roush/pdfbox/text/TextPosition;->g(F)F

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    sub-float/2addr p3, p1

    .line 69
    iput p3, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->g:F

    .line 70
    .line 71
    return-void
.end method


# virtual methods
.method public final a(Lcom/tom_roush/pdfbox/text/TextPosition;)Z
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/TextPosition;->d()F

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    float-to-double v2, v2

    .line 10
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/TextPosition;->b()F

    .line 11
    .line 12
    .line 13
    move-result v4

    .line 14
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/text/TextPosition;->c(F)F

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    float-to-double v4, v4

    .line 19
    add-double v6, v2, v4

    .line 20
    .line 21
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/text/TextPosition;->d()F

    .line 22
    .line 23
    .line 24
    move-result v8

    .line 25
    float-to-double v8, v8

    .line 26
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/text/TextPosition;->b()F

    .line 27
    .line 28
    .line 29
    move-result v10

    .line 30
    invoke-virtual {v1, v10}, Lcom/tom_roush/pdfbox/text/TextPosition;->c(F)F

    .line 31
    .line 32
    .line 33
    move-result v10

    .line 34
    float-to-double v10, v10

    .line 35
    add-double/2addr v10, v8

    .line 36
    cmpg-double v12, v10, v2

    .line 37
    .line 38
    if-lez v12, :cond_4

    .line 39
    .line 40
    cmpl-double v12, v8, v6

    .line 41
    .line 42
    if-ltz v12, :cond_0

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_0
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/text/TextPosition;->f()F

    .line 46
    .line 47
    .line 48
    move-result v12

    .line 49
    float-to-double v12, v12

    .line 50
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/text/TextPosition;->f()F

    .line 51
    .line 52
    .line 53
    move-result v14

    .line 54
    float-to-double v14, v14

    .line 55
    iget v1, v1, Lcom/tom_roush/pdfbox/text/TextPosition;->d:F

    .line 56
    .line 57
    move-wide/from16 v16, v2

    .line 58
    .line 59
    float-to-double v1, v1

    .line 60
    add-double/2addr v1, v14

    .line 61
    cmpg-double v1, v1, v12

    .line 62
    .line 63
    if-ltz v1, :cond_4

    .line 64
    .line 65
    iget v0, v0, Lcom/tom_roush/pdfbox/text/TextPosition;->d:F

    .line 66
    .line 67
    float-to-double v0, v0

    .line 68
    add-double/2addr v12, v0

    .line 69
    cmpl-double v0, v14, v12

    .line 70
    .line 71
    if-lez v0, :cond_1

    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_1
    cmpl-double v0, v8, v16

    .line 75
    .line 76
    const-wide v1, 0x3fc3333333333333L    # 0.15

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    if-lez v0, :cond_2

    .line 82
    .line 83
    cmpl-double v0, v10, v6

    .line 84
    .line 85
    if-lez v0, :cond_2

    .line 86
    .line 87
    sub-double/2addr v6, v8

    .line 88
    div-double/2addr v6, v4

    .line 89
    cmpl-double v0, v6, v1

    .line 90
    .line 91
    if-lez v0, :cond_4

    .line 92
    .line 93
    goto :goto_0

    .line 94
    :cond_2
    cmpg-double v0, v8, v16

    .line 95
    .line 96
    if-gez v0, :cond_3

    .line 97
    .line 98
    cmpg-double v0, v10, v6

    .line 99
    .line 100
    if-gez v0, :cond_3

    .line 101
    .line 102
    sub-double v10, v10, v16

    .line 103
    .line 104
    div-double/2addr v10, v4

    .line 105
    cmpl-double v0, v10, v1

    .line 106
    .line 107
    if-lez v0, :cond_4

    .line 108
    .line 109
    :cond_3
    :goto_0
    const/4 v0, 0x1

    .line 110
    return v0

    .line 111
    :cond_4
    :goto_1
    const/4 v0, 0x0

    .line 112
    return v0
.end method

.method public final b()F
    .locals 7

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    cmpg-float v0, v0, v1

    .line 5
    .line 6
    if-gez v0, :cond_4

    .line 7
    .line 8
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 11
    .line 12
    const/4 v2, 0x4

    .line 13
    aget v2, v0, v2

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    aget v3, v0, v3

    .line 17
    .line 18
    const/4 v4, 0x3

    .line 19
    aget v4, v0, v4

    .line 20
    .line 21
    const/4 v5, 0x0

    .line 22
    aget v0, v0, v5

    .line 23
    .line 24
    cmpl-float v5, v2, v1

    .line 25
    .line 26
    if-lez v5, :cond_0

    .line 27
    .line 28
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    cmpg-float v5, v5, v0

    .line 33
    .line 34
    if-gez v5, :cond_0

    .line 35
    .line 36
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 37
    .line 38
    .line 39
    move-result v5

    .line 40
    cmpg-float v5, v5, v2

    .line 41
    .line 42
    if-gez v5, :cond_0

    .line 43
    .line 44
    cmpl-float v5, v0, v1

    .line 45
    .line 46
    if-lez v5, :cond_0

    .line 47
    .line 48
    iput v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    cmpg-float v5, v2, v1

    .line 52
    .line 53
    if-gez v5, :cond_1

    .line 54
    .line 55
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    .line 56
    .line 57
    .line 58
    move-result v5

    .line 59
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 60
    .line 61
    .line 62
    move-result v6

    .line 63
    cmpg-float v5, v5, v6

    .line 64
    .line 65
    if-gez v5, :cond_1

    .line 66
    .line 67
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    cmpg-float v5, v5, v6

    .line 76
    .line 77
    if-gez v5, :cond_1

    .line 78
    .line 79
    cmpg-float v5, v0, v1

    .line 80
    .line 81
    if-gez v5, :cond_1

    .line 82
    .line 83
    const/high16 v0, 0x43340000    # 180.0f

    .line 84
    .line 85
    iput v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_1
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    .line 89
    .line 90
    .line 91
    move-result v5

    .line 92
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 93
    .line 94
    .line 95
    move-result v6

    .line 96
    cmpg-float v5, v5, v6

    .line 97
    .line 98
    if-gez v5, :cond_2

    .line 99
    .line 100
    cmpl-float v5, v3, v1

    .line 101
    .line 102
    if-lez v5, :cond_2

    .line 103
    .line 104
    cmpg-float v5, v4, v1

    .line 105
    .line 106
    if-gez v5, :cond_2

    .line 107
    .line 108
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 109
    .line 110
    .line 111
    move-result v5

    .line 112
    cmpg-float v5, v5, v3

    .line 113
    .line 114
    if-gez v5, :cond_2

    .line 115
    .line 116
    const/high16 v0, 0x42b40000    # 90.0f

    .line 117
    .line 118
    iput v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 119
    .line 120
    goto :goto_0

    .line 121
    :cond_2
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    .line 122
    .line 123
    .line 124
    move-result v2

    .line 125
    cmpg-float v2, v2, v4

    .line 126
    .line 127
    if-gez v2, :cond_3

    .line 128
    .line 129
    cmpg-float v2, v3, v1

    .line 130
    .line 131
    if-gez v2, :cond_3

    .line 132
    .line 133
    cmpl-float v2, v4, v1

    .line 134
    .line 135
    if-lez v2, :cond_3

    .line 136
    .line 137
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 138
    .line 139
    .line 140
    move-result v0

    .line 141
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    .line 142
    .line 143
    .line 144
    move-result v2

    .line 145
    cmpg-float v0, v0, v2

    .line 146
    .line 147
    if-gez v0, :cond_3

    .line 148
    .line 149
    const/high16 v0, 0x43870000    # 270.0f

    .line 150
    .line 151
    iput v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 152
    .line 153
    goto :goto_0

    .line 154
    :cond_3
    iput v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 155
    .line 156
    :cond_4
    :goto_0
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->q:F

    .line 157
    .line 158
    return p0
.end method

.method public final c(F)F
    .locals 2

    .line 1
    const/high16 v0, 0x42b40000    # 90.0f

    .line 2
    .line 3
    cmpl-float v0, p1, v0

    .line 4
    .line 5
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    const/high16 v0, 0x43870000    # 270.0f

    .line 10
    .line 11
    cmpl-float p1, p1, v0

    .line 12
    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->b:F

    .line 17
    .line 18
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/util/Matrix;->j()F

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    sub-float/2addr p0, p1

    .line 23
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    return p0

    .line 28
    :cond_1
    :goto_0
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->c:F

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/util/Matrix;->k()F

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    sub-float/2addr p0, p1

    .line 35
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    return p0
.end method

.method public final d()F
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/text/TextPosition;->b()F

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/text/TextPosition;->e(F)F

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final e(F)F
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpl-float v1, p1, v0

    .line 3
    .line 4
    iget-object v2, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->j()F

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0

    .line 13
    :cond_0
    const/high16 v1, 0x42b40000    # 90.0f

    .line 14
    .line 15
    cmpl-float v1, p1, v1

    .line 16
    .line 17
    if-nez v1, :cond_1

    .line 18
    .line 19
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->k()F

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    return p0

    .line 24
    :cond_1
    const/high16 v1, 0x43340000    # 180.0f

    .line 25
    .line 26
    cmpl-float v1, p1, v1

    .line 27
    .line 28
    if-nez v1, :cond_2

    .line 29
    .line 30
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->i:F

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->j()F

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    :goto_0
    sub-float/2addr p0, p1

    .line 37
    return p0

    .line 38
    :cond_2
    const/high16 v1, 0x43870000    # 270.0f

    .line 39
    .line 40
    cmpl-float p1, p1, v1

    .line 41
    .line 42
    if-nez p1, :cond_3

    .line 43
    .line 44
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->h:F

    .line 45
    .line 46
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->k()F

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    goto :goto_0

    .line 51
    :cond_3
    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    if-ne p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_0
    instance-of v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 6
    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    goto/16 :goto_0

    .line 10
    .line 11
    :cond_1
    check-cast p1, Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 12
    .line 13
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->b:F

    .line 14
    .line 15
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->b:F

    .line 16
    .line 17
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_2

    .line 22
    .line 23
    goto/16 :goto_0

    .line 24
    .line 25
    :cond_2
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->c:F

    .line 26
    .line 27
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->c:F

    .line 28
    .line 29
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_3

    .line 34
    .line 35
    goto/16 :goto_0

    .line 36
    .line 37
    :cond_3
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->d:F

    .line 38
    .line 39
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->d:F

    .line 40
    .line 41
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_4

    .line 46
    .line 47
    goto/16 :goto_0

    .line 48
    .line 49
    :cond_4
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->e:I

    .line 50
    .line 51
    iget v1, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->e:I

    .line 52
    .line 53
    if-eq v0, v1, :cond_5

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_5
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->f:F

    .line 57
    .line 58
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->f:F

    .line 59
    .line 60
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-eqz v0, :cond_6

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_6
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->g:F

    .line 68
    .line 69
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->g:F

    .line 70
    .line 71
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    if-eqz v0, :cond_7

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_7
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->h:F

    .line 79
    .line 80
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->h:F

    .line 81
    .line 82
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-eqz v0, :cond_8

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_8
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->i:F

    .line 90
    .line 91
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->i:F

    .line 92
    .line 93
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    if-eqz v0, :cond_9

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_9
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->j:F

    .line 101
    .line 102
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->j:F

    .line 103
    .line 104
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    if-eqz v0, :cond_a

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_a
    iget v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->m:F

    .line 112
    .line 113
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->m:F

    .line 114
    .line 115
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    if-eqz v0, :cond_b

    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_b
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->n:I

    .line 123
    .line 124
    iget v1, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->n:I

    .line 125
    .line 126
    if-eq v0, v1, :cond_c

    .line 127
    .line 128
    goto :goto_0

    .line 129
    :cond_c
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 130
    .line 131
    iget-object v1, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 132
    .line 133
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/util/Matrix;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    if-nez v0, :cond_d

    .line 138
    .line 139
    goto :goto_0

    .line 140
    :cond_d
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->k:[I

    .line 141
    .line 142
    iget-object v1, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->k:[I

    .line 143
    .line 144
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    .line 145
    .line 146
    .line 147
    move-result v0

    .line 148
    if-nez v0, :cond_e

    .line 149
    .line 150
    :goto_0
    const/4 p0, 0x0

    .line 151
    return p0

    .line 152
    :cond_e
    iget-object p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 153
    .line 154
    iget-object p1, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 155
    .line 156
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->equals(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    move-result p0

    .line 160
    return p0
.end method

.method public final f()F
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/text/TextPosition;->b()F

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    cmpl-float v1, v0, v1

    .line 7
    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    const/high16 v1, 0x43340000    # 180.0f

    .line 11
    .line 12
    cmpl-float v1, v0, v1

    .line 13
    .line 14
    if-nez v1, :cond_0

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_0
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->i:F

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/text/TextPosition;->g(F)F

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    :goto_0
    sub-float/2addr v1, p0

    .line 24
    return v1

    .line 25
    :cond_1
    :goto_1
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->h:F

    .line 26
    .line 27
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/text/TextPosition;->g(F)F

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    goto :goto_0
.end method

.method public final g(F)F
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpl-float v1, p1, v0

    .line 3
    .line 4
    iget-object v2, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->k()F

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0

    .line 13
    :cond_0
    const/high16 v1, 0x42b40000    # 90.0f

    .line 14
    .line 15
    cmpl-float v1, p1, v1

    .line 16
    .line 17
    if-nez v1, :cond_1

    .line 18
    .line 19
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->i:F

    .line 20
    .line 21
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->j()F

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    :goto_0
    sub-float/2addr p0, p1

    .line 26
    return p0

    .line 27
    :cond_1
    const/high16 v1, 0x43340000    # 180.0f

    .line 28
    .line 29
    cmpl-float v1, p1, v1

    .line 30
    .line 31
    if-nez v1, :cond_2

    .line 32
    .line 33
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->h:F

    .line 34
    .line 35
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->k()F

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    goto :goto_0

    .line 40
    :cond_2
    const/high16 p0, 0x43870000    # 270.0f

    .line 41
    .line 42
    cmpl-float p0, p1, p0

    .line 43
    .line 44
    if-nez p0, :cond_3

    .line 45
    .line 46
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->j()F

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    return p0

    .line 51
    :cond_3
    return v0
.end method

.method public final h(ILcom/tom_roush/pdfbox/text/TextPosition;)V
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    invoke-virtual {v0, v1, v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 13
    .line 14
    array-length v3, v1

    .line 15
    add-int/lit8 v3, v3, 0x1

    .line 16
    .line 17
    new-array v3, v3, [F

    .line 18
    .line 19
    invoke-static {v1, v2, v3, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 20
    .line 21
    .line 22
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {v1, p1}, Ljava/lang/String;->charAt(I)C

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 32
    .line 33
    aget v1, v1, p1

    .line 34
    .line 35
    aput v1, v3, p1

    .line 36
    .line 37
    iget-object p2, p2, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {p2, v2}, Ljava/lang/String;->codePointAt(I)I

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    sget-object v4, Lcom/tom_roush/pdfbox/text/TextPosition;->r:Ljava/util/HashMap;

    .line 48
    .line 49
    invoke-virtual {v4, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    if-eqz v2, :cond_0

    .line 54
    .line 55
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    invoke-virtual {v4, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    check-cast p2, Ljava/lang/String;

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_0
    sget-object v1, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    .line 67
    .line 68
    invoke-static {p2, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    :goto_0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    add-int/lit8 p2, p1, 0x1

    .line 80
    .line 81
    const/4 v1, 0x0

    .line 82
    aput v1, v3, p2

    .line 83
    .line 84
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 85
    .line 86
    invoke-virtual {v1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 94
    .line 95
    add-int/lit8 v2, p1, 0x2

    .line 96
    .line 97
    array-length v4, v1

    .line 98
    sub-int/2addr v4, p1

    .line 99
    add-int/lit8 v4, v4, -0x1

    .line 100
    .line 101
    invoke-static {v1, p2, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    iput-object p1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 109
    .line 110
    iput-object v3, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 111
    .line 112
    return-void
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->a:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 4
    .line 5
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([F)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    mul-int/lit8 v0, v0, 0x1f

    .line 10
    .line 11
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->b:F

    .line 12
    .line 13
    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    add-int/2addr v1, v0

    .line 18
    mul-int/lit8 v1, v1, 0x1f

    .line 19
    .line 20
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->c:F

    .line 21
    .line 22
    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    add-int/2addr v0, v1

    .line 27
    mul-int/lit8 v0, v0, 0x1f

    .line 28
    .line 29
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->d:F

    .line 30
    .line 31
    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    add-int/2addr v1, v0

    .line 36
    mul-int/lit8 v1, v1, 0x1f

    .line 37
    .line 38
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->e:I

    .line 39
    .line 40
    add-int/2addr v1, v0

    .line 41
    mul-int/lit8 v1, v1, 0x1f

    .line 42
    .line 43
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->f:F

    .line 44
    .line 45
    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    add-int/2addr v0, v1

    .line 50
    mul-int/lit8 v0, v0, 0x1f

    .line 51
    .line 52
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->g:F

    .line 53
    .line 54
    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    add-int/2addr v1, v0

    .line 59
    mul-int/lit8 v1, v1, 0x1f

    .line 60
    .line 61
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->h:F

    .line 62
    .line 63
    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    add-int/2addr v0, v1

    .line 68
    mul-int/lit8 v0, v0, 0x1f

    .line 69
    .line 70
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->i:F

    .line 71
    .line 72
    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    add-int/2addr v1, v0

    .line 77
    mul-int/lit8 v1, v1, 0x1f

    .line 78
    .line 79
    iget v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->j:F

    .line 80
    .line 81
    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    add-int/2addr v0, v1

    .line 86
    mul-int/lit8 v0, v0, 0x1f

    .line 87
    .line 88
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->k:[I

    .line 89
    .line 90
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    .line 91
    .line 92
    .line 93
    move-result v1

    .line 94
    add-int/2addr v1, v0

    .line 95
    mul-int/lit8 v1, v1, 0x1f

    .line 96
    .line 97
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 98
    .line 99
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 100
    .line 101
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    add-int/2addr v0, v1

    .line 106
    mul-int/lit8 v0, v0, 0x1f

    .line 107
    .line 108
    iget v1, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->m:F

    .line 109
    .line 110
    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    add-int/2addr v1, v0

    .line 115
    mul-int/lit8 v1, v1, 0x1f

    .line 116
    .line 117
    iget p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->n:I

    .line 118
    .line 119
    add-int/2addr v1, p0

    .line 120
    return v1
.end method

.method public final i()Z
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x1

    .line 9
    if-eq v0, v2, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const-string v0, "\u30fc"

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    invoke-static {p0}, Ljava/lang/Character;->getType(C)I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    const/4 v0, 0x6

    .line 30
    if-eq p0, v0, :cond_3

    .line 31
    .line 32
    const/16 v0, 0x1b

    .line 33
    .line 34
    if-eq p0, v0, :cond_3

    .line 35
    .line 36
    const/4 v0, 0x4

    .line 37
    if-ne p0, v0, :cond_2

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_2
    :goto_0
    return v1

    .line 41
    :cond_3
    :goto_1
    return v2
.end method

.method public final j(Lcom/tom_roush/pdfbox/text/TextPosition;)V
    .locals 12

    .line 1
    iget-object v0, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-le v0, v1, :cond_0

    .line 9
    .line 10
    goto/16 :goto_3

    .line 11
    .line 12
    :cond_0
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/text/TextPosition;->d()F

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iget-object v2, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    aget v2, v2, v3

    .line 20
    .line 21
    add-float/2addr v2, v0

    .line 22
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/text/TextPosition;->d()F

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    iget-object v5, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    move v6, v4

    .line 33
    move v4, v3

    .line 34
    :goto_0
    if-ge v3, v5, :cond_8

    .line 35
    .line 36
    if-nez v4, :cond_8

    .line 37
    .line 38
    iget-object v7, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 39
    .line 40
    array-length v8, v7

    .line 41
    if-lt v3, v8, :cond_1

    .line 42
    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    .line 44
    .line 45
    const-string v1, "diacritic "

    .line 46
    .line 47
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    iget-object p1, p1, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 51
    .line 52
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    const-string p1, " on ligature "

    .line 56
    .line 57
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    iget-object p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 61
    .line 62
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string p0, " is not supported yet and is ignored (PDFBOX-2831)"

    .line 66
    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    const-string p1, "PdfBox-Android"

    .line 75
    .line 76
    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_1
    aget v8, v7, v3

    .line 81
    .line 82
    add-float v9, v6, v8

    .line 83
    .line 84
    cmpg-float v10, v0, v6

    .line 85
    .line 86
    if-gez v10, :cond_4

    .line 87
    .line 88
    cmpg-float v11, v2, v9

    .line 89
    .line 90
    if-gtz v11, :cond_4

    .line 91
    .line 92
    if-nez v3, :cond_2

    .line 93
    .line 94
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/pdfbox/text/TextPosition;->h(ILcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 95
    .line 96
    .line 97
    goto :goto_1

    .line 98
    :cond_2
    sub-float v4, v2, v6

    .line 99
    .line 100
    div-float/2addr v4, v8

    .line 101
    sub-float v8, v6, v0

    .line 102
    .line 103
    add-int/lit8 v9, v3, -0x1

    .line 104
    .line 105
    aget v7, v7, v9

    .line 106
    .line 107
    div-float/2addr v8, v7

    .line 108
    cmpl-float v4, v4, v8

    .line 109
    .line 110
    if-ltz v4, :cond_3

    .line 111
    .line 112
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/pdfbox/text/TextPosition;->h(ILcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 113
    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_3
    invoke-virtual {p0, v9, p1}, Lcom/tom_roush/pdfbox/text/TextPosition;->h(ILcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 117
    .line 118
    .line 119
    :goto_1
    move v4, v1

    .line 120
    goto :goto_2

    .line 121
    :cond_4
    if-gez v10, :cond_5

    .line 122
    .line 123
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/pdfbox/text/TextPosition;->h(ILcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 124
    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_5
    cmpg-float v7, v2, v9

    .line 128
    .line 129
    if-gtz v7, :cond_6

    .line 130
    .line 131
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/pdfbox/text/TextPosition;->h(ILcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 132
    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_6
    add-int/lit8 v7, v5, -0x1

    .line 136
    .line 137
    if-ne v3, v7, :cond_7

    .line 138
    .line 139
    invoke-virtual {p0, v3, p1}, Lcom/tom_roush/pdfbox/text/TextPosition;->h(ILcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 140
    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_7
    :goto_2
    iget-object v7, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->o:[F

    .line 144
    .line 145
    aget v7, v7, v3

    .line 146
    .line 147
    add-float/2addr v6, v7

    .line 148
    add-int/lit8 v3, v3, 0x1

    .line 149
    .line 150
    goto :goto_0

    .line 151
    :cond_8
    :goto_3
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
