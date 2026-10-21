.class public final Luv1;
.super Lp61;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic j:I

.field public final k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljv;Lyw0;I)V
    .locals 0

    .line 1
    iput p3, p0, Luv1;->j:I

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    packed-switch p3, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iput-object p2, p0, Luv1;->k:Ljava/lang/Object;

    .line 8
    .line 9
    const-string p2, "com.google.android.gms.fido.fido2.api.IBooleanCallback"

    .line 10
    .line 11
    invoke-direct {p0, p2, p1}, Lp61;-><init>(Ljava/lang/String;I)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :pswitch_0
    iput-object p2, p0, Luv1;->k:Ljava/lang/Object;

    .line 16
    .line 17
    const-string p2, "com.google.android.gms.fido.fido2.api.ICredentialListCallback"

    .line 18
    .line 19
    invoke-direct {p0, p2, p1}, Lp61;-><init>(Ljava/lang/String;I)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lnw1;Lpg0;)V
    .locals 0

    const/4 p1, 0x4

    iput p1, p0, Luv1;->j:I

    .line 25
    iput-object p2, p0, Luv1;->k:Ljava/lang/Object;

    .line 26
    const-string p1, "com.google.android.gms.phenotype.internal.IFlagUpdateListener"

    const/4 p2, 0x2

    invoke-direct {p0, p1, p2}, Lp61;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Lnw1;Lyw0;)V
    .locals 0

    const/4 p1, 0x0

    iput p1, p0, Luv1;->j:I

    .line 27
    iput-object p2, p0, Luv1;->k:Ljava/lang/Object;

    .line 28
    const-string p1, "com.google.android.gms.phenotype.internal.IGetStorageInfoCallbacks"

    const/4 p2, 0x2

    invoke-direct {p0, p1, p2}, Lp61;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Lyw0;)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Luv1;->j:I

    .line 23
    const-string v0, "com.google.android.gms.phenotype.internal.IPhenotypeCallbacks"

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lp61;-><init>(Ljava/lang/String;I)V

    .line 24
    iput-object p1, p0, Luv1;->k:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final N(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 5

    .line 1
    iget v0, p0, Luv1;->j:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x2

    .line 5
    const/4 v3, 0x1

    .line 6
    const/4 v4, 0x0

    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    if-ne p1, v2, :cond_0

    .line 11
    .line 12
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 17
    .line 18
    .line 19
    new-instance p2, Lie;

    .line 20
    .line 21
    invoke-direct {p2, p0, p1}, Lie;-><init>(Luv1;[B)V

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Luv1;->k:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Lpg0;

    .line 27
    .line 28
    new-instance p1, Ll2;

    .line 29
    .line 30
    const/16 p3, 0xc

    .line 31
    .line 32
    invoke-direct {p1, p0, p2, p3, v4}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 33
    .line 34
    .line 35
    iget-object p0, p0, Lpg0;->a:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast p0, Lx00;

    .line 38
    .line 39
    invoke-virtual {p0, p1}, Lx00;->execute(Ljava/lang/Runnable;)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    move v3, v4

    .line 44
    :goto_0
    return v3

    .line 45
    :pswitch_0
    iget-object p0, p0, Luv1;->k:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p0, Lyw0;

    .line 48
    .line 49
    if-eq p1, v3, :cond_2

    .line 50
    .line 51
    if-eq p1, v2, :cond_1

    .line 52
    .line 53
    move v3, v4

    .line 54
    goto :goto_2

    .line 55
    :cond_1
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 56
    .line 57
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 62
    .line 63
    sget-object v0, Lo4;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 64
    .line 65
    invoke-static {p2, v0}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    check-cast v0, Lo4;

    .line 70
    .line 71
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 72
    .line 73
    .line 74
    new-instance p2, Lh4;

    .line 75
    .line 76
    invoke-direct {p2, p1}, Lh4;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0, p2}, Lyw0;->c(Ljava/lang/Exception;)Z

    .line 80
    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_2
    sget-object p1, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 84
    .line 85
    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    sget-object v0, Lo4;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 90
    .line 91
    invoke-static {p2, v0}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    check-cast v0, Lo4;

    .line 96
    .line 97
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0, p1}, Lyw0;->b(Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    :goto_1
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 104
    .line 105
    .line 106
    :goto_2
    return v3

    .line 107
    :pswitch_1
    iget-object p0, p0, Luv1;->k:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast p0, Lyw0;

    .line 110
    .line 111
    if-eq p1, v3, :cond_4

    .line 112
    .line 113
    if-eq p1, v2, :cond_3

    .line 114
    .line 115
    move v3, v4

    .line 116
    goto :goto_4

    .line 117
    :cond_3
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 118
    .line 119
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 124
    .line 125
    sget-object v0, Lo4;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 126
    .line 127
    invoke-static {p2, v0}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    check-cast v0, Lo4;

    .line 132
    .line 133
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 134
    .line 135
    .line 136
    new-instance p2, Lh4;

    .line 137
    .line 138
    invoke-direct {p2, p1}, Lh4;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {p0, p2}, Lyw0;->c(Ljava/lang/Exception;)Z

    .line 142
    .line 143
    .line 144
    goto :goto_3

    .line 145
    :cond_4
    sget-object p1, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 146
    .line 147
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 148
    .line 149
    .line 150
    move-result p1

    .line 151
    if-eqz p1, :cond_5

    .line 152
    .line 153
    move v4, v3

    .line 154
    :cond_5
    sget-object p1, Lo4;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 155
    .line 156
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    check-cast p1, Lo4;

    .line 161
    .line 162
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 163
    .line 164
    .line 165
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    invoke-virtual {p0, p1}, Lyw0;->b(Ljava/lang/Object;)V

    .line 170
    .line 171
    .line 172
    :goto_3
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 173
    .line 174
    .line 175
    :goto_4
    return v3

    .line 176
    :pswitch_2
    iget-object p0, p0, Luv1;->k:Ljava/lang/Object;

    .line 177
    .line 178
    check-cast p0, Lyw0;

    .line 179
    .line 180
    packed-switch p1, :pswitch_data_1

    .line 181
    .line 182
    .line 183
    move v3, v4

    .line 184
    goto/16 :goto_5

    .line 185
    .line 186
    :pswitch_3
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 187
    .line 188
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 189
    .line 190
    .line 191
    move-result-object p1

    .line 192
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 193
    .line 194
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 195
    .line 196
    .line 197
    move-result-wide v0

    .line 198
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 199
    .line 200
    .line 201
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 202
    .line 203
    .line 204
    move-result-object p2

    .line 205
    invoke-static {p1, p2, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 206
    .line 207
    .line 208
    goto/16 :goto_5

    .line 209
    .line 210
    :pswitch_4
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 211
    .line 212
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 213
    .line 214
    .line 215
    move-result-object p1

    .line 216
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 217
    .line 218
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 219
    .line 220
    .line 221
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 222
    .line 223
    .line 224
    goto/16 :goto_5

    .line 225
    .line 226
    :pswitch_5
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 227
    .line 228
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 229
    .line 230
    .line 231
    move-result-object p1

    .line 232
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 233
    .line 234
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 235
    .line 236
    .line 237
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 238
    .line 239
    .line 240
    goto/16 :goto_5

    .line 241
    .line 242
    :pswitch_6
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 243
    .line 244
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 245
    .line 246
    .line 247
    move-result-object p1

    .line 248
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 249
    .line 250
    sget-object p3, Ldv1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 251
    .line 252
    invoke-static {p2, p3}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 253
    .line 254
    .line 255
    move-result-object p3

    .line 256
    check-cast p3, Ldv1;

    .line 257
    .line 258
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 259
    .line 260
    .line 261
    invoke-static {p1, p3, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 262
    .line 263
    .line 264
    goto/16 :goto_5

    .line 265
    .line 266
    :pswitch_7
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 267
    .line 268
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 269
    .line 270
    .line 271
    move-result-object p1

    .line 272
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 273
    .line 274
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 275
    .line 276
    .line 277
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 278
    .line 279
    .line 280
    goto/16 :goto_5

    .line 281
    .line 282
    :pswitch_8
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 283
    .line 284
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 285
    .line 286
    .line 287
    move-result-object p1

    .line 288
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 289
    .line 290
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 291
    .line 292
    .line 293
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 294
    .line 295
    .line 296
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 297
    .line 298
    .line 299
    goto/16 :goto_5

    .line 300
    .line 301
    :pswitch_9
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 302
    .line 303
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 304
    .line 305
    .line 306
    move-result-object p1

    .line 307
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 308
    .line 309
    sget-object p3, Lfu1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 310
    .line 311
    invoke-static {p2, p3}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 312
    .line 313
    .line 314
    move-result-object p3

    .line 315
    check-cast p3, Lfu1;

    .line 316
    .line 317
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 318
    .line 319
    .line 320
    invoke-static {p1, p3, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 321
    .line 322
    .line 323
    goto/16 :goto_5

    .line 324
    .line 325
    :pswitch_a
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 326
    .line 327
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 328
    .line 329
    .line 330
    move-result-object p1

    .line 331
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 332
    .line 333
    sget-object p3, Lvu1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 334
    .line 335
    invoke-static {p2, p3}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 336
    .line 337
    .line 338
    move-result-object p3

    .line 339
    check-cast p3, Lvu1;

    .line 340
    .line 341
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 342
    .line 343
    .line 344
    invoke-static {p1, p3, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 345
    .line 346
    .line 347
    goto/16 :goto_5

    .line 348
    .line 349
    :pswitch_b
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 350
    .line 351
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 352
    .line 353
    .line 354
    move-result-object p1

    .line 355
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 356
    .line 357
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 358
    .line 359
    .line 360
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 361
    .line 362
    .line 363
    goto/16 :goto_5

    .line 364
    .line 365
    :pswitch_c
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 366
    .line 367
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 368
    .line 369
    .line 370
    move-result-object p1

    .line 371
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 372
    .line 373
    sget-object p3, Lju1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 374
    .line 375
    invoke-static {p2, p3}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 376
    .line 377
    .line 378
    move-result-object p3

    .line 379
    check-cast p3, Lju1;

    .line 380
    .line 381
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 382
    .line 383
    .line 384
    invoke-static {p1, p3, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 385
    .line 386
    .line 387
    goto :goto_5

    .line 388
    :pswitch_d
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 389
    .line 390
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 391
    .line 392
    .line 393
    move-result-object p1

    .line 394
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 395
    .line 396
    sget-object p3, Lpu1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 397
    .line 398
    invoke-static {p2, p3}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 399
    .line 400
    .line 401
    move-result-object p3

    .line 402
    check-cast p3, Lpu1;

    .line 403
    .line 404
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 405
    .line 406
    .line 407
    invoke-static {p1, p3, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 408
    .line 409
    .line 410
    goto :goto_5

    .line 411
    :pswitch_e
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 412
    .line 413
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 414
    .line 415
    .line 416
    move-result-object p1

    .line 417
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 418
    .line 419
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 420
    .line 421
    .line 422
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 423
    .line 424
    .line 425
    goto :goto_5

    .line 426
    :pswitch_f
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 427
    .line 428
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 429
    .line 430
    .line 431
    move-result-object p1

    .line 432
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 433
    .line 434
    sget-object p3, Lfu1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 435
    .line 436
    invoke-static {p2, p3}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 437
    .line 438
    .line 439
    move-result-object p3

    .line 440
    check-cast p3, Lfu1;

    .line 441
    .line 442
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 443
    .line 444
    .line 445
    invoke-static {p1, p3, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 446
    .line 447
    .line 448
    goto :goto_5

    .line 449
    :pswitch_10
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 450
    .line 451
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 452
    .line 453
    .line 454
    move-result-object p1

    .line 455
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 456
    .line 457
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 458
    .line 459
    .line 460
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 461
    .line 462
    .line 463
    goto :goto_5

    .line 464
    :pswitch_11
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 465
    .line 466
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 467
    .line 468
    .line 469
    move-result-object p1

    .line 470
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 471
    .line 472
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 473
    .line 474
    .line 475
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 476
    .line 477
    .line 478
    goto :goto_5

    .line 479
    :pswitch_12
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 480
    .line 481
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 482
    .line 483
    .line 484
    move-result-object p1

    .line 485
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 486
    .line 487
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 488
    .line 489
    .line 490
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 491
    .line 492
    .line 493
    :goto_5
    return v3

    .line 494
    :pswitch_13
    if-ne p1, v2, :cond_7

    .line 495
    .line 496
    sget-object p1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 497
    .line 498
    invoke-static {p2, p1}, Lgx1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 499
    .line 500
    .line 501
    move-result-object p1

    .line 502
    check-cast p1, Lcom/google/android/gms/common/api/Status;

    .line 503
    .line 504
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    .line 505
    .line 506
    .line 507
    move-result-object p3

    .line 508
    invoke-static {p2}, Lgx1;->b(Landroid/os/Parcel;)V

    .line 509
    .line 510
    .line 511
    iget-object p0, p0, Luv1;->k:Ljava/lang/Object;

    .line 512
    .line 513
    check-cast p0, Lyw0;

    .line 514
    .line 515
    iget p2, p1, Lcom/google/android/gms/common/api/Status;->c:I

    .line 516
    .line 517
    if-gtz p2, :cond_6

    .line 518
    .line 519
    :try_start_0
    sget-object p2, Ltq1;->b:Ltq1;

    .line 520
    .line 521
    sget p2, Lt23;->a:I

    .line 522
    .line 523
    sget-object p2, Ltq1;->c:Ltq1;

    .line 524
    .line 525
    invoke-static {p3, p2}, Lz22;->u([BLtq1;)Lz22;

    .line 526
    .line 527
    .line 528
    move-result-object p2
    :try_end_0
    .catch Llr1; {:try_start_0 .. :try_end_0} :catch_0

    .line 529
    invoke-static {p1, p2, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 530
    .line 531
    .line 532
    goto :goto_6

    .line 533
    :catch_0
    move-exception p1

    .line 534
    invoke-virtual {p0, p1}, Lyw0;->a(Ljava/lang/Exception;)V

    .line 535
    .line 536
    .line 537
    goto :goto_6

    .line 538
    :cond_6
    invoke-static {p1, v1, p0}, Lsc2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lyw0;)V

    .line 539
    .line 540
    .line 541
    goto :goto_6

    .line 542
    :cond_7
    move v3, v4

    .line 543
    :goto_6
    return v3

    .line 544
    nop

    .line 545
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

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
    :pswitch_data_1
    .packed-switch 0x1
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
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method
