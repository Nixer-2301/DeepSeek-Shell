.class public Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/fontbox/ttf/CmapLookup;


# instance fields
.field public final a:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

.field public final b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;

.field public final c:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/ttf/CmapSubtable;Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->a:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->c:Ljava/util/List;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(I)I
    .locals 14

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->a:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sget-object v1, Lcom/tom_roush/fontbox/ttf/OpenTypeScript;->a:Ljava/util/HashMap;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    const-string v2, "Invalid codepoint: "

    .line 11
    .line 12
    if-ltz p1, :cond_1b

    .line 13
    .line 14
    const v3, 0x10ffff

    .line 15
    .line 16
    .line 17
    if-gt p1, v3, :cond_1b

    .line 18
    .line 19
    if-ltz p1, :cond_1a

    .line 20
    .line 21
    if-gt p1, v3, :cond_1a

    .line 22
    .line 23
    invoke-static {p1}, Ljava/lang/Character;->getType(I)I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-nez v2, :cond_0

    .line 28
    .line 29
    const-string p1, "Unknown"

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    sget-object v2, Lcom/tom_roush/fontbox/ttf/OpenTypeScript;->b:[I

    .line 33
    .line 34
    invoke-static {v2, p1}, Ljava/util/Arrays;->binarySearch([II)I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    if-gez p1, :cond_1

    .line 39
    .line 40
    neg-int p1, p1

    .line 41
    add-int/lit8 p1, p1, -0x2

    .line 42
    .line 43
    :cond_1
    sget-object v2, Lcom/tom_roush/fontbox/ttf/OpenTypeScript;->c:[Ljava/lang/String;

    .line 44
    .line 45
    aget-object p1, v2, p1

    .line 46
    .line 47
    :goto_0
    sget-object v2, Lcom/tom_roush/fontbox/ttf/OpenTypeScript;->a:Ljava/util/HashMap;

    .line 48
    .line 49
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    check-cast p1, [Ljava/lang/String;

    .line 54
    .line 55
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;

    .line 56
    .line 57
    iget-object v3, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->i:Ljava/util/HashMap;

    .line 58
    .line 59
    const/4 v4, -0x1

    .line 60
    if-ne v0, v4, :cond_2

    .line 61
    .line 62
    return v4

    .line 63
    :cond_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v4

    .line 71
    check-cast v4, Ljava/lang/Integer;

    .line 72
    .line 73
    if-eqz v4, :cond_3

    .line 74
    .line 75
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    return p0

    .line 80
    :cond_3
    array-length v4, p1

    .line 81
    const/4 v5, 0x1

    .line 82
    if-ne v4, v5, :cond_6

    .line 83
    .line 84
    aget-object v4, p1, v1

    .line 85
    .line 86
    const-string v6, "Inherited"

    .line 87
    .line 88
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v6

    .line 92
    if-nez v6, :cond_4

    .line 93
    .line 94
    const-string v6, "DFLT"

    .line 95
    .line 96
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result v6

    .line 100
    if-eqz v6, :cond_6

    .line 101
    .line 102
    iget-object v6, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->f:Ljava/util/LinkedHashMap;

    .line 103
    .line 104
    invoke-virtual {v6, v4}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result v4

    .line 108
    if-nez v4, :cond_6

    .line 109
    .line 110
    :cond_4
    iget-object p1, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->k:Ljava/lang/String;

    .line 111
    .line 112
    if-nez p1, :cond_5

    .line 113
    .line 114
    iget-object p1, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->f:Ljava/util/LinkedHashMap;

    .line 115
    .line 116
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    check-cast p1, Ljava/lang/String;

    .line 129
    .line 130
    iput-object p1, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->k:Ljava/lang/String;

    .line 131
    .line 132
    :cond_5
    iget-object p1, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->k:Ljava/lang/String;

    .line 133
    .line 134
    goto :goto_2

    .line 135
    :cond_6
    array-length v4, p1

    .line 136
    move v6, v1

    .line 137
    :goto_1
    if-ge v6, v4, :cond_8

    .line 138
    .line 139
    aget-object v7, p1, v6

    .line 140
    .line 141
    iget-object v8, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->f:Ljava/util/LinkedHashMap;

    .line 142
    .line 143
    invoke-virtual {v8, v7}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result v8

    .line 147
    if-eqz v8, :cond_7

    .line 148
    .line 149
    iput-object v7, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->k:Ljava/lang/String;

    .line 150
    .line 151
    move-object p1, v7

    .line 152
    goto :goto_2

    .line 153
    :cond_7
    add-int/lit8 v6, v6, 0x1

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_8
    aget-object p1, p1, v1

    .line 157
    .line 158
    :goto_2
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 159
    .line 160
    iget-object v6, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->f:Ljava/util/LinkedHashMap;

    .line 161
    .line 162
    invoke-virtual {v6, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    check-cast p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;

    .line 167
    .line 168
    if-eqz p1, :cond_a

    .line 169
    .line 170
    iget-object v6, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;->a:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 171
    .line 172
    if-nez v6, :cond_9

    .line 173
    .line 174
    iget-object p1, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;->b:Ljava/util/LinkedHashMap;

    .line 175
    .line 176
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    goto :goto_3

    .line 181
    :cond_9
    new-instance v6, Ljava/util/ArrayList;

    .line 182
    .line 183
    iget-object v7, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;->b:Ljava/util/LinkedHashMap;

    .line 184
    .line 185
    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 186
    .line 187
    .line 188
    move-result-object v7

    .line 189
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 190
    .line 191
    .line 192
    iget-object p1, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$ScriptTable;->a:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 193
    .line 194
    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move-object p1, v6

    .line 198
    goto :goto_3

    .line 199
    :cond_a
    move-object p1, v4

    .line 200
    :goto_3
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 201
    .line 202
    .line 203
    move-result v6

    .line 204
    if-eqz v6, :cond_b

    .line 205
    .line 206
    goto/16 :goto_6

    .line 207
    .line 208
    :cond_b
    new-instance v4, Ljava/util/ArrayList;

    .line 209
    .line 210
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 211
    .line 212
    .line 213
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 214
    .line 215
    .line 216
    move-result-object p1

    .line 217
    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 218
    .line 219
    .line 220
    move-result v6

    .line 221
    iget-object v7, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->c:Ljava/util/List;

    .line 222
    .line 223
    if-eqz v6, :cond_10

    .line 224
    .line 225
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 226
    .line 227
    .line 228
    move-result-object v6

    .line 229
    check-cast v6, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;

    .line 230
    .line 231
    iget v8, v6, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;->a:I

    .line 232
    .line 233
    const v9, 0xffff

    .line 234
    .line 235
    .line 236
    if-eq v8, v9, :cond_d

    .line 237
    .line 238
    iget-object v9, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->g:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 239
    .line 240
    array-length v10, v9

    .line 241
    if-ge v8, v10, :cond_d

    .line 242
    .line 243
    aget-object v8, v9, v8

    .line 244
    .line 245
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    :cond_d
    iget-object v6, v6, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;->b:[I

    .line 249
    .line 250
    array-length v8, v6

    .line 251
    move v9, v1

    .line 252
    :goto_4
    if-ge v9, v8, :cond_c

    .line 253
    .line 254
    aget v10, v6, v9

    .line 255
    .line 256
    iget-object v11, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->g:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 257
    .line 258
    array-length v12, v11

    .line 259
    if-ge v10, v12, :cond_f

    .line 260
    .line 261
    if-eqz v7, :cond_e

    .line 262
    .line 263
    aget-object v11, v11, v10

    .line 264
    .line 265
    iget-object v11, v11, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 266
    .line 267
    invoke-interface {v7, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 268
    .line 269
    .line 270
    move-result v11

    .line 271
    if-eqz v11, :cond_f

    .line 272
    .line 273
    :cond_e
    iget-object v11, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->g:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 274
    .line 275
    aget-object v10, v11, v10

    .line 276
    .line 277
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    :cond_f
    add-int/lit8 v9, v9, 0x1

    .line 281
    .line 282
    goto :goto_4

    .line 283
    :cond_10
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 284
    .line 285
    .line 286
    move-result p0

    .line 287
    move p1, v1

    .line 288
    :cond_11
    if-ge p1, p0, :cond_13

    .line 289
    .line 290
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 291
    .line 292
    .line 293
    move-result-object v6

    .line 294
    add-int/lit8 p1, p1, 0x1

    .line 295
    .line 296
    check-cast v6, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 297
    .line 298
    iget-object v6, v6, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 299
    .line 300
    const-string v8, "vrt2"

    .line 301
    .line 302
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 303
    .line 304
    .line 305
    move-result v6

    .line 306
    if-eqz v6, :cond_11

    .line 307
    .line 308
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 309
    .line 310
    .line 311
    move-result-object p0

    .line 312
    :cond_12
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 313
    .line 314
    .line 315
    move-result p1

    .line 316
    if-eqz p1, :cond_13

    .line 317
    .line 318
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 319
    .line 320
    .line 321
    move-result-object p1

    .line 322
    check-cast p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 323
    .line 324
    iget-object p1, p1, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 325
    .line 326
    const-string v6, "vert"

    .line 327
    .line 328
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 329
    .line 330
    .line 331
    move-result p1

    .line 332
    if-eqz p1, :cond_12

    .line 333
    .line 334
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    .line 335
    .line 336
    .line 337
    goto :goto_5

    .line 338
    :cond_13
    if-eqz v7, :cond_14

    .line 339
    .line 340
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 341
    .line 342
    .line 343
    move-result p0

    .line 344
    if-le p0, v5, :cond_14

    .line 345
    .line 346
    new-instance p0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$1;

    .line 347
    .line 348
    invoke-direct {p0, v7}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$1;-><init>(Ljava/util/List;)V

    .line 349
    .line 350
    .line 351
    invoke-static {v4, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 352
    .line 353
    .line 354
    :cond_14
    :goto_6
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 355
    .line 356
    .line 357
    move-result-object p0

    .line 358
    move p1, v0

    .line 359
    :cond_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 360
    .line 361
    .line 362
    move-result v4

    .line 363
    if-eqz v4, :cond_19

    .line 364
    .line 365
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 366
    .line 367
    .line 368
    move-result-object v4

    .line 369
    check-cast v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;

    .line 370
    .line 371
    iget-object v6, v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureTable;

    .line 372
    .line 373
    iget-object v6, v6, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureTable;->a:[I

    .line 374
    .line 375
    array-length v7, v6

    .line 376
    move v8, v1

    .line 377
    :goto_7
    if-ge v8, v7, :cond_15

    .line 378
    .line 379
    aget v9, v6, v8

    .line 380
    .line 381
    iget-object v10, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->h:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;

    .line 382
    .line 383
    aget-object v9, v10, v9

    .line 384
    .line 385
    iget v10, v9, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->a:I

    .line 386
    .line 387
    if-eq v10, v5, :cond_16

    .line 388
    .line 389
    new-instance v10, Ljava/lang/StringBuilder;

    .line 390
    .line 391
    const-string v11, "Skipping GSUB feature \'"

    .line 392
    .line 393
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 394
    .line 395
    .line 396
    iget-object v11, v4, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$FeatureRecord;->a:Ljava/lang/String;

    .line 397
    .line 398
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    const-string v11, "\' because it requires unsupported lookup table type "

    .line 402
    .line 403
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    .line 405
    .line 406
    iget v9, v9, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->a:I

    .line 407
    .line 408
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 409
    .line 410
    .line 411
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 412
    .line 413
    .line 414
    move-result-object v9

    .line 415
    const-string v10, "PdfBox-Android"

    .line 416
    .line 417
    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    .line 419
    .line 420
    goto :goto_9

    .line 421
    :cond_16
    iget-object v9, v9, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupTable;->d:[Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;

    .line 422
    .line 423
    array-length v10, v9

    .line 424
    move v11, v1

    .line 425
    :goto_8
    if-ge v11, v10, :cond_18

    .line 426
    .line 427
    aget-object v12, v9, v11

    .line 428
    .line 429
    iget-object v13, v12, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;

    .line 430
    .line 431
    invoke-virtual {v13, p1}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$CoverageTable;->a(I)I

    .line 432
    .line 433
    .line 434
    move-result v13

    .line 435
    if-ltz v13, :cond_17

    .line 436
    .line 437
    invoke-virtual {v12, p1, v13}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LookupSubTable;->a(II)I

    .line 438
    .line 439
    .line 440
    move-result p1

    .line 441
    goto :goto_9

    .line 442
    :cond_17
    add-int/lit8 v11, v11, 0x1

    .line 443
    .line 444
    goto :goto_8

    .line 445
    :cond_18
    :goto_9
    add-int/lit8 v8, v8, 0x1

    .line 446
    .line 447
    goto :goto_7

    .line 448
    :cond_19
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 449
    .line 450
    .line 451
    move-result-object p0

    .line 452
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 453
    .line 454
    .line 455
    move-result-object v1

    .line 456
    invoke-virtual {v3, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    .line 458
    .line 459
    iget-object p0, v2, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->j:Ljava/util/HashMap;

    .line 460
    .line 461
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 462
    .line 463
    .line 464
    move-result-object v1

    .line 465
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 466
    .line 467
    .line 468
    move-result-object v0

    .line 469
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    .line 471
    .line 472
    return p1

    .line 473
    :cond_1a
    invoke-static {p1, v2}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 474
    .line 475
    .line 476
    move-result-object p0

    .line 477
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 478
    .line 479
    .line 480
    return v1

    .line 481
    :cond_1b
    invoke-static {p1, v2}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 482
    .line 483
    .line 484
    move-result-object p0

    .line 485
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 486
    .line 487
    .line 488
    return v1
.end method

.method public final b(I)Ljava/util/ArrayList;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;->j:Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Ljava/lang/Integer;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "Trying to un-substitute a never-before-seen gid: "

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    const-string v1, "PdfBox-Android"

    .line 32
    .line 33
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    :goto_0
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;->a:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 42
    .line 43
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->b(I)Ljava/util/ArrayList;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method
