.class public Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SecurityInformation"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation$ContentType;,
        Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation$SecurityMode;
    }
.end annotation


# static fields
.field public static final CONTENT_BLOCKED:I = 0x1

.field public static final CONTENT_LOADED:I = 0x2

.field public static final CONTENT_UNKNOWN:I = 0x0

.field public static final SECURITY_MODE_IDENTIFIED:I = 0x1

.field public static final SECURITY_MODE_UNKNOWN:I = 0x0

.field public static final SECURITY_MODE_VERIFIED:I = 0x2


# instance fields
.field public final certificate:Ljava/security/cert/X509Certificate;

.field public final host:Ljava/lang/String;

.field public final isException:Z

.field public final isSecure:Z

.field public final mixedModeActive:I

.field public final mixedModePassive:I

.field public final origin:Ljava/lang/String;

.field public final securityMode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 112
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->mixedModePassive:I

    .line 113
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->mixedModeActive:I

    .line 114
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->securityMode:I

    .line 115
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->isSecure:Z

    .line 116
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->isException:Z

    .line 117
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->origin:Ljava/lang/String;

    .line 118
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->host:Ljava/lang/String;

    const/4 v0, 0x0

    .line 119
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->certificate:Ljava/security/cert/X509Certificate;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "mode"

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const/4 v1, 0x0

    .line 11
    const-string v2, "mixed_display"

    .line 12
    .line 13
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    iput v2, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->mixedModePassive:I

    .line 18
    .line 19
    const-string v2, "mixed_active"

    .line 20
    .line 21
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    iput v2, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->mixedModeActive:I

    .line 26
    .line 27
    const-string v2, "identity"

    .line 28
    .line 29
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->securityMode:I

    .line 34
    .line 35
    const-string v0, "secure"

    .line 36
    .line 37
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->isSecure:Z

    .line 42
    .line 43
    const-string v0, "securityException"

    .line 44
    .line 45
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->isException:Z

    .line 50
    .line 51
    const-string v0, "origin"

    .line 52
    .line 53
    const/4 v1, 0x0

    .line 54
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->origin:Ljava/lang/String;

    .line 59
    .line 60
    const-string v0, "host"

    .line 61
    .line 62
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->host:Ljava/lang/String;

    .line 67
    .line 68
    :try_start_0
    const-string v0, "X.509"

    .line 69
    .line 70
    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    const-string v2, "certificate"

    .line 75
    .line 76
    invoke-virtual {p1, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    if-eqz p1, :cond_0

    .line 81
    .line 82
    const/4 v2, 0x2

    .line 83
    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    new-instance v2, Ljava/io/ByteArrayInputStream;

    .line 88
    .line 89
    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, v2}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    check-cast p1, Ljava/security/cert/X509Certificate;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    .line 98
    move-object v1, p1

    .line 99
    goto :goto_0

    .line 100
    :catch_0
    move-exception p1

    .line 101
    const-string v0, "GeckoSession"

    .line 102
    .line 103
    const-string v2, "Failed to decode certificate"

    .line 104
    .line 105
    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 106
    .line 107
    .line 108
    :cond_0
    :goto_0
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;->certificate:Ljava/security/cert/X509Certificate;

    .line 109
    .line 110
    return-void
.end method
