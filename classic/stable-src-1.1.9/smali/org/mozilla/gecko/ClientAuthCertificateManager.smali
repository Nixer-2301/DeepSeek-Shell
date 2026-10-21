.class public Lorg/mozilla/gecko/ClientAuthCertificateManager;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
    }
.end annotation


# static fields
.field public static b:Lorg/mozilla/gecko/ClientAuthCertificateManager;


# instance fields
.field public final a:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->a:Ljava/util/ArrayList;

    .line 10
    .line 11
    return-void
.end method

.method public static b()Lorg/mozilla/gecko/ClientAuthCertificateManager;
    .locals 2

    .line 1
    const-class v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;->b:Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 9
    .line 10
    invoke-direct {v1}, Lorg/mozilla/gecko/ClientAuthCertificateManager;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;->b:Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception v1

    .line 17
    goto :goto_1

    .line 18
    :cond_0
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;->b:Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 19
    .line 20
    monitor-exit v0

    .line 21
    return-object v1

    .line 22
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    throw v1
.end method

.method private static getCertificateFromAlias(Ljava/lang/String;)[B
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->b()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    iget-object v1, v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->a:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    const/4 v3, 0x0

    .line 13
    :cond_0
    const/4 v4, 0x0

    .line 14
    if-ge v3, v2, :cond_1

    .line 15
    .line 16
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v5

    .line 20
    add-int/lit8 v3, v3, 0x1

    .line 21
    .line 22
    check-cast v5, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 23
    .line 24
    invoke-static {v5}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->i(Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v6

    .line 32
    if-eqz v6, :cond_0

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    move-object v5, v4

    .line 36
    :goto_0
    if-eqz v5, :cond_2

    .line 37
    .line 38
    invoke-virtual {v5}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getCertificateBytes()[B

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    return-object p0

    .line 44
    :catchall_0
    move-exception p0

    .line 45
    goto :goto_3

    .line 46
    :cond_2
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-static {v1, p0}, Landroid/security/KeyChain;->getCertificateChain(Landroid/content/Context;Ljava/lang/String;)[Ljava/security/cert/X509Certificate;

    .line 51
    .line 52
    .line 53
    move-result-object v1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/security/KeyChainException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    if-eqz v1, :cond_4

    .line 55
    .line 56
    :try_start_2
    array-length v2, v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 57
    const/4 v3, 0x1

    .line 58
    if-ge v2, v3, :cond_3

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_3
    :try_start_3
    new-instance v2, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 62
    .line 63
    invoke-direct {v2, p0, v1}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;-><init>(Ljava/lang/String;[Ljava/security/cert/X509Certificate;)V

    .line 64
    .line 65
    .line 66
    iget-object p0, v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->a:Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    invoke-virtual {v2}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getCertificateBytes()[B

    .line 72
    .line 73
    .line 74
    move-result-object p0
    :try_end_3
    .catch Lwg; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 75
    :try_start_4
    monitor-exit v0

    .line 76
    return-object p0

    .line 77
    :catch_0
    move-exception p0

    .line 78
    const-string v1, "ClientAuthCertManager"

    .line 79
    .line 80
    const-string v2, "unsuitable certificate"

    .line 81
    .line 82
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    .line 84
    .line 85
    monitor-exit v0

    .line 86
    return-object v4

    .line 87
    :cond_4
    :goto_1
    monitor-exit v0

    .line 88
    return-object v4

    .line 89
    :catch_1
    move-exception p0

    .line 90
    goto :goto_2

    .line 91
    :catch_2
    move-exception p0

    .line 92
    :goto_2
    const-string v1, "ClientAuthCertManager"

    .line 93
    .line 94
    const-string v2, "getCertificateChain failed"

    .line 95
    .line 96
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    monitor-exit v0

    .line 100
    return-object v4

    .line 101
    :goto_3
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 102
    throw p0
.end method

.method private static getCertificateIssuersBytes([B)[[B
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->b()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->a([B)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    if-nez p0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    monitor-exit v0

    .line 14
    return-object p0

    .line 15
    :catchall_0
    move-exception p0

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getIssuersBytes()[[B

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    monitor-exit v0

    .line 22
    return-object p0

    .line 23
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    throw p0
.end method

.method private static getClientAuthCertificates()[Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->b()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    iget-object v1, v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->a:Ljava/util/ArrayList;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    new-array v2, v2, [Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 10
    .line 11
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, [Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 16
    .line 17
    monitor-exit v0

    .line 18
    return-object v1

    .line 19
    :catchall_0
    move-exception v1

    .line 20
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    throw v1
.end method

.method private static sign([B[BLjava/lang/String;)[B
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "given unexpected algorithm "

    .line 2
    .line 3
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->b()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    monitor-enter v1

    .line 8
    :try_start_0
    invoke-virtual {v1, p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->a([B)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const/4 v2, 0x0

    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    return-object v2

    .line 17
    :catchall_0
    move-exception p0

    .line 18
    goto/16 :goto_3

    .line 19
    .line 20
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    invoke-static {p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->i(Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {v3, p0}, Landroid/security/KeyChain;->getPrivateKey(Landroid/content/Context;Ljava/lang/String;)Ljava/security/PrivateKey;

    .line 29
    .line 30
    .line 31
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_a
    .catch Landroid/security/KeyChainException; {:try_start_1 .. :try_end_1} :catch_9
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    if-nez p0, :cond_1

    .line 33
    .line 34
    :try_start_2
    const-string p0, "ClientAuthCertManager"

    .line 35
    .line 36
    const-string p1, "couldn\'t get private key"

    .line 37
    .line 38
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    monitor-exit v1

    .line 42
    return-object v2

    .line 43
    :cond_1
    const-string v3, "raw"

    .line 44
    .line 45
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 49
    if-eqz v3, :cond_2

    .line 50
    .line 51
    :try_start_3
    const-string p2, "RSA/None/NoPadding"

    .line 52
    .line 53
    invoke-static {p2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 54
    .line 55
    .line 56
    move-result-object p2
    :try_end_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 57
    const/4 v0, 0x1

    .line 58
    :try_start_4
    invoke-virtual {p2, v0, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
    :try_end_4
    .catch Ljava/security/InvalidKeyException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 59
    .line 60
    .line 61
    :try_start_5
    invoke-virtual {p2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 62
    .line 63
    .line 64
    move-result-object p0
    :try_end_5
    .catch Ljavax/crypto/BadPaddingException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 65
    :try_start_6
    monitor-exit v1

    .line 66
    return-object p0

    .line 67
    :catch_0
    move-exception p0

    .line 68
    goto :goto_0

    .line 69
    :catch_1
    move-exception p0

    .line 70
    :goto_0
    const-string p1, "ClientAuthCertManager"

    .line 71
    .line 72
    const-string p2, "doFinal failed"

    .line 73
    .line 74
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    .line 76
    .line 77
    monitor-exit v1

    .line 78
    return-object v2

    .line 79
    :catch_2
    move-exception p0

    .line 80
    const-string p1, "ClientAuthCertManager"

    .line 81
    .line 82
    const-string p2, "init failed"

    .line 83
    .line 84
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    .line 86
    .line 87
    monitor-exit v1

    .line 88
    return-object v2

    .line 89
    :catch_3
    move-exception p0

    .line 90
    goto :goto_1

    .line 91
    :catch_4
    move-exception p0

    .line 92
    :goto_1
    const-string p1, "ClientAuthCertManager"

    .line 93
    .line 94
    const-string p2, "getInstance failed"

    .line 95
    .line 96
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    monitor-exit v1

    .line 100
    return-object v2

    .line 101
    :cond_2
    const-string v3, "NoneWithRSA"

    .line 102
    .line 103
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    if-nez v3, :cond_3

    .line 108
    .line 109
    const-string v3, "NoneWithECDSA"

    .line 110
    .line 111
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    if-nez v3, :cond_3

    .line 116
    .line 117
    const-string p0, "ClientAuthCertManager"

    .line 118
    .line 119
    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 127
    return-object v2

    .line 128
    :cond_3
    :try_start_7
    invoke-static {p2}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    .line 129
    .line 130
    .line 131
    move-result-object p2
    :try_end_7
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_7 .. :try_end_7} :catch_8
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 132
    :try_start_8
    invoke-virtual {p2, p0}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V
    :try_end_8
    .catch Ljava/security/InvalidKeyException; {:try_start_8 .. :try_end_8} :catch_7
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 133
    .line 134
    .line 135
    :try_start_9
    invoke-virtual {p2, p1}, Ljava/security/Signature;->update([B)V
    :try_end_9
    .catch Ljava/security/SignatureException; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 136
    .line 137
    .line 138
    :try_start_a
    invoke-virtual {p2}, Ljava/security/Signature;->sign()[B

    .line 139
    .line 140
    .line 141
    move-result-object p0
    :try_end_a
    .catch Ljava/security/SignatureException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 142
    :try_start_b
    monitor-exit v1

    .line 143
    return-object p0

    .line 144
    :catch_5
    move-exception p0

    .line 145
    const-string p1, "ClientAuthCertManager"

    .line 146
    .line 147
    const-string p2, "sign failed"

    .line 148
    .line 149
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 150
    .line 151
    .line 152
    monitor-exit v1

    .line 153
    return-object v2

    .line 154
    :catch_6
    move-exception p0

    .line 155
    const-string p1, "ClientAuthCertManager"

    .line 156
    .line 157
    const-string p2, "update failed"

    .line 158
    .line 159
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    .line 161
    .line 162
    monitor-exit v1

    .line 163
    return-object v2

    .line 164
    :catch_7
    move-exception p0

    .line 165
    const-string p1, "ClientAuthCertManager"

    .line 166
    .line 167
    const-string p2, "initSign failed"

    .line 168
    .line 169
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 170
    .line 171
    .line 172
    monitor-exit v1

    .line 173
    return-object v2

    .line 174
    :catch_8
    move-exception p0

    .line 175
    const-string p1, "ClientAuthCertManager"

    .line 176
    .line 177
    const-string p2, "getInstance failed"

    .line 178
    .line 179
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    .line 181
    .line 182
    monitor-exit v1

    .line 183
    return-object v2

    .line 184
    :catch_9
    move-exception p0

    .line 185
    goto :goto_2

    .line 186
    :catch_a
    move-exception p0

    .line 187
    :goto_2
    const-string p1, "ClientAuthCertManager"

    .line 188
    .line 189
    const-string p2, "getPrivateKey failed"

    .line 190
    .line 191
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 192
    .line 193
    .line 194
    monitor-exit v1

    .line 195
    return-object v2

    .line 196
    :goto_3
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 197
    throw p0
.end method


# virtual methods
.method public final a([B)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
    .locals 4

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->a:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    :cond_0
    if-ge v1, v0, :cond_1

    .line 9
    .line 10
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    add-int/lit8 v1, v1, 0x1

    .line 15
    .line 16
    check-cast v2, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 17
    .line 18
    invoke-virtual {v2}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getCertificateBytes()[B

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-static {v3, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    if-eqz v3, :cond_0

    .line 27
    .line 28
    return-object v2

    .line 29
    :cond_1
    const/4 p0, 0x0

    .line 30
    return-object p0
.end method
