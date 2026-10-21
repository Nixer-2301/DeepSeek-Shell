.class public final Lcom/tom_roush/pdfbox/pdmodel/encryption/PublicKeySecurityHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/encryption/PublicKeyProtectionPolicy;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    throw p0
.end method

.method public static i(Ljava/lang/StringBuilder;Ls60;Ljava/security/cert/X509Certificate;Lc61;)V
    .locals 3

    .line 1
    iget-object v0, p1, Ls60;->c:Ld61;

    .line 2
    .line 3
    iget-object v0, v0, Ld61;->k:Ljava/math/BigInteger;

    .line 4
    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    invoke-virtual {p2}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    const/16 v1, 0x10

    .line 12
    .line 13
    if-eqz p2, :cond_0

    .line 14
    .line 15
    invoke-virtual {p2, v1}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const-string p2, "unknown"

    .line 21
    .line 22
    :goto_0
    const-string v2, "serial-#: rid "

    .line 23
    .line 24
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const-string v0, " vs. cert "

    .line 35
    .line 36
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string p2, " issuer: rid \'"

    .line 43
    .line 44
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    iget-object p1, p1, Ls60;->c:Ld61;

    .line 48
    .line 49
    iget-object p1, p1, Ld61;->j:Lb61;

    .line 50
    .line 51
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string p1, "\' vs. cert \'"

    .line 55
    .line 56
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    if-nez p3, :cond_1

    .line 60
    .line 61
    const-string p1, "null"

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_1
    iget-object p1, p3, Lc61;->c:Lgg;

    .line 65
    .line 66
    iget-object p1, p1, Lgg;->j:Luw0;

    .line 67
    .line 68
    iget-object p1, p1, Luw0;->m:Lb61;

    .line 69
    .line 70
    invoke-static {p1}, Lb61;->i(Ljava/lang/Object;)Lb61;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    const-string p1, "\' "

    .line 78
    .line 79
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    :cond_2
    return-void
.end method


