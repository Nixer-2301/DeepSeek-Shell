.class final Lcom/local/deepseekshell/j1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field static final g:I = 0x401000

.field static final h:I = 0x800000


# instance fields
.field private final a:Ljava/security/KeyPair;

.field private final b:I

.field private final c:I

.field private final d:I

.field private final e:J

.field private f:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x249f0

    .line 85
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/j1;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    iput-wide v0, p0, Lcom/local/deepseekshell/j1;->e:J

    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    if-lt p1, v0, :cond_2

    .line 12
    .line 13
    const v0, 0x401000

    .line 14
    .line 15
    .line 16
    if-gt p1, v0, :cond_2

    .line 17
    .line 18
    iput p1, p0, Lcom/local/deepseekshell/j1;->b:I

    .line 19
    .line 20
    const v0, 0x249f0

    .line 21
    .line 22
    .line 23
    if-ne p1, v0, :cond_0

    .line 24
    .line 25
    const v1, 0x35b60

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    add-int/lit8 v1, p1, 0x2

    .line 30
    .line 31
    div-int/lit8 v1, v1, 0x3

    .line 32
    .line 33
    mul-int/lit8 v1, v1, 0x4

    .line 34
    .line 35
    add-int/lit16 v1, v1, 0x1000

    .line 36
    .line 37
    :goto_0
    iput v1, p0, Lcom/local/deepseekshell/j1;->c:I

    .line 38
    .line 39
    if-ne p1, v0, :cond_1

    .line 40
    .line 41
    const p1, 0x493e0

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    add-int/lit8 v1, v1, 0x2

    .line 46
    .line 47
    div-int/lit8 v1, v1, 0x3

    .line 48
    .line 49
    mul-int/lit8 v1, v1, 0x4

    .line 50
    .line 51
    add-int/lit16 p1, v1, 0x1000

    .line 52
    .line 53
    :goto_1
    iput p1, p0, Lcom/local/deepseekshell/j1;->d:I

    .line 54
    .line 55
    const-string p1, "EC"

    .line 56
    .line 57
    invoke-static {p1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    new-instance v0, Ljava/security/spec/ECGenParameterSpec;

    .line 62
    .line 63
    const-string v1, "secp256r1"

    .line 64
    .line 65
    invoke-direct {v0, v1}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p1, v0}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    iput-object p1, p0, Lcom/local/deepseekshell/j1;->a:Ljava/security/KeyPair;

    .line 76
    .line 77
    return-void

    .line 78
    :cond_2
    const-string p0, "response limit"

    .line 79
    .line 80
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    const/4 p0, 0x0

    .line 84
    throw p0
.end method

