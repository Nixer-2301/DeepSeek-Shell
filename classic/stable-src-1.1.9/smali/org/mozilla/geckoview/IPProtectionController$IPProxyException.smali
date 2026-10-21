.class public Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
.super Ljava/lang/RuntimeException;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IPProxyException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/IPProtectionController$IPProxyException$Code;
    }
.end annotation


# static fields
.field public static final ERROR_ACTIVATION_CANCELED:I = -0x6

.field public static final ERROR_AUTH_REQUIRED:I = -0xc

.field public static final ERROR_CATASTROPHIC:I = -0x7

.field public static final ERROR_CONNECTION_FAILED:I = -0x10

.field public static final ERROR_ENROLLMENT_FAILED:I = -0xd

.field public static final ERROR_GENERIC:I = -0x9

.field public static final ERROR_INTERNAL:I = -0x12

.field public static final ERROR_INVALID_RESPONSE:I = -0xf

.field public static final ERROR_NETWORK:I = -0x2

.field public static final ERROR_NOT_ENTITLED:I = -0x13

.field public static final ERROR_NOT_READY:I = -0xa

.field public static final ERROR_NO_AUTH_PROVIDER:I = -0xe

.field public static final ERROR_NO_GPI_PROVIDER:I = -0x14

.field public static final ERROR_NO_GPI_TOKEN:I = -0x15

.field public static final ERROR_PASS_UNAVAILABLE:I = -0x4

.field public static final ERROR_QUOTA_EXHAUSTED:I = -0xb

.field public static final ERROR_SERVERLIST_UNAVAILABLE:I = -0x11

.field public static final ERROR_SERVER_NOT_FOUND:I = -0x5

.field public static final ERROR_TIMEOUT:I = -0x3

.field public static final ERROR_UNKNOWN:I = -0x1

.field public static final ERROR_VPN_UNAVAILABLE:I = -0x8


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;->code:I

    .line 5
    .line 6
    return-void
.end method