# virtual methods
.method public final h(Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/encryption/DecryptionMaterial;)V
    .locals 22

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
    instance-of v3, v2, Lcom/tom_roush/pdfbox/pdmodel/encryption/PublicKeyDecryptionMaterial;

    .line 8
    .line 9
    if-eqz v3, :cond_15

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->Y0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 15
    .line 16
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->a(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/encryption/PDCryptFilterDictionary;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    const/4 v4, 0x0

    .line 21
    if-eqz v3, :cond_1

    .line 22
    .line 23
    iget-object v6, v3, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDCryptFilterDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 24
    .line 25
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 26
    .line 27
    const/16 v8, 0x28

    .line 28
    .line 29
    invoke-virtual {v6, v7, v4, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 30
    .line 31
    .line 32
    move-result v9

    .line 33
    if-eqz v9, :cond_1

    .line 34
    .line 35
    invoke-virtual {v6, v7, v4, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 36
    .line 37
    .line 38
    move-result v7

    .line 39
    int-to-short v7, v7

    .line 40
    iput-short v7, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->a:S

    .line 41
    .line 42
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->x1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 43
    .line 44
    invoke-virtual {v6, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    instance-of v7, v6, Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 49
    .line 50
    if-eqz v7, :cond_0

    .line 51
    .line 52
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 53
    .line 54
    iget-boolean v6, v6, Lcom/tom_roush/pdfbox/cos/COSBoolean;->c:Z

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_0
    const/4 v6, 0x1

    .line 58
    :goto_0
    iput-boolean v6, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->d:Z

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_1
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->c()I

    .line 62
    .line 63
    .line 64
    move-result v6

    .line 65
    if-eqz v6, :cond_2

    .line 66
    .line 67
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->c()I

    .line 68
    .line 69
    .line 70
    move-result v6

    .line 71
    int-to-short v6, v6

    .line 72
    iput-short v6, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->a:S

    .line 73
    .line 74
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->h()Z

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    iput-boolean v6, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->d:Z

    .line 79
    .line 80
    :cond_2
    :goto_1
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/encryption/PublicKeyDecryptionMaterial;

    .line 81
    .line 82
    :try_start_0
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PublicKeyDecryptionMaterial;->a()Ljava/security/cert/X509Certificate;

    .line 83
    .line 84
    .line 85
    move-result-object v6

    .line 86
    if-eqz v6, :cond_3

    .line 87
    .line 88
    new-instance v7, Lc61;

    .line 89
    .line 90
    invoke-virtual {v6}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 91
    .line 92
    .line 93
    move-result-object v8

    .line 94
    invoke-direct {v7, v8}, Lc61;-><init>([B)V

    .line 95
    .line 96
    .line 97
    goto :goto_2

    .line 98
    :cond_3
    move-object v7, v4

    .line 99
    :goto_2
    iget-object v8, v1, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 100
    .line 101
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->f4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 102
    .line 103
    invoke-virtual {v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 104
    .line 105
    .line 106
    move-result-object v8

    .line 107
    if-nez v8, :cond_4

    .line 108
    .line 109
    if-eqz v3, :cond_4

    .line 110
    .line 111
    iget-object v8, v3, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDCryptFilterDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 112
    .line 113
    invoke-virtual {v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 114
    .line 115
    .line 116
    move-result-object v8

    .line 117
    :cond_4
    if-eqz v8, :cond_14

    .line 118
    .line 119
    iget-object v9, v8, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 122
    .line 123
    .line 124
    move-result v10

    .line 125
    new-array v11, v10, [[B

    .line 126
    .line 127
    new-instance v12, Ljava/lang/StringBuilder;

    .line 128
    .line 129
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 130
    .line 131
    .line 132
    const/16 p2, 0x1

    .line 133
    .line 134
    const/4 v14, 0x0

    .line 135
    const/4 v15, 0x0

    .line 136
    const/16 v16, 0x0

    .line 137
    .line 138
    :goto_3
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 139
    .line 140
    .line 141
    move-result v5

    .line 142
    if-ge v14, v5, :cond_9

    .line 143
    .line 144
    invoke-virtual {v8, v14}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 149
    .line 150
    iget-object v5, v5, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 151
    .line 152
    new-instance v13, Lup0;

    .line 153
    .line 154
    invoke-direct {v13, v5}, Lup0;-><init>([B)V

    .line 155
    .line 156
    .line 157
    iget-object v13, v13, Lup0;->j:Ljava/lang/Object;

    .line 158
    .line 159
    check-cast v13, Lvn0;

    .line 160
    .line 161
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 162
    .line 163
    .line 164
    new-instance v1, Ljava/util/ArrayList;

    .line 165
    .line 166
    iget-object v13, v13, Lvn0;->j:Ljava/io/Serializable;

    .line 167
    .line 168
    check-cast v13, Ljava/util/ArrayList;

    .line 169
    .line 170
    invoke-direct {v1, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 174
    .line 175
    .line 176
    move-result v13

    .line 177
    move-object/from16 v18, v2

    .line 178
    .line 179
    const/4 v2, 0x0

    .line 180
    const/16 v17, 0x0

    .line 181
    .line 182
    :goto_4
    if-ge v2, v13, :cond_5

    .line 183
    .line 184
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v19

    .line 188
    add-int/lit8 v2, v2, 0x1

    .line 189
    .line 190
    move-object/from16 v20, v1

    .line 191
    .line 192
    move-object/from16 v1, v19

    .line 193
    .line 194
    check-cast v1, Lun0;

    .line 195
    .line 196
    move/from16 v19, v2

    .line 197
    .line 198
    iget-object v2, v1, Lun0;->a:Lrn0;

    .line 199
    .line 200
    if-nez v15, :cond_6

    .line 201
    .line 202
    invoke-interface {v2, v7}, Las0;->b(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v21

    .line 206
    if-eqz v21, :cond_6

    .line 207
    .line 208
    invoke-virtual/range {v18 .. v18}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PublicKeyDecryptionMaterial;->b()Ljava/security/Key;

    .line 209
    .line 210
    .line 211
    move-result-object v2

    .line 212
    check-cast v2, Ljava/security/PrivateKey;

    .line 213
    .line 214
    new-instance v4, Lk9;

    .line 215
    .line 216
    invoke-direct {v4, v2}, Lk9;-><init>(Ljava/security/PrivateKey;)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v1, v4}, Lun0;->a(Lk9;)[B

    .line 220
    .line 221
    .line 222
    move-result-object v1

    .line 223
    move/from16 v15, p2

    .line 224
    .line 225
    move-object v4, v1

    .line 226
    :cond_5
    move-object/from16 v17, v8

    .line 227
    .line 228
    goto :goto_6

    .line 229
    :cond_6
    add-int/lit8 v1, v17, 0x1

    .line 230
    .line 231
    if-eqz v6, :cond_7

    .line 232
    .line 233
    move-object/from16 v17, v8

    .line 234
    .line 235
    const/16 v8, 0xa

    .line 236
    .line 237
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 241
    .line 242
    .line 243
    const-string v8, ": "

    .line 244
    .line 245
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    .line 247
    .line 248
    instance-of v8, v2, Ls60;

    .line 249
    .line 250
    if-eqz v8, :cond_8

    .line 251
    .line 252
    check-cast v2, Ls60;

    .line 253
    .line 254
    invoke-static {v12, v2, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PublicKeySecurityHandler;->i(Ljava/lang/StringBuilder;Ls60;Ljava/security/cert/X509Certificate;Lc61;)V

    .line 255
    .line 256
    .line 257
    goto :goto_5

    .line 258
    :cond_7
    move-object/from16 v17, v8

    .line 259
    .line 260
    :cond_8
    :goto_5
    move-object/from16 v8, v17

    .line 261
    .line 262
    move/from16 v2, v19

    .line 263
    .line 264
    move/from16 v17, v1

    .line 265
    .line 266
    move-object/from16 v1, v20

    .line 267
    .line 268
    goto :goto_4

    .line 269
    :goto_6
    aput-object v5, v11, v14

    .line 270
    .line 271
    array-length v1, v5

    .line 272
    add-int v16, v16, v1

    .line 273
    .line 274
    add-int/lit8 v14, v14, 0x1

    .line 275
    .line 276
    move-object/from16 v1, p1

    .line 277
    .line 278
    move-object/from16 v8, v17

    .line 279
    .line 280
    move-object/from16 v2, v18

    .line 281
    .line 282
    goto/16 :goto_3

    .line 283
    .line 284
    :cond_9
    if-eqz v15, :cond_13

    .line 285
    .line 286
    if-eqz v4, :cond_13

    .line 287
    .line 288
    array-length v1, v4

    .line 289
    const/16 v2, 0x18

    .line 290
    .line 291
    if-ne v1, v2, :cond_12

    .line 292
    .line 293
    const/4 v1, 0x4

    .line 294
    new-array v5, v1, [B

    .line 295
    .line 296
    const/16 v6, 0x14

    .line 297
    .line 298
    const/4 v7, 0x0

    .line 299
    invoke-static {v4, v6, v5, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 300
    .line 301
    .line 302
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 303
    .line 304
    invoke-direct {v7, v5}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;-><init>([B)V

    .line 305
    .line 306
    .line 307
    move/from16 v5, p2

    .line 308
    .line 309
    iput-boolean v5, v7, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 310
    .line 311
    iput-object v7, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 312
    .line 313
    add-int/lit8 v7, v16, 0x14

    .line 314
    .line 315
    new-array v8, v7, [B

    .line 316
    .line 317
    const/4 v9, 0x0

    .line 318
    invoke-static {v4, v9, v8, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 319
    .line 320
    .line 321
    move v4, v9

    .line 322
    :goto_7
    if-ge v4, v10, :cond_a

    .line 323
    .line 324
    aget-object v12, v11, v4

    .line 325
    .line 326
    array-length v13, v12

    .line 327
    invoke-static {v12, v9, v8, v6, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 328
    .line 329
    .line 330
    array-length v9, v12

    .line 331
    add-int/2addr v6, v9

    .line 332
    add-int/lit8 v4, v4, 0x1

    .line 333
    .line 334
    const/4 v9, 0x0

    .line 335
    goto :goto_7

    .line 336
    :cond_a
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->f()I

    .line 337
    .line 338
    .line 339
    move-result v4
    :try_end_0
    .catch Lge; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_0 .. :try_end_0} :catch_3

    .line 340
    const-string v6, "SHA-1"

    .line 341
    .line 342
    if-eq v4, v1, :cond_c

    .line 343
    .line 344
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->f()I

    .line 345
    .line 346
    .line 347
    move-result v4
    :try_end_1
    .catch Lge; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_1 .. :try_end_1} :catch_3

    .line 348
    const/4 v9, 0x5

    .line 349
    if-ne v4, v9, :cond_b

    .line 350
    .line 351
    goto :goto_8

    .line 352
    :cond_b
    :try_start_2
    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 353
    .line 354
    .line 355
    move-result-object v1
    :try_end_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lge; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_2 .. :try_end_2} :catch_3

    .line 356
    :try_start_3
    invoke-virtual {v1, v8}, Ljava/security/MessageDigest;->digest([B)[B

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    goto :goto_b

    .line 361
    :catch_0
    move-exception v0

    .line 362
    new-instance v1, Ljava/lang/RuntimeException;

    .line 363
    .line 364
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 365
    .line 366
    .line 367
    throw v1

    .line 368
    :cond_c
    :goto_8
    iget-boolean v4, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->d:Z

    .line 369
    .line 370
    if-nez v4, :cond_d

    .line 371
    .line 372
    add-int/lit8 v2, v16, 0x18

    .line 373
    .line 374
    new-array v4, v2, [B

    .line 375
    .line 376
    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    .line 377
    .line 378
    .line 379
    move-result v2

    .line 380
    const/4 v9, 0x0

    .line 381
    invoke-static {v8, v9, v4, v9, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 382
    .line 383
    .line 384
    new-array v2, v1, [B

    .line 385
    .line 386
    fill-array-data v2, :array_0

    .line 387
    .line 388
    .line 389
    invoke-static {v2, v9, v4, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 390
    .line 391
    .line 392
    move-object v8, v4

    .line 393
    :cond_d
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->f()I

    .line 394
    .line 395
    .line 396
    move-result v2
    :try_end_3
    .catch Lge; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_3 .. :try_end_3} :catch_3

    .line 397
    if-ne v2, v1, :cond_e

    .line 398
    .line 399
    :try_start_4
    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 400
    .line 401
    .line 402
    move-result-object v1
    :try_end_4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lge; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_4 .. :try_end_4} :catch_3

    .line 403
    :try_start_5
    invoke-virtual {v1, v8}, Ljava/security/MessageDigest;->digest([B)[B

    .line 404
    .line 405
    .line 406
    move-result-object v1

    .line 407
    goto :goto_9

    .line 408
    :catch_1
    move-exception v0

    .line 409
    new-instance v1, Ljava/lang/RuntimeException;

    .line 410
    .line 411
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 412
    .line 413
    .line 414
    throw v1
    :try_end_5
    .catch Lge; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_5 .. :try_end_5} :catch_3

    .line 415
    :cond_e
    :try_start_6
    const-string v1, "SHA-256"

    .line 416
    .line 417
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 418
    .line 419
    .line 420
    move-result-object v1
    :try_end_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Lge; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_6 .. :try_end_6} :catch_3

    .line 421
    :try_start_7
    invoke-virtual {v1, v8}, Ljava/security/MessageDigest;->digest([B)[B

    .line 422
    .line 423
    .line 424
    move-result-object v1

    .line 425
    :goto_9
    if-eqz v3, :cond_11

    .line 426
    .line 427
    iget-object v2, v3, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDCryptFilterDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 428
    .line 429
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->r0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 430
    .line 431
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 432
    .line 433
    .line 434
    move-result-object v2

    .line 435
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 436
    .line 437
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->q:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 438
    .line 439
    invoke-virtual {v3, v2}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 440
    .line 441
    .line 442
    move-result v3

    .line 443
    if-nez v3, :cond_10

    .line 444
    .line 445
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->r:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 446
    .line 447
    invoke-virtual {v3, v2}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 448
    .line 449
    .line 450
    move-result v2

    .line 451
    if-eqz v2, :cond_f

    .line 452
    .line 453
    goto :goto_a

    .line 454
    :cond_f
    const/4 v5, 0x0

    .line 455
    :cond_10
    :goto_a
    iput-boolean v5, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f:Z

    .line 456
    .line 457
    :cond_11
    :goto_b
    iget-short v2, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->a:S

    .line 458
    .line 459
    div-int/lit8 v3, v2, 0x8

    .line 460
    .line 461
    new-array v3, v3, [B

    .line 462
    .line 463
    iput-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b:[B

    .line 464
    .line 465
    div-int/lit8 v2, v2, 0x8

    .line 466
    .line 467
    const/4 v9, 0x0

    .line 468
    invoke-static {v1, v9, v3, v9, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 469
    .line 470
    .line 471
    return-void

    .line 472
    :catch_2
    move-exception v0

    .line 473
    new-instance v1, Ljava/lang/RuntimeException;

    .line 474
    .line 475
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 476
    .line 477
    .line 478
    throw v1

    .line 479
    :cond_12
    new-instance v0, Ljava/io/IOException;

    .line 480
    .line 481
    const-string v1, "The enveloped data does not contain 24 bytes"

    .line 482
    .line 483
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 484
    .line 485
    .line 486
    throw v0

    .line 487
    :cond_13
    new-instance v0, Ljava/io/IOException;

    .line 488
    .line 489
    new-instance v1, Ljava/lang/StringBuilder;

    .line 490
    .line 491
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 492
    .line 493
    .line 494
    const-string v2, "The certificate matches none of "

    .line 495
    .line 496
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 497
    .line 498
    .line 499
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 500
    .line 501
    .line 502
    move-result v2

    .line 503
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 504
    .line 505
    .line 506
    const-string v2, " recipient entries"

    .line 507
    .line 508
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 509
    .line 510
    .line 511
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 512
    .line 513
    .line 514
    move-result-object v2

    .line 515
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    .line 517
    .line 518
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 519
    .line 520
    .line 521
    move-result-object v1

    .line 522
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 523
    .line 524
    .line 525
    throw v0

    .line 526
    :cond_14
    new-instance v0, Ljava/io/IOException;

    .line 527
    .line 528
    const-string v1, "/Recipients entry is missing in encryption dictionary"

    .line 529
    .line 530
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 531
    .line 532
    .line 533
    throw v0
    :try_end_7
    .catch Lge; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/security/KeyStoreException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_7 .. :try_end_7} :catch_3

    .line 534
    :catch_3
    move-exception v0

    .line 535
    new-instance v1, Ljava/io/IOException;

    .line 536
    .line 537
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 538
    .line 539
    .line 540
    throw v1

    .line 541
    :catch_4
    move-exception v0

    .line 542
    new-instance v1, Ljava/io/IOException;

    .line 543
    .line 544
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 545
    .line 546
    .line 547
    throw v1

    .line 548
    :catch_5
    move-exception v0

    .line 549
    new-instance v1, Ljava/io/IOException;

    .line 550
    .line 551
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 552
    .line 553
    .line 554
    throw v1

    .line 555
    :cond_15
    const-string v0, "Provided decryption material is not compatible with the document - did you pass a null keyStore?"

    .line 556
    .line 557
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 558
    .line 559
    .line 560
    return-void

    .line 561
    :array_0
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method