.method private static a(Ljava/lang/String;I)[B
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    mul-int/lit8 v1, p1, 0x4

    .line 12
    .line 13
    div-int/lit8 v1, v1, 0x3

    .line 14
    .line 15
    add-int/lit8 v1, v1, 0x4

    .line 16
    .line 17
    if-gt v0, v1, :cond_1

    .line 18
    .line 19
    const-string v0, "[A-Za-z0-9_-]+"

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_1

    .line 26
    .line 27
    :try_start_0
    invoke-static {}, Ljava/util/Base64;->getUrlDecoder()Ljava/util/Base64$Decoder;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {v0, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    array-length v1, v0

    .line 36
    if-gt v1, p1, :cond_0

    .line 37
    .line 38
    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-virtual {p1}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-virtual {p1, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    if-eqz p0, :cond_0

    .line 55
    .line 56
    return-object v0

    .line 57
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    throw p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    :catch_0
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    throw p0

    .line 67
    :cond_1
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    throw p0
.end method

.method private b(Ljava/lang/String;)[B
    .locals 12

    .line 1
    const-string v0, "\\."

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    array-length v0, p1

    .line 9
    const/4 v1, 0x5

    .line 10
    if-ne v0, v1, :cond_4

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    aget-object v1, p1, v0

    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_4

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    aget-object v2, p1, v1

    .line 23
    .line 24
    const/16 v3, 0x800

    .line 25
    .line 26
    invoke-static {v2, v3}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-static {v2}, Lcom/local/deepseekshell/j1;->i([B)Lorg/json/JSONObject;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    const-string v3, "alg"

    .line 35
    .line 36
    const-string v4, "enc"

    .line 37
    .line 38
    const-string v5, "typ"

    .line 39
    .line 40
    const-string v6, "cty"

    .line 41
    .line 42
    const-string v7, "epk"

    .line 43
    .line 44
    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v8

    .line 48
    invoke-static {v2, v8}, Lcom/local/deepseekshell/j1;->e(Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const-string v8, "ECDH-ES"

    .line 52
    .line 53
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    if-eqz v3, :cond_3

    .line 62
    .line 63
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    const-string v4, "A256GCM"

    .line 68
    .line 69
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_3

    .line 74
    .line 75
    const-string v3, "shell-resource+jwe"

    .line 76
    .line 77
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v3

    .line 85
    if-eqz v3, :cond_3

    .line 86
    .line 87
    const-string v3, "JOSE"

    .line 88
    .line 89
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v5

    .line 93
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v3

    .line 97
    if-eqz v3, :cond_3

    .line 98
    .line 99
    const-string v3, "ECDH"

    .line 100
    .line 101
    invoke-static {v3}, Ljavax/crypto/KeyAgreement;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyAgreement;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    iget-object v5, p0, Lcom/local/deepseekshell/j1;->a:Ljava/security/KeyPair;

    .line 106
    .line 107
    invoke-virtual {v5}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    invoke-virtual {v3, v5}, Ljavax/crypto/KeyAgreement;->init(Ljava/security/Key;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/j1;->d(Lorg/json/JSONObject;)Ljava/security/interfaces/ECPublicKey;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    invoke-virtual {v3, v2, v0}, Ljavax/crypto/KeyAgreement;->doPhase(Ljava/security/Key;Z)Ljava/security/Key;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v3}, Ljavax/crypto/KeyAgreement;->generateSecret()[B

    .line 126
    .line 127
    .line 128
    move-result-object v2

    .line 129
    const/4 v3, 0x0

    .line 130
    :try_start_0
    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 131
    .line 132
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 133
    .line 134
    .line 135
    move-result-object v4

    .line 136
    array-length v6, v2

    .line 137
    add-int/lit8 v6, v6, 0x8

    .line 138
    .line 139
    array-length v7, v4

    .line 140
    add-int/2addr v6, v7

    .line 141
    const/16 v7, 0xc

    .line 142
    .line 143
    add-int/2addr v6, v7

    .line 144
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 145
    .line 146
    .line 147
    move-result-object v6

    .line 148
    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    array-length v8, v4

    .line 157
    invoke-virtual {v0, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 166
    .line 167
    .line 168
    move-result-object v0

    .line 169
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    const/16 v4, 0x100

    .line 174
    .line 175
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 176
    .line 177
    .line 178
    const-string v0, "SHA-256"

    .line 179
    .line 180
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    .line 185
    .line 186
    .line 187
    move-result-object v4

    .line 188
    invoke-virtual {v0, v4}, Ljava/security/MessageDigest;->digest([B)[B

    .line 189
    .line 190
    .line 191
    move-result-object v3

    .line 192
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 197
    .line 198
    .line 199
    const/4 v0, 0x2

    .line 200
    aget-object v4, p1, v0

    .line 201
    .line 202
    invoke-static {v4, v7}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 203
    .line 204
    .line 205
    move-result-object v4

    .line 206
    const/4 v6, 0x3

    .line 207
    aget-object v6, p1, v6

    .line 208
    .line 209
    iget p0, p0, Lcom/local/deepseekshell/j1;->c:I

    .line 210
    .line 211
    invoke-static {v6, p0}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    const/4 v6, 0x4

    .line 216
    aget-object v6, p1, v6

    .line 217
    .line 218
    const/16 v8, 0x10

    .line 219
    .line 220
    invoke-static {v6, v8}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 221
    .line 222
    .line 223
    move-result-object v6

    .line 224
    array-length v9, v4

    .line 225
    if-ne v9, v7, :cond_1

    .line 226
    .line 227
    array-length v7, v6

    .line 228
    if-ne v7, v8, :cond_1

    .line 229
    .line 230
    const-string v7, "AES/GCM/NoPadding"

    .line 231
    .line 232
    invoke-static {v7}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 233
    .line 234
    .line 235
    move-result-object v7

    .line 236
    new-instance v9, Ljavax/crypto/spec/SecretKeySpec;

    .line 237
    .line 238
    const-string v10, "AES"

    .line 239
    .line 240
    invoke-direct {v9, v3, v10}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 241
    .line 242
    .line 243
    new-instance v10, Ljavax/crypto/spec/GCMParameterSpec;

    .line 244
    .line 245
    const/16 v11, 0x80

    .line 246
    .line 247
    invoke-direct {v10, v11, v4}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    .line 248
    .line 249
    .line 250
    invoke-virtual {v7, v0, v9, v10}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 251
    .line 252
    .line 253
    aget-object p1, p1, v1

    .line 254
    .line 255
    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 256
    .line 257
    .line 258
    move-result-object p1

    .line 259
    invoke-virtual {v7, p1}, Ljavax/crypto/Cipher;->updateAAD([B)V

    .line 260
    .line 261
    .line 262
    array-length p1, p0

    .line 263
    add-int/2addr p1, v8

    .line 264
    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 265
    .line 266
    .line 267
    move-result-object p1

    .line 268
    array-length p0, p0

    .line 269
    invoke-static {v6, v1, p1, p0, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 270
    .line 271
    .line 272
    invoke-virtual {v7, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 273
    .line 274
    .line 275
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 277
    .line 278
    .line 279
    if-eqz v3, :cond_0

    .line 280
    .line 281
    invoke-static {v3, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 282
    .line 283
    .line 284
    :cond_0
    return-object p0

    .line 285
    :catchall_0
    move-exception p0

    .line 286
    goto :goto_0

    .line 287
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 288
    .line 289
    .line 290
    move-result-object p0

    .line 291
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 292
    :goto_0
    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 293
    .line 294
    .line 295
    if-eqz v3, :cond_2

    .line 296
    .line 297
    invoke-static {v3, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 298
    .line 299
    .line 300
    :cond_2
    throw p0

    .line 301
    :cond_3
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 302
    .line 303
    .line 304
    move-result-object p0

    .line 305
    throw p0

    .line 306
    :cond_4
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 307
    .line 308
    .line 309
    move-result-object p0

    .line 310
    throw p0
.end method

.method private static c([B)[B
    .locals 6

    .line 1
    array-length v0, p0

    .line 2
    const/16 v1, 0x40

    .line 3
    .line 4
    if-ne v0, v1, :cond_0

    .line 5
    .line 6
    new-instance v0, Ljava/math/BigInteger;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    const/16 v3, 0x20

    .line 10
    .line 11
    invoke-static {p0, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    const/4 v5, 0x1

    .line 16
    invoke-direct {v0, v5, v4}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    new-instance v4, Ljava/math/BigInteger;

    .line 24
    .line 25
    invoke-static {p0, v3, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-direct {v4, v5, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v4}, Ljava/math/BigInteger;->toByteArray()[B

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 37
    .line 38
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 39
    .line 40
    .line 41
    const/16 v3, 0x30

    .line 42
    .line 43
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 44
    .line 45
    .line 46
    array-length v3, v0

    .line 47
    array-length v4, p0

    .line 48
    add-int/2addr v3, v4

    .line 49
    add-int/lit8 v3, v3, 0x4

    .line 50
    .line 51
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 52
    .line 53
    .line 54
    const/4 v3, 0x2

    .line 55
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 56
    .line 57
    .line 58
    array-length v4, v0

    .line 59
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 60
    .line 61
    .line 62
    array-length v4, v0

    .line 63
    invoke-virtual {v1, v0, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 67
    .line 68
    .line 69
    array-length v0, p0

    .line 70
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 71
    .line 72
    .line 73
    array-length v0, p0

    .line 74
    invoke-virtual {v1, p0, v2, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    return-object p0

    .line 82
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    throw p0
.end method

.method private d(Lorg/json/JSONObject;)Ljava/security/interfaces/ECPublicKey;
    .locals 6

    .line 1
    const-string v0, "kty"

    .line 2
    .line 3
    const-string v1, "crv"

    .line 4
    .line 5
    const-string v2, "x"

    .line 6
    .line 7
    const-string v3, "y"

    .line 8
    .line 9
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    invoke-static {p1, v4}, Lcom/local/deepseekshell/j1;->e(Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const-string v4, "EC"

    .line 21
    .line 22
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    const-string v0, "P-256"

    .line 29
    .line 30
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_2

    .line 39
    .line 40
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const/16 v1, 0x20

    .line 45
    .line 46
    invoke-static {v0, v1}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-static {p1, v1}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    array-length v2, v0

    .line 59
    if-ne v2, v1, :cond_1

    .line 60
    .line 61
    array-length v2, p1

    .line 62
    if-ne v2, v1, :cond_1

    .line 63
    .line 64
    new-instance v1, Ljava/math/BigInteger;

    .line 65
    .line 66
    const/4 v2, 0x1

    .line 67
    invoke-direct {v1, v2, v0}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 68
    .line 69
    .line 70
    new-instance v0, Ljava/math/BigInteger;

    .line 71
    .line 72
    invoke-direct {v0, v2, p1}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 73
    .line 74
    .line 75
    iget-object p0, p0, Lcom/local/deepseekshell/j1;->a:Ljava/security/KeyPair;

    .line 76
    .line 77
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    check-cast p0, Ljava/security/interfaces/ECPublicKey;

    .line 82
    .line 83
    invoke-interface {p0}, Ljava/security/interfaces/ECKey;->getParams()Ljava/security/spec/ECParameterSpec;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    invoke-virtual {p0}, Ljava/security/spec/ECParameterSpec;->getCurve()Ljava/security/spec/EllipticCurve;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    invoke-virtual {p1}, Ljava/security/spec/EllipticCurve;->getField()Ljava/security/spec/ECField;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    check-cast p1, Ljava/security/spec/ECFieldFp;

    .line 96
    .line 97
    invoke-virtual {p1}, Ljava/security/spec/ECFieldFp;->getP()Ljava/math/BigInteger;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    invoke-virtual {v1, p1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    .line 102
    .line 103
    .line 104
    move-result v2

    .line 105
    if-gez v2, :cond_0

    .line 106
    .line 107
    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    .line 108
    .line 109
    .line 110
    move-result v2

    .line 111
    if-gez v2, :cond_0

    .line 112
    .line 113
    invoke-virtual {v0, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 118
    .line 119
    .line 120
    move-result-object v2

    .line 121
    invoke-virtual {v1, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 122
    .line 123
    .line 124
    move-result-object v3

    .line 125
    invoke-virtual {v3, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 126
    .line 127
    .line 128
    move-result-object v3

    .line 129
    invoke-virtual {p0}, Ljava/security/spec/ECParameterSpec;->getCurve()Ljava/security/spec/EllipticCurve;

    .line 130
    .line 131
    .line 132
    move-result-object v5

    .line 133
    invoke-virtual {v5}, Ljava/security/spec/EllipticCurve;->getA()Ljava/math/BigInteger;

    .line 134
    .line 135
    .line 136
    move-result-object v5

    .line 137
    invoke-virtual {v5, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 138
    .line 139
    .line 140
    move-result-object v5

    .line 141
    invoke-virtual {v3, v5}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    invoke-virtual {p0}, Ljava/security/spec/ECParameterSpec;->getCurve()Ljava/security/spec/EllipticCurve;

    .line 146
    .line 147
    .line 148
    move-result-object v5

    .line 149
    invoke-virtual {v5}, Ljava/security/spec/EllipticCurve;->getB()Ljava/math/BigInteger;

    .line 150
    .line 151
    .line 152
    move-result-object v5

    .line 153
    invoke-virtual {v3, v5}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 154
    .line 155
    .line 156
    move-result-object v3

    .line 157
    invoke-virtual {v3, p1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result p1

    .line 165
    if-eqz p1, :cond_0

    .line 166
    .line 167
    invoke-static {v4}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    new-instance v2, Ljava/security/spec/ECPublicKeySpec;

    .line 172
    .line 173
    new-instance v3, Ljava/security/spec/ECPoint;

    .line 174
    .line 175
    invoke-direct {v3, v1, v0}, Ljava/security/spec/ECPoint;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    .line 176
    .line 177
    .line 178
    invoke-direct {v2, v3, p0}, Ljava/security/spec/ECPublicKeySpec;-><init>(Ljava/security/spec/ECPoint;Ljava/security/spec/ECParameterSpec;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p1, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    .line 182
    .line 183
    .line 184
    move-result-object p0

    .line 185
    check-cast p0, Ljava/security/interfaces/ECPublicKey;

    .line 186
    .line 187
    return-object p0

    .line 188
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 189
    .line 190
    .line 191
    move-result-object p0

    .line 192
    throw p0

    .line 193
    :cond_1
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 194
    .line 195
    .line 196
    move-result-object p0

    .line 197
    throw p0

    .line 198
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 199
    .line 200
    .line 201
    move-result-object p0

    .line 202
    throw p0
.end method

.method private static varargs e(Lorg/json/JSONObject;[Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-ne p1, v1, :cond_2

    .line 19
    .line 20
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    if-eqz p1, :cond_1

    .line 29
    .line 30
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    if-eqz p1, :cond_0

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    throw p0

    .line 46
    :cond_1
    return-void

    .line 47
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    throw p0
.end method

.method public static f([B)Ljava/lang/String;
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "SHA-256"

    .line 7
    .line 8
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    array-length v1, p0

    .line 17
    const/4 v2, 0x0

    .line 18
    :goto_0
    if-ge v2, v1, :cond_0

    .line 19
    .line 20
    aget-byte v3, p0, v2

    .line 21
    .line 22
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 23
    .line 24
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    filled-new-array {v3}, [Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    const-string v5, "%02x"

    .line 33
    .line 34
    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    add-int/lit8 v2, v2, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0
.end method

.method private static g()Ljava/io/IOException;
    .locals 2

    .line 1
    new-instance v0, Ljava/io/IOException;

    .line 2
    .line 3
    const-string v1, "\u670d\u52a1\u5668\u54cd\u5e94\u6821\u9a8c\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5\uff1b\u672a\u66f4\u6539\u672c\u673a\u6570\u636e"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method private static i([B)Lorg/json/JSONObject;
    .locals 3

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/String;

    .line 4
    .line 5
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 6
    .line 7
    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 8
    .line 9
    .line 10
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-object v0
.end method


# virtual methods
.method public h()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/j1;->a:Ljava/security/KeyPair;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/security/Key;->getEncoded()[B

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Lcom/local/deepseekshell/j1;->f([B)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public j(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const-string v2, "expires_at"

    .line 6
    .line 7
    const-string v3, "kid"

    .line 8
    .line 9
    const-string v4, "typ"

    .line 10
    .line 11
    const-string v5, "alg"

    .line 12
    .line 13
    iget-boolean v6, v0, Lcom/local/deepseekshell/j1;->f:Z

    .line 14
    .line 15
    if-nez v6, :cond_8

    .line 16
    .line 17
    const/4 v6, 0x1

    .line 18
    iput-boolean v6, v0, Lcom/local/deepseekshell/j1;->f:Z

    .line 19
    .line 20
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v7

    .line 24
    iget-wide v9, v0, Lcom/local/deepseekshell/j1;->e:J

    .line 25
    .line 26
    sub-long/2addr v7, v9

    .line 27
    const-wide/32 v9, 0x15f90

    .line 28
    .line 29
    .line 30
    cmp-long v7, v7, v9

    .line 31
    .line 32
    if-gtz v7, :cond_7

    .line 33
    .line 34
    const-string v7, "protocol"

    .line 35
    .line 36
    const-string v8, "envelope"

    .line 37
    .line 38
    filled-new-array {v7, v8}, [Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v11

    .line 42
    invoke-static {v1, v11}, Lcom/local/deepseekshell/j1;->e(Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    const-string v11, "jose-v1"

    .line 46
    .line 47
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    if-eqz v7, :cond_6

    .line 56
    .line 57
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 62
    .line 63
    .line 64
    move-result v7

    .line 65
    iget v8, v0, Lcom/local/deepseekshell/j1;->d:I

    .line 66
    .line 67
    if-gt v7, v8, :cond_5

    .line 68
    .line 69
    invoke-direct {v0, v1}, Lcom/local/deepseekshell/j1;->b(Ljava/lang/String;)[B

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    const/4 v7, 0x0

    .line 74
    :try_start_0
    new-instance v8, Ljava/lang/String;

    .line 75
    .line 76
    sget-object v11, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 77
    .line 78
    invoke-direct {v8, v1, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 79
    .line 80
    .line 81
    const-string v12, "\\."

    .line 82
    .line 83
    const/4 v13, -0x1

    .line 84
    invoke-virtual {v8, v12, v13}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v8

    .line 88
    array-length v12, v8

    .line 89
    const/4 v13, 0x3

    .line 90
    if-ne v12, v13, :cond_4

    .line 91
    .line 92
    aget-object v12, v8, v7

    .line 93
    .line 94
    const/16 v13, 0x800

    .line 95
    .line 96
    invoke-static {v12, v13}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 97
    .line 98
    .line 99
    move-result-object v12

    .line 100
    invoke-static {v12}, Lcom/local/deepseekshell/j1;->i([B)Lorg/json/JSONObject;

    .line 101
    .line 102
    .line 103
    move-result-object v12

    .line 104
    filled-new-array {v5, v4, v3}, [Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v13

    .line 108
    invoke-static {v12, v13}, Lcom/local/deepseekshell/j1;->e(Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    .line 112
    .line 113
    .line 114
    move-result-object v13

    .line 115
    move-object/from16 v14, p3

    .line 116
    .line 117
    invoke-virtual {v13, v14}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 118
    .line 119
    .line 120
    move-result-object v13

    .line 121
    const-string v14, "ES256"

    .line 122
    .line 123
    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v5

    .line 127
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v5

    .line 131
    if-eqz v5, :cond_3

    .line 132
    .line 133
    const-string v5, "shell-resource+jws"

    .line 134
    .line 135
    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v4

    .line 139
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v4

    .line 143
    if-eqz v4, :cond_3

    .line 144
    .line 145
    invoke-static {v13}, Lcom/local/deepseekshell/j1;->f([B)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v4

    .line 149
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result v3

    .line 157
    if-eqz v3, :cond_3

    .line 158
    .line 159
    const-string v3, "EC"

    .line 160
    .line 161
    invoke-static {v3}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    .line 162
    .line 163
    .line 164
    move-result-object v3

    .line 165
    new-instance v4, Ljava/security/spec/X509EncodedKeySpec;

    .line 166
    .line 167
    invoke-direct {v4, v13}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {v3, v4}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    const-string v4, "SHA256withECDSA"

    .line 175
    .line 176
    invoke-static {v4}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    .line 177
    .line 178
    .line 179
    move-result-object v4

    .line 180
    invoke-virtual {v4, v3}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 181
    .line 182
    .line 183
    new-instance v3, Ljava/lang/StringBuilder;

    .line 184
    .line 185
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 186
    .line 187
    .line 188
    aget-object v5, v8, v7

    .line 189
    .line 190
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    const-string v5, "."

    .line 194
    .line 195
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    aget-object v5, v8, v6

    .line 199
    .line 200
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v3

    .line 207
    invoke-virtual {v3, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 208
    .line 209
    .line 210
    move-result-object v3

    .line 211
    invoke-virtual {v4, v3}, Ljava/security/Signature;->update([B)V

    .line 212
    .line 213
    .line 214
    const/4 v3, 0x2

    .line 215
    aget-object v3, v8, v3

    .line 216
    .line 217
    const/16 v5, 0x40

    .line 218
    .line 219
    invoke-static {v3, v5}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 220
    .line 221
    .line 222
    move-result-object v3

    .line 223
    invoke-static {v3}, Lcom/local/deepseekshell/j1;->c([B)[B

    .line 224
    .line 225
    .line 226
    move-result-object v3

    .line 227
    invoke-virtual {v4, v3}, Ljava/security/Signature;->verify([B)Z

    .line 228
    .line 229
    .line 230
    move-result v3

    .line 231
    if-eqz v3, :cond_2

    .line 232
    .line 233
    aget-object v3, v8, v6

    .line 234
    .line 235
    iget v4, v0, Lcom/local/deepseekshell/j1;->b:I

    .line 236
    .line 237
    invoke-static {v3, v4}, Lcom/local/deepseekshell/j1;->a(Ljava/lang/String;I)[B

    .line 238
    .line 239
    .line 240
    move-result-object v3

    .line 241
    invoke-static {v3}, Lcom/local/deepseekshell/j1;->i([B)Lorg/json/JSONObject;

    .line 242
    .line 243
    .line 244
    move-result-object v3

    .line 245
    new-instance v4, Lorg/json/JSONObject;

    .line 246
    .line 247
    move-object/from16 v5, p2

    .line 248
    .line 249
    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 250
    .line 251
    .line 252
    const-string v11, "version"

    .line 253
    .line 254
    const-string v12, "audience"

    .line 255
    .line 256
    const-string v13, "challenge_hash"

    .line 257
    .line 258
    const-string v14, "issued_at"

    .line 259
    .line 260
    const-string v15, "expires_at"

    .line 261
    .line 262
    const-string v16, "data"

    .line 263
    .line 264
    filled-new-array/range {v11 .. v16}, [Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object v8

    .line 268
    invoke-static {v3, v8}, Lcom/local/deepseekshell/j1;->e(Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    const-string v8, "version"

    .line 272
    .line 273
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 274
    .line 275
    .line 276
    move-result v8

    .line 277
    if-ne v8, v6, :cond_1

    .line 278
    .line 279
    const-string v6, "offline://disabled"

    .line 280
    .line 281
    const-string v8, "audience"

    .line 282
    .line 283
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v8

    .line 287
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 288
    .line 289
    .line 290
    move-result v6

    .line 291
    if-eqz v6, :cond_1

    .line 292
    .line 293
    invoke-static {v5}, Lcom/local/deepseekshell/t;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v5

    .line 297
    const-string v6, "challenge_hash"

    .line 298
    .line 299
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v6

    .line 303
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 304
    .line 305
    .line 306
    move-result v5

    .line 307
    if-eqz v5, :cond_1

    .line 308
    .line 309
    invoke-virtual {v0}, Lcom/local/deepseekshell/j1;->h()Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v5

    .line 313
    const-string v6, "response_key_hash"

    .line 314
    .line 315
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object v6

    .line 319
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 320
    .line 321
    .line 322
    move-result v5

    .line 323
    if-eqz v5, :cond_1

    .line 324
    .line 325
    const-string v5, "issued_at"

    .line 326
    .line 327
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 328
    .line 329
    .line 330
    move-result-wide v5

    .line 331
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 332
    .line 333
    .line 334
    move-result-wide v11

    .line 335
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 336
    .line 337
    .line 338
    move-result-wide v13

    .line 339
    const-wide/16 v15, 0x0

    .line 340
    .line 341
    cmp-long v2, v5, v15

    .line 342
    .line 343
    if-lez v2, :cond_0

    .line 344
    .line 345
    cmp-long v2, v11, v5

    .line 346
    .line 347
    if-lez v2, :cond_0

    .line 348
    .line 349
    sub-long v7, v11, v5

    .line 350
    .line 351
    const-wide/32 v15, 0xea60

    .line 352
    .line 353
    .line 354
    cmp-long v2, v7, v15

    .line 355
    .line 356
    if-gtz v2, :cond_0

    .line 357
    .line 358
    cmp-long v2, v11, v13

    .line 359
    .line 360
    if-gtz v2, :cond_0

    .line 361
    .line 362
    sub-long/2addr v13, v9

    .line 363
    cmp-long v2, v5, v13

    .line 364
    .line 365
    if-ltz v2, :cond_0

    .line 366
    .line 367
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 368
    .line 369
    .line 370
    move-result-wide v11

    .line 371
    sub-long/2addr v11, v5

    .line 372
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    .line 373
    .line 374
    .line 375
    move-result-wide v4

    .line 376
    const-wide/32 v11, 0x493e0

    .line 377
    .line 378
    .line 379
    cmp-long v2, v4, v11

    .line 380
    .line 381
    if-gtz v2, :cond_0

    .line 382
    .line 383
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 384
    .line 385
    .line 386
    move-result-wide v4

    .line 387
    iget-wide v11, v0, Lcom/local/deepseekshell/j1;->e:J

    .line 388
    .line 389
    sub-long/2addr v4, v11

    .line 390
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    .line 391
    .line 392
    .line 393
    move-result-wide v6

    .line 394
    cmp-long v0, v4, v6

    .line 395
    .line 396
    if-gtz v0, :cond_0

    .line 397
    .line 398
    const-string v0, "data"

    .line 399
    .line 400
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 401
    .line 402
    .line 403
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 404
    const/4 v2, 0x0

    .line 405
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 406
    .line 407
    .line 408
    return-object v0

    .line 409
    :catchall_0
    move-exception v0

    .line 410
    const/4 v2, 0x0

    .line 411
    goto :goto_0

    .line 412
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 413
    .line 414
    .line 415
    move-result-object v0

    .line 416
    throw v0

    .line 417
    :cond_1
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 418
    .line 419
    .line 420
    move-result-object v0

    .line 421
    throw v0

    .line 422
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 423
    .line 424
    .line 425
    move-result-object v0

    .line 426
    throw v0

    .line 427
    :cond_3
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 428
    .line 429
    .line 430
    move-result-object v0

    .line 431
    throw v0

    .line 432
    :cond_4
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 433
    .line 434
    .line 435
    move-result-object v0

    .line 436
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 437
    :goto_0
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 438
    .line 439
    .line 440
    throw v0

    .line 441
    :cond_5
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 442
    .line 443
    .line 444
    move-result-object v0

    .line 445
    throw v0

    .line 446
    :cond_6
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 447
    .line 448
    .line 449
    move-result-object v0

    .line 450
    throw v0

    .line 451
    :cond_7
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 452
    .line 453
    .line 454
    move-result-object v0

    .line 455
    throw v0

    .line 456
    :cond_8
    invoke-static {}, Lcom/local/deepseekshell/j1;->g()Ljava/io/IOException;

    .line 457
    .line 458
    .line 459
    move-result-object v0

    .line 460
    throw v0
.end method

.method public k()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/j1;->a:Ljava/security/KeyPair;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-interface {p0}, Ljava/security/Key;->getEncoded()[B

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {v0, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method
