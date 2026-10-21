.class public final Lyv0;
.super Landroid/view/MenuInflater;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final e:[Ljava/lang/Class;

.field public static final f:[Ljava/lang/Class;


# instance fields
.field public final a:[Ljava/lang/Object;

.field public final b:[Ljava/lang/Object;

.field public final c:Landroid/content/Context;

.field public d:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-class v0, Landroid/content/Context;

    .line 2
    .line 3
    filled-new-array {v0}, [Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lyv0;->e:[Ljava/lang/Class;

    .line 8
    .line 9
    sput-object v0, Lyv0;->f:[Ljava/lang/Class;

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroid/view/MenuInflater;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lyv0;->c:Landroid/content/Context;

    .line 5
    .line 6
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iput-object p1, p0, Lyv0;->a:[Ljava/lang/Object;

    .line 11
    .line 12
    iput-object p1, p0, Lyv0;->b:[Ljava/lang/Object;

    .line 13
    .line 14
    return-void
.end method

.method public static a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    instance-of v0, p0, Landroid/app/Activity;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    check-cast p0, Landroid/content/ContextWrapper;

    .line 11
    .line 12
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-static {p0}, Lyv0;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    :cond_1
    return-object p0
.end method


# virtual methods
.method public final b(Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/view/Menu;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    new-instance v2, Lxv0;

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    invoke-direct {v2, v0, v3}, Lxv0;-><init>(Lyv0;Landroid/view/Menu;)V

    .line 10
    .line 11
    .line 12
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    :goto_0
    const/4 v4, 0x2

    .line 17
    const-string v5, "menu"

    .line 18
    .line 19
    const/4 v6, 0x1

    .line 20
    if-ne v3, v4, :cond_1

    .line 21
    .line 22
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v7

    .line 30
    if-eqz v7, :cond_0

    .line 31
    .line 32
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    goto :goto_1

    .line 37
    :cond_0
    const-string v0, "Expecting menu, got "

    .line 38
    .line 39
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-static {v0}, Loy;->h(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :cond_1
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-ne v3, v6, :cond_18

    .line 52
    .line 53
    :goto_1
    const/4 v7, 0x0

    .line 54
    const/4 v8, 0x0

    .line 55
    move v9, v7

    .line 56
    move v10, v9

    .line 57
    move-object v11, v8

    .line 58
    :goto_2
    if-nez v9, :cond_17

    .line 59
    .line 60
    if-eq v3, v6, :cond_16

    .line 61
    .line 62
    const-string v12, "item"

    .line 63
    .line 64
    const-string v13, "group"

    .line 65
    .line 66
    iget-object v14, v2, Lxv0;->a:Landroid/view/Menu;

    .line 67
    .line 68
    if-eq v3, v4, :cond_8

    .line 69
    .line 70
    const/4 v15, 0x3

    .line 71
    if-eq v3, v15, :cond_3

    .line 72
    .line 73
    :cond_2
    :goto_3
    move-object/from16 v4, p1

    .line 74
    .line 75
    goto/16 :goto_c

    .line 76
    .line 77
    :cond_3
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    if-eqz v10, :cond_4

    .line 82
    .line 83
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v15

    .line 87
    if-eqz v15, :cond_4

    .line 88
    .line 89
    move-object/from16 v4, p1

    .line 90
    .line 91
    move v10, v7

    .line 92
    move-object v11, v8

    .line 93
    goto/16 :goto_c

    .line 94
    .line 95
    :cond_4
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v13

    .line 99
    if-eqz v13, :cond_5

    .line 100
    .line 101
    iput v7, v2, Lxv0;->b:I

    .line 102
    .line 103
    iput v7, v2, Lxv0;->c:I

    .line 104
    .line 105
    iput v7, v2, Lxv0;->d:I

    .line 106
    .line 107
    iput v7, v2, Lxv0;->e:I

    .line 108
    .line 109
    iput-boolean v6, v2, Lxv0;->f:Z

    .line 110
    .line 111
    iput-boolean v6, v2, Lxv0;->g:Z

    .line 112
    .line 113
    goto :goto_3

    .line 114
    :cond_5
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v12

    .line 118
    if-eqz v12, :cond_7

    .line 119
    .line 120
    iget-boolean v3, v2, Lxv0;->h:Z

    .line 121
    .line 122
    if-nez v3, :cond_2

    .line 123
    .line 124
    iget-object v3, v2, Lxv0;->z:Lq2;

    .line 125
    .line 126
    if-eqz v3, :cond_6

    .line 127
    .line 128
    check-cast v3, Lle0;

    .line 129
    .line 130
    iget-object v3, v3, Lle0;->b:Landroid/view/ActionProvider;

    .line 131
    .line 132
    invoke-virtual {v3}, Landroid/view/ActionProvider;->hasSubMenu()Z

    .line 133
    .line 134
    .line 135
    move-result v3

    .line 136
    if-eqz v3, :cond_6

    .line 137
    .line 138
    iput-boolean v6, v2, Lxv0;->h:Z

    .line 139
    .line 140
    iget v3, v2, Lxv0;->b:I

    .line 141
    .line 142
    iget v12, v2, Lxv0;->i:I

    .line 143
    .line 144
    iget v13, v2, Lxv0;->j:I

    .line 145
    .line 146
    iget-object v15, v2, Lxv0;->k:Ljava/lang/CharSequence;

    .line 147
    .line 148
    invoke-interface {v14, v3, v12, v13, v15}, Landroid/view/Menu;->addSubMenu(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;

    .line 149
    .line 150
    .line 151
    move-result-object v3

    .line 152
    invoke-interface {v3}, Landroid/view/SubMenu;->getItem()Landroid/view/MenuItem;

    .line 153
    .line 154
    .line 155
    move-result-object v3

    .line 156
    invoke-virtual {v2, v3}, Lxv0;->b(Landroid/view/MenuItem;)V

    .line 157
    .line 158
    .line 159
    goto :goto_3

    .line 160
    :cond_6
    iput-boolean v6, v2, Lxv0;->h:Z

    .line 161
    .line 162
    iget v3, v2, Lxv0;->b:I

    .line 163
    .line 164
    iget v12, v2, Lxv0;->i:I

    .line 165
    .line 166
    iget v13, v2, Lxv0;->j:I

    .line 167
    .line 168
    iget-object v15, v2, Lxv0;->k:Ljava/lang/CharSequence;

    .line 169
    .line 170
    invoke-interface {v14, v3, v12, v13, v15}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    invoke-virtual {v2, v3}, Lxv0;->b(Landroid/view/MenuItem;)V

    .line 175
    .line 176
    .line 177
    goto :goto_3

    .line 178
    :cond_7
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    move-result v3

    .line 182
    if-eqz v3, :cond_2

    .line 183
    .line 184
    move-object/from16 v4, p1

    .line 185
    .line 186
    move v9, v6

    .line 187
    goto/16 :goto_c

    .line 188
    .line 189
    :cond_8
    if-eqz v10, :cond_9

    .line 190
    .line 191
    goto :goto_3

    .line 192
    :cond_9
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v3

    .line 196
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 197
    .line 198
    .line 199
    move-result v13

    .line 200
    iget-object v15, v0, Lyv0;->c:Landroid/content/Context;

    .line 201
    .line 202
    if-eqz v13, :cond_a

    .line 203
    .line 204
    sget-object v3, Lkn0;->MenuGroup:[I

    .line 205
    .line 206
    invoke-virtual {v15, v1, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 207
    .line 208
    .line 209
    move-result-object v3

    .line 210
    sget v12, Lkn0;->MenuGroup_android_id:I

    .line 211
    .line 212
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 213
    .line 214
    .line 215
    move-result v12

    .line 216
    iput v12, v2, Lxv0;->b:I

    .line 217
    .line 218
    sget v12, Lkn0;->MenuGroup_android_menuCategory:I

    .line 219
    .line 220
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 221
    .line 222
    .line 223
    move-result v12

    .line 224
    iput v12, v2, Lxv0;->c:I

    .line 225
    .line 226
    sget v12, Lkn0;->MenuGroup_android_orderInCategory:I

    .line 227
    .line 228
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 229
    .line 230
    .line 231
    move-result v12

    .line 232
    iput v12, v2, Lxv0;->d:I

    .line 233
    .line 234
    sget v12, Lkn0;->MenuGroup_android_checkableBehavior:I

    .line 235
    .line 236
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 237
    .line 238
    .line 239
    move-result v12

    .line 240
    iput v12, v2, Lxv0;->e:I

    .line 241
    .line 242
    sget v12, Lkn0;->MenuGroup_android_visible:I

    .line 243
    .line 244
    invoke-virtual {v3, v12, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 245
    .line 246
    .line 247
    move-result v12

    .line 248
    iput-boolean v12, v2, Lxv0;->f:Z

    .line 249
    .line 250
    sget v12, Lkn0;->MenuGroup_android_enabled:I

    .line 251
    .line 252
    invoke-virtual {v3, v12, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 253
    .line 254
    .line 255
    move-result v12

    .line 256
    iput-boolean v12, v2, Lxv0;->g:Z

    .line 257
    .line 258
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    .line 259
    .line 260
    .line 261
    goto/16 :goto_3

    .line 262
    .line 263
    :cond_a
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v12

    .line 267
    if-eqz v12, :cond_14

    .line 268
    .line 269
    sget-object v3, Lkn0;->MenuItem:[I

    .line 270
    .line 271
    invoke-virtual {v15, v1, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 272
    .line 273
    .line 274
    move-result-object v3

    .line 275
    sget v12, Lkn0;->MenuItem_android_id:I

    .line 276
    .line 277
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 278
    .line 279
    .line 280
    move-result v12

    .line 281
    iput v12, v2, Lxv0;->i:I

    .line 282
    .line 283
    sget v12, Lkn0;->MenuItem_android_menuCategory:I

    .line 284
    .line 285
    iget v13, v2, Lxv0;->c:I

    .line 286
    .line 287
    invoke-virtual {v3, v12, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 288
    .line 289
    .line 290
    move-result v12

    .line 291
    sget v13, Lkn0;->MenuItem_android_orderInCategory:I

    .line 292
    .line 293
    iget v14, v2, Lxv0;->d:I

    .line 294
    .line 295
    invoke-virtual {v3, v13, v14}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 296
    .line 297
    .line 298
    move-result v13

    .line 299
    const/high16 v14, -0x10000

    .line 300
    .line 301
    and-int/2addr v12, v14

    .line 302
    const v14, 0xffff

    .line 303
    .line 304
    .line 305
    and-int/2addr v13, v14

    .line 306
    or-int/2addr v12, v13

    .line 307
    iput v12, v2, Lxv0;->j:I

    .line 308
    .line 309
    sget v12, Lkn0;->MenuItem_android_title:I

    .line 310
    .line 311
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    .line 312
    .line 313
    .line 314
    move-result-object v12

    .line 315
    iput-object v12, v2, Lxv0;->k:Ljava/lang/CharSequence;

    .line 316
    .line 317
    sget v12, Lkn0;->MenuItem_android_titleCondensed:I

    .line 318
    .line 319
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    .line 320
    .line 321
    .line 322
    move-result-object v12

    .line 323
    iput-object v12, v2, Lxv0;->l:Ljava/lang/CharSequence;

    .line 324
    .line 325
    sget v12, Lkn0;->MenuItem_android_icon:I

    .line 326
    .line 327
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 328
    .line 329
    .line 330
    move-result v12

    .line 331
    iput v12, v2, Lxv0;->m:I

    .line 332
    .line 333
    sget v12, Lkn0;->MenuItem_android_alphabeticShortcut:I

    .line 334
    .line 335
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v12

    .line 339
    if-nez v12, :cond_b

    .line 340
    .line 341
    move v12, v7

    .line 342
    goto :goto_4

    .line 343
    :cond_b
    invoke-virtual {v12, v7}, Ljava/lang/String;->charAt(I)C

    .line 344
    .line 345
    .line 346
    move-result v12

    .line 347
    :goto_4
    iput-char v12, v2, Lxv0;->n:C

    .line 348
    .line 349
    sget v12, Lkn0;->MenuItem_alphabeticModifiers:I

    .line 350
    .line 351
    const/16 v13, 0x1000

    .line 352
    .line 353
    invoke-virtual {v3, v12, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 354
    .line 355
    .line 356
    move-result v12

    .line 357
    iput v12, v2, Lxv0;->o:I

    .line 358
    .line 359
    sget v12, Lkn0;->MenuItem_android_numericShortcut:I

    .line 360
    .line 361
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 362
    .line 363
    .line 364
    move-result-object v12

    .line 365
    if-nez v12, :cond_c

    .line 366
    .line 367
    move v12, v7

    .line 368
    goto :goto_5

    .line 369
    :cond_c
    invoke-virtual {v12, v7}, Ljava/lang/String;->charAt(I)C

    .line 370
    .line 371
    .line 372
    move-result v12

    .line 373
    :goto_5
    iput-char v12, v2, Lxv0;->p:C

    .line 374
    .line 375
    sget v12, Lkn0;->MenuItem_numericModifiers:I

    .line 376
    .line 377
    invoke-virtual {v3, v12, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 378
    .line 379
    .line 380
    move-result v12

    .line 381
    iput v12, v2, Lxv0;->q:I

    .line 382
    .line 383
    sget v12, Lkn0;->MenuItem_android_checkable:I

    .line 384
    .line 385
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 386
    .line 387
    .line 388
    move-result v12

    .line 389
    if-eqz v12, :cond_d

    .line 390
    .line 391
    sget v12, Lkn0;->MenuItem_android_checkable:I

    .line 392
    .line 393
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 394
    .line 395
    .line 396
    move-result v12

    .line 397
    iput v12, v2, Lxv0;->r:I

    .line 398
    .line 399
    goto :goto_6

    .line 400
    :cond_d
    iget v12, v2, Lxv0;->e:I

    .line 401
    .line 402
    iput v12, v2, Lxv0;->r:I

    .line 403
    .line 404
    :goto_6
    sget v12, Lkn0;->MenuItem_android_checked:I

    .line 405
    .line 406
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 407
    .line 408
    .line 409
    move-result v12

    .line 410
    iput-boolean v12, v2, Lxv0;->s:Z

    .line 411
    .line 412
    sget v12, Lkn0;->MenuItem_android_visible:I

    .line 413
    .line 414
    iget-boolean v13, v2, Lxv0;->f:Z

    .line 415
    .line 416
    invoke-virtual {v3, v12, v13}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 417
    .line 418
    .line 419
    move-result v12

    .line 420
    iput-boolean v12, v2, Lxv0;->t:Z

    .line 421
    .line 422
    sget v12, Lkn0;->MenuItem_android_enabled:I

    .line 423
    .line 424
    iget-boolean v13, v2, Lxv0;->g:Z

    .line 425
    .line 426
    invoke-virtual {v3, v12, v13}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 427
    .line 428
    .line 429
    move-result v12

    .line 430
    iput-boolean v12, v2, Lxv0;->u:Z

    .line 431
    .line 432
    sget v12, Lkn0;->MenuItem_showAsAction:I

    .line 433
    .line 434
    const/4 v13, -0x1

    .line 435
    invoke-virtual {v3, v12, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 436
    .line 437
    .line 438
    move-result v12

    .line 439
    iput v12, v2, Lxv0;->v:I

    .line 440
    .line 441
    sget v12, Lkn0;->MenuItem_android_onClick:I

    .line 442
    .line 443
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 444
    .line 445
    .line 446
    move-result-object v12

    .line 447
    iput-object v12, v2, Lxv0;->y:Ljava/lang/String;

    .line 448
    .line 449
    sget v12, Lkn0;->MenuItem_actionLayout:I

    .line 450
    .line 451
    invoke-virtual {v3, v12, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 452
    .line 453
    .line 454
    move-result v12

    .line 455
    iput v12, v2, Lxv0;->w:I

    .line 456
    .line 457
    sget v12, Lkn0;->MenuItem_actionViewClass:I

    .line 458
    .line 459
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 460
    .line 461
    .line 462
    move-result-object v12

    .line 463
    iput-object v12, v2, Lxv0;->x:Ljava/lang/String;

    .line 464
    .line 465
    sget v12, Lkn0;->MenuItem_actionProviderClass:I

    .line 466
    .line 467
    invoke-virtual {v3, v12}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 468
    .line 469
    .line 470
    move-result-object v12

    .line 471
    if-eqz v12, :cond_e

    .line 472
    .line 473
    move v14, v6

    .line 474
    goto :goto_7

    .line 475
    :cond_e
    move v14, v7

    .line 476
    :goto_7
    if-eqz v14, :cond_f

    .line 477
    .line 478
    iget v4, v2, Lxv0;->w:I

    .line 479
    .line 480
    if-nez v4, :cond_f

    .line 481
    .line 482
    iget-object v4, v2, Lxv0;->x:Ljava/lang/String;

    .line 483
    .line 484
    if-nez v4, :cond_f

    .line 485
    .line 486
    sget-object v4, Lyv0;->f:[Ljava/lang/Class;

    .line 487
    .line 488
    iget-object v14, v0, Lyv0;->b:[Ljava/lang/Object;

    .line 489
    .line 490
    invoke-virtual {v2, v12, v4, v14}, Lxv0;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 491
    .line 492
    .line 493
    move-result-object v4

    .line 494
    check-cast v4, Lq2;

    .line 495
    .line 496
    iput-object v4, v2, Lxv0;->z:Lq2;

    .line 497
    .line 498
    goto :goto_8

    .line 499
    :cond_f
    if-eqz v14, :cond_10

    .line 500
    .line 501
    const-string v4, "SupportMenuInflater"

    .line 502
    .line 503
    const-string v12, "Ignoring attribute \'actionProviderClass\'. Action view already specified."

    .line 504
    .line 505
    invoke-static {v4, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    .line 507
    .line 508
    :cond_10
    iput-object v8, v2, Lxv0;->z:Lq2;

    .line 509
    .line 510
    :goto_8
    sget v4, Lkn0;->MenuItem_contentDescription:I

    .line 511
    .line 512
    invoke-virtual {v3, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    .line 513
    .line 514
    .line 515
    move-result-object v4

    .line 516
    iput-object v4, v2, Lxv0;->A:Ljava/lang/CharSequence;

    .line 517
    .line 518
    sget v4, Lkn0;->MenuItem_tooltipText:I

    .line 519
    .line 520
    invoke-virtual {v3, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    .line 521
    .line 522
    .line 523
    move-result-object v4

    .line 524
    iput-object v4, v2, Lxv0;->B:Ljava/lang/CharSequence;

    .line 525
    .line 526
    sget v4, Lkn0;->MenuItem_iconTintMode:I

    .line 527
    .line 528
    invoke-virtual {v3, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 529
    .line 530
    .line 531
    move-result v4

    .line 532
    if-eqz v4, :cond_11

    .line 533
    .line 534
    sget v4, Lkn0;->MenuItem_iconTintMode:I

    .line 535
    .line 536
    invoke-virtual {v3, v4, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 537
    .line 538
    .line 539
    move-result v4

    .line 540
    iget-object v12, v2, Lxv0;->D:Landroid/graphics/PorterDuff$Mode;

    .line 541
    .line 542
    invoke-static {v4, v12}, Lzp;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    .line 543
    .line 544
    .line 545
    move-result-object v4

    .line 546
    iput-object v4, v2, Lxv0;->D:Landroid/graphics/PorterDuff$Mode;

    .line 547
    .line 548
    goto :goto_9

    .line 549
    :cond_11
    iput-object v8, v2, Lxv0;->D:Landroid/graphics/PorterDuff$Mode;

    .line 550
    .line 551
    :goto_9
    sget v4, Lkn0;->MenuItem_iconTint:I

    .line 552
    .line 553
    invoke-virtual {v3, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 554
    .line 555
    .line 556
    move-result v4

    .line 557
    if-eqz v4, :cond_13

    .line 558
    .line 559
    sget v4, Lkn0;->MenuItem_iconTint:I

    .line 560
    .line 561
    invoke-virtual {v3, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 562
    .line 563
    .line 564
    move-result v12

    .line 565
    if-eqz v12, :cond_12

    .line 566
    .line 567
    invoke-virtual {v3, v4, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 568
    .line 569
    .line 570
    move-result v12

    .line 571
    if-eqz v12, :cond_12

    .line 572
    .line 573
    invoke-static {v15, v12}, Lkw1;->a(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 574
    .line 575
    .line 576
    move-result-object v12

    .line 577
    if-eqz v12, :cond_12

    .line 578
    .line 579
    goto :goto_a

    .line 580
    :cond_12
    invoke-virtual {v3, v4}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    .line 581
    .line 582
    .line 583
    move-result-object v12

    .line 584
    :goto_a
    iput-object v12, v2, Lxv0;->C:Landroid/content/res/ColorStateList;

    .line 585
    .line 586
    goto :goto_b

    .line 587
    :cond_13
    iput-object v8, v2, Lxv0;->C:Landroid/content/res/ColorStateList;

    .line 588
    .line 589
    :goto_b
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    .line 590
    .line 591
    .line 592
    iput-boolean v7, v2, Lxv0;->h:Z

    .line 593
    .line 594
    goto/16 :goto_3

    .line 595
    .line 596
    :cond_14
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 597
    .line 598
    .line 599
    move-result v4

    .line 600
    if-eqz v4, :cond_15

    .line 601
    .line 602
    iput-boolean v6, v2, Lxv0;->h:Z

    .line 603
    .line 604
    iget v3, v2, Lxv0;->b:I

    .line 605
    .line 606
    iget v4, v2, Lxv0;->i:I

    .line 607
    .line 608
    iget v12, v2, Lxv0;->j:I

    .line 609
    .line 610
    iget-object v13, v2, Lxv0;->k:Ljava/lang/CharSequence;

    .line 611
    .line 612
    invoke-interface {v14, v3, v4, v12, v13}, Landroid/view/Menu;->addSubMenu(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;

    .line 613
    .line 614
    .line 615
    move-result-object v3

    .line 616
    invoke-interface {v3}, Landroid/view/SubMenu;->getItem()Landroid/view/MenuItem;

    .line 617
    .line 618
    .line 619
    move-result-object v4

    .line 620
    invoke-virtual {v2, v4}, Lxv0;->b(Landroid/view/MenuItem;)V

    .line 621
    .line 622
    .line 623
    move-object/from16 v4, p1

    .line 624
    .line 625
    invoke-virtual {v0, v4, v1, v3}, Lyv0;->b(Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/view/Menu;)V

    .line 626
    .line 627
    .line 628
    goto :goto_c

    .line 629
    :cond_15
    move-object/from16 v4, p1

    .line 630
    .line 631
    move-object v11, v3

    .line 632
    move v10, v6

    .line 633
    :goto_c
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 634
    .line 635
    .line 636
    move-result v3

    .line 637
    const/4 v4, 0x2

    .line 638
    goto/16 :goto_2

    .line 639
    .line 640
    :cond_16
    const-string v0, "Unexpected end of document"

    .line 641
    .line 642
    invoke-static {v0}, Loy;->h(Ljava/lang/String;)V

    .line 643
    .line 644
    .line 645
    :cond_17
    return-void

    .line 646
    :cond_18
    move-object/from16 v4, p1

    .line 647
    .line 648
    goto/16 :goto_0
.end method

.method public final inflate(ILandroid/view/Menu;)V
    .locals 3

    .line 1
    const-string v0, "Error inflating menu XML"

    .line 2
    .line 3
    instance-of v1, p2, Lhe0;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    invoke-super {p0, p1, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const/4 v1, 0x0

    .line 12
    :try_start_0
    iget-object v2, p0, Lyv0;->c:Landroid/content/Context;

    .line 13
    .line 14
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getLayout(I)Landroid/content/res/XmlResourceParser;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {p0, v1, p1, p2}, Lyv0;->b(Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/view/Menu;)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    .line 28
    .line 29
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto :goto_2

    .line 35
    :catch_0
    move-exception p0

    .line 36
    goto :goto_0

    .line 37
    :catch_1
    move-exception p0

    .line 38
    goto :goto_1

    .line 39
    :goto_0
    :try_start_1
    new-instance p1, Landroid/view/InflateException;

    .line 40
    .line 41
    invoke-direct {p1, v0, p0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 42
    .line 43
    .line 44
    throw p1

    .line 45
    :goto_1
    new-instance p1, Landroid/view/InflateException;

    .line 46
    .line 47
    invoke-direct {p1, v0, p0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 48
    .line 49
    .line 50
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    :goto_2
    if-eqz v1, :cond_1

    .line 52
    .line 53
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 54
    .line 55
    .line 56
    :cond_1
    throw p0
.end method
