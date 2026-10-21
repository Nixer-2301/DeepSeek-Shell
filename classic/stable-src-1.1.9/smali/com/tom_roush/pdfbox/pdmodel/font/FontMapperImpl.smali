.class final Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;,
        Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$DefaultFontProvider;
    }
.end annotation


# static fields
.field public static final e:Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;


# instance fields
.field public a:Lcom/tom_roush/pdfbox/pdmodel/font/FontProvider;

.field public b:Ljava/util/LinkedHashMap;

.field public final c:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

.field public final d:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->e:Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d:Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    const-string v1, "CourierNew"

    .line 14
    .line 15
    const-string v2, "CourierNewPSMT"

    .line 16
    .line 17
    const-string v3, "LiberationMono"

    .line 18
    .line 19
    const-string v4, "NimbusMonL-Regu"

    .line 20
    .line 21
    const-string v5, "DroidSansMono"

    .line 22
    .line 23
    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 32
    .line 33
    .line 34
    const-string v1, "Courier"

    .line 35
    .line 36
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    new-instance v0, Ljava/util/ArrayList;

    .line 40
    .line 41
    const-string v1, "LiberationMono-Bold"

    .line 42
    .line 43
    const-string v2, "NimbusMonL-Bold"

    .line 44
    .line 45
    const-string v3, "CourierNewPS-BoldMT"

    .line 46
    .line 47
    const-string v4, "CourierNew-Bold"

    .line 48
    .line 49
    filled-new-array {v3, v4, v1, v2, v5}, [Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 58
    .line 59
    .line 60
    const-string v1, "Courier-Bold"

    .line 61
    .line 62
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    new-instance v0, Ljava/util/ArrayList;

    .line 66
    .line 67
    const-string v1, "LiberationMono-Italic"

    .line 68
    .line 69
    const-string v2, "NimbusMonL-ReguObli"

    .line 70
    .line 71
    const-string v3, "CourierNewPS-ItalicMT"

    .line 72
    .line 73
    const-string v4, "CourierNew-Italic"

    .line 74
    .line 75
    filled-new-array {v3, v4, v1, v2, v5}, [Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 84
    .line 85
    .line 86
    const-string v1, "Courier-Oblique"

    .line 87
    .line 88
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    new-instance v0, Ljava/util/ArrayList;

    .line 92
    .line 93
    const-string v1, "LiberationMono-BoldItalic"

    .line 94
    .line 95
    const-string v2, "NimbusMonL-BoldObli"

    .line 96
    .line 97
    const-string v3, "CourierNewPS-BoldItalicMT"

    .line 98
    .line 99
    const-string v4, "CourierNew-BoldItalic"

    .line 100
    .line 101
    filled-new-array {v3, v4, v1, v2, v5}, [Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 110
    .line 111
    .line 112
    const-string v1, "Courier-BoldOblique"

    .line 113
    .line 114
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    new-instance v0, Ljava/util/ArrayList;

    .line 118
    .line 119
    const-string v1, "NimbusSanL-Regu"

    .line 120
    .line 121
    const-string v2, "Roboto-Regular"

    .line 122
    .line 123
    const-string v3, "ArialMT"

    .line 124
    .line 125
    const-string v4, "Arial"

    .line 126
    .line 127
    const-string v5, "LiberationSans"

    .line 128
    .line 129
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 134
    .line 135
    .line 136
    move-result-object v1

    .line 137
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 138
    .line 139
    .line 140
    const-string v1, "Helvetica"

    .line 141
    .line 142
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    new-instance v0, Ljava/util/ArrayList;

    .line 146
    .line 147
    const-string v1, "NimbusSanL-Bold"

    .line 148
    .line 149
    const-string v2, "Roboto-Bold"

    .line 150
    .line 151
    const-string v3, "Arial-BoldMT"

    .line 152
    .line 153
    const-string v4, "Arial-Bold"

    .line 154
    .line 155
    const-string v5, "LiberationSans-Bold"

    .line 156
    .line 157
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v1

    .line 161
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 166
    .line 167
    .line 168
    const-string v1, "Helvetica-Bold"

    .line 169
    .line 170
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    new-instance v0, Ljava/util/ArrayList;

    .line 174
    .line 175
    const-string v5, "NimbusSanL-ReguItal"

    .line 176
    .line 177
    const-string v6, "Roboto-Italic"

    .line 178
    .line 179
    const-string v1, "Arial-ItalicMT"

    .line 180
    .line 181
    const-string v2, "Arial-Italic"

    .line 182
    .line 183
    const-string v3, "Helvetica-Italic"

    .line 184
    .line 185
    const-string v4, "LiberationSans-Italic"

    .line 186
    .line 187
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 192
    .line 193
    .line 194
    move-result-object v1

    .line 195
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 196
    .line 197
    .line 198
    const-string v1, "Helvetica-Oblique"

    .line 199
    .line 200
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    new-instance v0, Ljava/util/ArrayList;

    .line 204
    .line 205
    const-string v1, "NimbusSanL-BoldItal"

    .line 206
    .line 207
    const-string v2, "Roboto-BoldItalic"

    .line 208
    .line 209
    const-string v3, "Arial-BoldItalicMT"

    .line 210
    .line 211
    const-string v4, "Helvetica-BoldItalic"

    .line 212
    .line 213
    const-string v5, "LiberationSans-BoldItalic"

    .line 214
    .line 215
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v1

    .line 219
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 220
    .line 221
    .line 222
    move-result-object v1

    .line 223
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 224
    .line 225
    .line 226
    const-string v1, "Helvetica-BoldOblique"

    .line 227
    .line 228
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    new-instance v0, Ljava/util/ArrayList;

    .line 232
    .line 233
    const-string v5, "NimbusRomNo9L-Regu"

    .line 234
    .line 235
    const-string v6, "Roboto-Regular"

    .line 236
    .line 237
    const-string v1, "TimesNewRomanPSMT"

    .line 238
    .line 239
    const-string v2, "TimesNewRoman"

    .line 240
    .line 241
    const-string v3, "TimesNewRomanPS"

    .line 242
    .line 243
    const-string v4, "LiberationSerif"

    .line 244
    .line 245
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 254
    .line 255
    .line 256
    const-string v1, "Times-Roman"

    .line 257
    .line 258
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    new-instance v0, Ljava/util/ArrayList;

    .line 262
    .line 263
    const-string v6, "DroidSerif-Bold"

    .line 264
    .line 265
    const-string v7, "Roboto-Bold"

    .line 266
    .line 267
    const-string v1, "TimesNewRomanPS-BoldMT"

    .line 268
    .line 269
    const-string v2, "TimesNewRomanPS-Bold"

    .line 270
    .line 271
    const-string v3, "TimesNewRoman-Bold"

    .line 272
    .line 273
    const-string v4, "LiberationSerif-Bold"

    .line 274
    .line 275
    const-string v5, "NimbusRomNo9L-Medi"

    .line 276
    .line 277
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object v1

    .line 281
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 282
    .line 283
    .line 284
    move-result-object v1

    .line 285
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 286
    .line 287
    .line 288
    const-string v1, "Times-Bold"

    .line 289
    .line 290
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 291
    .line 292
    .line 293
    new-instance v0, Ljava/util/ArrayList;

    .line 294
    .line 295
    const-string v6, "DroidSerif-Italic"

    .line 296
    .line 297
    const-string v7, "Roboto-Italic"

    .line 298
    .line 299
    const-string v1, "TimesNewRomanPS-ItalicMT"

    .line 300
    .line 301
    const-string v2, "TimesNewRomanPS-Italic"

    .line 302
    .line 303
    const-string v3, "TimesNewRoman-Italic"

    .line 304
    .line 305
    const-string v4, "LiberationSerif-Italic"

    .line 306
    .line 307
    const-string v5, "NimbusRomNo9L-ReguItal"

    .line 308
    .line 309
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v1

    .line 313
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 314
    .line 315
    .line 316
    move-result-object v1

    .line 317
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 318
    .line 319
    .line 320
    const-string v1, "Times-Italic"

    .line 321
    .line 322
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    new-instance v0, Ljava/util/ArrayList;

    .line 326
    .line 327
    const-string v6, "DroidSerif-BoldItalic"

    .line 328
    .line 329
    const-string v7, "Roboto-BoldItalic"

    .line 330
    .line 331
    const-string v1, "TimesNewRomanPS-BoldItalicMT"

    .line 332
    .line 333
    const-string v2, "TimesNewRomanPS-BoldItalic"

    .line 334
    .line 335
    const-string v3, "TimesNewRoman-BoldItalic"

    .line 336
    .line 337
    const-string v4, "LiberationSerif-BoldItalic"

    .line 338
    .line 339
    const-string v5, "NimbusRomNo9L-MediItal"

    .line 340
    .line 341
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    .line 342
    .line 343
    .line 344
    move-result-object v1

    .line 345
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 346
    .line 347
    .line 348
    move-result-object v1

    .line 349
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 350
    .line 351
    .line 352
    const-string v1, "Times-BoldItalic"

    .line 353
    .line 354
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    new-instance v0, Ljava/util/ArrayList;

    .line 358
    .line 359
    const-string v1, "SymbolMT"

    .line 360
    .line 361
    const-string v2, "StandardSymL"

    .line 362
    .line 363
    const-string v3, "Symbol"

    .line 364
    .line 365
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    move-result-object v1

    .line 369
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 370
    .line 371
    .line 372
    move-result-object v1

    .line 373
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 374
    .line 375
    .line 376
    invoke-virtual {p0, v0, v3}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 377
    .line 378
    .line 379
    new-instance v0, Ljava/util/ArrayList;

    .line 380
    .line 381
    const-string v1, "Dingbats"

    .line 382
    .line 383
    const-string v2, "MS-Gothic"

    .line 384
    .line 385
    const-string v3, "ZapfDingbatsITCbyBT-Regular"

    .line 386
    .line 387
    const-string v4, "ZapfDingbatsITC"

    .line 388
    .line 389
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v1

    .line 393
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 394
    .line 395
    .line 396
    move-result-object v1

    .line 397
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 398
    .line 399
    .line 400
    const-string v1, "ZapfDingbats"

    .line 401
    .line 402
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 403
    .line 404
    .line 405
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/Standard14Fonts;->a:Ljava/util/HashMap;

    .line 406
    .line 407
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 408
    .line 409
    .line 410
    move-result-object v0

    .line 411
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 412
    .line 413
    .line 414
    move-result-object v0

    .line 415
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 416
    .line 417
    .line 418
    move-result-object v0

    .line 419
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 420
    .line 421
    .line 422
    move-result v1

    .line 423
    if-eqz v1, :cond_2

    .line 424
    .line 425
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v1

    .line 429
    check-cast v1, Ljava/lang/String;

    .line 430
    .line 431
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d:Ljava/util/HashMap;

    .line 432
    .line 433
    const-string v3, " "

    .line 434
    .line 435
    const-string v4, ""

    .line 436
    .line 437
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 438
    .line 439
    .line 440
    move-result-object v3

    .line 441
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 442
    .line 443
    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 444
    .line 445
    .line 446
    move-result-object v3

    .line 447
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    .line 449
    .line 450
    move-result-object v2

    .line 451
    check-cast v2, Ljava/util/List;

    .line 452
    .line 453
    if-eqz v2, :cond_1

    .line 454
    .line 455
    goto :goto_1

    .line 456
    :cond_1
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 457
    .line 458
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 459
    .line 460
    .line 461
    move-result v2

    .line 462
    if-eqz v2, :cond_0

    .line 463
    .line 464
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/font/Standard14Fonts;->a:Ljava/util/HashMap;

    .line 465
    .line 466
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    .line 468
    .line 469
    move-result-object v2

    .line 470
    check-cast v2, Ljava/lang/String;

    .line 471
    .line 472
    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 473
    .line 474
    .line 475
    move-result-object v2

    .line 476
    new-instance v3, Ljava/util/ArrayList;

    .line 477
    .line 478
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d:Ljava/util/HashMap;

    .line 479
    .line 480
    invoke-virtual {v4, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    .line 482
    .line 483
    move-result-object v2

    .line 484
    check-cast v2, Ljava/util/Collection;

    .line 485
    .line 486
    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 487
    .line 488
    .line 489
    invoke-virtual {p0, v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 490
    .line 491
    .line 492
    goto :goto_0

    .line 493
    :cond_2
    :try_start_0
    const-string v0, "com/tom_roush/pdfbox/resources/ttf/LiberationSans-Regular.ttf"

    .line 494
    .line 495
    invoke-static {}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->b()Z

    .line 496
    .line 497
    .line 498
    move-result v1

    .line 499
    if-eqz v1, :cond_3

    .line 500
    .line 501
    invoke-static {v0}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->a(Ljava/lang/String;)Ljava/io/InputStream;

    .line 502
    .line 503
    .line 504
    move-result-object v1

    .line 505
    goto :goto_2

    .line 506
    :cond_3
    const-class v1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 507
    .line 508
    new-instance v2, Ljava/lang/StringBuilder;

    .line 509
    .line 510
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 511
    .line 512
    .line 513
    const-string v3, "/"

    .line 514
    .line 515
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    .line 517
    .line 518
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 519
    .line 520
    .line 521
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 522
    .line 523
    .line 524
    move-result-object v2

    .line 525
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    .line 526
    .line 527
    .line 528
    move-result-object v1

    .line 529
    :goto_2
    if-eqz v1, :cond_4

    .line 530
    .line 531
    new-instance v0, Ljava/io/BufferedInputStream;

    .line 532
    .line 533
    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 534
    .line 535
    .line 536
    new-instance v1, Lcom/tom_roush/fontbox/ttf/TTFParser;

    .line 537
    .line 538
    const/4 v2, 0x0

    .line 539
    invoke-direct {v1, v2, v2}, Lcom/tom_roush/fontbox/ttf/TTFParser;-><init>(ZZ)V

    .line 540
    .line 541
    .line 542
    invoke-virtual {v1, v0}, Lcom/tom_roush/fontbox/ttf/TTFParser;->d(Ljava/io/InputStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 543
    .line 544
    .line 545
    move-result-object v0

    .line 546
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->c:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 547
    .line 548
    return-void

    .line 549
    :cond_4
    new-instance p0, Ljava/io/IOException;

    .line 550
    .line 551
    new-instance v1, Ljava/lang/StringBuilder;

    .line 552
    .line 553
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 554
    .line 555
    .line 556
    const-string v2, "resource \'"

    .line 557
    .line 558
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    .line 560
    .line 561
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 562
    .line 563
    .line 564
    const-string v0, "\' not found"

    .line 565
    .line 566
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 567
    .line 568
    .line 569
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 570
    .line 571
    .line 572
    move-result-object v0

    .line 573
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 574
    .line 575
    .line 576
    throw p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 577
    :catch_0
    move-exception v0

    .line 578
    move-object p0, v0

    .line 579
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 580
    .line 581
    .line 582
    const/4 p0, 0x0

    .line 583
    throw p0
.end method

.method public static c(Ljava/util/List;)Ljava/util/LinkedHashMap;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_1

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 21
    .line 22
    move-object v2, v1

    .line 23
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;

    .line 24
    .line 25
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->a:Ljava/lang/String;

    .line 26
    .line 27
    new-instance v3, Ljava/util/HashSet;

    .line 28
    .line 29
    const/4 v4, 0x2

    .line 30
    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    const-string v4, "-"

    .line 37
    .line 38
    const-string v5, ""

    .line 39
    .line 40
    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_0

    .line 56
    .line 57
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    check-cast v3, Ljava/lang/String;

    .line 62
    .line 63
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 64
    .line 65
    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_1
    return-object v0
.end method

.method public static g(Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Ljava/lang/String;
    .locals 4

    .line 1
    if-eqz p0, :cond_c

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x1

    .line 8
    const/4 v2, 0x0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v3, "bold"

    .line 20
    .line 21
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    if-nez v3, :cond_0

    .line 26
    .line 27
    const-string v3, "black"

    .line 28
    .line 29
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-nez v3, :cond_0

    .line 34
    .line 35
    const-string v3, "heavy"

    .line 36
    .line 37
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_1

    .line 42
    .line 43
    :cond_0
    move v2, v1

    .line 44
    :cond_1
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    const/16 v1, 0x40

    .line 49
    .line 50
    if-eqz v0, :cond_5

    .line 51
    .line 52
    if-eqz v2, :cond_2

    .line 53
    .line 54
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eqz v0, :cond_2

    .line 59
    .line 60
    const-string p0, "Courier-BoldOblique"

    .line 61
    .line 62
    return-object p0

    .line 63
    :cond_2
    if-eqz v2, :cond_3

    .line 64
    .line 65
    const-string p0, "Courier-Bold"

    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_3
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 69
    .line 70
    .line 71
    move-result p0

    .line 72
    if-eqz p0, :cond_4

    .line 73
    .line 74
    const-string p0, "Courier-Oblique"

    .line 75
    .line 76
    return-object p0

    .line 77
    :cond_4
    const-string p0, "Courier"

    .line 78
    .line 79
    return-object p0

    .line 80
    :cond_5
    const/4 v0, 0x2

    .line 81
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    if-eqz v0, :cond_8

    .line 86
    .line 87
    if-eqz v2, :cond_6

    .line 88
    .line 89
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    if-eqz v0, :cond_6

    .line 94
    .line 95
    const-string p0, "Times-BoldItalic"

    .line 96
    .line 97
    return-object p0

    .line 98
    :cond_6
    if-eqz v2, :cond_7

    .line 99
    .line 100
    const-string p0, "Times-Bold"

    .line 101
    .line 102
    return-object p0

    .line 103
    :cond_7
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 104
    .line 105
    .line 106
    move-result p0

    .line 107
    if-eqz p0, :cond_c

    .line 108
    .line 109
    const-string p0, "Times-Italic"

    .line 110
    .line 111
    return-object p0

    .line 112
    :cond_8
    if-eqz v2, :cond_9

    .line 113
    .line 114
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 115
    .line 116
    .line 117
    move-result v0

    .line 118
    if-eqz v0, :cond_9

    .line 119
    .line 120
    const-string p0, "Helvetica-BoldOblique"

    .line 121
    .line 122
    return-object p0

    .line 123
    :cond_9
    if-eqz v2, :cond_a

    .line 124
    .line 125
    const-string p0, "Helvetica-Bold"

    .line 126
    .line 127
    return-object p0

    .line 128
    :cond_a
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->i(I)Z

    .line 129
    .line 130
    .line 131
    move-result p0

    .line 132
    if-eqz p0, :cond_b

    .line 133
    .line 134
    const-string p0, "Helvetica-Oblique"

    .line 135
    .line 136
    return-object p0

    .line 137
    :cond_b
    const-string p0, "Helvetica"

    .line 138
    .line 139
    return-object p0

    .line 140
    :cond_c
    const-string p0, "Times-Roman"

    .line 141
    .line 142
    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;
    .locals 1

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;->c:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 2
    .line 3
    invoke-virtual {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    check-cast p1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    .line 12
    .line 13
    const/4 p2, 0x0

    .line 14
    invoke-direct {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;-><init>(Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 15
    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    invoke-static {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->g(Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    check-cast p1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 27
    .line 28
    if-nez p1, :cond_1

    .line 29
    .line 30
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->c:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 31
    .line 32
    :cond_1
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    .line 33
    .line 34
    const/4 p2, 0x1

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;-><init>(Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 36
    .line 37
    .line 38
    return-object p0
.end method

.method public final b(Ljava/util/ArrayList;Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d:Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-virtual {p0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;
    .locals 3

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    goto/16 :goto_4

    .line 4
    .line 5
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontProvider;

    .line 6
    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    monitor-enter p0

    .line 10
    :try_start_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontProvider;

    .line 11
    .line 12
    if-nez v0, :cond_1

    .line 13
    .line 14
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$DefaultFontProvider;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontProvider;

    .line 15
    .line 16
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 17
    :try_start_1
    move-object v1, v0

    .line 18
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;

    .line 19
    .line 20
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;->a:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-static {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->c(Ljava/util/List;)Ljava/util/LinkedHashMap;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b:Ljava/util/LinkedHashMap;

    .line 27
    .line 28
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontProvider;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    .line 30
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception p1

    .line 33
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 34
    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 35
    :catchall_1
    move-exception p1

    .line 36
    goto :goto_1

    .line 37
    :cond_1
    :goto_0
    monitor-exit p0

    .line 38
    goto :goto_2

    .line 39
    :goto_1
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 40
    throw p1

    .line 41
    :cond_2
    :goto_2
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->h(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    if-eqz v0, :cond_3

    .line 46
    .line 47
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;->a()Lcom/tom_roush/fontbox/FontBoxFont;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    return-object p0

    .line 52
    :cond_3
    const-string v0, "-"

    .line 53
    .line 54
    const-string v1, ""

    .line 55
    .line 56
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-virtual {p0, p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->h(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    if-eqz v0, :cond_4

    .line 65
    .line 66
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;->a()Lcom/tom_roush/fontbox/FontBoxFont;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    return-object p0

    .line 71
    :cond_4
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d:Ljava/util/HashMap;

    .line 72
    .line 73
    const-string v1, " "

    .line 74
    .line 75
    const-string v2, ""

    .line 76
    .line 77
    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 82
    .line 83
    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, Ljava/util/List;

    .line 92
    .line 93
    if-eqz v0, :cond_5

    .line 94
    .line 95
    goto :goto_3

    .line 96
    :cond_5
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 97
    .line 98
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 103
    .line 104
    .line 105
    move-result v1

    .line 106
    if-eqz v1, :cond_7

    .line 107
    .line 108
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    check-cast v1, Ljava/lang/String;

    .line 113
    .line 114
    invoke-virtual {p0, p1, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->h(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    if-eqz v1, :cond_6

    .line 119
    .line 120
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;->a()Lcom/tom_roush/fontbox/FontBoxFont;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    return-object p0

    .line 125
    :cond_7
    const-string v0, ","

    .line 126
    .line 127
    const-string v1, "-"

    .line 128
    .line 129
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    invoke-virtual {p0, p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->h(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    if-eqz v0, :cond_8

    .line 138
    .line 139
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;->a()Lcom/tom_roush/fontbox/FontBoxFont;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    return-object p0

    .line 144
    :cond_8
    const-string v0, "-Regular"

    .line 145
    .line 146
    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object p2

    .line 150
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->h(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    if-eqz p0, :cond_9

    .line 155
    .line 156
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;->a()Lcom/tom_roush/fontbox/FontBoxFont;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    return-object p0

    .line 161
    :cond_9
    :goto_4
    const/4 p0, 0x0

    .line 162
    return-object p0
.end method

.method public final e(Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;
    .locals 1

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;->k:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 2
    .line 3
    invoke-virtual {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;->c:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 13
    .line 14
    invoke-virtual {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    check-cast v0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 19
    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    return-object v0

    .line 23
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;->j:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 24
    .line 25
    invoke-virtual {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    check-cast p0, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 30
    .line 31
    if-eqz p0, :cond_2

    .line 32
    .line 33
    return-object p0

    .line 34
    :cond_2
    const/4 p0, 0x0

    .line 35
    return-object p0
.end method

.method public final f(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;)Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;->j:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 8
    .line 9
    invoke-virtual {v0, v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    check-cast v3, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 14
    .line 15
    const/4 v4, 0x0

    .line 16
    const/4 v5, 0x0

    .line 17
    if-eqz v3, :cond_0

    .line 18
    .line 19
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;

    .line 20
    .line 21
    invoke-direct {v0, v3, v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;-><init>(Lcom/tom_roush/fontbox/ttf/OpenTypeFont;Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_0
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;->c:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 26
    .line 27
    invoke-virtual {v0, v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->d(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 32
    .line 33
    if-eqz v1, :cond_1

    .line 34
    .line 35
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;

    .line 36
    .line 37
    invoke-direct {v0, v5, v1, v4}, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;-><init>(Lcom/tom_roush/fontbox/ttf/OpenTypeFont;Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 38
    .line 39
    .line 40
    return-object v0

    .line 41
    :cond_1
    if-eqz v2, :cond_2

    .line 42
    .line 43
    iget-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 44
    .line 45
    new-instance v6, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    .line 49
    .line 50
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->h4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 51
    .line 52
    invoke-virtual {v3, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v7

    .line 56
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string v7, "-"

    .line 60
    .line 61
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;->a()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v7

    .line 68
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    const-string v7, "Adobe-GB1"

    .line 76
    .line 77
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v7

    .line 81
    if-nez v7, :cond_3

    .line 82
    .line 83
    const-string v7, "Adobe-CNS1"

    .line 84
    .line 85
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v7

    .line 89
    if-nez v7, :cond_3

    .line 90
    .line 91
    const-string v7, "Adobe-Japan1"

    .line 92
    .line 93
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v7

    .line 97
    if-nez v7, :cond_3

    .line 98
    .line 99
    const-string v7, "Adobe-Korea1"

    .line 100
    .line 101
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    if-eqz v6, :cond_2

    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_2
    move-object v2, v5

    .line 109
    :goto_0
    const/4 v5, 0x1

    .line 110
    goto/16 :goto_d

    .line 111
    .line 112
    :cond_3
    :goto_1
    new-instance v6, Ljava/util/PriorityQueue;

    .line 113
    .line 114
    const/16 v7, 0x14

    .line 115
    .line 116
    invoke-direct {v6, v7}, Ljava/util/PriorityQueue;-><init>(I)V

    .line 117
    .line 118
    .line 119
    iget-object v7, v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b:Ljava/util/LinkedHashMap;

    .line 120
    .line 121
    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 122
    .line 123
    .line 124
    move-result-object v7

    .line 125
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 126
    .line 127
    .line 128
    move-result-object v7

    .line 129
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 130
    .line 131
    .line 132
    move-result v8

    .line 133
    if-eqz v8, :cond_24

    .line 134
    .line 135
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v8

    .line 139
    check-cast v8, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 140
    .line 141
    move-object v9, v8

    .line 142
    check-cast v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;

    .line 143
    .line 144
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->c:Lcom/tom_roush/pdfbox/pdmodel/font/CIDSystemInfo;

    .line 145
    .line 146
    if-eqz v9, :cond_5

    .line 147
    .line 148
    move-object v9, v8

    .line 149
    check-cast v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;

    .line 150
    .line 151
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->c:Lcom/tom_roush/pdfbox/pdmodel/font/CIDSystemInfo;

    .line 152
    .line 153
    iget-object v10, v9, Lcom/tom_roush/pdfbox/pdmodel/font/CIDSystemInfo;->a:Ljava/lang/String;

    .line 154
    .line 155
    sget-object v11, Lcom/tom_roush/pdfbox/cos/COSName;->h4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 156
    .line 157
    invoke-virtual {v3, v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v11

    .line 161
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result v10

    .line 165
    if-eqz v10, :cond_4

    .line 166
    .line 167
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/font/CIDSystemInfo;->b:Ljava/lang/String;

    .line 168
    .line 169
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;->a()Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v10

    .line 173
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result v9

    .line 177
    if-eqz v9, :cond_4

    .line 178
    .line 179
    goto/16 :goto_3

    .line 180
    .line 181
    :cond_4
    move-object/from16 v11, p2

    .line 182
    .line 183
    move/from16 v16, v4

    .line 184
    .line 185
    goto/16 :goto_6

    .line 186
    .line 187
    :cond_5
    move-object v9, v8

    .line 188
    check-cast v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;

    .line 189
    .line 190
    iget v10, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->f:I

    .line 191
    .line 192
    int-to-long v10, v10

    .line 193
    const-wide v12, 0xffffffffL

    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    and-long/2addr v10, v12

    .line 199
    iget v14, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->g:I

    .line 200
    .line 201
    int-to-long v14, v14

    .line 202
    and-long/2addr v12, v14

    .line 203
    const/16 v14, 0x20

    .line 204
    .line 205
    shl-long/2addr v12, v14

    .line 206
    or-long/2addr v10, v12

    .line 207
    const-string v12, "MalgunGothic-Semilight"

    .line 208
    .line 209
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->a:Ljava/lang/String;

    .line 210
    .line 211
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 212
    .line 213
    .line 214
    move-result v9

    .line 215
    if-eqz v9, :cond_6

    .line 216
    .line 217
    const-wide/32 v12, -0x160001

    .line 218
    .line 219
    .line 220
    and-long/2addr v10, v12

    .line 221
    :cond_6
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;->a()Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v9

    .line 225
    const-string v12, "GB1"

    .line 226
    .line 227
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 228
    .line 229
    .line 230
    move-result v9

    .line 231
    if-eqz v9, :cond_7

    .line 232
    .line 233
    const-wide/32 v12, 0x40000

    .line 234
    .line 235
    .line 236
    and-long v14, v10, v12

    .line 237
    .line 238
    cmp-long v9, v14, v12

    .line 239
    .line 240
    if-nez v9, :cond_7

    .line 241
    .line 242
    goto :goto_3

    .line 243
    :cond_7
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;->a()Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v9

    .line 247
    const-string v12, "CNS1"

    .line 248
    .line 249
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 250
    .line 251
    .line 252
    move-result v9

    .line 253
    if-eqz v9, :cond_8

    .line 254
    .line 255
    const-wide/32 v12, 0x100000

    .line 256
    .line 257
    .line 258
    and-long v14, v10, v12

    .line 259
    .line 260
    cmp-long v9, v14, v12

    .line 261
    .line 262
    if-nez v9, :cond_8

    .line 263
    .line 264
    goto :goto_3

    .line 265
    :cond_8
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;->a()Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object v9

    .line 269
    const-string v12, "Japan1"

    .line 270
    .line 271
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    move-result v9

    .line 275
    if-eqz v9, :cond_9

    .line 276
    .line 277
    const-wide/32 v12, 0x20000

    .line 278
    .line 279
    .line 280
    and-long v14, v10, v12

    .line 281
    .line 282
    cmp-long v9, v14, v12

    .line 283
    .line 284
    if-nez v9, :cond_9

    .line 285
    .line 286
    goto :goto_3

    .line 287
    :cond_9
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;->a()Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v9

    .line 291
    const-string v12, "Korea1"

    .line 292
    .line 293
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 294
    .line 295
    .line 296
    move-result v9

    .line 297
    if-eqz v9, :cond_4

    .line 298
    .line 299
    const-wide/32 v12, 0x80000

    .line 300
    .line 301
    .line 302
    and-long v14, v10, v12

    .line 303
    .line 304
    cmp-long v9, v14, v12

    .line 305
    .line 306
    if-eqz v9, :cond_a

    .line 307
    .line 308
    const-wide/32 v12, 0x200000

    .line 309
    .line 310
    .line 311
    and-long v9, v10, v12

    .line 312
    .line 313
    cmp-long v9, v9, v12

    .line 314
    .line 315
    if-nez v9, :cond_4

    .line 316
    .line 317
    :cond_a
    :goto_3
    new-instance v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;

    .line 318
    .line 319
    invoke-direct {v9, v8}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;-><init>(Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;)V

    .line 320
    .line 321
    .line 322
    invoke-virtual/range {p2 .. p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->h()Lcom/tom_roush/pdfbox/pdmodel/font/PDPanose;

    .line 323
    .line 324
    .line 325
    move-result-object v10

    .line 326
    move-object/from16 v11, p2

    .line 327
    .line 328
    iget-object v12, v11, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 329
    .line 330
    if-eqz v10, :cond_22

    .line 331
    .line 332
    move-object v10, v8

    .line 333
    check-cast v10, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;

    .line 334
    .line 335
    move/from16 v16, v4

    .line 336
    .line 337
    iget-object v4, v10, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->i:Lcom/tom_roush/pdfbox/pdmodel/font/PDPanoseClassification;

    .line 338
    .line 339
    if-eqz v4, :cond_21

    .line 340
    .line 341
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->h()Lcom/tom_roush/pdfbox/pdmodel/font/PDPanose;

    .line 342
    .line 343
    .line 344
    move-result-object v8

    .line 345
    iget-object v8, v8, Lcom/tom_roush/pdfbox/pdmodel/font/PDPanose;->a:[B

    .line 346
    .line 347
    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    .line 348
    .line 349
    const/16 v13, 0xc

    .line 350
    .line 351
    const/4 v14, 0x2

    .line 352
    invoke-static {v8, v14, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 353
    .line 354
    .line 355
    move-result-object v8

    .line 356
    aget-byte v13, v8, v16

    .line 357
    .line 358
    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    .line 359
    .line 360
    iget-object v15, v10, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->a:Ljava/lang/String;

    .line 361
    .line 362
    iget-object v5, v4, Lcom/tom_roush/pdfbox/pdmodel/font/PDPanoseClassification;->a:[B

    .line 363
    .line 364
    aget-byte v5, v5, v16

    .line 365
    .line 366
    if-ne v13, v5, :cond_23

    .line 367
    .line 368
    if-nez v13, :cond_10

    .line 369
    .line 370
    invoke-virtual {v15}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v5

    .line 374
    const-string v13, "barcode"

    .line 375
    .line 376
    invoke-virtual {v5, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 377
    .line 378
    .line 379
    move-result v5

    .line 380
    const/16 p1, 0x1

    .line 381
    .line 382
    const-string v1, "Code"

    .line 383
    .line 384
    if-nez v5, :cond_b

    .line 385
    .line 386
    invoke-virtual {v15, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 387
    .line 388
    .line 389
    move-result v5

    .line 390
    if-eqz v5, :cond_11

    .line 391
    .line 392
    :cond_b
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->N1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 393
    .line 394
    invoke-virtual {v12, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 395
    .line 396
    .line 397
    move-result-object v5

    .line 398
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 399
    .line 400
    if-eqz v5, :cond_c

    .line 401
    .line 402
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/cos/COSString;->c()Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v5

    .line 406
    goto :goto_4

    .line 407
    :cond_c
    const/4 v5, 0x0

    .line 408
    :goto_4
    const-string v12, ""

    .line 409
    .line 410
    if-nez v5, :cond_d

    .line 411
    .line 412
    move-object v5, v12

    .line 413
    :cond_d
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 414
    .line 415
    .line 416
    move-result-object v15

    .line 417
    if-nez v15, :cond_e

    .line 418
    .line 419
    goto :goto_5

    .line 420
    :cond_e
    move-object v12, v15

    .line 421
    :goto_5
    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 422
    .line 423
    .line 424
    move-result v15

    .line 425
    if-nez v15, :cond_11

    .line 426
    .line 427
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v5

    .line 431
    invoke-virtual {v5, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 432
    .line 433
    .line 434
    move-result v5

    .line 435
    if-nez v5, :cond_11

    .line 436
    .line 437
    invoke-virtual {v12, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 438
    .line 439
    .line 440
    move-result v1

    .line 441
    if-nez v1, :cond_11

    .line 442
    .line 443
    invoke-virtual {v12}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 444
    .line 445
    .line 446
    move-result-object v1

    .line 447
    invoke-virtual {v1, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 448
    .line 449
    .line 450
    move-result v1

    .line 451
    if-eqz v1, :cond_f

    .line 452
    .line 453
    goto :goto_7

    .line 454
    :cond_f
    :goto_6
    move/from16 v4, v16

    .line 455
    .line 456
    const/4 v5, 0x0

    .line 457
    goto/16 :goto_2

    .line 458
    .line 459
    :cond_10
    const/16 p1, 0x1

    .line 460
    .line 461
    :cond_11
    :goto_7
    aget-byte v1, v8, p1

    .line 462
    .line 463
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdmodel/font/PDPanoseClassification;->a:[B

    .line 464
    .line 465
    aget-byte v5, v4, p1

    .line 466
    .line 467
    const/4 v15, 0x5

    .line 468
    if-ne v1, v5, :cond_12

    .line 469
    .line 470
    const-wide/high16 v21, 0x4000000000000000L    # 2.0

    .line 471
    .line 472
    iget-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 473
    .line 474
    add-double v12, v12, v21

    .line 475
    .line 476
    iput-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 477
    .line 478
    goto :goto_8

    .line 479
    :cond_12
    const-wide/high16 v21, 0x4000000000000000L    # 2.0

    .line 480
    .line 481
    if-lt v1, v14, :cond_13

    .line 482
    .line 483
    if-gt v1, v15, :cond_13

    .line 484
    .line 485
    if-lt v5, v14, :cond_13

    .line 486
    .line 487
    if-gt v5, v15, :cond_13

    .line 488
    .line 489
    iget-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 490
    .line 491
    add-double v12, v12, v19

    .line 492
    .line 493
    iput-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 494
    .line 495
    goto :goto_8

    .line 496
    :cond_13
    const/16 v12, 0xb

    .line 497
    .line 498
    if-lt v1, v12, :cond_14

    .line 499
    .line 500
    const/16 v13, 0xd

    .line 501
    .line 502
    if-gt v1, v13, :cond_14

    .line 503
    .line 504
    if-lt v5, v12, :cond_14

    .line 505
    .line 506
    if-gt v5, v13, :cond_14

    .line 507
    .line 508
    iget-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 509
    .line 510
    add-double v12, v12, v19

    .line 511
    .line 512
    iput-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 513
    .line 514
    goto :goto_8

    .line 515
    :cond_14
    if-eqz v1, :cond_15

    .line 516
    .line 517
    if-eqz v5, :cond_15

    .line 518
    .line 519
    iget-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 520
    .line 521
    sub-double v12, v12, v19

    .line 522
    .line 523
    iput-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 524
    .line 525
    :cond_15
    :goto_8
    aget-byte v1, v4, v14

    .line 526
    .line 527
    iget v4, v10, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->d:I

    .line 528
    .line 529
    const/16 v5, 0x64

    .line 530
    .line 531
    if-eq v4, v5, :cond_1d

    .line 532
    .line 533
    const/16 v5, 0xc8

    .line 534
    .line 535
    if-eq v4, v5, :cond_1c

    .line 536
    .line 537
    const/16 v5, 0x12c

    .line 538
    .line 539
    if-eq v4, v5, :cond_1b

    .line 540
    .line 541
    const/16 v5, 0x190

    .line 542
    .line 543
    if-eq v4, v5, :cond_1e

    .line 544
    .line 545
    const/16 v5, 0x1f4

    .line 546
    .line 547
    if-eq v4, v5, :cond_1a

    .line 548
    .line 549
    const/16 v5, 0x258

    .line 550
    .line 551
    if-eq v4, v5, :cond_19

    .line 552
    .line 553
    const/16 v5, 0x2bc

    .line 554
    .line 555
    if-eq v4, v5, :cond_18

    .line 556
    .line 557
    const/16 v5, 0x320

    .line 558
    .line 559
    if-eq v4, v5, :cond_17

    .line 560
    .line 561
    const/16 v5, 0x384

    .line 562
    .line 563
    if-eq v4, v5, :cond_16

    .line 564
    .line 565
    move/from16 v15, v16

    .line 566
    .line 567
    goto :goto_9

    .line 568
    :cond_16
    const/16 v15, 0xa

    .line 569
    .line 570
    goto :goto_9

    .line 571
    :cond_17
    const/16 v15, 0x9

    .line 572
    .line 573
    goto :goto_9

    .line 574
    :cond_18
    const/16 v15, 0x8

    .line 575
    .line 576
    goto :goto_9

    .line 577
    :cond_19
    const/4 v15, 0x7

    .line 578
    goto :goto_9

    .line 579
    :cond_1a
    const/4 v15, 0x6

    .line 580
    goto :goto_9

    .line 581
    :cond_1b
    const/4 v15, 0x4

    .line 582
    goto :goto_9

    .line 583
    :cond_1c
    const/4 v15, 0x3

    .line 584
    goto :goto_9

    .line 585
    :cond_1d
    move v15, v14

    .line 586
    :cond_1e
    :goto_9
    sub-int v4, v1, v15

    .line 587
    .line 588
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    .line 589
    .line 590
    .line 591
    move-result v4

    .line 592
    if-le v4, v14, :cond_1f

    .line 593
    .line 594
    move v1, v15

    .line 595
    :cond_1f
    aget-byte v4, v8, v14

    .line 596
    .line 597
    if-ne v4, v1, :cond_20

    .line 598
    .line 599
    iget-wide v4, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 600
    .line 601
    add-double v4, v4, v21

    .line 602
    .line 603
    iput-wide v4, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 604
    .line 605
    goto :goto_c

    .line 606
    :cond_20
    move/from16 v5, p1

    .line 607
    .line 608
    if-le v4, v5, :cond_23

    .line 609
    .line 610
    if-le v1, v5, :cond_23

    .line 611
    .line 612
    sub-int/2addr v4, v1

    .line 613
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    .line 614
    .line 615
    .line 616
    move-result v1

    .line 617
    int-to-float v1, v1

    .line 618
    iget-wide v4, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 619
    .line 620
    float-to-double v12, v1

    .line 621
    mul-double v12, v12, v17

    .line 622
    .line 623
    sub-double v12, v19, v12

    .line 624
    .line 625
    add-double/2addr v12, v4

    .line 626
    iput-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 627
    .line 628
    goto :goto_c

    .line 629
    :cond_21
    :goto_a
    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    .line 630
    .line 631
    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    .line 632
    .line 633
    goto :goto_b

    .line 634
    :cond_22
    move/from16 v16, v4

    .line 635
    .line 636
    goto :goto_a

    .line 637
    :goto_b
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->T1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 638
    .line 639
    const/4 v4, 0x0

    .line 640
    invoke-virtual {v12, v1, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 641
    .line 642
    .line 643
    move-result v5

    .line 644
    cmpl-float v5, v5, v4

    .line 645
    .line 646
    if-lez v5, :cond_23

    .line 647
    .line 648
    check-cast v8, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;

    .line 649
    .line 650
    iget v5, v8, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->d:I

    .line 651
    .line 652
    if-lez v5, :cond_23

    .line 653
    .line 654
    invoke-virtual {v12, v1, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 655
    .line 656
    .line 657
    move-result v1

    .line 658
    int-to-float v4, v5

    .line 659
    sub-float/2addr v1, v4

    .line 660
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 661
    .line 662
    .line 663
    move-result v1

    .line 664
    iget-wide v4, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 665
    .line 666
    const/high16 v8, 0x42c80000    # 100.0f

    .line 667
    .line 668
    div-float/2addr v1, v8

    .line 669
    float-to-double v12, v1

    .line 670
    mul-double v12, v12, v17

    .line 671
    .line 672
    sub-double v12, v19, v12

    .line 673
    .line 674
    add-double/2addr v12, v4

    .line 675
    iput-wide v12, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 676
    .line 677
    :cond_23
    :goto_c
    invoke-virtual {v6, v9}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 678
    .line 679
    .line 680
    goto/16 :goto_6

    .line 681
    .line 682
    :cond_24
    invoke-virtual {v6}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    .line 683
    .line 684
    .line 685
    move-result-object v1

    .line 686
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;

    .line 687
    .line 688
    if-eqz v1, :cond_26

    .line 689
    .line 690
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->j:Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 691
    .line 692
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;->a()Lcom/tom_roush/fontbox/FontBoxFont;

    .line 693
    .line 694
    .line 695
    move-result-object v1

    .line 696
    instance-of v2, v1, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 697
    .line 698
    if-eqz v2, :cond_25

    .line 699
    .line 700
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;

    .line 701
    .line 702
    check-cast v1, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 703
    .line 704
    const/4 v2, 0x0

    .line 705
    const/4 v5, 0x1

    .line 706
    invoke-direct {v0, v1, v2, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;-><init>(Lcom/tom_roush/fontbox/ttf/OpenTypeFont;Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 707
    .line 708
    .line 709
    return-object v0

    .line 710
    :cond_25
    const/4 v2, 0x0

    .line 711
    const/4 v5, 0x1

    .line 712
    if-eqz v1, :cond_27

    .line 713
    .line 714
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;

    .line 715
    .line 716
    invoke-direct {v0, v2, v1, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;-><init>(Lcom/tom_roush/fontbox/ttf/OpenTypeFont;Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 717
    .line 718
    .line 719
    return-object v0

    .line 720
    :cond_26
    const/4 v2, 0x0

    .line 721
    goto/16 :goto_0

    .line 722
    .line 723
    :cond_27
    :goto_d
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;

    .line 724
    .line 725
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->c:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 726
    .line 727
    invoke-direct {v1, v2, v0, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;-><init>(Lcom/tom_roush/fontbox/ttf/OpenTypeFont;Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 728
    .line 729
    .line 730
    return-object v1
.end method

.method public final h(Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;
    .locals 1

    .line 1
    const-string v0, "+"

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const/16 v0, 0x2b

    .line 10
    .line 11
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    add-int/lit8 v0, v0, 0x1

    .line 16
    .line 17
    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->b:Ljava/util/LinkedHashMap;

    .line 22
    .line 23
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 24
    .line 25
    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    invoke-virtual {p0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 34
    .line 35
    if-eqz p0, :cond_1

    .line 36
    .line 37
    move-object p2, p0

    .line 38
    check-cast p2, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;

    .line 39
    .line 40
    iget-object p2, p2, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->b:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 41
    .line 42
    if-ne p2, p1, :cond_1

    .line 43
    .line 44
    return-object p0

    .line 45
    :cond_1
    const/4 p0, 0x0

    .line 46
    return-object p0
.end method

.method public final i(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->e(Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    .line 8
    .line 9
    const/4 p2, 0x0

    .line 10
    invoke-direct {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;-><init>(Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 11
    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    invoke-static {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->g(Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->e(Ljava/lang/String;)Lcom/tom_roush/fontbox/FontBoxFont;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    if-nez p1, :cond_1

    .line 23
    .line 24
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->c:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 25
    .line 26
    :cond_1
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    .line 27
    .line 28
    const/4 p2, 0x1

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;-><init>(Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 30
    .line 31
    .line 32
    return-object p0
.end method
