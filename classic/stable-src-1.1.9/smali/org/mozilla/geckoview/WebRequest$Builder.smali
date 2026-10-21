.class public Lorg/mozilla/geckoview/WebRequest$Builder;
.super Lorg/mozilla/geckoview/WebMessage$Builder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field mBeConservative:Z

.field mCacheMode:I

.field mMethod:Ljava/lang/String;

.field mReferrer:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebMessage$Builder;-><init>(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    const-string p1, "GET"

    .line 5
    .line 6
    iput-object p1, p0, Lorg/mozilla/geckoview/WebRequest$Builder;->mMethod:Ljava/lang/String;

    .line 7
    .line 8
    const/4 p1, 0x1

    .line 9
    iput p1, p0, Lorg/mozilla/geckoview/WebRequest$Builder;->mCacheMode:I

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public bridge synthetic addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/WebRequest$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 0

    .line 6
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/WebMessage$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;

    return-object p0
.end method

.method public beConservative(Z)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebRequest$Builder;->mBeConservative:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public body(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 3

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/WebMessage$Builder;->mBody:Ljava/nio/ByteBuffer;

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_0
    invoke-static {p1}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v1, "UTF-8"

    .line 20
    .line 21
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {v1}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    const/4 v2, 0x1

    .line 30
    invoke-virtual {v1, v0, p1, v2}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    .line 31
    .line 32
    .line 33
    iput-object p1, p0, Lorg/mozilla/geckoview/WebMessage$Builder;->mBody:Ljava/nio/ByteBuffer;

    .line 34
    .line 35
    return-object p0
.end method

.method public body(Ljava/nio/ByteBuffer;)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 1

    if-eqz p1, :cond_1

    .line 36
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 37
    :cond_0
    const-string p0, "body must be directly allocated"

    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 38
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebMessage$Builder;->mBody:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/WebRequest;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebMessage$Builder;->mUri:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/geckoview/WebRequest;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebRequest;-><init>(Lorg/mozilla/geckoview/WebRequest$Builder;)V

    .line 8
    .line 9
    .line 10
    return-object v0

    .line 11
    :cond_0
    const-string p0, "Must set URI"

    .line 12
    .line 13
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    return-object p0
.end method

.method public cacheMode(I)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-lt p1, v0, :cond_0

    .line 3
    .line 4
    const/4 v0, 0x6

    .line 5
    if-gt p1, v0, :cond_0

    .line 6
    .line 7
    iput p1, p0, Lorg/mozilla/geckoview/WebRequest$Builder;->mCacheMode:I

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    const-string p0, "Unknown cache mode"

    .line 11
    .line 12
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return-object p0
.end method

.method public bridge synthetic header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 0

    .line 6
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/WebMessage$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;

    return-object p0
.end method

.method public method(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebRequest$Builder;->mMethod:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public referrer(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebRequest$Builder;->mReferrer:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public bridge synthetic uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebRequest$Builder;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;
    .locals 0

    .line 6
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/WebMessage$Builder;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/WebMessage$Builder;

    return-object p0
.end method