.method public static fromErrorString(Ljava/lang/String;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
    .locals 2

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    const-string p0, ""

    .line 5
    .line 6
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    const/4 v1, -0x1

    .line 11
    sparse-switch v0, :sswitch_data_0

    .line 12
    .line 13
    .line 14
    :goto_1
    move p0, v1

    .line 15
    goto/16 :goto_2

    .line 16
    .line 17
    :sswitch_0
    const-string v0, "enrollment_failed"

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-nez p0, :cond_1

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_1
    const/16 p0, 0x18

    .line 27
    .line 28
    goto/16 :goto_2

    .line 29
    .line 30
    :sswitch_1
    const-string v0, "connection-failed"

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-nez p0, :cond_2

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_2
    const/16 p0, 0x17

    .line 40
    .line 41
    goto/16 :goto_2

    .line 42
    .line 43
    :sswitch_2
    const-string v0, "invalid_response"

    .line 44
    .line 45
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    if-nez p0, :cond_3

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_3
    const/16 p0, 0x16

    .line 53
    .line 54
    goto/16 :goto_2

    .line 55
    .line 56
    :sswitch_3
    const-string v0, "missing-abort-controller"

    .line 57
    .line 58
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result p0

    .line 62
    if-nez p0, :cond_4

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_4
    const/16 p0, 0x15

    .line 66
    .line 67
    goto/16 :goto_2

    .line 68
    .line 69
    :sswitch_4
    const-string v0, "no_gpi_provider"

    .line 70
    .line 71
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-nez p0, :cond_5

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_5
    const/16 p0, 0x14

    .line 79
    .line 80
    goto/16 :goto_2

    .line 81
    .line 82
    :sswitch_5
    const-string v0, "unexpected_status"

    .line 83
    .line 84
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result p0

    .line 88
    if-nez p0, :cond_6

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_6
    const/16 p0, 0x13

    .line 92
    .line 93
    goto/16 :goto_2

    .line 94
    .line 95
    :sswitch_6
    const-string v0, "unauthorized"

    .line 96
    .line 97
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result p0

    .line 101
    if-nez p0, :cond_7

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :cond_7
    const/16 p0, 0x12

    .line 105
    .line 106
    goto/16 :goto_2

    .line 107
    .line 108
    :sswitch_7
    const-string v0, "no_auth_provider"

    .line 109
    .line 110
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result p0

    .line 114
    if-nez p0, :cond_8

    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_8
    const/16 p0, 0x11

    .line 118
    .line 119
    goto/16 :goto_2

    .line 120
    .line 121
    :sswitch_8
    const-string v0, "not_entitled"

    .line 122
    .line 123
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result p0

    .line 127
    if-nez p0, :cond_9

    .line 128
    .line 129
    goto :goto_1

    .line 130
    :cond_9
    const/16 p0, 0x10

    .line 131
    .line 132
    goto/16 :goto_2

    .line 133
    .line 134
    :sswitch_9
    const-string v0, "missing-activation-promise"

    .line 135
    .line 136
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    move-result p0

    .line 140
    if-nez p0, :cond_a

    .line 141
    .line 142
    goto/16 :goto_1

    .line 143
    .line 144
    :cond_a
    const/16 p0, 0xf

    .line 145
    .line 146
    goto/16 :goto_2

    .line 147
    .line 148
    :sswitch_a
    const-string v0, "timeout-error"

    .line 149
    .line 150
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result p0

    .line 154
    if-nez p0, :cond_b

    .line 155
    .line 156
    goto/16 :goto_1

    .line 157
    .line 158
    :cond_b
    const/16 p0, 0xe

    .line 159
    .line 160
    goto/16 :goto_2

    .line 161
    .line 162
    :sswitch_b
    const-string v0, "no_gpi_token"

    .line 163
    .line 164
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 165
    .line 166
    .line 167
    move-result p0

    .line 168
    if-nez p0, :cond_c

    .line 169
    .line 170
    goto/16 :goto_1

    .line 171
    .line 172
    :cond_c
    const/16 p0, 0xd

    .line 173
    .line 174
    goto/16 :goto_2

    .line 175
    .line 176
    :sswitch_c
    const-string v0, "login_needed"

    .line 177
    .line 178
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    move-result p0

    .line 182
    if-nez p0, :cond_d

    .line 183
    .line 184
    goto/16 :goto_1

    .line 185
    .line 186
    :cond_d
    const/16 p0, 0xc

    .line 187
    .line 188
    goto/16 :goto_2

    .line 189
    .line 190
    :sswitch_d
    const-string v0, "parse_error"

    .line 191
    .line 192
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result p0

    .line 196
    if-nez p0, :cond_e

    .line 197
    .line 198
    goto/16 :goto_1

    .line 199
    .line 200
    :cond_e
    const/16 p0, 0xb

    .line 201
    .line 202
    goto/16 :goto_2

    .line 203
    .line 204
    :sswitch_e
    const-string v0, "vpn-unavailable"

    .line 205
    .line 206
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    move-result p0

    .line 210
    if-nez p0, :cond_f

    .line 211
    .line 212
    goto/16 :goto_1

    .line 213
    .line 214
    :cond_f
    const/16 p0, 0xa

    .line 215
    .line 216
    goto/16 :goto_2

    .line 217
    .line 218
    :sswitch_f
    const-string v0, "catastrophic-error"

    .line 219
    .line 220
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    move-result p0

    .line 224
    if-nez p0, :cond_10

    .line 225
    .line 226
    goto/16 :goto_1

    .line 227
    .line 228
    :cond_10
    const/16 p0, 0x9

    .line 229
    .line 230
    goto/16 :goto_2

    .line 231
    .line 232
    :sswitch_10
    const-string v0, "activation-canceled"

    .line 233
    .line 234
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    move-result p0

    .line 238
    if-nez p0, :cond_11

    .line 239
    .line 240
    goto/16 :goto_1

    .line 241
    .line 242
    :cond_11
    const/16 p0, 0x8

    .line 243
    .line 244
    goto/16 :goto_2

    .line 245
    .line 246
    :sswitch_11
    const-string v0, "generic-error"

    .line 247
    .line 248
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result p0

    .line 252
    if-nez p0, :cond_12

    .line 253
    .line 254
    goto/16 :goto_1

    .line 255
    .line 256
    :cond_12
    const/4 p0, 0x7

    .line 257
    goto :goto_2

    .line 258
    :sswitch_12
    const-string v0, "not-ready-error"

    .line 259
    .line 260
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    move-result p0

    .line 264
    if-nez p0, :cond_13

    .line 265
    .line 266
    goto/16 :goto_1

    .line 267
    .line 268
    :cond_13
    const/4 p0, 0x6

    .line 269
    goto :goto_2

    .line 270
    :sswitch_13
    const-string v0, "missing-pass"

    .line 271
    .line 272
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 273
    .line 274
    .line 275
    move-result p0

    .line 276
    if-nez p0, :cond_14

    .line 277
    .line 278
    goto/16 :goto_1

    .line 279
    .line 280
    :cond_14
    const/4 p0, 0x5

    .line 281
    goto :goto_2

    .line 282
    :sswitch_14
    const-string v0, "server-not-found"

    .line 283
    .line 284
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 285
    .line 286
    .line 287
    move-result p0

    .line 288
    if-nez p0, :cond_15

    .line 289
    .line 290
    goto/16 :goto_1

    .line 291
    .line 292
    :cond_15
    const/4 p0, 0x4

    .line 293
    goto :goto_2

    .line 294
    :sswitch_15
    const-string v0, "serverlist-unavailable"

    .line 295
    .line 296
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    move-result p0

    .line 300
    if-nez p0, :cond_16

    .line 301
    .line 302
    goto/16 :goto_1

    .line 303
    .line 304
    :cond_16
    const/4 p0, 0x3

    .line 305
    goto :goto_2

    .line 306
    :sswitch_16
    const-string v0, "pass-unavailable"

    .line 307
    .line 308
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 309
    .line 310
    .line 311
    move-result p0

    .line 312
    if-nez p0, :cond_17

    .line 313
    .line 314
    goto/16 :goto_1

    .line 315
    .line 316
    :cond_17
    const/4 p0, 0x2

    .line 317
    goto :goto_2

    .line 318
    :sswitch_17
    const-string v0, "network-error"

    .line 319
    .line 320
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 321
    .line 322
    .line 323
    move-result p0

    .line 324
    if-nez p0, :cond_18

    .line 325
    .line 326
    goto/16 :goto_1

    .line 327
    .line 328
    :cond_18
    const/4 p0, 0x1

    .line 329
    goto :goto_2

    .line 330
    :sswitch_18
    const-string v0, "quota-exhausted"

    .line 331
    .line 332
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 333
    .line 334
    .line 335
    move-result p0

    .line 336
    if-nez p0, :cond_19

    .line 337
    .line 338
    goto/16 :goto_1

    .line 339
    .line 340
    :cond_19
    const/4 p0, 0x0

    .line 341
    :goto_2
    packed-switch p0, :pswitch_data_0

    .line 342
    .line 343
    .line 344
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 345
    .line 346
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 347
    .line 348
    .line 349
    return-object p0

    .line 350
    :pswitch_0
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 351
    .line 352
    const/16 v0, -0xd

    .line 353
    .line 354
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 355
    .line 356
    .line 357
    return-object p0

    .line 358
    :pswitch_1
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 359
    .line 360
    const/16 v0, -0x10

    .line 361
    .line 362
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 363
    .line 364
    .line 365
    return-object p0

    .line 366
    :pswitch_2
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 367
    .line 368
    const/16 v0, -0x14

    .line 369
    .line 370
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 371
    .line 372
    .line 373
    return-object p0

    .line 374
    :pswitch_3
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 375
    .line 376
    const/16 v0, -0xe

    .line 377
    .line 378
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 379
    .line 380
    .line 381
    return-object p0

    .line 382
    :pswitch_4
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 383
    .line 384
    const/16 v0, -0x13

    .line 385
    .line 386
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 387
    .line 388
    .line 389
    return-object p0

    .line 390
    :pswitch_5
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 391
    .line 392
    const/4 v0, -0x3

    .line 393
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 394
    .line 395
    .line 396
    return-object p0

    .line 397
    :pswitch_6
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 398
    .line 399
    const/16 v0, -0x15

    .line 400
    .line 401
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 402
    .line 403
    .line 404
    return-object p0

    .line 405
    :pswitch_7
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 406
    .line 407
    const/16 v0, -0xc

    .line 408
    .line 409
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 410
    .line 411
    .line 412
    return-object p0

    .line 413
    :pswitch_8
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 414
    .line 415
    const/16 v0, -0xf

    .line 416
    .line 417
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 418
    .line 419
    .line 420
    return-object p0

    .line 421
    :pswitch_9
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 422
    .line 423
    const/4 v0, -0x8

    .line 424
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 425
    .line 426
    .line 427
    return-object p0

    .line 428
    :pswitch_a
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 429
    .line 430
    const/4 v0, -0x7

    .line 431
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 432
    .line 433
    .line 434
    return-object p0

    .line 435
    :pswitch_b
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 436
    .line 437
    const/4 v0, -0x6

    .line 438
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 439
    .line 440
    .line 441
    return-object p0

    .line 442
    :pswitch_c
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 443
    .line 444
    const/16 v0, -0x9

    .line 445
    .line 446
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 447
    .line 448
    .line 449
    return-object p0

    .line 450
    :pswitch_d
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 451
    .line 452
    const/16 v0, -0xa

    .line 453
    .line 454
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 455
    .line 456
    .line 457
    return-object p0

    .line 458
    :pswitch_e
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 459
    .line 460
    const/16 v0, -0x12

    .line 461
    .line 462
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 463
    .line 464
    .line 465
    return-object p0

    .line 466
    :pswitch_f
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 467
    .line 468
    const/4 v0, -0x5

    .line 469
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 470
    .line 471
    .line 472
    return-object p0

    .line 473
    :pswitch_10
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 474
    .line 475
    const/16 v0, -0x11

    .line 476
    .line 477
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 478
    .line 479
    .line 480
    return-object p0

    .line 481
    :pswitch_11
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 482
    .line 483
    const/4 v0, -0x4

    .line 484
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 485
    .line 486
    .line 487
    return-object p0

    .line 488
    :pswitch_12
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 489
    .line 490
    const/4 v0, -0x2

    .line 491
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 492
    .line 493
    .line 494
    return-object p0

    .line 495
    :pswitch_13
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 496
    .line 497
    const/16 v0, -0xb

    .line 498
    .line 499
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 500
    .line 501
    .line 502
    return-object p0

    .line 503
    :sswitch_data_0
    .sparse-switch
        -0x7ea7d5cc -> :sswitch_18
        -0x7a1c9a57 -> :sswitch_17
        -0x75fe436c -> :sswitch_16
        -0x6cae191c -> :sswitch_15
        -0x5ff03a02 -> :sswitch_14
        -0x47190be8 -> :sswitch_13
        -0x42df2e9c -> :sswitch_12
        -0x3b870d6e -> :sswitch_11
        -0x3169a090 -> :sswitch_10
        -0x23d52b8a -> :sswitch_f
        -0x14f81b09 -> :sswitch_e
        -0x14c6c284 -> :sswitch_d
        -0x12a1a2b5 -> :sswitch_c
        -0x612bf64 -> :sswitch_b
        0x100ce69c -> :sswitch_a
        0x13981f2b -> :sswitch_9
        0x16df56e1 -> :sswitch_8
        0x17f470aa -> :sswitch_7
        0x250258f4 -> :sswitch_6
        0x452bd3a0 -> :sswitch_5
        0x4741d86e -> :sswitch_4
        0x49678be0 -> :sswitch_3
        0x4b879989 -> :sswitch_2
        0x5325aa0c -> :sswitch_1
        0x739a81d8 -> :sswitch_0
    .end sparse-switch

    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_e
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_8
        :pswitch_2
        :pswitch_e
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
