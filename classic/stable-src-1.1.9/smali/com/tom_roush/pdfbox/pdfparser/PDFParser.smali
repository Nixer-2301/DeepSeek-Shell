.class public Lcom/tom_roush/pdfbox/pdfparser/PDFParser;
.super Lcom/tom_roush/pdfbox/pdfparser/COSParser;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final V()V
    .locals 15

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->k:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x0

    .line 6
    :try_start_0
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->C()J

    .line 7
    .line 8
    .line 9
    move-result-wide v4

    .line 10
    const-wide/16 v6, -0x1

    .line 11
    .line 12
    cmp-long v6, v4, v6

    .line 13
    .line 14
    if-lez v6, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0, v4, v5}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->M(J)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 17
    .line 18
    .line 19
    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    move v5, v3

    .line 21
    goto :goto_2

    .line 22
    :catch_0
    move-exception v4

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    move v5, v0

    .line 25
    goto :goto_1

    .line 26
    :goto_0
    if-eqz v0, :cond_1c

    .line 27
    .line 28
    move v5, v1

    .line 29
    :goto_1
    move-object v4, v2

    .line 30
    :goto_2
    if-eqz v4, :cond_1

    .line 31
    .line 32
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->m4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 33
    .line 34
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 35
    .line 36
    .line 37
    move-result-object v6

    .line 38
    if-nez v6, :cond_1

    .line 39
    .line 40
    move v5, v0

    .line 41
    :cond_1
    if-eqz v5, :cond_11

    .line 42
    .line 43
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->y()V

    .line 44
    .line 45
    .line 46
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 47
    .line 48
    if-eqz v4, :cond_f

    .line 49
    .line 50
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->u:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 51
    .line 52
    iget-object v5, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->a:Ljava/util/HashMap;

    .line 53
    .line 54
    invoke-virtual {v5}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 55
    .line 56
    .line 57
    move-result-object v5

    .line 58
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 63
    .line 64
    .line 65
    move-result v6

    .line 66
    if-eqz v6, :cond_2

    .line 67
    .line 68
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    check-cast v6, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 73
    .line 74
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 75
    .line 76
    invoke-virtual {v6}, Ljava/util/HashMap;->clear()V

    .line 77
    .line 78
    .line 79
    goto :goto_3

    .line 80
    :cond_2
    iput-object v2, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 81
    .line 82
    iput-object v2, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 83
    .line 84
    sget-object v5, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;

    .line 85
    .line 86
    const-wide/16 v6, 0x0

    .line 87
    .line 88
    invoke-virtual {v4, v6, v7, v5}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->a(JLcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;)V

    .line 89
    .line 90
    .line 91
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 92
    .line 93
    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 94
    .line 95
    .line 96
    move-result-object v5

    .line 97
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 98
    .line 99
    .line 100
    move-result-object v5

    .line 101
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 102
    .line 103
    .line 104
    move-result v8

    .line 105
    if-eqz v8, :cond_3

    .line 106
    .line 107
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v8

    .line 111
    check-cast v8, Ljava/util/Map$Entry;

    .line 112
    .line 113
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v9

    .line 117
    check-cast v9, Lcom/tom_roush/pdfbox/cos/COSObjectKey;

    .line 118
    .line 119
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v8

    .line 123
    check-cast v8, Ljava/lang/Long;

    .line 124
    .line 125
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 126
    .line 127
    .line 128
    move-result-wide v10

    .line 129
    invoke-virtual {v4, v9, v10, v11}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)V

    .line 130
    .line 131
    .line 132
    goto :goto_4

    .line 133
    :cond_3
    invoke-virtual {v4, v6, v7}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b(J)V

    .line 134
    .line 135
    .line 136
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 137
    .line 138
    if-nez v4, :cond_4

    .line 139
    .line 140
    move-object v4, v2

    .line 141
    goto :goto_5

    .line 142
    :cond_4
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 143
    .line 144
    :goto_5
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 145
    .line 146
    if-eqz v5, :cond_e

    .line 147
    .line 148
    iput-object v4, v5, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 149
    .line 150
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 151
    .line 152
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 153
    .line 154
    .line 155
    iget-wide v6, v5, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 156
    .line 157
    const-wide/16 v8, 0x6

    .line 158
    .line 159
    invoke-virtual {v5, v8, v9}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 160
    .line 161
    .line 162
    :catch_1
    :goto_6
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 163
    .line 164
    .line 165
    move-result v8

    .line 166
    if-nez v8, :cond_c

    .line 167
    .line 168
    sget-object v8, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->D:[C

    .line 169
    .line 170
    invoke-virtual {p0, v8}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->E([C)Z

    .line 171
    .line 172
    .line 173
    move-result v8

    .line 174
    if-eqz v8, :cond_b

    .line 175
    .line 176
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 177
    .line 178
    .line 179
    iget-wide v8, v5, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 180
    .line 181
    const-wide/16 v10, 0x7

    .line 182
    .line 183
    add-long/2addr v8, v10

    .line 184
    invoke-virtual {v5, v8, v9}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 185
    .line 186
    .line 187
    :try_start_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 188
    .line 189
    .line 190
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 191
    .line 192
    .line 193
    move-result-object v8

    .line 194
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->m4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 195
    .line 196
    invoke-virtual {v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 197
    .line 198
    .line 199
    move-result-object v10

    .line 200
    instance-of v11, v10, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 201
    .line 202
    if-eqz v11, :cond_5

    .line 203
    .line 204
    check-cast v10, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 205
    .line 206
    goto :goto_7

    .line 207
    :cond_5
    move-object v10, v2

    .line 208
    :goto_7
    if-eqz v10, :cond_6

    .line 209
    .line 210
    invoke-virtual {p0, v10}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->R(Lcom/tom_roush/pdfbox/cos/COSObject;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 211
    .line 212
    .line 213
    move-result-object v11

    .line 214
    if-eqz v11, :cond_6

    .line 215
    .line 216
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSName;->n0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 217
    .line 218
    sget-object v13, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 219
    .line 220
    invoke-virtual {v11, v13}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 221
    .line 222
    .line 223
    move-result-object v11

    .line 224
    invoke-virtual {v12, v11}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    move-result v11

    .line 228
    if-eqz v11, :cond_6

    .line 229
    .line 230
    move v11, v1

    .line 231
    goto :goto_8

    .line 232
    :cond_6
    move v11, v3

    .line 233
    :goto_8
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSName;->u2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 234
    .line 235
    invoke-virtual {v8, v12}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 236
    .line 237
    .line 238
    move-result-object v13

    .line 239
    instance-of v14, v13, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 240
    .line 241
    if-eqz v14, :cond_7

    .line 242
    .line 243
    check-cast v13, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 244
    .line 245
    goto :goto_9

    .line 246
    :cond_7
    move-object v13, v2

    .line 247
    :goto_9
    if-eqz v13, :cond_8

    .line 248
    .line 249
    invoke-virtual {p0, v13}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->R(Lcom/tom_roush/pdfbox/cos/COSObject;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 250
    .line 251
    .line 252
    move-result-object v14

    .line 253
    if-eqz v14, :cond_8

    .line 254
    .line 255
    invoke-static {v14}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->D(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Z

    .line 256
    .line 257
    .line 258
    move-result v14

    .line 259
    if-eqz v14, :cond_8

    .line 260
    .line 261
    move v14, v1

    .line 262
    goto :goto_a

    .line 263
    :cond_8
    move v14, v3

    .line 264
    :goto_a
    if-eqz v11, :cond_b

    .line 265
    .line 266
    if-eqz v14, :cond_b

    .line 267
    .line 268
    invoke-virtual {v4, v9, v10}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v4, v12, v13}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 272
    .line 273
    .line 274
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->w1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 275
    .line 276
    iget-object v10, v8, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 277
    .line 278
    invoke-interface {v10, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    move-result v10

    .line 282
    if-eqz v10, :cond_a

    .line 283
    .line 284
    invoke-virtual {v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 285
    .line 286
    .line 287
    move-result-object v10

    .line 288
    instance-of v11, v10, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 289
    .line 290
    if-eqz v11, :cond_9

    .line 291
    .line 292
    check-cast v10, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 293
    .line 294
    goto :goto_b

    .line 295
    :cond_9
    move-object v10, v2

    .line 296
    :goto_b
    if-eqz v10, :cond_a

    .line 297
    .line 298
    invoke-virtual {p0, v10}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->R(Lcom/tom_roush/pdfbox/cos/COSObject;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 299
    .line 300
    .line 301
    move-result-object v11

    .line 302
    if-eqz v11, :cond_a

    .line 303
    .line 304
    invoke-virtual {v4, v9, v10}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 305
    .line 306
    .line 307
    :cond_a
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->k2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 308
    .line 309
    iget-object v10, v8, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 310
    .line 311
    invoke-interface {v10, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 312
    .line 313
    .line 314
    move-result v10

    .line 315
    if-eqz v10, :cond_d

    .line 316
    .line 317
    invoke-virtual {v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 318
    .line 319
    .line 320
    move-result-object v8

    .line 321
    instance-of v10, v8, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 322
    .line 323
    if-eqz v10, :cond_d

    .line 324
    .line 325
    invoke-virtual {v4, v9, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 326
    .line 327
    .line 328
    goto :goto_c

    .line 329
    :cond_b
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 330
    .line 331
    .line 332
    goto/16 :goto_6

    .line 333
    .line 334
    :cond_c
    invoke-virtual {v5, v6, v7}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 335
    .line 336
    .line 337
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->T(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Z

    .line 338
    .line 339
    .line 340
    move-result v5

    .line 341
    if-nez v5, :cond_d

    .line 342
    .line 343
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->x()V

    .line 344
    .line 345
    .line 346
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->T(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Z

    .line 347
    .line 348
    .line 349
    move v5, v1

    .line 350
    goto :goto_d

    .line 351
    :cond_d
    :goto_c
    move v5, v3

    .line 352
    :goto_d
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->O()V

    .line 353
    .line 354
    .line 355
    if-nez v5, :cond_10

    .line 356
    .line 357
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->x()V

    .line 358
    .line 359
    .line 360
    goto :goto_e

    .line 361
    :cond_e
    const-string p0, "You must parse the document first before calling getDocument()"

    .line 362
    .line 363
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    return-void

    .line 367
    :cond_f
    move-object v4, v2

    .line 368
    :cond_10
    :goto_e
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->m:Z

    .line 369
    .line 370
    goto :goto_f

    .line 371
    :cond_11
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->O()V

    .line 372
    .line 373
    .line 374
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->n:Ljava/util/HashMap;

    .line 375
    .line 376
    if-eqz v5, :cond_12

    .line 377
    .line 378
    invoke-virtual {v5}, Ljava/util/HashMap;->isEmpty()Z

    .line 379
    .line 380
    .line 381
    move-result v5

    .line 382
    if-nez v5, :cond_12

    .line 383
    .line 384
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->x()V

    .line 385
    .line 386
    .line 387
    :cond_12
    :goto_f
    iget-object v5, v4, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 388
    .line 389
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 390
    .line 391
    .line 392
    move-result-object v5

    .line 393
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 394
    .line 395
    .line 396
    move-result-object v5

    .line 397
    :cond_13
    :goto_10
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 398
    .line 399
    .line 400
    move-result v6

    .line 401
    if-eqz v6, :cond_14

    .line 402
    .line 403
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    move-result-object v6

    .line 407
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 408
    .line 409
    instance-of v7, v6, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 410
    .line 411
    if-eqz v7, :cond_13

    .line 412
    .line 413
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 414
    .line 415
    iget-wide v7, v6, Lcom/tom_roush/pdfbox/cos/COSObject;->j:J

    .line 416
    .line 417
    iget v6, v6, Lcom/tom_roush/pdfbox/cos/COSObject;->k:I

    .line 418
    .line 419
    invoke-virtual {p0, v6, v7, v8, v3}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->K(IJZ)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 420
    .line 421
    .line 422
    goto :goto_10

    .line 423
    :cond_14
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->m4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 424
    .line 425
    invoke-virtual {v4, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 426
    .line 427
    .line 428
    move-result-object v3

    .line 429
    instance-of v5, v3, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 430
    .line 431
    if-eqz v5, :cond_15

    .line 432
    .line 433
    move-object v2, v3

    .line 434
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 435
    .line 436
    :cond_15
    if-eqz v2, :cond_1b

    .line 437
    .line 438
    iget-object v2, v2, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 439
    .line 440
    instance-of v3, v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 441
    .line 442
    if-eqz v3, :cond_1a

    .line 443
    .line 444
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 445
    .line 446
    if-eqz v0, :cond_16

    .line 447
    .line 448
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 449
    .line 450
    iget-object v3, v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 451
    .line 452
    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 453
    .line 454
    .line 455
    move-result v3

    .line 456
    if-nez v3, :cond_16

    .line 457
    .line 458
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->n0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 459
    .line 460
    invoke-virtual {v2, v0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 461
    .line 462
    .line 463
    :cond_16
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->H(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 464
    .line 465
    .line 466
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->u2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 467
    .line 468
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    instance-of v3, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 473
    .line 474
    if-eqz v3, :cond_17

    .line 475
    .line 476
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 477
    .line 478
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->H(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 479
    .line 480
    .line 481
    :cond_17
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->m:Z

    .line 482
    .line 483
    if-eqz v0, :cond_18

    .line 484
    .line 485
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->K3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 486
    .line 487
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 488
    .line 489
    .line 490
    move-result-object v0

    .line 491
    instance-of v3, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 492
    .line 493
    if-eqz v3, :cond_18

    .line 494
    .line 495
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 496
    .line 497
    new-instance v3, Ljava/util/HashSet;

    .line 498
    .line 499
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 500
    .line 501
    .line 502
    invoke-static {v0, v3}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->z(Lcom/tom_roush/pdfbox/cos/COSDictionary;Ljava/util/HashSet;)I

    .line 503
    .line 504
    .line 505
    :cond_18
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->K3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 506
    .line 507
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 508
    .line 509
    .line 510
    move-result-object v0

    .line 511
    instance-of v0, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 512
    .line 513
    if-eqz v0, :cond_19

    .line 514
    .line 515
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 516
    .line 517
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 518
    .line 519
    .line 520
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->l:Z

    .line 521
    .line 522
    return-void

    .line 523
    :cond_19
    const-string p0, "Page tree root must be a dictionary"

    .line 524
    .line 525
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 526
    .line 527
    .line 528
    return-void

    .line 529
    :cond_1a
    const-string p0, "Expected root dictionary, but got this: "

    .line 530
    .line 531
    invoke-static {v2, p0}, Llq;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 532
    .line 533
    .line 534
    return-void

    .line 535
    :cond_1b
    const-string p0, "Missing root object specification in trailer."

    .line 536
    .line 537
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 538
    .line 539
    .line 540
    return-void

    .line 541
    :cond_1c
    throw v4
.end method
