.class public Lorg/mozilla/geckoview/WebRequestError;
.super Ljava/lang/Exception;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebRequestError$Error;,
        Lorg/mozilla/geckoview/WebRequestError$ErrorCategory;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final ERROR_BAD_HSTS_CERT:I = 0xb3

.field public static final ERROR_CATEGORY_CONTENT:I = 0x4

.field public static final ERROR_CATEGORY_NETWORK:I = 0x3

.field public static final ERROR_CATEGORY_PROXY:I = 0x6

.field public static final ERROR_CATEGORY_SAFEBROWSING:I = 0x7

.field public static final ERROR_CATEGORY_SECURITY:I = 0x2

.field public static final ERROR_CATEGORY_UNKNOWN:I = 0x1

.field public static final ERROR_CATEGORY_URI:I = 0x5

.field public static final ERROR_CONNECTION_REFUSED:I = 0x43

.field public static final ERROR_CONTENT_CRASHED:I = 0x44

.field public static final ERROR_CORRUPTED_CONTENT:I = 0x34

.field public static final ERROR_DATA_URI_TOO_LONG:I = 0x75

.field public static final ERROR_FILE_ACCESS_DENIED:I = 0x65

.field public static final ERROR_FILE_NOT_FOUND:I = 0x55

.field public static final ERROR_HARMFULADDON_URI:I = 0x67

.field public static final ERROR_HTTPS_ONLY:I = 0xa3

.field public static final ERROR_INVALID_CONTENT_ENCODING:I = 0x54

.field public static final ERROR_LOCAL_NETWORK_ACCESS_DENIED:I = 0xc3

.field public static final ERROR_MALFORMED_URI:I = 0x35

.field public static final ERROR_NET_INTERRUPT:I = 0x23

.field public static final ERROR_NET_RESET:I = 0x93

.field public static final ERROR_NET_TIMEOUT:I = 0x33

.field public static final ERROR_OFFLINE:I = 0x73

.field public static final ERROR_PORT_BLOCKED:I = 0x83

.field public static final ERROR_PROXY_CONNECTION_REFUSED:I = 0x26

.field public static final ERROR_REDIRECT_LOOP:I = 0x63

.field public static final ERROR_SAFEBROWSING_HARMFUL_URI:I = 0x47

.field public static final ERROR_SAFEBROWSING_MALWARE_URI:I = 0x27

.field public static final ERROR_SAFEBROWSING_PHISHING_URI:I = 0x57

.field public static final ERROR_SAFEBROWSING_UNWANTED_URI:I = 0x37

.field public static final ERROR_SECURITY_BAD_CERT:I = 0x32

.field public static final ERROR_SECURITY_SSL:I = 0x22

.field public static final ERROR_UNKNOWN:I = 0x11

.field public static final ERROR_UNKNOWN_HOST:I = 0x25

.field public static final ERROR_UNKNOWN_PROTOCOL:I = 0x45

.field public static final ERROR_UNKNOWN_PROXY_HOST:I = 0x36

.field public static final ERROR_UNKNOWN_SOCKET_TYPE:I = 0x53

.field public static final ERROR_UNSAFE_CONTENT_TYPE:I = 0x24


# instance fields
.field public final category:I

.field public final certificate:Ljava/security/cert/X509Certificate;

.field public final code:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    return-void
.end method

.method public constructor <init>(IILjava/security/cert/X509Certificate;)V
    .locals 2

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v1, "Request failed, error=0x%x, category=0x%x"

    .line 14
    .line 15
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    iput p1, p0, Lorg/mozilla/geckoview/WebRequestError;->code:I

    .line 23
    .line 24
    iput p2, p0, Lorg/mozilla/geckoview/WebRequestError;->category:I

    .line 25
    .line 26
    iput-object p3, p0, Lorg/mozilla/geckoview/WebRequestError;->certificate:Ljava/security/cert/X509Certificate;

    .line 27
    .line 28
    return-void
