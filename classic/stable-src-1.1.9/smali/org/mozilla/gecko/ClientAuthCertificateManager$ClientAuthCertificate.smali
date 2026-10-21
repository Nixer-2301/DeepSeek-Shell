.class Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/ClientAuthCertificateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClientAuthCertificate"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ClientAuthCertificate"

.field private static sECKey:I = 0x3

.field private static sRSAKey:I = 0x2


# instance fields
.field private mAlias:Ljava/lang/String;

.field private mCertificateBytes:[B

.field private mIssuersBytes:[[B

.field private mKeyParameters:[B

.field private mType:I


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/security/cert/X509Certificate;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mAlias:Ljava/lang/String;

    .line 5
    .line 6
    new-instance p1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    array-length v0, p2

    .line 12
    const/4 v1, 0x0

    .line 13
    move v2, v1

    .line 14
    :goto_0
    if-ge v2, v0, :cond_1

    .line 15
    .line 16
    aget-object v3, p2, v2

    .line 17
    .line 18
    iget-object v4, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mCertificateBytes:[B

    .line 19
    .line 20
    const-string v5, "getEncoded() failed"

    .line 21
    .line 22
    const-string v6, "ClientAuthCertificate"

    .line 23
    .line 24
    if-nez v4, :cond_0

    .line 25
    .line 26
    :try_start_0
    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    iput-object v3, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mCertificateBytes:[B
    :try_end_0
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :catch_0
    move-exception p0

    .line 34
    invoke-static {v6, v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    .line 36
    .line 37
    new-instance p0, Lwg;

    .line 38
    .line 39
    const-string p1, "couldn\'t get certificate bytes"

    .line 40
    .line 41
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    throw p0

    .line 45
    :cond_0
    :try_start_1
    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    .line 50
    .line 51
    .line 52
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :catch_1
    move-exception v0

    .line 56
    invoke-static {v6, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    :cond_1
    const/4 v0, 0x2

    .line 60
    new-array v0, v0, [I

    .line 61
    .line 62
    const/4 v2, 0x1

    .line 63
    aput v1, v0, v2

    .line 64
    .line 65
    aput v1, v0, v1

    .line 66
    .line 67
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 68
    .line 69
    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    check-cast v0, [[B

    .line 74
    .line 75
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    check-cast p1, [[B

    .line 80
    .line 81
    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mIssuersBytes:[[B

    .line 82
    .line 83
    aget-object p1, p2, v1

    .line 84
    .line 85
    invoke-virtual {p1}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    instance-of p2, p1, Ljava/security/interfaces/RSAPublicKey;

    .line 90
    .line 91
    if-eqz p2, :cond_2

    .line 92
    .line 93
    check-cast p1, Ljava/security/interfaces/RSAPublicKey;

    .line 94
    .line 95
    invoke-interface {p1}, Ljava/security/interfaces/RSAKey;->getModulus()Ljava/math/BigInteger;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mKeyParameters:[B

    .line 104
    .line 105
    sget p1, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->sRSAKey:I

    .line 106
    .line 107
    iput p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mType:I

    .line 108
    .line 109
    goto :goto_2

    .line 110
    :cond_2
    instance-of p2, p1, Ljava/security/interfaces/ECPublicKey;

    .line 111
    .line 112
    if-eqz p2, :cond_3

    .line 113
    .line 114
    invoke-interface {p1}, Ljava/security/Key;->getEncoded()[B

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mKeyParameters:[B

    .line 119
    .line 120
    sget p1, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->sECKey:I

    .line 121
    .line 122
    iput p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mType:I

    .line 123
    .line 124
    :goto_2
    return-void

    .line 125
    :cond_3
    new-instance p0, Lwg;

    .line 126
    .line 127
    const-string p1, "unsupported key type"

    .line 128
    .line 129
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    throw p0
.end method

.method private getKeyParameters()[B
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mKeyParameters:[B

    .line 2
    .line 3
    return-object p0
.end method

.method private getType()I
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget p0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mType:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic i(Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mAlias:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method


# virtual methods
.method public native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public getCertificateBytes()[B
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mCertificateBytes:[B

    .line 2
    .line 3
    return-object p0
.end method

.method public getIssuersBytes()[[B
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mIssuersBytes:[[B

    .line 2
    .line 3
    return-object p0
.end method
