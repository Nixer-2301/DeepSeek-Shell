.class public abstract Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

.field public static final b:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

.field public static final c:Ljava/util/HashMap;

.field public static final d:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 34

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->a:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

    .line 7
    .line 8
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$2;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->b:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

    .line 14
    .line 15
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$3;

    .line 16
    .line 17
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$4;

    .line 21
    .line 22
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$5;

    .line 26
    .line 27
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 28
    .line 29
    .line 30
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$6;

    .line 31
    .line 32
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$7;

    .line 36
    .line 37
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$8;

    .line 41
    .line 42
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 43
    .line 44
    .line 45
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$9;

    .line 46
    .line 47
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 48
    .line 49
    .line 50
    new-instance v9, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$10;

    .line 51
    .line 52
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 53
    .line 54
    .line 55
    new-instance v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$11;

    .line 56
    .line 57
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 58
    .line 59
    .line 60
    new-instance v11, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$12;

    .line 61
    .line 62
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 63
    .line 64
    .line 65
    new-instance v12, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$13;

    .line 66
    .line 67
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 68
    .line 69
    .line 70
    new-instance v13, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$14;

    .line 71
    .line 72
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 73
    .line 74
    .line 75
    new-instance v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$15;

    .line 76
    .line 77
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 78
    .line 79
    .line 80
    new-instance v15, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode$16;

    .line 81
    .line 82
    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    .line 83
    .line 84
    .line 85
    move-object/from16 v16, v14

    .line 86
    .line 87
    new-instance v14, Ljava/util/HashMap;

    .line 88
    .line 89
    move-object/from16 v17, v15

    .line 90
    .line 91
    const/16 v15, 0xd

    .line 92
    .line 93
    invoke-direct {v14, v15}, Ljava/util/HashMap;-><init>(I)V

    .line 94
    .line 95
    .line 96
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->p3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 97
    .line 98
    invoke-virtual {v14, v15, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-object/from16 v18, v15

    .line 102
    .line 103
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->H0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 104
    .line 105
    invoke-virtual {v14, v15, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->k3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 109
    .line 110
    invoke-virtual {v14, v15, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-object/from16 v19, v1

    .line 114
    .line 115
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->u4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 116
    .line 117
    invoke-virtual {v14, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-object/from16 v20, v1

    .line 121
    .line 122
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->H3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 123
    .line 124
    invoke-virtual {v14, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-object/from16 v21, v1

    .line 128
    .line 129
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->S0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 130
    .line 131
    invoke-virtual {v14, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-object/from16 v22, v1

    .line 135
    .line 136
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->N2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 137
    .line 138
    invoke-virtual {v14, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-object/from16 v23, v1

    .line 142
    .line 143
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->D0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 144
    .line 145
    invoke-virtual {v14, v1, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-object/from16 v24, v1

    .line 149
    .line 150
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->C0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 151
    .line 152
    invoke-virtual {v14, v1, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-object/from16 v25, v1

    .line 156
    .line 157
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->d2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 158
    .line 159
    invoke-virtual {v14, v1, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-object/from16 v26, v1

    .line 163
    .line 164
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->C4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 165
    .line 166
    invoke-virtual {v14, v1, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-object/from16 v27, v1

    .line 170
    .line 171
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->i1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 172
    .line 173
    invoke-virtual {v14, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-object/from16 v28, v1

    .line 177
    .line 178
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->y1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 179
    .line 180
    invoke-virtual {v14, v1, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-object/from16 v29, v1

    .line 184
    .line 185
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->g2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 186
    .line 187
    invoke-virtual {v14, v1, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-object/from16 v30, v1

    .line 191
    .line 192
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->t4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 193
    .line 194
    invoke-virtual {v14, v1, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-object/from16 v31, v1

    .line 198
    .line 199
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->S2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 200
    .line 201
    move-object/from16 v32, v13

    .line 202
    .line 203
    move-object/from16 v13, v17

    .line 204
    .line 205
    invoke-virtual {v14, v1, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-object/from16 v17, v1

    .line 209
    .line 210
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->B0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 211
    .line 212
    move-object/from16 v33, v13

    .line 213
    .line 214
    move-object/from16 v13, v16

    .line 215
    .line 216
    invoke-virtual {v14, v1, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    sput-object v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->c:Ljava/util/HashMap;

    .line 220
    .line 221
    new-instance v14, Ljava/util/HashMap;

    .line 222
    .line 223
    move-object/from16 v16, v1

    .line 224
    .line 225
    const/16 v1, 0xd

    .line 226
    .line 227
    invoke-direct {v14, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 228
    .line 229
    .line 230
    move-object/from16 v1, v18

    .line 231
    .line 232
    invoke-virtual {v14, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    invoke-virtual {v14, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    .line 237
    .line 238
    move-object/from16 v0, v19

    .line 239
    .line 240
    invoke-virtual {v14, v0, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    move-object/from16 v0, v20

    .line 244
    .line 245
    invoke-virtual {v14, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-object/from16 v0, v21

    .line 249
    .line 250
    invoke-virtual {v14, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    .line 252
    .line 253
    move-object/from16 v0, v22

    .line 254
    .line 255
    invoke-virtual {v14, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-object/from16 v0, v23

    .line 259
    .line 260
    invoke-virtual {v14, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-object/from16 v0, v24

    .line 264
    .line 265
    invoke-virtual {v14, v6, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-object/from16 v0, v25

    .line 269
    .line 270
    invoke-virtual {v14, v7, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    move-object/from16 v0, v26

    .line 274
    .line 275
    invoke-virtual {v14, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-object/from16 v0, v27

    .line 279
    .line 280
    invoke-virtual {v14, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    move-object/from16 v0, v28

    .line 284
    .line 285
    invoke-virtual {v14, v10, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    move-object/from16 v0, v29

    .line 289
    .line 290
    invoke-virtual {v14, v11, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    .line 292
    .line 293
    move-object/from16 v0, v30

    .line 294
    .line 295
    invoke-virtual {v14, v12, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    .line 297
    .line 298
    move-object/from16 v1, v31

    .line 299
    .line 300
    move-object/from16 v0, v32

    .line 301
    .line 302
    invoke-virtual {v14, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-object/from16 v1, v17

    .line 306
    .line 307
    move-object/from16 v0, v33

    .line 308
    .line 309
    invoke-virtual {v14, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    .line 311
    .line 312
    move-object/from16 v0, v16

    .line 313
    .line 314
    invoke-virtual {v14, v13, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    .line 316
    .line 317
    sput-object v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->d:Ljava/util/HashMap;

    .line 318
    .line 319
    return-void
.end method