.end method

.method public static convertGeckoError(JI)I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-wide v0, 0x805d001fL

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    cmp-long v0, p0, v0

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const/16 p0, 0x57

    .line 11
    .line 12
    return p0

    .line 13
    :cond_0
    const-wide v0, 0x805d001eL

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    cmp-long v0, p0, v0

    .line 19
    .line 20
    if-nez v0, :cond_1

    .line 21
    .line 22
    const/16 p0, 0x27

    .line 23
    .line 24
    return p0

    .line 25
    :cond_1
    const-wide v0, 0x805d0023L

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    cmp-long v0, p0, v0

    .line 31
    .line 32
    if-nez v0, :cond_2

    .line 33
    .line 34
    const/16 p0, 0x37

    .line 35
    .line 36
    return p0

    .line 37
    :cond_2
    const-wide v0, 0x805d0026L

    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    cmp-long v0, p0, v0

    .line 43
    .line 44
    if-nez v0, :cond_3

    .line 45
    .line 46
    const/16 p0, 0x47

    .line 47
    .line 48
    return p0

    .line 49
    :cond_3
    const-wide v0, 0x805d002eL

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    cmp-long v0, p0, v0

    .line 55
    .line 56
    if-nez v0, :cond_4

    .line 57
    .line 58
    const/16 p0, 0x67

    .line 59
    .line 60
    return p0

    .line 61
    :cond_4
    const-wide v0, 0x805e0010L

    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    cmp-long v0, p0, v0

    .line 67
    .line 68
    if-nez v0, :cond_5

    .line 69
    .line 70
    const/16 p0, 0x44

    .line 71
    .line 72
    return p0

    .line 73
    :cond_5
    const-wide v0, 0x804b001bL

    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    cmp-long v0, p0, v0

    .line 79
    .line 80
    if-nez v0, :cond_6

    .line 81
    .line 82
    const/16 p0, 0x54

    .line 83
    .line 84
    return p0

    .line 85
    :cond_6
    const-wide v0, 0x804b004aL

    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    cmp-long v0, p0, v0

    .line 91
    .line 92
    if-nez v0, :cond_7

    .line 93
    .line 94
    const/16 p0, 0x24

    .line 95
    .line 96
    return p0

    .line 97
    :cond_7
    const-wide v0, 0x804b001dL

    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    cmp-long v0, p0, v0

    .line 103
    .line 104
    if-nez v0, :cond_8

    .line 105
    .line 106
    const/16 p0, 0x34

    .line 107
    .line 108
    return p0

    .line 109
    :cond_8
    const-wide v0, 0x804b0014L

    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    cmp-long v0, p0, v0

    .line 115
    .line 116
    if-nez v0, :cond_9

    .line 117
    .line 118
    const/16 p0, 0x93

    .line 119
    .line 120
    return p0

    .line 121
    :cond_9
    if-nez v0, :cond_a

    .line 122
    .line 123
    const/16 p0, 0x23

    .line 124
    .line 125
    return p0

    .line 126
    :cond_a
    const-wide v0, 0x804b000eL

    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    cmp-long v0, p0, v0

    .line 132
    .line 133
    if-nez v0, :cond_b

    .line 134
    .line 135
    const/16 p0, 0x33

    .line 136
    .line 137
    return p0

    .line 138
    :cond_b
    const-wide v0, 0x804b000dL

    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    cmp-long v0, p0, v0

    .line 144
    .line 145
    if-nez v0, :cond_c

    .line 146
    .line 147
    const/16 p0, 0x43

    .line 148
    .line 149
    return p0

    .line 150
    :cond_c
    const-wide v0, 0x804b0033L

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    cmp-long v0, p0, v0

    .line 156
    .line 157
    if-nez v0, :cond_d

    .line 158
    .line 159
    const/16 p0, 0x53

    .line 160
    .line 161
    return p0

    .line 162
    :cond_d
    const-wide v0, 0x804b001fL

    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    cmp-long v0, p0, v0

    .line 168
    .line 169
    if-nez v0, :cond_e

    .line 170
    .line 171
    const/16 p0, 0x63

    .line 172
    .line 173
    return p0

    .line 174
    :cond_e
    const-wide v0, 0x804b0056L

    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    cmp-long v0, p0, v0

    .line 180
    .line 181
    if-nez v0, :cond_f

    .line 182
    .line 183
    const/16 p0, 0xa3

    .line 184
    .line 185
    return p0

    .line 186
    :cond_f
    const-wide v0, 0x804b0059L

    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    cmp-long v0, p0, v0

    .line 192
    .line 193
    if-nez v0, :cond_10

    .line 194
    .line 195
    const/16 p0, 0xb3

    .line 196
    .line 197
    return p0

    .line 198
    :cond_10
    const-wide v0, 0x804b005fL

    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    cmp-long v0, p0, v0

    .line 204
    .line 205
    if-nez v0, :cond_11

    .line 206
    .line 207
    const/16 p0, 0xc3

    .line 208
    .line 209
    return p0

    .line 210
    :cond_11
    const-wide v0, 0x804b0010L

    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    cmp-long v0, p0, v0

    .line 216
    .line 217
    if-nez v0, :cond_12

    .line 218
    .line 219
    const/16 p0, 0x73

    .line 220
    .line 221
    return p0

    .line 222
    :cond_12
    const-wide v0, 0x804b0013L

    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    cmp-long v0, p0, v0

    .line 228
    .line 229
    if-nez v0, :cond_13

    .line 230
    .line 231
    const/16 p0, 0x83

    .line 232
    .line 233
    return p0

    .line 234
    :cond_13
    const-wide v0, 0x804b0012L

    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    cmp-long v0, p0, v0

    .line 240
    .line 241
    if-nez v0, :cond_14

    .line 242
    .line 243
    const/16 p0, 0x45

    .line 244
    .line 245
    return p0

    .line 246
    :cond_14
    const-wide v0, 0x804b001eL

    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    cmp-long v0, p0, v0

    .line 252
    .line 253
    if-nez v0, :cond_15

    .line 254
    .line 255
    const/16 p0, 0x25

    .line 256
    .line 257
    return p0

    .line 258
    :cond_15
    const-wide v0, 0x804b000aL

    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    cmp-long v0, p0, v0

    .line 264
    .line 265
    if-nez v0, :cond_16

    .line 266
    .line 267
    const/16 p0, 0x35

    .line 268
    .line 269
    return p0

    .line 270
    :cond_16
    const-wide v0, 0x80520012L

    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    cmp-long v0, p0, v0

    .line 276
    .line 277
    if-nez v0, :cond_17

    .line 278
    .line 279
    const/16 p0, 0x55

    .line 280
    .line 281
    return p0

    .line 282
    :cond_17
    const-wide v0, 0x80520015L

    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    cmp-long v0, p0, v0

    .line 288
    .line 289
    if-nez v0, :cond_18

    .line 290
    .line 291
    const/16 p0, 0x65

    .line 292
    .line 293
    return p0

    .line 294
    :cond_18
    const-wide v0, 0x804b002aL

    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    cmp-long v0, p0, v0

    .line 300
    .line 301
    if-nez v0, :cond_19

    .line 302
    .line 303
    const/16 p0, 0x36

    .line 304
    .line 305
    return p0

    .line 306
    :cond_19
    const-wide v0, 0x804b0048L

    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    cmp-long v0, p0, v0

    .line 312
    .line 313
    if-nez v0, :cond_1a

    .line 314
    .line 315
    const/16 p0, 0x26

    .line 316
    .line 317
    return p0

    .line 318
    :cond_1a
    const/16 v0, 0x10

    .line 319
    .line 320
    shr-long/2addr p0, v0

    .line 321
    const-wide/16 v0, 0x45

    .line 322
    .line 323
    sub-long/2addr p0, v0

    .line 324
    const-wide/16 v0, 0x1fff

    .line 325
    .line 326
    and-long/2addr p0, v0

    .line 327
    long-to-int p0, p0

    .line 328
    const/16 p1, 0x15

    .line 329
    .line 330
    if-ne p0, p1, :cond_1c

    .line 331
    .line 332
    const/4 p0, 0x1

    .line 333
    if-ne p2, p0, :cond_1b

    .line 334
    .line 335
    const/16 p0, 0x22

    .line 336
    .line 337
    return p0

    .line 338
    :cond_1b
    const/4 p0, 0x2

    .line 339
    if-ne p2, p0, :cond_1c

    .line 340
    .line 341
    const/16 p0, 0x32

    .line 342
    .line 343
    return p0

    .line 344
    :cond_1c
    const/16 p0, 0x11

    .line 345
    .line 346
    return p0
