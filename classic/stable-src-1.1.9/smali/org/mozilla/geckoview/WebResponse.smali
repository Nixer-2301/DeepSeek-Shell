.class public Lorg/mozilla/geckoview/WebResponse;
.super Lorg/mozilla/geckoview/WebMessage;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebResponse$Builder;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field public static final DEFAULT_READ_TIMEOUT_MS:J = 0x7530L


# instance fields
.field public final body:Ljava/io/InputStream;

.field public final certificate:Ljava/security/cert/X509Certificate;

.field public final isSecure:Z

.field public final redirected:Z

.field public final requestExternalApp:Z

.field public final skipConfirmation:Z

.field public final statusCode:I


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebResponse$Builder;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebMessage;-><init>(Lorg/mozilla/geckoview/WebMessage$Builder;)V

    .line 2
    .line 3
    .line 4
    iget v0, p1, Lorg/mozilla/geckoview/WebResponse$Builder;->mStatusCode:I

    .line 5
    .line 6
    iput v0, p0, Lorg/mozilla/geckoview/WebResponse;->statusCode:I

    .line 7
    .line 8
    iget-boolean v0, p1, Lorg/mozilla/geckoview/WebResponse$Builder;->mRedirected:Z

    .line 9
    .line 10
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebResponse;->redirected:Z

    .line 11
    .line 12
    iget-object v0, p1, Lorg/mozilla/geckoview/WebResponse$Builder;->mBody:Ljava/io/InputStream;

    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    .line 15
    .line 16
    iget-boolean v0, p1, Lorg/mozilla/geckoview/WebResponse$Builder;->mRequestExternalApp:Z

    .line 17
    .line 18
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebResponse;->requestExternalApp:Z

    .line 19
    .line 20
    iget-boolean v0, p1, Lorg/mozilla/geckoview/WebResponse$Builder;->mSkipConfirmation:Z

    .line 21
    .line 22
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebResponse;->skipConfirmation:Z

    .line 23
    .line 24
    iget-boolean v0, p1, Lorg/mozilla/geckoview/WebResponse$Builder;->mIsSecure:Z

    .line 25
    .line 26
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebResponse;->isSecure:Z

    .line 27
    .line 28
    iget-object p1, p1, Lorg/mozilla/geckoview/WebResponse$Builder;->mCertificate:Ljava/security/cert/X509Certificate;

    .line 29
    .line 30
    iput-object p1, p0, Lorg/mozilla/geckoview/WebResponse;->certificate:Ljava/security/cert/X509Certificate;

    .line 31
    .line 32
    const-wide/16 v0, 0x7530

    .line 33
    .line 34
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/WebResponse;->setReadTimeoutMillis(J)V

    .line 35
    .line 36
    .line 37
    return-void
.end method


# virtual methods
.method public setReadTimeoutMillis(J)V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    instance-of v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    check-cast p0, Lorg/mozilla/geckoview/GeckoInputStream;

    .line 10
    .line 11
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoInputStream;->setReadTimeoutMillis(J)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method
