.class public Lorg/mozilla/geckoview/WebResponse$Builder;
.super Lorg/mozilla/geckoview/WebMessage$Builder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field mBody:Ljava/io/InputStream;

.field mCertificate:Ljava/security/cert/X509Certificate;

.field mIsSecure:Z

.field mRedirected:Z

.field mRequestExternalApp:Z

.field mSkipConfirmation:Z

.field mStatusCode:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebMessage$Builder;-><init>(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mRequestExternalApp:Z

    .line 6
    .line 7
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mSkipConfirmation:Z

    .line 8
    .line 9
    return-void
.end method

.method private certificateBytes([B)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    :try_start_0
    const-string v0, "X.509"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 8
    .line 9
    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebResponse$Builder;->certificate(Ljava/security/cert/X509Certificate;)Lorg/mozilla/geckoview/WebResponse$Builder;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :catch_0
    const-string p0, "Unable to parse DER certificate"

    .line 23
    .line 24
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method


# virtual methods
.method public bridge synthetic addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/WebResponse$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 6
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/WebMessage$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;

    return-object p0
.end method

.method public body(Ljava/io/InputStream;)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mBody:Ljava/io/InputStream;

    .line 2
    .line 3
    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/WebResponse;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/WebResponse;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebResponse;-><init>(Lorg/mozilla/geckoview/WebResponse$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public certificate(Ljava/security/cert/X509Certificate;)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mCertificate:Ljava/security/cert/X509Certificate;

    .line 2
    .line 3
    return-object p0
.end method

.method public bridge synthetic header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/WebResponse$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 6
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/WebMessage$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;

    return-object p0
.end method

.method public isSecure(Z)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mIsSecure:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public redirected(Z)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mRedirected:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public requestExternalApp(Z)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mRequestExternalApp:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public skipConfirmation(Z)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mSkipConfirmation:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public statusCode(I)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/WebResponse$Builder;->mStatusCode:I

    .line 2
    .line 3
    return-object p0
.end method

.method public bridge synthetic uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebResponse$Builder;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;
    .locals 0

    .line 6
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/WebMessage$Builder;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;

    return-object p0
.end method