.end method

.method public static fromGeckoError(JII[B)Lorg/mozilla/geckoview/WebRequestError;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {p0, p1, p3}, Lorg/mozilla/geckoview/WebRequestError;->convertGeckoError(JI)I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/16 p3, 0x10

    .line 6
    .line 7
    shr-long/2addr p0, p3

    .line 8
    const-wide/16 v0, 0x45

    .line 9
    .line 10
    sub-long/2addr p0, v0

    .line 11
    const-wide/16 v0, 0x1fff

    .line 12
    .line 13
    and-long/2addr p0, v0

    .line 14
    long-to-int p0, p0

    .line 15
    int-to-long p0, p0

    .line 16
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/WebRequestError;->getErrorCategory(JI)I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    const/4 p1, 0x0

    .line 21
    if-eqz p4, :cond_0

    .line 22
    .line 23
    :try_start_0
    const-string p3, "X.509"

    .line 24
    .line 25
    invoke-static {p3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 26
    .line 27
    .line 28
    move-result-object p3

    .line 29
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 30
    .line 31
    invoke-direct {v0, p4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p3, v0}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    .line 35
    .line 36
    .line 37
    move-result-object p3

    .line 38
    check-cast p3, Ljava/security/cert/X509Certificate;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    move-object p1, p3

    .line 41
    goto :goto_0

    .line 42
    :catch_0
    const-string p0, "Unable to parse DER certificate"

    .line 43
    .line 44
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    return-object p1

    .line 48
    :cond_0
    :goto_0
    new-instance p3, Lorg/mozilla/geckoview/WebRequestError;

    .line 49
    .line 50
    invoke-direct {p3, p2, p0, p1}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    .line 51
    .line 52
    .line 53
    return-object p3
.end method

.method public static getErrorCategory(JI)I
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-wide/16 v0, 0x15

    .line 2
    .line 3
    cmp-long p0, p0, v0

    .line 4
    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x2

    .line 8
    return p0

    .line 9
    :cond_0
    and-int/lit8 p0, p2, 0xf

    .line 10
    .line 11
    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    instance-of v0, p1, Lorg/mozilla/geckoview/WebRequestError;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/WebRequestError;

    .line 8
    .line 9
    iget v0, p1, Lorg/mozilla/geckoview/WebRequestError;->code:I

    .line 10
    .line 11
    iget v2, p0, Lorg/mozilla/geckoview/WebRequestError;->code:I

    .line 12
    .line 13
    if-ne v0, v2, :cond_1

    .line 14
    .line 15
    iget p1, p1, Lorg/mozilla/geckoview/WebRequestError;->category:I

    .line 16
    .line 17
    iget p0, p0, Lorg/mozilla/geckoview/WebRequestError;->category:I

    .line 18
    .line 19
    if-ne p1, p0, :cond_1

    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    return p0

    .line 23
    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/WebRequestError;->category:I

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget p0, p0, Lorg/mozilla/geckoview/WebRequestError;->code:I

    .line 8
    .line 9
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method
