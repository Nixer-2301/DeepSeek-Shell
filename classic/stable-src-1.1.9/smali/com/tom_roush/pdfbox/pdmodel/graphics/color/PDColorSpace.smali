.class public abstract Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;


# direct methods
.method public static a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;
    .locals 8

    .line 1
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_2

    .line 5
    .line 6
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    iget-object p2, p1, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j:Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;

    .line 11
    .line 12
    if-eqz p2, :cond_0

    .line 13
    .line 14
    check-cast p2, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 15
    .line 16
    invoke-virtual {p2, p0}, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->a(Lcom/tom_roush/pdfbox/cos/COSObject;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    if-eqz p2, :cond_0

    .line 21
    .line 22
    return-object p2

    .line 23
    :cond_0
    iget-object p2, p0, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 24
    .line 25
    invoke-static {p2, p1, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    if-eqz p1, :cond_1

    .line 30
    .line 31
    iget-object p1, p1, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j:Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;

    .line 32
    .line 33
    if-eqz p1, :cond_1

    .line 34
    .line 35
    if-eqz p2, :cond_1

    .line 36
    .line 37
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 38
    .line 39
    iget-object p1, p1, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->b:Ljava/util/HashMap;

    .line 40
    .line 41
    new-instance v0, Ljava/lang/ref/SoftReference;

    .line 42
    .line 43
    invoke-direct {v0, p2}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    :cond_1
    return-object p2

    .line 50
    :cond_2
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 51
    .line 52
    const/4 v2, 0x0

    .line 53
    const-string v3, ". Will try DeviceRGB instead"

    .line 54
    .line 55
    const-string v4, "Unsupported color space kind: "

    .line 56
    .line 57
    const-string v5, "PdfBox-Android"

    .line 58
    .line 59
    if-eqz v0, :cond_d

    .line 60
    .line 61
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 62
    .line 63
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 64
    .line 65
    if-eqz p1, :cond_6

    .line 66
    .line 67
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->e1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 68
    .line 69
    invoke-virtual {p0, v6}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v6

    .line 73
    if-eqz v6, :cond_3

    .line 74
    .line 75
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->X0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 76
    .line 77
    invoke-virtual {p1, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->l(Lcom/tom_roush/pdfbox/cos/COSName;)Z

    .line 78
    .line 79
    .line 80
    move-result v7

    .line 81
    if-eqz v7, :cond_3

    .line 82
    .line 83
    :goto_0
    move-object v2, v6

    .line 84
    goto :goto_1

    .line 85
    :cond_3
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->h1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 86
    .line 87
    invoke-virtual {p0, v6}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v6

    .line 91
    if-eqz v6, :cond_4

    .line 92
    .line 93
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->a1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 94
    .line 95
    invoke-virtual {p1, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->l(Lcom/tom_roush/pdfbox/cos/COSName;)Z

    .line 96
    .line 97
    .line 98
    move-result v7

    .line 99
    if-eqz v7, :cond_4

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_4
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->f1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 103
    .line 104
    invoke-virtual {p0, v6}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result v6

    .line 108
    if-eqz v6, :cond_5

    .line 109
    .line 110
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->Z0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 111
    .line 112
    invoke-virtual {p1, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->l(Lcom/tom_roush/pdfbox/cos/COSName;)Z

    .line 113
    .line 114
    .line 115
    move-result v7

    .line 116
    if-eqz v7, :cond_5

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_5
    :goto_1
    invoke-virtual {p1, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->l(Lcom/tom_roush/pdfbox/cos/COSName;)Z

    .line 120
    .line 121
    .line 122
    move-result v6

    .line 123
    if-eqz v6, :cond_6

    .line 124
    .line 125
    if-nez p2, :cond_6

    .line 126
    .line 127
    const/4 p0, 0x1

    .line 128
    invoke-virtual {p1, v2, p0}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->e(Lcom/tom_roush/pdfbox/cos/COSName;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    return-object p0

    .line 133
    :cond_6
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->e1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 134
    .line 135
    if-ne p0, p2, :cond_7

    .line 136
    .line 137
    new-instance p1, Ljava/lang/StringBuilder;

    .line 138
    .line 139
    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    .line 154
    .line 155
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 156
    .line 157
    return-object p0

    .line 158
    :cond_7
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->h1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 159
    .line 160
    if-ne p0, p2, :cond_8

    .line 161
    .line 162
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 163
    .line 164
    return-object p0

    .line 165
    :cond_8
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->f1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 166
    .line 167
    if-ne p0, p2, :cond_9

    .line 168
    .line 169
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 170
    .line 171
    return-object p0

    .line 172
    :cond_9
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->R3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 173
    .line 174
    if-ne p0, p2, :cond_a

    .line 175
    .line 176
    new-instance p1, Ljava/lang/StringBuilder;

    .line 177
    .line 178
    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    .line 186
    .line 187
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object p0

    .line 191
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    .line 193
    .line 194
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 195
    .line 196
    return-object p0

    .line 197
    :cond_a
    if-eqz p1, :cond_c

    .line 198
    .line 199
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->l(Lcom/tom_roush/pdfbox/cos/COSName;)Z

    .line 200
    .line 201
    .line 202
    move-result p2

    .line 203
    if-eqz p2, :cond_b

    .line 204
    .line 205
    invoke-virtual {p1, p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->e(Lcom/tom_roush/pdfbox/cos/COSName;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 206
    .line 207
    .line 208
    move-result-object p0

    .line 209
    return-object p0

    .line 210
    :cond_b
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/MissingResourceException;

    .line 211
    .line 212
    const-string p1, "Missing color space: "

    .line 213
    .line 214
    invoke-static {p1, v0}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object p1

    .line 218
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 219
    .line 220
    .line 221
    throw p0

    .line 222
    :cond_c
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/MissingResourceException;

    .line 223
    .line 224
    const-string p1, "Unknown color space: "

    .line 225
    .line 226
    invoke-static {p1, v0}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    throw p0

    .line 234
    :cond_d
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 235
    .line 236
    if-eqz v0, :cond_1a

    .line 237
    .line 238
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 239
    .line 240
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 241
    .line 242
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 243
    .line 244
    .line 245
    move-result v0

    .line 246
    if-eqz v0, :cond_19

    .line 247
    .line 248
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 249
    .line 250
    .line 251
    move-result-object v0

    .line 252
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 253
    .line 254
    if-eqz v1, :cond_18

    .line 255
    .line 256
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 257
    .line 258
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->j0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 259
    .line 260
    if-ne v0, v1, :cond_e

    .line 261
    .line 262
    new-instance p0, Ljava/lang/StringBuilder;

    .line 263
    .line 264
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    .line 272
    .line 273
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object p0

    .line 277
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    .line 279
    .line 280
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 281
    .line 282
    return-object p0

    .line 283
    :cond_e
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->k0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 284
    .line 285
    if-ne v0, v1, :cond_f

    .line 286
    .line 287
    new-instance p0, Ljava/lang/StringBuilder;

    .line 288
    .line 289
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 290
    .line 291
    .line 292
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 293
    .line 294
    .line 295
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    .line 297
    .line 298
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object p0

    .line 302
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    .line 304
    .line 305
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 306
    .line 307
    return-object p0

    .line 308
    :cond_f
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->g1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 309
    .line 310
    if-ne v0, v1, :cond_10

    .line 311
    .line 312
    new-instance p0, Ljava/lang/StringBuilder;

    .line 313
    .line 314
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 315
    .line 316
    .line 317
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 318
    .line 319
    .line 320
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    .line 322
    .line 323
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object p0

    .line 327
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    .line 329
    .line 330
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 331
    .line 332
    return-object p0

    .line 333
    :cond_10
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->t2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 334
    .line 335
    if-ne v0, v1, :cond_11

    .line 336
    .line 337
    new-instance p0, Ljava/lang/StringBuilder;

    .line 338
    .line 339
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 340
    .line 341
    .line 342
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 343
    .line 344
    .line 345
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    .line 347
    .line 348
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 349
    .line 350
    .line 351
    move-result-object p0

    .line 352
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    .line 354
    .line 355
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 356
    .line 357
    return-object p0

    .line 358
    :cond_11
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->v4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 359
    .line 360
    if-ne v0, v1, :cond_12

    .line 361
    .line 362
    new-instance p0, Ljava/lang/StringBuilder;

    .line 363
    .line 364
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 365
    .line 366
    .line 367
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 368
    .line 369
    .line 370
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    .line 372
    .line 373
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object p0

    .line 377
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    .line 379
    .line 380
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 381
    .line 382
    return-object p0

    .line 383
    :cond_12
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->j2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 384
    .line 385
    if-ne v0, v1, :cond_13

    .line 386
    .line 387
    new-instance p0, Ljava/lang/StringBuilder;

    .line 388
    .line 389
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 390
    .line 391
    .line 392
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 393
    .line 394
    .line 395
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 396
    .line 397
    .line 398
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 399
    .line 400
    .line 401
    move-result-object p0

    .line 402
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    .line 404
    .line 405
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 406
    .line 407
    return-object p0

    .line 408
    :cond_13
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->F2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 409
    .line 410
    if-ne v0, v1, :cond_14

    .line 411
    .line 412
    new-instance p0, Ljava/lang/StringBuilder;

    .line 413
    .line 414
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 415
    .line 416
    .line 417
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 418
    .line 419
    .line 420
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 421
    .line 422
    .line 423
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 424
    .line 425
    .line 426
    move-result-object p0

    .line 427
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    .line 429
    .line 430
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 431
    .line 432
    return-object p0

    .line 433
    :cond_14
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->R3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 434
    .line 435
    if-ne v0, v1, :cond_15

    .line 436
    .line 437
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 438
    .line 439
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 440
    .line 441
    .line 442
    new-instance p0, Ljava/lang/StringBuilder;

    .line 443
    .line 444
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 445
    .line 446
    .line 447
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 448
    .line 449
    .line 450
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    .line 452
    .line 453
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 454
    .line 455
    .line 456
    move-result-object p0

    .line 457
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    .line 459
    .line 460
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 461
    .line 462
    return-object p0

    .line 463
    :cond_15
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->e1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 464
    .line 465
    if-eq v0, p0, :cond_17

    .line 466
    .line 467
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->h1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 468
    .line 469
    if-eq v0, p0, :cond_17

    .line 470
    .line 471
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->f1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 472
    .line 473
    if-ne v0, p0, :cond_16

    .line 474
    .line 475
    goto :goto_2

    .line 476
    :cond_16
    const-string p0, "Invalid color space kind: "

    .line 477
    .line 478
    invoke-static {v0, p0}, Llq;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 479
    .line 480
    .line 481
    return-object v2

    .line 482
    :cond_17
    :goto_2
    invoke-static {v0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 483
    .line 484
    .line 485
    move-result-object p0

    .line 486
    return-object p0

    .line 487
    :cond_18
    const-string p0, "First element in colorspace array must be a name"

    .line 488
    .line 489
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 490
    .line 491
    .line 492
    return-object v2

    .line 493
    :cond_19
    const-string p0, "Colorspace array is empty"

    .line 494
    .line 495
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 496
    .line 497
    .line 498
    return-object v2

    .line 499
    :cond_1a
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 500
    .line 501
    if-eqz v0, :cond_1c

    .line 502
    .line 503
    move-object v0, p0

    .line 504
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 505
    .line 506
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 507
    .line 508
    iget-object v3, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 509
    .line 510
    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 511
    .line 512
    .line 513
    move-result v3

    .line 514
    if-eqz v3, :cond_1c

    .line 515
    .line 516
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 517
    .line 518
    .line 519
    move-result-object v2

    .line 520
    if-eq v2, p0, :cond_1b

    .line 521
    .line 522
    invoke-static {v2, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 523
    .line 524
    .line 525
    move-result-object p0

    .line 526
    return-object p0

    .line 527
    :cond_1b
    new-instance p0, Ljava/io/IOException;

    .line 528
    .line 529
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 530
    .line 531
    .line 532
    move-result-object p1

    .line 533
    new-instance p2, Ljava/lang/StringBuilder;

    .line 534
    .line 535
    const-string v0, "Recursion in colorspace: "

    .line 536
    .line 537
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 538
    .line 539
    .line 540
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 541
    .line 542
    .line 543
    const-string p1, " points to itself"

    .line 544
    .line 545
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    .line 547
    .line 548
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 549
    .line 550
    .line 551
    move-result-object p1

    .line 552
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 553
    .line 554
    .line 555
    throw p0

    .line 556
    :cond_1c
    const-string p1, "Expected a name or array but got: "

    .line 557
    .line 558
    invoke-static {p0, p1}, Llq;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 559
    .line 560
    .line 561
    return-object v2
.end method


# virtual methods
.method public abstract c()[F
.end method

.method public abstract e()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;
.end method

.method public abstract f()Ljava/lang/String;
.end method

.method public abstract h()I
.end method

.method public abstract i([F)[F
.end method

.method public abstract j(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
.end method
