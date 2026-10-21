.class public final Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final k:[B

.field public static final l:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const/16 v0, 0x20

    .line 2
    .line 3
    new-array v0, v0, [B

    .line 4
    .line 5
    fill-array-data v0, :array_0

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k:[B

    .line 9
    .line 10
    const-string v0, "SHA-384"

    .line 11
    .line 12
    const-string v1, "SHA-512"

    .line 13
    .line 14
    const-string v2, "SHA-256"

    .line 15
    .line 16
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->l:[Ljava/lang/String;

    .line 21
    .line 22
    return-void

    .line 23
    :array_0
    .array-data 1
        0x28t
        -0x41t
        0x4et
        0x5et
        0x4et
        0x75t
        -0x76t
        0x41t
        0x64t
        0x0t
        0x4et
        0x56t
        -0x1t
        -0x6t
        0x1t
        0x8t
        0x2et
        0x2et
        0x0t
        -0x4at
        -0x30t
        0x68t
        0x3et
        -0x80t
        0x2ft
        0xct
        -0x57t
        -0x2t
        0x64t
        0x53t
        0x69t
        0x7at
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardProtectionPolicy;)V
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

.method public static i([B[B[B[B[BI[BIIZZ)[B
    .locals 3

    .line 1
    const/4 v0, 0x6

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x5

    .line 4
    if-eq p7, v0, :cond_4

    .line 5
    .line 6
    if-ne p7, v2, :cond_0

    .line 7
    .line 8
    goto :goto_1

    .line 9
    :cond_0
    const/16 p2, 0x20

    .line 10
    .line 11
    new-array p3, p2, [B

    .line 12
    .line 13
    array-length p4, p0

    .line 14
    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    invoke-static {p0, v1, p3, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 19
    .line 20
    .line 21
    rsub-int/lit8 p0, p2, 0x20

    .line 22
    .line 23
    sget-object p4, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k:[B

    .line 24
    .line 25
    invoke-static {p4, v1, p3, p2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    .line 27
    .line 28
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/MessageDigests;->a()Ljava/security/MessageDigest;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-virtual {p0, p3}, Ljava/security/MessageDigest;->update([B)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 36
    .line 37
    .line 38
    int-to-byte p1, p5

    .line 39
    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->update(B)V

    .line 40
    .line 41
    .line 42
    ushr-int/lit8 p1, p5, 0x8

    .line 43
    .line 44
    int-to-byte p1, p1

    .line 45
    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->update(B)V

    .line 46
    .line 47
    .line 48
    ushr-int/lit8 p1, p5, 0x10

    .line 49
    .line 50
    int-to-byte p1, p1

    .line 51
    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->update(B)V

    .line 52
    .line 53
    .line 54
    ushr-int/lit8 p1, p5, 0x18

    .line 55
    .line 56
    int-to-byte p1, p1

    .line 57
    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->update(B)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0, p6}, Ljava/security/MessageDigest;->update([B)V

    .line 61
    .line 62
    .line 63
    const/4 p1, 0x4

    .line 64
    if-ne p7, p1, :cond_1

    .line 65
    .line 66
    if-nez p9, :cond_1

    .line 67
    .line 68
    new-array p2, p1, [B

    .line 69
    .line 70
    fill-array-data p2, :array_0

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0, p2}, Ljava/security/MessageDigest;->update([B)V

    .line 74
    .line 75
    .line 76
    :cond_1
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    const/4 p3, 0x3

    .line 81
    if-eq p7, p3, :cond_2

    .line 82
    .line 83
    if-ne p7, p1, :cond_3

    .line 84
    .line 85
    :cond_2
    move p1, v1

    .line 86
    :goto_0
    const/16 p3, 0x32

    .line 87
    .line 88
    if-ge p1, p3, :cond_3

    .line 89
    .line 90
    invoke-virtual {p0, p2, v1, p8}, Ljava/security/MessageDigest;->update([BII)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    add-int/lit8 p1, p1, 0x1

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_3
    new-array p0, p8, [B

    .line 101
    .line 102
    invoke-static {p2, v1, p0, v1, p8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    .line 104
    .line 105
    return-object p0

    .line 106
    :cond_4
    :goto_1
    const/4 p5, 0x0

    .line 107
    const/16 p6, 0x8

    .line 108
    .line 109
    const/16 p8, 0x28

    .line 110
    .line 111
    if-eqz p10, :cond_7

    .line 112
    .line 113
    if-eqz p3, :cond_6

    .line 114
    .line 115
    new-array p4, p6, [B

    .line 116
    .line 117
    invoke-static {p1, p8, p4, v1, p6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 118
    .line 119
    .line 120
    if-ne p7, v2, :cond_5

    .line 121
    .line 122
    invoke-static {p0, p4, p2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k([B[B[B)[B

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    goto :goto_3

    .line 127
    :cond_5
    invoke-static {p0, p4, p2}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->j([B[B[B)[B

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    goto :goto_3

    .line 132
    :cond_6
    const-string p0, "/Encrypt/OE entry is missing"

    .line 133
    .line 134
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    return-object p5

    .line 138
    :cond_7
    if-eqz p4, :cond_9

    .line 139
    .line 140
    new-array p1, p6, [B

    .line 141
    .line 142
    invoke-static {p2, p8, p1, v1, p6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 143
    .line 144
    .line 145
    if-ne p7, v2, :cond_8

    .line 146
    .line 147
    invoke-static {p0, p1, p5}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k([B[B[B)[B

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    goto :goto_2

    .line 152
    :cond_8
    invoke-static {p0, p1, p5}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->j([B[B[B)[B

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    :goto_2
    move-object p3, p4

    .line 157
    :goto_3
    :try_start_0
    const-string p1, "AES/CBC/NoPadding"

    .line 158
    .line 159
    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    new-instance p2, Ljavax/crypto/spec/SecretKeySpec;

    .line 164
    .line 165
    const-string p4, "AES"

    .line 166
    .line 167
    invoke-direct {p2, p0, p4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 168
    .line 169
    .line 170
    new-instance p0, Ljavax/crypto/spec/IvParameterSpec;

    .line 171
    .line 172
    const/16 p4, 0x10

    .line 173
    .line 174
    new-array p4, p4, [B

    .line 175
    .line 176
    invoke-direct {p0, p4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 177
    .line 178
    .line 179
    const/4 p4, 0x2

    .line 180
    invoke-virtual {p1, p4, p2, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 181
    .line 182
    .line 183
    invoke-virtual {p1, p3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 184
    .line 185
    .line 186
    move-result-object p0
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    return-object p0

    .line 188
    :catch_0
    move-exception p0

    .line 189
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->n()V

    .line 190
    .line 191
    .line 192
    new-instance p1, Ljava/io/IOException;

    .line 193
    .line 194
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 195
    .line 196
    .line 197
    throw p1

    .line 198
    :cond_9
    const-string p0, "/Encrypt/UE entry is missing"

    .line 199
    .line 200
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    return-object p5

    .line 204
    nop

    .line 205
    :array_0
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method

.method public static j([B[B[B)[B
    .locals 10

    .line 1
    const/4 v0, 0x0

    .line 2
    const/16 v1, 0x30

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    if-nez p2, :cond_0

    .line 6
    .line 7
    new-array p2, v2, [B

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    array-length v3, p2

    .line 11
    if-lt v3, v1, :cond_9

    .line 12
    .line 13
    array-length v3, p2

    .line 14
    if-le v3, v1, :cond_1

    .line 15
    .line 16
    new-array v3, v1, [B

    .line 17
    .line 18
    invoke-static {p2, v2, v3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 19
    .line 20
    .line 21
    move-object p2, v3

    .line 22
    :cond_1
    :goto_0
    array-length v3, p0

    .line 23
    const/16 v4, 0x7f

    .line 24
    .line 25
    if-gt v3, v4, :cond_2

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_2
    new-array v3, v4, [B

    .line 29
    .line 30
    invoke-static {p0, v2, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 31
    .line 32
    .line 33
    move-object p0, v3

    .line 34
    :goto_1
    array-length v3, p0

    .line 35
    array-length v4, p1

    .line 36
    add-int/2addr v3, v4

    .line 37
    array-length v4, p2

    .line 38
    add-int/2addr v3, v4

    .line 39
    new-array v3, v3, [B

    .line 40
    .line 41
    array-length v4, p0

    .line 42
    invoke-static {p0, v2, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 43
    .line 44
    .line 45
    array-length v4, p0

    .line 46
    array-length v5, p1

    .line 47
    invoke-static {p1, v2, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    .line 49
    .line 50
    array-length v4, p0

    .line 51
    array-length p1, p1

    .line 52
    add-int/2addr v4, p1

    .line 53
    array-length p1, p2

    .line 54
    invoke-static {p2, v2, v3, v4, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    .line 56
    .line 57
    :try_start_0
    const-string p1, "SHA-256"

    .line 58
    .line 59
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 60
    .line 61
    .line 62
    move-result-object p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    :try_start_1
    invoke-virtual {p1, v3}, Ljava/security/MessageDigest;->digest([B)[B

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    move v3, v2

    .line 68
    :goto_2
    const/16 v4, 0x40

    .line 69
    .line 70
    const/4 v5, 0x1

    .line 71
    if-lt v3, v4, :cond_5

    .line 72
    .line 73
    array-length v6, v0

    .line 74
    sub-int/2addr v6, v5

    .line 75
    aget-byte v0, v0, v6

    .line 76
    .line 77
    and-int/lit16 v0, v0, 0xff

    .line 78
    .line 79
    add-int/lit8 v6, v3, -0x20

    .line 80
    .line 81
    if-le v0, v6, :cond_3

    .line 82
    .line 83
    goto :goto_3

    .line 84
    :cond_3
    array-length p0, p1

    .line 85
    const/16 p2, 0x20

    .line 86
    .line 87
    if-le p0, p2, :cond_4

    .line 88
    .line 89
    new-array p0, p2, [B

    .line 90
    .line 91
    invoke-static {p1, v2, p0, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 92
    .line 93
    .line 94
    return-object p0

    .line 95
    :cond_4
    return-object p1

    .line 96
    :cond_5
    :goto_3
    array-length v0, p2

    .line 97
    if-lt v0, v1, :cond_6

    .line 98
    .line 99
    array-length v0, p0

    .line 100
    array-length v6, p1

    .line 101
    add-int/2addr v0, v6

    .line 102
    add-int/2addr v0, v1

    .line 103
    mul-int/2addr v0, v4

    .line 104
    new-array v0, v0, [B

    .line 105
    .line 106
    goto :goto_4

    .line 107
    :cond_6
    array-length v0, p0

    .line 108
    array-length v6, p1

    .line 109
    add-int/2addr v0, v6

    .line 110
    mul-int/2addr v0, v4

    .line 111
    new-array v0, v0, [B

    .line 112
    .line 113
    :goto_4
    move v6, v2

    .line 114
    move v7, v6

    .line 115
    :goto_5
    if-ge v6, v4, :cond_8

    .line 116
    .line 117
    array-length v8, p0

    .line 118
    invoke-static {p0, v2, v0, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    .line 120
    .line 121
    array-length v8, p0

    .line 122
    add-int/2addr v7, v8

    .line 123
    array-length v8, p1

    .line 124
    invoke-static {p1, v2, v0, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 125
    .line 126
    .line 127
    array-length v8, p1

    .line 128
    add-int/2addr v7, v8

    .line 129
    array-length v8, p2

    .line 130
    if-lt v8, v1, :cond_7

    .line 131
    .line 132
    invoke-static {p2, v2, v0, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 133
    .line 134
    .line 135
    add-int/lit8 v7, v7, 0x30

    .line 136
    .line 137
    :cond_7
    add-int/lit8 v6, v6, 0x1

    .line 138
    .line 139
    goto :goto_5

    .line 140
    :cond_8
    const/16 v4, 0x10

    .line 141
    .line 142
    new-array v6, v4, [B

    .line 143
    .line 144
    new-array v7, v4, [B

    .line 145
    .line 146
    invoke-static {p1, v2, v6, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 147
    .line 148
    .line 149
    invoke-static {p1, v4, v7, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 150
    .line 151
    .line 152
    const-string p1, "AES/CBC/NoPadding"

    .line 153
    .line 154
    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 155
    .line 156
    .line 157
    move-result-object p1

    .line 158
    new-instance v8, Ljavax/crypto/spec/SecretKeySpec;

    .line 159
    .line 160
    const-string v9, "AES"

    .line 161
    .line 162
    invoke-direct {v8, v6, v9}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 163
    .line 164
    .line 165
    new-instance v6, Ljavax/crypto/spec/IvParameterSpec;

    .line 166
    .line 167
    invoke-direct {v6, v7}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {p1, v5, v8, v6}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {p1, v0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    new-array p1, v4, [B

    .line 178
    .line 179
    invoke-static {v0, v2, p1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    .line 181
    .line 182
    new-instance v4, Ljava/math/BigInteger;

    .line 183
    .line 184
    invoke-direct {v4, v5, p1}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 185
    .line 186
    .line 187
    new-instance p1, Ljava/math/BigInteger;

    .line 188
    .line 189
    const-string v5, "3"

    .line 190
    .line 191
    invoke-direct {p1, v5}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v4, p1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    .line 195
    .line 196
    .line 197
    move-result-object p1

    .line 198
    sget-object v4, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->l:[Ljava/lang/String;

    .line 199
    .line 200
    invoke-virtual {p1}, Ljava/math/BigInteger;->intValue()I

    .line 201
    .line 202
    .line 203
    move-result p1

    .line 204
    aget-object p1, v4, p1

    .line 205
    .line 206
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 207
    .line 208
    .line 209
    move-result-object p1

    .line 210
    invoke-virtual {p1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 211
    .line 212
    .line 213
    move-result-object p1

    .line 214
    add-int/lit8 v3, v3, 0x1

    .line 215
    .line 216
    goto/16 :goto_2

    .line 217
    .line 218
    :catch_0
    move-exception p0

    .line 219
    goto :goto_6

    .line 220
    :catch_1
    move-exception p0

    .line 221
    new-instance p1, Ljava/lang/RuntimeException;

    .line 222
    .line 223
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 224
    .line 225
    .line 226
    throw p1
    :try_end_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_1 .. :try_end_1} :catch_0

    .line 227
    :goto_6
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->n()V

    .line 228
    .line 229
    .line 230
    new-instance p1, Ljava/io/IOException;

    .line 231
    .line 232
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 233
    .line 234
    .line 235
    throw p1

    .line 236
    :cond_9
    const-string p0, "Bad U length"

    .line 237
    .line 238
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 239
    .line 240
    .line 241
    return-object v0
.end method

.method public static k([B[B[B)[B
    .locals 1

    .line 1
    :try_start_0
    const-string v0, "SHA-256"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 4
    .line 5
    .line 6
    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 11
    .line 12
    .line 13
    if-nez p2, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :cond_0
    invoke-virtual {v0, p2}, Ljava/security/MessageDigest;->digest([B)[B

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :catch_0
    move-exception p0

    .line 26
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    return-object p0
.end method

.method public static n()V
    .locals 2

    .line 1
    :try_start_0
    const-string v0, "AES"

    .line 2
    .line 3
    invoke-static {v0}, Ljavax/crypto/Cipher;->getMaxAllowedKeyLength(Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const v1, 0x7fffffff

    .line 8
    .line 9
    .line 10
    if-eq v0, v1, :cond_0

    .line 11
    .line 12
    const-string v0, "PdfBox-Android"

    .line 13
    .line 14
    const-string v1, "JCE unlimited strength jurisdiction policy files are not installed"

    .line 15
    .line 16
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    :catch_0
    :cond_0
    return-void
.end method


# virtual methods
.method public final h(Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/encryption/DecryptionMaterial;)V
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    instance-of v4, v3, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardDecryptionMaterial;

    .line 10
    .line 11
    if-eqz v4, :cond_51

    .line 12
    .line 13
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->f()I

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    iget-object v9, v1, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 18
    .line 19
    const/4 v5, 0x4

    .line 20
    if-lt v4, v5, :cond_2

    .line 21
    .line 22
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->G4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 23
    .line 24
    invoke-virtual {v9, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 29
    .line 30
    if-nez v4, :cond_0

    .line 31
    .line 32
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->m2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 33
    .line 34
    :cond_0
    iput-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->h:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 35
    .line 36
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->H4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 37
    .line 38
    invoke-virtual {v9, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 43
    .line 44
    if-nez v4, :cond_1

    .line 45
    .line 46
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->m2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 47
    .line 48
    :cond_1
    iput-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->i:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 49
    .line 50
    :cond_2
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->h()Z

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    iput-boolean v4, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->d:Z

    .line 55
    .line 56
    check-cast v3, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardDecryptionMaterial;

    .line 57
    .line 58
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardDecryptionMaterial;->a:Ljava/lang/String;

    .line 59
    .line 60
    if-nez v3, :cond_3

    .line 61
    .line 62
    const-string v3, ""

    .line 63
    .line 64
    :cond_3
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->I3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 65
    .line 66
    const/4 v10, 0x0

    .line 67
    const/4 v11, 0x0

    .line 68
    invoke-virtual {v9, v4, v10, v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 69
    .line 70
    .line 71
    move-result v17

    .line 72
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->c4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 73
    .line 74
    invoke-virtual {v9, v4, v10, v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->f()I

    .line 79
    .line 80
    .line 81
    move-result v4

    .line 82
    const/16 v12, 0x8

    .line 83
    .line 84
    const/4 v13, 0x5

    .line 85
    const/4 v14, 0x1

    .line 86
    if-ne v4, v14, :cond_4

    .line 87
    .line 88
    move v4, v13

    .line 89
    goto :goto_0

    .line 90
    :cond_4
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->c()I

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    div-int/2addr v4, v12

    .line 95
    :goto_0
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->f()I

    .line 96
    .line 97
    .line 98
    move-result v7

    .line 99
    const/16 v15, 0x10

    .line 100
    .line 101
    const/16 v8, 0x20

    .line 102
    .line 103
    const-string v10, "PdfBox-Android"

    .line 104
    .line 105
    if-eq v7, v5, :cond_6

    .line 106
    .line 107
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->f()I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    if-ne v5, v13, :cond_5

    .line 112
    .line 113
    goto :goto_1

    .line 114
    :cond_5
    move/from16 v16, v12

    .line 115
    .line 116
    goto/16 :goto_3

    .line 117
    .line 118
    :cond_6
    :goto_1
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->E4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 119
    .line 120
    invoke-virtual {v1, v5}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->a(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/encryption/PDCryptFilterDictionary;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    if-eqz v5, :cond_5

    .line 125
    .line 126
    iget-object v5, v5, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDCryptFilterDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 127
    .line 128
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->r0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 129
    .line 130
    invoke-virtual {v5, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 131
    .line 132
    .line 133
    move-result-object v5

    .line 134
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 135
    .line 136
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->q:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 137
    .line 138
    invoke-virtual {v7, v5}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v7

    .line 142
    move/from16 v16, v12

    .line 143
    .line 144
    const-string v12, "Using "

    .line 145
    .line 146
    if-eqz v7, :cond_8

    .line 147
    .line 148
    iput-boolean v14, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f:Z

    .line 149
    .line 150
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 151
    .line 152
    iget-object v7, v9, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 153
    .line 154
    invoke-interface {v7, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    move-result v4

    .line 158
    if-eqz v4, :cond_7

    .line 159
    .line 160
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->c()I

    .line 161
    .line 162
    .line 163
    move-result v4

    .line 164
    div-int/lit8 v4, v4, 0x8

    .line 165
    .line 166
    if-ge v4, v15, :cond_7

    .line 167
    .line 168
    new-instance v7, Ljava/lang/StringBuilder;

    .line 169
    .line 170
    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    const-string v15, " bytes key length instead of 16 in AESV2 encryption?!"

    .line 177
    .line 178
    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v7

    .line 185
    invoke-static {v10, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    .line 187
    .line 188
    goto :goto_2

    .line 189
    :cond_7
    const/16 v4, 0x10

    .line 190
    .line 191
    :cond_8
    :goto_2
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->r:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 192
    .line 193
    invoke-virtual {v7, v5}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 194
    .line 195
    .line 196
    move-result v5

    .line 197
    if-eqz v5, :cond_9

    .line 198
    .line 199
    iput-boolean v14, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f:Z

    .line 200
    .line 201
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 202
    .line 203
    iget-object v5, v9, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 204
    .line 205
    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v4

    .line 209
    if-eqz v4, :cond_a

    .line 210
    .line 211
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->c()I

    .line 212
    .line 213
    .line 214
    move-result v4

    .line 215
    div-int/lit8 v4, v4, 0x8

    .line 216
    .line 217
    if-ge v4, v8, :cond_a

    .line 218
    .line 219
    new-instance v5, Ljava/lang/StringBuilder;

    .line 220
    .line 221
    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 222
    .line 223
    .line 224
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    const-string v7, " bytes key length instead of 32 in AESV3 encryption?!"

    .line 228
    .line 229
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object v5

    .line 236
    invoke-static {v10, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    .line 238
    .line 239
    :cond_9
    :goto_3
    move v7, v4

    .line 240
    goto :goto_4

    .line 241
    :cond_a
    move v7, v8

    .line 242
    :goto_4
    if-eqz v2, :cond_b

    .line 243
    .line 244
    iget-object v4, v2, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 245
    .line 246
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 247
    .line 248
    .line 249
    move-result v4

    .line 250
    if-lt v4, v14, :cond_b

    .line 251
    .line 252
    invoke-virtual {v2, v11}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 253
    .line 254
    .line 255
    move-result-object v2

    .line 256
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 257
    .line 258
    iget-object v2, v2, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 259
    .line 260
    :goto_5
    move-object v5, v2

    .line 261
    goto :goto_6

    .line 262
    :cond_b
    new-array v2, v11, [B

    .line 263
    .line 264
    goto :goto_5

    .line 265
    :goto_6
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/encryption/PDEncryption;->h()Z

    .line 266
    .line 267
    .line 268
    move-result v21

    .line 269
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->b5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 270
    .line 271
    invoke-virtual {v9, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 272
    .line 273
    .line 274
    move-result-object v1

    .line 275
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 276
    .line 277
    if-eqz v1, :cond_c

    .line 278
    .line 279
    iget-object v1, v1, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 280
    .line 281
    move-object v2, v1

    .line 282
    goto :goto_7

    .line 283
    :cond_c
    const/4 v2, 0x0

    .line 284
    :goto_7
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->q3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 285
    .line 286
    invoke-virtual {v9, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 287
    .line 288
    .line 289
    move-result-object v1

    .line 290
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 291
    .line 292
    if-eqz v1, :cond_d

    .line 293
    .line 294
    iget-object v1, v1, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 295
    .line 296
    goto :goto_8

    .line 297
    :cond_d
    const/4 v1, 0x0

    .line 298
    :goto_8
    sget-object v4, Lcom/tom_roush/pdfbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 299
    .line 300
    const/4 v12, 0x6

    .line 301
    if-eq v6, v12, :cond_f

    .line 302
    .line 303
    if-ne v6, v13, :cond_e

    .line 304
    .line 305
    goto :goto_a

    .line 306
    :cond_e
    move/from16 v19, v8

    .line 307
    .line 308
    move/from16 v22, v16

    .line 309
    .line 310
    const/16 v16, 0x0

    .line 311
    .line 312
    const/16 v20, 0x0

    .line 313
    .line 314
    :goto_9
    move-object v15, v4

    .line 315
    goto :goto_e

    .line 316
    :cond_f
    :goto_a
    sget-object v4, Lcom/tom_roush/pdfbox/util/Charsets;->f:Ljava/nio/charset/Charset;

    .line 317
    .line 318
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->c5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 319
    .line 320
    invoke-virtual {v9, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 321
    .line 322
    .line 323
    move-result-object v15

    .line 324
    check-cast v15, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 325
    .line 326
    if-eqz v15, :cond_10

    .line 327
    .line 328
    iget-object v15, v15, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 329
    .line 330
    :goto_b
    move/from16 v19, v8

    .line 331
    .line 332
    goto :goto_c

    .line 333
    :cond_10
    const/4 v15, 0x0

    .line 334
    goto :goto_b

    .line 335
    :goto_c
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->y3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 336
    .line 337
    invoke-virtual {v9, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 338
    .line 339
    .line 340
    move-result-object v8

    .line 341
    check-cast v8, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 342
    .line 343
    if-eqz v8, :cond_11

    .line 344
    .line 345
    iget-object v8, v8, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 346
    .line 347
    goto :goto_d

    .line 348
    :cond_11
    const/4 v8, 0x0

    .line 349
    :goto_d
    move-object/from16 v20, v8

    .line 350
    .line 351
    move/from16 v22, v16

    .line 352
    .line 353
    move-object/from16 v16, v15

    .line 354
    .line 355
    goto :goto_9

    .line 356
    :goto_e
    if-ne v6, v12, :cond_3f

    .line 357
    .line 358
    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    .line 359
    .line 360
    .line 361
    move-result-object v13

    .line 362
    move v12, v11

    .line 363
    :goto_f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 364
    .line 365
    .line 366
    move-result v8

    .line 367
    if-ge v12, v8, :cond_13

    .line 368
    .line 369
    invoke-virtual {v3, v12}, Ljava/lang/String;->charAt(I)C

    .line 370
    .line 371
    .line 372
    move-result v8

    .line 373
    invoke-static {v8}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SaslPrep;->a(C)Z

    .line 374
    .line 375
    .line 376
    move-result v8

    .line 377
    if-eqz v8, :cond_12

    .line 378
    .line 379
    aput-char v19, v13, v12

    .line 380
    .line 381
    :cond_12
    add-int/lit8 v12, v12, 0x1

    .line 382
    .line 383
    goto :goto_f

    .line 384
    :cond_13
    move v8, v11

    .line 385
    move v12, v8

    .line 386
    :goto_10
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 387
    .line 388
    .line 389
    move-result v14

    .line 390
    const/16 v11, 0x200c

    .line 391
    .line 392
    if-ge v8, v14, :cond_17

    .line 393
    .line 394
    aget-char v14, v13, v8

    .line 395
    .line 396
    const/16 v4, 0xad

    .line 397
    .line 398
    if-eq v14, v4, :cond_16

    .line 399
    .line 400
    const/16 v4, 0x34f

    .line 401
    .line 402
    if-eq v14, v4, :cond_16

    .line 403
    .line 404
    const/16 v4, 0x1806

    .line 405
    .line 406
    if-eq v14, v4, :cond_16

    .line 407
    .line 408
    const/16 v4, 0x180b

    .line 409
    .line 410
    if-eq v14, v4, :cond_16

    .line 411
    .line 412
    const/16 v4, 0x180c

    .line 413
    .line 414
    if-eq v14, v4, :cond_16

    .line 415
    .line 416
    const/16 v4, 0x180d

    .line 417
    .line 418
    if-eq v14, v4, :cond_16

    .line 419
    .line 420
    const/16 v4, 0x200b

    .line 421
    .line 422
    if-eq v14, v4, :cond_16

    .line 423
    .line 424
    if-eq v14, v11, :cond_16

    .line 425
    .line 426
    const/16 v4, 0x200d

    .line 427
    .line 428
    if-eq v14, v4, :cond_16

    .line 429
    .line 430
    const/16 v4, 0x2060

    .line 431
    .line 432
    if-eq v14, v4, :cond_16

    .line 433
    .line 434
    const v4, 0xfe00

    .line 435
    .line 436
    .line 437
    if-gt v4, v14, :cond_14

    .line 438
    .line 439
    const v4, 0xfe0f

    .line 440
    .line 441
    .line 442
    if-le v14, v4, :cond_16

    .line 443
    .line 444
    :cond_14
    const v4, 0xfeff

    .line 445
    .line 446
    .line 447
    if-ne v14, v4, :cond_15

    .line 448
    .line 449
    goto :goto_11

    .line 450
    :cond_15
    add-int/lit8 v4, v12, 0x1

    .line 451
    .line 452
    aput-char v14, v13, v12

    .line 453
    .line 454
    move v12, v4

    .line 455
    :cond_16
    :goto_11
    add-int/lit8 v8, v8, 0x1

    .line 456
    .line 457
    const/4 v11, 0x0

    .line 458
    goto :goto_10

    .line 459
    :cond_17
    const/4 v4, 0x0

    .line 460
    invoke-static {v13, v4, v12}, Ljava/nio/CharBuffer;->wrap([CII)Ljava/nio/CharBuffer;

    .line 461
    .line 462
    .line 463
    move-result-object v3

    .line 464
    sget-object v4, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    .line 465
    .line 466
    invoke-static {v3, v4}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    .line 467
    .line 468
    .line 469
    move-result-object v3

    .line 470
    const/4 v4, 0x0

    .line 471
    const/4 v8, 0x0

    .line 472
    const/4 v12, 0x0

    .line 473
    const/4 v13, 0x0

    .line 474
    :goto_12
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 475
    .line 476
    .line 477
    move-result v14

    .line 478
    if-ge v4, v14, :cond_3c

    .line 479
    .line 480
    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    .line 481
    .line 482
    .line 483
    move-result v14

    .line 484
    int-to-char v11, v14

    .line 485
    invoke-static {v11}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SaslPrep;->a(C)Z

    .line 486
    .line 487
    .line 488
    move-result v26

    .line 489
    if-nez v26, :cond_3b

    .line 490
    .line 491
    move-object/from16 v26, v2

    .line 492
    .line 493
    if-ltz v11, :cond_18

    .line 494
    .line 495
    const/16 v2, 0x1f

    .line 496
    .line 497
    if-le v11, v2, :cond_3b

    .line 498
    .line 499
    :cond_18
    const/16 v2, 0x7f

    .line 500
    .line 501
    if-eq v11, v2, :cond_3b

    .line 502
    .line 503
    const/16 v2, 0x80

    .line 504
    .line 505
    if-gt v2, v14, :cond_19

    .line 506
    .line 507
    const/16 v2, 0x9f

    .line 508
    .line 509
    if-le v14, v2, :cond_3b

    .line 510
    .line 511
    :cond_19
    const/16 v2, 0x6dd

    .line 512
    .line 513
    if-eq v14, v2, :cond_3b

    .line 514
    .line 515
    const/16 v2, 0x70f

    .line 516
    .line 517
    if-eq v14, v2, :cond_3b

    .line 518
    .line 519
    const/16 v2, 0x180e

    .line 520
    .line 521
    if-eq v14, v2, :cond_3b

    .line 522
    .line 523
    const/16 v2, 0x200c

    .line 524
    .line 525
    if-eq v14, v2, :cond_3b

    .line 526
    .line 527
    const/16 v11, 0x200d

    .line 528
    .line 529
    if-eq v14, v11, :cond_3b

    .line 530
    .line 531
    const/16 v2, 0x2028

    .line 532
    .line 533
    if-eq v14, v2, :cond_3b

    .line 534
    .line 535
    const/16 v2, 0x2029

    .line 536
    .line 537
    if-eq v14, v2, :cond_3b

    .line 538
    .line 539
    const/16 v2, 0x2060

    .line 540
    .line 541
    if-eq v14, v2, :cond_3b

    .line 542
    .line 543
    const/16 v2, 0x2061

    .line 544
    .line 545
    if-eq v14, v2, :cond_3b

    .line 546
    .line 547
    const/16 v2, 0x2062

    .line 548
    .line 549
    if-eq v14, v2, :cond_3b

    .line 550
    .line 551
    const/16 v2, 0x2063

    .line 552
    .line 553
    if-eq v14, v2, :cond_3b

    .line 554
    .line 555
    const/16 v2, 0x206f

    .line 556
    .line 557
    const/16 v11, 0x206a

    .line 558
    .line 559
    if-gt v11, v14, :cond_1a

    .line 560
    .line 561
    if-le v14, v2, :cond_3b

    .line 562
    .line 563
    :cond_1a
    const v2, 0xfeff

    .line 564
    .line 565
    .line 566
    if-eq v14, v2, :cond_3b

    .line 567
    .line 568
    const v2, 0xfffc

    .line 569
    .line 570
    .line 571
    const v11, 0xfff9

    .line 572
    .line 573
    .line 574
    if-gt v11, v14, :cond_1b

    .line 575
    .line 576
    if-le v14, v2, :cond_3b

    .line 577
    .line 578
    :cond_1b
    const v2, 0x1d173

    .line 579
    .line 580
    .line 581
    if-gt v2, v14, :cond_1c

    .line 582
    .line 583
    const v2, 0x1d17a

    .line 584
    .line 585
    .line 586
    if-le v14, v2, :cond_3b

    .line 587
    .line 588
    :cond_1c
    const v2, 0xe000

    .line 589
    .line 590
    .line 591
    if-gt v2, v14, :cond_1d

    .line 592
    .line 593
    const v2, 0xf8ff

    .line 594
    .line 595
    .line 596
    if-le v14, v2, :cond_3b

    .line 597
    .line 598
    :cond_1d
    const/high16 v2, 0xf0000

    .line 599
    .line 600
    if-gt v2, v14, :cond_1e

    .line 601
    .line 602
    const v2, 0xffffd

    .line 603
    .line 604
    .line 605
    if-le v14, v2, :cond_3b

    .line 606
    .line 607
    :cond_1e
    const/high16 v2, 0x100000

    .line 608
    .line 609
    if-gt v2, v14, :cond_1f

    .line 610
    .line 611
    const v2, 0x10fffd

    .line 612
    .line 613
    .line 614
    if-le v14, v2, :cond_3b

    .line 615
    .line 616
    :cond_1f
    const v2, 0xfdd0

    .line 617
    .line 618
    .line 619
    if-gt v2, v14, :cond_20

    .line 620
    .line 621
    const v2, 0xfdef

    .line 622
    .line 623
    .line 624
    if-le v14, v2, :cond_3b

    .line 625
    .line 626
    :cond_20
    const v2, 0xfffe

    .line 627
    .line 628
    .line 629
    if-gt v2, v14, :cond_21

    .line 630
    .line 631
    const v2, 0xffff

    .line 632
    .line 633
    .line 634
    if-le v14, v2, :cond_3b

    .line 635
    .line 636
    :cond_21
    const v2, 0x1fffe

    .line 637
    .line 638
    .line 639
    if-gt v2, v14, :cond_22

    .line 640
    .line 641
    const v2, 0x1ffff

    .line 642
    .line 643
    .line 644
    if-le v14, v2, :cond_3b

    .line 645
    .line 646
    :cond_22
    const v2, 0x2fffe

    .line 647
    .line 648
    .line 649
    if-gt v2, v14, :cond_23

    .line 650
    .line 651
    const v2, 0x2ffff

    .line 652
    .line 653
    .line 654
    if-le v14, v2, :cond_3b

    .line 655
    .line 656
    :cond_23
    const v2, 0x3fffe

    .line 657
    .line 658
    .line 659
    if-gt v2, v14, :cond_24

    .line 660
    .line 661
    const v2, 0x3ffff

    .line 662
    .line 663
    .line 664
    if-le v14, v2, :cond_3b

    .line 665
    .line 666
    :cond_24
    const v2, 0x4fffe

    .line 667
    .line 668
    .line 669
    if-gt v2, v14, :cond_25

    .line 670
    .line 671
    const v2, 0x4ffff

    .line 672
    .line 673
    .line 674
    if-le v14, v2, :cond_3b

    .line 675
    .line 676
    :cond_25
    const v2, 0x5fffe

    .line 677
    .line 678
    .line 679
    if-gt v2, v14, :cond_26

    .line 680
    .line 681
    const v2, 0x5ffff

    .line 682
    .line 683
    .line 684
    if-le v14, v2, :cond_3b

    .line 685
    .line 686
    :cond_26
    const v2, 0x6fffe

    .line 687
    .line 688
    .line 689
    if-gt v2, v14, :cond_27

    .line 690
    .line 691
    const v2, 0x6ffff

    .line 692
    .line 693
    .line 694
    if-le v14, v2, :cond_3b

    .line 695
    .line 696
    :cond_27
    const v2, 0x7fffe

    .line 697
    .line 698
    .line 699
    if-gt v2, v14, :cond_28

    .line 700
    .line 701
    const v2, 0x7ffff

    .line 702
    .line 703
    .line 704
    if-le v14, v2, :cond_3b

    .line 705
    .line 706
    :cond_28
    const v2, 0x8fffe

    .line 707
    .line 708
    .line 709
    if-gt v2, v14, :cond_29

    .line 710
    .line 711
    const v2, 0x8ffff

    .line 712
    .line 713
    .line 714
    if-le v14, v2, :cond_3b

    .line 715
    .line 716
    :cond_29
    const v2, 0x9fffe

    .line 717
    .line 718
    .line 719
    if-gt v2, v14, :cond_2a

    .line 720
    .line 721
    const v2, 0x9ffff

    .line 722
    .line 723
    .line 724
    if-le v14, v2, :cond_3b

    .line 725
    .line 726
    :cond_2a
    const v2, 0xafffe

    .line 727
    .line 728
    .line 729
    if-gt v2, v14, :cond_2b

    .line 730
    .line 731
    const v2, 0xaffff

    .line 732
    .line 733
    .line 734
    if-le v14, v2, :cond_3b

    .line 735
    .line 736
    :cond_2b
    const v2, 0xbfffe

    .line 737
    .line 738
    .line 739
    if-gt v2, v14, :cond_2c

    .line 740
    .line 741
    const v2, 0xbffff

    .line 742
    .line 743
    .line 744
    if-le v14, v2, :cond_3b

    .line 745
    .line 746
    :cond_2c
    const v2, 0xcfffe

    .line 747
    .line 748
    .line 749
    if-gt v2, v14, :cond_2d

    .line 750
    .line 751
    const v2, 0xcffff

    .line 752
    .line 753
    .line 754
    if-le v14, v2, :cond_3b

    .line 755
    .line 756
    :cond_2d
    const v2, 0xdfffe

    .line 757
    .line 758
    .line 759
    if-gt v2, v14, :cond_2e

    .line 760
    .line 761
    const v2, 0xdffff

    .line 762
    .line 763
    .line 764
    if-le v14, v2, :cond_3b

    .line 765
    .line 766
    :cond_2e
    const v2, 0xefffe

    .line 767
    .line 768
    .line 769
    if-gt v2, v14, :cond_2f

    .line 770
    .line 771
    const v2, 0xeffff

    .line 772
    .line 773
    .line 774
    if-le v14, v2, :cond_3b

    .line 775
    .line 776
    :cond_2f
    const v2, 0xffffe

    .line 777
    .line 778
    .line 779
    if-gt v2, v14, :cond_30

    .line 780
    .line 781
    const v2, 0xfffff

    .line 782
    .line 783
    .line 784
    if-le v14, v2, :cond_3b

    .line 785
    .line 786
    :cond_30
    const v2, 0x10fffe

    .line 787
    .line 788
    .line 789
    if-gt v2, v14, :cond_31

    .line 790
    .line 791
    const v2, 0x10ffff

    .line 792
    .line 793
    .line 794
    if-le v14, v2, :cond_3b

    .line 795
    .line 796
    :cond_31
    const v2, 0xd800

    .line 797
    .line 798
    .line 799
    if-gt v2, v14, :cond_32

    .line 800
    .line 801
    const v2, 0xdfff

    .line 802
    .line 803
    .line 804
    if-le v14, v2, :cond_3b

    .line 805
    .line 806
    :cond_32
    if-eq v14, v11, :cond_3b

    .line 807
    .line 808
    const v2, 0xfffa

    .line 809
    .line 810
    .line 811
    if-eq v14, v2, :cond_3b

    .line 812
    .line 813
    const v2, 0xfffb

    .line 814
    .line 815
    .line 816
    if-eq v14, v2, :cond_3b

    .line 817
    .line 818
    const v2, 0xfffc

    .line 819
    .line 820
    .line 821
    if-eq v14, v2, :cond_3b

    .line 822
    .line 823
    const v2, 0xfffd

    .line 824
    .line 825
    .line 826
    if-eq v14, v2, :cond_3b

    .line 827
    .line 828
    const/16 v2, 0x2ff0

    .line 829
    .line 830
    if-gt v2, v14, :cond_33

    .line 831
    .line 832
    const/16 v2, 0x2ffb

    .line 833
    .line 834
    if-le v14, v2, :cond_3b

    .line 835
    .line 836
    :cond_33
    const/16 v2, 0x340

    .line 837
    .line 838
    if-eq v14, v2, :cond_3b

    .line 839
    .line 840
    const/16 v2, 0x341

    .line 841
    .line 842
    if-eq v14, v2, :cond_3b

    .line 843
    .line 844
    const/16 v2, 0x200e

    .line 845
    .line 846
    if-eq v14, v2, :cond_3b

    .line 847
    .line 848
    const/16 v2, 0x200f

    .line 849
    .line 850
    if-eq v14, v2, :cond_3b

    .line 851
    .line 852
    const/16 v2, 0x202a

    .line 853
    .line 854
    if-eq v14, v2, :cond_3b

    .line 855
    .line 856
    const/16 v2, 0x202b

    .line 857
    .line 858
    if-eq v14, v2, :cond_3b

    .line 859
    .line 860
    const/16 v2, 0x202c

    .line 861
    .line 862
    if-eq v14, v2, :cond_3b

    .line 863
    .line 864
    const/16 v2, 0x202d

    .line 865
    .line 866
    if-eq v14, v2, :cond_3b

    .line 867
    .line 868
    const/16 v2, 0x202e

    .line 869
    .line 870
    if-eq v14, v2, :cond_3b

    .line 871
    .line 872
    const/16 v2, 0x206a

    .line 873
    .line 874
    if-eq v14, v2, :cond_3b

    .line 875
    .line 876
    const/16 v2, 0x206b

    .line 877
    .line 878
    if-eq v14, v2, :cond_3b

    .line 879
    .line 880
    const/16 v2, 0x206c

    .line 881
    .line 882
    if-eq v14, v2, :cond_3b

    .line 883
    .line 884
    const/16 v2, 0x206d

    .line 885
    .line 886
    if-eq v14, v2, :cond_3b

    .line 887
    .line 888
    const/16 v2, 0x206e

    .line 889
    .line 890
    if-eq v14, v2, :cond_3b

    .line 891
    .line 892
    const/16 v2, 0x206f

    .line 893
    .line 894
    if-eq v14, v2, :cond_3b

    .line 895
    .line 896
    const v2, 0xe0001

    .line 897
    .line 898
    .line 899
    if-eq v14, v2, :cond_3b

    .line 900
    .line 901
    const v2, 0xe0020

    .line 902
    .line 903
    .line 904
    if-gt v2, v14, :cond_34

    .line 905
    .line 906
    const v2, 0xe007f

    .line 907
    .line 908
    .line 909
    if-le v14, v2, :cond_3b

    .line 910
    .line 911
    :cond_34
    invoke-static {v14}, Ljava/lang/Character;->getDirectionality(I)B

    .line 912
    .line 913
    .line 914
    move-result v2

    .line 915
    const/4 v11, 0x1

    .line 916
    if-eq v2, v11, :cond_36

    .line 917
    .line 918
    const/4 v11, 0x2

    .line 919
    if-ne v2, v11, :cond_35

    .line 920
    .line 921
    goto :goto_13

    .line 922
    :cond_35
    const/16 v27, 0x0

    .line 923
    .line 924
    goto :goto_14

    .line 925
    :cond_36
    const/4 v11, 0x2

    .line 926
    :goto_13
    const/16 v27, 0x1

    .line 927
    .line 928
    :goto_14
    or-int v8, v8, v27

    .line 929
    .line 930
    if-nez v2, :cond_37

    .line 931
    .line 932
    const/4 v2, 0x1

    .line 933
    goto :goto_15

    .line 934
    :cond_37
    const/4 v2, 0x0

    .line 935
    :goto_15
    or-int/2addr v12, v2

    .line 936
    if-nez v4, :cond_38

    .line 937
    .line 938
    if-eqz v27, :cond_38

    .line 939
    .line 940
    const/4 v2, 0x1

    .line 941
    goto :goto_16

    .line 942
    :cond_38
    const/4 v2, 0x0

    .line 943
    :goto_16
    or-int/2addr v13, v2

    .line 944
    invoke-static {v14}, Ljava/lang/Character;->charCount(I)I

    .line 945
    .line 946
    .line 947
    move-result v2

    .line 948
    add-int/2addr v4, v2

    .line 949
    if-eqz v13, :cond_3a

    .line 950
    .line 951
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 952
    .line 953
    .line 954
    move-result v2

    .line 955
    if-lt v4, v2, :cond_3a

    .line 956
    .line 957
    if-eqz v27, :cond_39

    .line 958
    .line 959
    goto :goto_17

    .line 960
    :cond_39
    const-string v0, "First character is RandALCat, but last character is not"

    .line 961
    .line 962
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 963
    .line 964
    .line 965
    return-void

    .line 966
    :cond_3a
    :goto_17
    move-object/from16 v2, v26

    .line 967
    .line 968
    const/16 v11, 0x200c

    .line 969
    .line 970
    goto/16 :goto_12

    .line 971
    .line 972
    :cond_3b
    const-string v0, "Prohibited character "

    .line 973
    .line 974
    const-string v1, " at position "

    .line 975
    .line 976
    invoke-static {v0, v14, v4, v1}, Lj01;->l(Ljava/lang/String;IILjava/lang/String;)Ljava/lang/String;

    .line 977
    .line 978
    .line 979
    move-result-object v0

    .line 980
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 981
    .line 982
    .line 983
    return-void

    .line 984
    :cond_3c
    move-object/from16 v26, v2

    .line 985
    .line 986
    const/4 v11, 0x2

    .line 987
    if-eqz v8, :cond_3e

    .line 988
    .line 989
    if-nez v12, :cond_3d

    .line 990
    .line 991
    goto :goto_18

    .line 992
    :cond_3d
    const-string v0, "Contains both RandALCat characters and LCat characters"

    .line 993
    .line 994
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 995
    .line 996
    .line 997
    return-void

    .line 998
    :cond_3e
    :goto_18
    move-object v12, v3

    .line 999
    goto :goto_19

    .line 1000
    :cond_3f
    move-object/from16 v26, v2

    .line 1001
    .line 1002
    const/4 v11, 0x2

    .line 1003
    goto :goto_18

    .line 1004
    :goto_19
    invoke-virtual {v12, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1005
    .line 1006
    .line 1007
    move-result-object v2

    .line 1008
    const/4 v3, 0x6

    .line 1009
    if-eq v6, v3, :cond_40

    .line 1010
    .line 1011
    const/4 v3, 0x5

    .line 1012
    if-ne v6, v3, :cond_41

    .line 1013
    .line 1014
    :cond_40
    move-object v13, v1

    .line 1015
    move-object/from16 v14, v26

    .line 1016
    .line 1017
    goto :goto_1a

    .line 1018
    :cond_41
    move-object v13, v1

    .line 1019
    invoke-virtual {v0, v6, v7, v2, v13}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->l(II[B[B)[B

    .line 1020
    .line 1021
    .line 1022
    move-result-object v1

    .line 1023
    move-object v3, v13

    .line 1024
    move/from16 v4, v17

    .line 1025
    .line 1026
    move/from16 v8, v21

    .line 1027
    .line 1028
    move-object/from16 v2, v26

    .line 1029
    .line 1030
    invoke-virtual/range {v0 .. v8}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->m([B[B[BI[BIIZ)Z

    .line 1031
    .line 1032
    .line 1033
    move-result v1

    .line 1034
    move-object v14, v2

    .line 1035
    move v2, v1

    .line 1036
    move-object/from16 v19, v5

    .line 1037
    .line 1038
    move/from16 v8, v22

    .line 1039
    .line 1040
    const/4 v1, 0x5

    .line 1041
    goto :goto_1e

    .line 1042
    :goto_1a
    array-length v1, v2

    .line 1043
    const/16 v3, 0x7f

    .line 1044
    .line 1045
    if-gt v1, v3, :cond_42

    .line 1046
    .line 1047
    const/4 v4, 0x0

    .line 1048
    :goto_1b
    move/from16 v1, v19

    .line 1049
    .line 1050
    goto :goto_1c

    .line 1051
    :cond_42
    new-array v1, v3, [B

    .line 1052
    .line 1053
    const/4 v4, 0x0

    .line 1054
    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1055
    .line 1056
    .line 1057
    move-object v2, v1

    .line 1058
    goto :goto_1b

    .line 1059
    :goto_1c
    new-array v3, v1, [B

    .line 1060
    .line 1061
    move/from16 v8, v22

    .line 1062
    .line 1063
    new-array v11, v8, [B

    .line 1064
    .line 1065
    array-length v8, v13

    .line 1066
    move-object/from16 v19, v5

    .line 1067
    .line 1068
    const/16 v5, 0x28

    .line 1069
    .line 1070
    if-lt v8, v5, :cond_50

    .line 1071
    .line 1072
    invoke-static {v13, v4, v3, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1073
    .line 1074
    .line 1075
    const/16 v8, 0x8

    .line 1076
    .line 1077
    invoke-static {v13, v1, v11, v4, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1078
    .line 1079
    .line 1080
    const/4 v1, 0x5

    .line 1081
    if-ne v6, v1, :cond_43

    .line 1082
    .line 1083
    invoke-static {v2, v11, v14}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k([B[B[B)[B

    .line 1084
    .line 1085
    .line 1086
    move-result-object v2

    .line 1087
    goto :goto_1d

    .line 1088
    :cond_43
    invoke-static {v2, v11, v14}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->j([B[B[B)[B

    .line 1089
    .line 1090
    .line 1091
    move-result-object v2

    .line 1092
    :goto_1d
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 1093
    .line 1094
    .line 1095
    move-result v2

    .line 1096
    :goto_1e
    if-eqz v2, :cond_46

    .line 1097
    .line 1098
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a()Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 1099
    .line 1100
    .line 1101
    move-result-object v2

    .line 1102
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 1103
    .line 1104
    const/4 v3, 0x6

    .line 1105
    if-eq v6, v3, :cond_45

    .line 1106
    .line 1107
    if-ne v6, v1, :cond_44

    .line 1108
    .line 1109
    goto :goto_20

    .line 1110
    :cond_44
    invoke-virtual {v12, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1111
    .line 1112
    .line 1113
    move-result-object v2

    .line 1114
    invoke-virtual {v0, v6, v7, v2, v13}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->l(II[B[B)[B

    .line 1115
    .line 1116
    .line 1117
    move-result-object v2

    .line 1118
    :goto_1f
    move-object v12, v2

    .line 1119
    goto :goto_21

    .line 1120
    :cond_45
    :goto_20
    invoke-virtual {v12, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1121
    .line 1122
    .line 1123
    move-result-object v2

    .line 1124
    goto :goto_1f

    .line 1125
    :goto_21
    const/16 v22, 0x1

    .line 1126
    .line 1127
    move/from16 v23, v8

    .line 1128
    .line 1129
    move-object/from16 v18, v19

    .line 1130
    .line 1131
    move-object/from16 v15, v20

    .line 1132
    .line 1133
    const/16 v11, 0x10

    .line 1134
    .line 1135
    const/16 v24, 0x1

    .line 1136
    .line 1137
    move/from16 v19, v6

    .line 1138
    .line 1139
    move/from16 v20, v7

    .line 1140
    .line 1141
    invoke-static/range {v12 .. v22}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->i([B[B[B[B[BI[BIIZZ)[B

    .line 1142
    .line 1143
    .line 1144
    move-result-object v2

    .line 1145
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b:[B

    .line 1146
    .line 1147
    move/from16 p1, v11

    .line 1148
    .line 1149
    move/from16 v4, v17

    .line 1150
    .line 1151
    move/from16 v11, v24

    .line 1152
    .line 1153
    goto :goto_22

    .line 1154
    :cond_46
    move v2, v1

    .line 1155
    move/from16 v23, v8

    .line 1156
    .line 1157
    move-object/from16 v18, v16

    .line 1158
    .line 1159
    move-object/from16 v5, v19

    .line 1160
    .line 1161
    move-object/from16 v16, v20

    .line 1162
    .line 1163
    const/4 v3, 0x6

    .line 1164
    const/16 v11, 0x10

    .line 1165
    .line 1166
    const/16 v24, 0x1

    .line 1167
    .line 1168
    invoke-virtual {v12, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1169
    .line 1170
    .line 1171
    move-result-object v1

    .line 1172
    move-object/from16 p1, v14

    .line 1173
    .line 1174
    move v14, v2

    .line 1175
    move-object/from16 v2, p1

    .line 1176
    .line 1177
    move-object/from16 p1, v13

    .line 1178
    .line 1179
    move v13, v3

    .line 1180
    move-object/from16 v3, p1

    .line 1181
    .line 1182
    move/from16 p1, v11

    .line 1183
    .line 1184
    move/from16 v4, v17

    .line 1185
    .line 1186
    move/from16 v8, v21

    .line 1187
    .line 1188
    move/from16 v11, v24

    .line 1189
    .line 1190
    invoke-virtual/range {v0 .. v8}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->m([B[B[BI[BIIZ)Z

    .line 1191
    .line 1192
    .line 1193
    move-result v1

    .line 1194
    if-eqz v1, :cond_4f

    .line 1195
    .line 1196
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 1197
    .line 1198
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 1199
    .line 1200
    .line 1201
    iput v4, v1, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 1202
    .line 1203
    iput-boolean v11, v1, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->b:Z

    .line 1204
    .line 1205
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 1206
    .line 1207
    invoke-virtual {v12, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1208
    .line 1209
    .line 1210
    move-result-object v12

    .line 1211
    const/16 v22, 0x0

    .line 1212
    .line 1213
    move v1, v13

    .line 1214
    move-object v13, v3

    .line 1215
    move v3, v1

    .line 1216
    move/from16 v17, v4

    .line 1217
    .line 1218
    move/from16 v19, v6

    .line 1219
    .line 1220
    move/from16 v20, v7

    .line 1221
    .line 1222
    move v1, v14

    .line 1223
    move-object/from16 v15, v16

    .line 1224
    .line 1225
    move-object/from16 v16, v18

    .line 1226
    .line 1227
    move-object v14, v2

    .line 1228
    move-object/from16 v18, v5

    .line 1229
    .line 1230
    invoke-static/range {v12 .. v22}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->i([B[B[B[B[BI[BIIZZ)[B

    .line 1231
    .line 1232
    .line 1233
    move-result-object v2

    .line 1234
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b:[B

    .line 1235
    .line 1236
    :goto_22
    if-eq v6, v3, :cond_47

    .line 1237
    .line 1238
    if-ne v6, v1, :cond_4e

    .line 1239
    .line 1240
    :cond_47
    const-string v1, "%08X"

    .line 1241
    .line 1242
    const-string v2, "Verification of permissions failed ("

    .line 1243
    .line 1244
    :try_start_0
    const-string v3, "AES/ECB/NoPadding"

    .line 1245
    .line 1246
    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 1247
    .line 1248
    .line 1249
    move-result-object v3

    .line 1250
    new-instance v5, Ljavax/crypto/spec/SecretKeySpec;

    .line 1251
    .line 1252
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->b:[B

    .line 1253
    .line 1254
    const-string v6, "AES"

    .line 1255
    .line 1256
    invoke-direct {v5, v0, v6}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 1257
    .line 1258
    .line 1259
    const/4 v0, 0x2

    .line 1260
    invoke-virtual {v3, v0, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 1261
    .line 1262
    .line 1263
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->T3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 1264
    .line 1265
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 1266
    .line 1267
    .line 1268
    move-result-object v0

    .line 1269
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 1270
    .line 1271
    if-eqz v0, :cond_48

    .line 1272
    .line 1273
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 1274
    .line 1275
    goto :goto_23

    .line 1276
    :cond_48
    const/4 v0, 0x0

    .line 1277
    :goto_23
    invoke-virtual {v3, v0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 1278
    .line 1279
    .line 1280
    move-result-object v0

    .line 1281
    const/16 v3, 0x9

    .line 1282
    .line 1283
    aget-byte v3, v0, v3

    .line 1284
    .line 1285
    const/16 v5, 0x61

    .line 1286
    .line 1287
    if-ne v3, v5, :cond_4a

    .line 1288
    .line 1289
    const/16 v3, 0xa

    .line 1290
    .line 1291
    aget-byte v3, v0, v3

    .line 1292
    .line 1293
    const/16 v5, 0x64

    .line 1294
    .line 1295
    if-ne v3, v5, :cond_4a

    .line 1296
    .line 1297
    const/16 v3, 0xb

    .line 1298
    .line 1299
    aget-byte v3, v0, v3

    .line 1300
    .line 1301
    const/16 v5, 0x62

    .line 1302
    .line 1303
    if-eq v3, v5, :cond_49

    .line 1304
    .line 1305
    goto :goto_25

    .line 1306
    :cond_49
    :goto_24
    const/16 v25, 0x0

    .line 1307
    .line 1308
    goto :goto_26

    .line 1309
    :cond_4a
    :goto_25
    const-string v3, "Verification of permissions failed (constant)"

    .line 1310
    .line 1311
    invoke-static {v10, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    .line 1313
    .line 1314
    goto :goto_24

    .line 1315
    :goto_26
    aget-byte v3, v0, v25

    .line 1316
    .line 1317
    and-int/lit16 v3, v3, 0xff

    .line 1318
    .line 1319
    aget-byte v5, v0, v11

    .line 1320
    .line 1321
    and-int/lit16 v5, v5, 0xff

    .line 1322
    .line 1323
    shl-int/lit8 v5, v5, 0x8

    .line 1324
    .line 1325
    or-int/2addr v3, v5

    .line 1326
    const/4 v11, 0x2

    .line 1327
    aget-byte v5, v0, v11

    .line 1328
    .line 1329
    and-int/lit16 v5, v5, 0xff

    .line 1330
    .line 1331
    shl-int/lit8 v5, v5, 0x10

    .line 1332
    .line 1333
    or-int/2addr v3, v5

    .line 1334
    const/4 v5, 0x3

    .line 1335
    aget-byte v5, v0, v5

    .line 1336
    .line 1337
    and-int/lit16 v5, v5, 0xff

    .line 1338
    .line 1339
    shl-int/lit8 v5, v5, 0x18

    .line 1340
    .line 1341
    or-int/2addr v3, v5

    .line 1342
    if-eq v3, v4, :cond_4b

    .line 1343
    .line 1344
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1345
    .line 1346
    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1347
    .line 1348
    .line 1349
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1350
    .line 1351
    .line 1352
    move-result-object v2

    .line 1353
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 1354
    .line 1355
    .line 1356
    move-result-object v2

    .line 1357
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 1358
    .line 1359
    .line 1360
    move-result-object v2

    .line 1361
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1362
    .line 1363
    .line 1364
    const-string v2, " != "

    .line 1365
    .line 1366
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1367
    .line 1368
    .line 1369
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1370
    .line 1371
    .line 1372
    move-result-object v2

    .line 1373
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 1374
    .line 1375
    .line 1376
    move-result-object v2

    .line 1377
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 1378
    .line 1379
    .line 1380
    move-result-object v1

    .line 1381
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1382
    .line 1383
    .line 1384
    const-string v1, ")"

    .line 1385
    .line 1386
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1387
    .line 1388
    .line 1389
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1390
    .line 1391
    .line 1392
    move-result-object v1

    .line 1393
    invoke-static {v10, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1394
    .line 1395
    .line 1396
    :cond_4b
    if-eqz v21, :cond_4c

    .line 1397
    .line 1398
    aget-byte v1, v0, v23

    .line 1399
    .line 1400
    const/16 v2, 0x54

    .line 1401
    .line 1402
    if-ne v1, v2, :cond_4d

    .line 1403
    .line 1404
    :cond_4c
    if-nez v21, :cond_4e

    .line 1405
    .line 1406
    aget-byte v0, v0, v23

    .line 1407
    .line 1408
    const/16 v1, 0x46

    .line 1409
    .line 1410
    if-eq v0, v1, :cond_4e

    .line 1411
    .line 1412
    :cond_4d
    const-string v0, "Verification of permissions failed (EncryptMetadata)"

    .line 1413
    .line 1414
    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1415
    .line 1416
    .line 1417
    :cond_4e
    return-void

    .line 1418
    :catch_0
    move-exception v0

    .line 1419
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->n()V

    .line 1420
    .line 1421
    .line 1422
    new-instance v1, Ljava/io/IOException;

    .line 1423
    .line 1424
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 1425
    .line 1426
    .line 1427
    throw v1

    .line 1428
    :cond_4f
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/encryption/InvalidPasswordException;

    .line 1429
    .line 1430
    const-string v1, "Cannot decrypt PDF, the password is incorrect"

    .line 1431
    .line 1432
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 1433
    .line 1434
    .line 1435
    throw v0

    .line 1436
    :cond_50
    const-string v0, "Owner password is too short"

    .line 1437
    .line 1438
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 1439
    .line 1440
    .line 1441
    return-void

    .line 1442
    :cond_51
    const-string v0, "Decryption material is not compatible with the document"

    .line 1443
    .line 1444
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 1445
    .line 1446
    .line 1447
    return-void
.end method

.method public final l(II[B[B)[B
    .locals 7

    .line 1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/MessageDigests;->a()Ljava/security/MessageDigest;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const/16 v2, 0x20

    .line 11
    .line 12
    new-array v3, v2, [B

    .line 13
    .line 14
    array-length v4, p3

    .line 15
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const/4 v4, 0x0

    .line 20
    invoke-static {p3, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 21
    .line 22
    .line 23
    rsub-int/lit8 p3, v2, 0x20

    .line 24
    .line 25
    sget-object v5, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k:[B

    .line 26
    .line 27
    invoke-static {v5, v4, v3, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->digest([B)[B

    .line 31
    .line 32
    .line 33
    move-result-object p3

    .line 34
    const/4 v2, 0x4

    .line 35
    const/4 v3, 0x3

    .line 36
    if-eq p1, v3, :cond_0

    .line 37
    .line 38
    if-ne p1, v2, :cond_1

    .line 39
    .line 40
    :cond_0
    move v5, v4

    .line 41
    :goto_0
    const/16 v6, 0x32

    .line 42
    .line 43
    if-ge v5, v6, :cond_1

    .line 44
    .line 45
    invoke-virtual {v1, p3, v4, p2}, Ljava/security/MessageDigest;->update([BII)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    .line 49
    .line 50
    .line 51
    move-result-object p3

    .line 52
    add-int/lit8 v5, v5, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    new-array v1, p2, [B

    .line 56
    .line 57
    invoke-static {p3, v4, v1, v4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 58
    .line 59
    .line 60
    const/4 p3, 0x2

    .line 61
    if-ne p1, p3, :cond_2

    .line 62
    .line 63
    invoke-virtual {p0, v1, p4, v0}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f([B[BLjava/io/ByteArrayOutputStream;)V

    .line 64
    .line 65
    .line 66
    goto :goto_3

    .line 67
    :cond_2
    if-eq p1, v3, :cond_3

    .line 68
    .line 69
    if-ne p1, v2, :cond_5

    .line 70
    .line 71
    :cond_3
    new-array p1, p2, [B

    .line 72
    .line 73
    array-length p3, p4

    .line 74
    new-array p3, p3, [B

    .line 75
    .line 76
    array-length v2, p4

    .line 77
    invoke-static {p4, v4, p3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 78
    .line 79
    .line 80
    const/16 p4, 0x13

    .line 81
    .line 82
    :goto_1
    if-ltz p4, :cond_5

    .line 83
    .line 84
    invoke-static {v1, v4, p1, v4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 85
    .line 86
    .line 87
    move v2, v4

    .line 88
    :goto_2
    if-ge v2, p2, :cond_4

    .line 89
    .line 90
    aget-byte v3, p1, v2

    .line 91
    .line 92
    int-to-byte v5, p4

    .line 93
    xor-int/2addr v3, v5

    .line 94
    int-to-byte v3, v3

    .line 95
    aput-byte v3, p1, v2

    .line 96
    .line 97
    add-int/lit8 v2, v2, 0x1

    .line 98
    .line 99
    goto :goto_2

    .line 100
    :cond_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 101
    .line 102
    .line 103
    invoke-virtual {p0, p1, p3, v0}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f([B[BLjava/io/ByteArrayOutputStream;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 107
    .line 108
    .line 109
    move-result-object p3

    .line 110
    add-int/lit8 p4, p4, -0x1

    .line 111
    .line 112
    goto :goto_1

    .line 113
    :cond_5
    :goto_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    return-object p0
.end method

.method public final m([B[B[BI[BIIZ)Z
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v12, p2

    .line 6
    .line 7
    move/from16 v8, p6

    .line 8
    .line 9
    const/4 v13, 0x0

    .line 10
    const/16 v14, 0x20

    .line 11
    .line 12
    const/4 v15, 0x4

    .line 13
    const/4 v2, 0x3

    .line 14
    const/4 v3, 0x2

    .line 15
    if-eq v8, v3, :cond_4

    .line 16
    .line 17
    if-eq v8, v2, :cond_4

    .line 18
    .line 19
    if-eq v8, v15, :cond_4

    .line 20
    .line 21
    const/4 v0, 0x5

    .line 22
    if-eq v8, v0, :cond_1

    .line 23
    .line 24
    const/4 v2, 0x6

    .line 25
    if-ne v8, v2, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const-string v0, "Unknown Encryption Revision "

    .line 29
    .line 30
    invoke-static {v8, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return v13

    .line 38
    :cond_1
    :goto_0
    array-length v2, v1

    .line 39
    const/16 v3, 0x7f

    .line 40
    .line 41
    if-gt v2, v3, :cond_2

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_2
    new-array v2, v3, [B

    .line 45
    .line 46
    invoke-static {v1, v13, v2, v13, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 47
    .line 48
    .line 49
    move-object v1, v2

    .line 50
    :goto_1
    new-array v2, v14, [B

    .line 51
    .line 52
    const/16 v3, 0x8

    .line 53
    .line 54
    new-array v4, v3, [B

    .line 55
    .line 56
    invoke-static {v12, v13, v2, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 57
    .line 58
    .line 59
    invoke-static {v12, v14, v4, v13, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 60
    .line 61
    .line 62
    const/4 v3, 0x0

    .line 63
    if-ne v8, v0, :cond_3

    .line 64
    .line 65
    invoke-static {v1, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k([B[B[B)[B

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    goto :goto_2

    .line 70
    :cond_3
    invoke-static {v1, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->j([B[B[B)[B

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    :goto_2
    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    return v0

    .line 79
    :cond_4
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    .line 80
    .line 81
    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 82
    .line 83
    .line 84
    const/4 v5, 0x0

    .line 85
    const/4 v11, 0x1

    .line 86
    move v6, v3

    .line 87
    const/4 v3, 0x0

    .line 88
    move-object v7, v4

    .line 89
    const/4 v4, 0x0

    .line 90
    move/from16 v9, p7

    .line 91
    .line 92
    move/from16 v10, p8

    .line 93
    .line 94
    move v13, v2

    .line 95
    move v15, v6

    .line 96
    move-object v14, v7

    .line 97
    move-object/from16 v2, p3

    .line 98
    .line 99
    move/from16 v6, p4

    .line 100
    .line 101
    move-object/from16 v7, p5

    .line 102
    .line 103
    invoke-static/range {v1 .. v11}, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->i([B[B[B[B[BI[BIIZZ)[B

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    const/16 v2, 0x10

    .line 108
    .line 109
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/encryption/StandardSecurityHandler;->k:[B

    .line 110
    .line 111
    if-ne v8, v15, :cond_5

    .line 112
    .line 113
    invoke-virtual {v0, v1, v3, v14}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->f([B[BLjava/io/ByteArrayOutputStream;)V

    .line 114
    .line 115
    .line 116
    goto :goto_5

    .line 117
    :cond_5
    if-eq v8, v13, :cond_6

    .line 118
    .line 119
    const/4 v4, 0x4

    .line 120
    if-ne v8, v4, :cond_9

    .line 121
    .line 122
    :cond_6
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/MessageDigests;->a()Ljava/security/MessageDigest;

    .line 123
    .line 124
    .line 125
    move-result-object v4

    .line 126
    invoke-virtual {v4, v3}, Ljava/security/MessageDigest;->update([B)V

    .line 127
    .line 128
    .line 129
    move-object/from16 v7, p5

    .line 130
    .line 131
    invoke-virtual {v4, v7}, Ljava/security/MessageDigest;->update([B)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    .line 135
    .line 136
    .line 137
    move-result-object v4

    .line 138
    invoke-virtual {v14, v4}, Ljava/io/OutputStream;->write([B)V

    .line 139
    .line 140
    .line 141
    array-length v4, v1

    .line 142
    new-array v5, v4, [B

    .line 143
    .line 144
    const/4 v6, 0x0

    .line 145
    :goto_3
    const/16 v7, 0x14

    .line 146
    .line 147
    if-ge v6, v7, :cond_8

    .line 148
    .line 149
    const/4 v7, 0x0

    .line 150
    invoke-static {v1, v7, v5, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 151
    .line 152
    .line 153
    const/4 v7, 0x0

    .line 154
    :goto_4
    if-ge v7, v4, :cond_7

    .line 155
    .line 156
    aget-byte v9, v5, v7

    .line 157
    .line 158
    xor-int/2addr v9, v6

    .line 159
    int-to-byte v9, v9

    .line 160
    aput-byte v9, v5, v7

    .line 161
    .line 162
    add-int/lit8 v7, v7, 0x1

    .line 163
    .line 164
    goto :goto_4

    .line 165
    :cond_7
    new-instance v7, Ljava/io/ByteArrayInputStream;

    .line 166
    .line 167
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 168
    .line 169
    .line 170
    move-result-object v9

    .line 171
    invoke-direct {v7, v9}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v0, v5, v7, v14}, Lcom/tom_roush/pdfbox/pdmodel/encryption/SecurityHandler;->e([BLjava/io/ByteArrayInputStream;Ljava/io/OutputStream;)V

    .line 178
    .line 179
    .line 180
    add-int/lit8 v6, v6, 0x1

    .line 181
    .line 182
    goto :goto_3

    .line 183
    :cond_8
    const/16 v6, 0x20

    .line 184
    .line 185
    new-array v0, v6, [B

    .line 186
    .line 187
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    const/4 v7, 0x0

    .line 192
    invoke-static {v1, v7, v0, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 193
    .line 194
    .line 195
    invoke-static {v3, v7, v0, v2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 199
    .line 200
    .line 201
    invoke-virtual {v14, v0}, Ljava/io/OutputStream;->write([B)V

    .line 202
    .line 203
    .line 204
    :cond_9
    :goto_5
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    if-ne v8, v15, :cond_a

    .line 209
    .line 210
    invoke-static {v12, v0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 211
    .line 212
    .line 213
    move-result v0

    .line 214
    return v0

    .line 215
    :cond_a
    invoke-static {v12, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 216
    .line 217
    .line 218
    move-result-object v1

    .line 219
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 224
    .line 225
    .line 226
    move-result v0

    .line 227
    return v0
.end method
