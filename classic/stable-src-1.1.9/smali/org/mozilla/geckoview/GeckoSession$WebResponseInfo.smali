.class public Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WebResponseInfo"
.end annotation


# instance fields
.field public final contentLength:J

.field public final contentType:Ljava/lang/String;

.field public final filename:Ljava/lang/String;

.field public final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->uri:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->contentType:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 51
    iput-wide v1, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->contentLength:J

    .line 52
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->filename:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "uri"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->uri:Ljava/lang/String;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const-string v0, "contentType"

    .line 16
    .line 17
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->contentType:Ljava/lang/String;

    .line 22
    .line 23
    const-string v0, "contentLength"

    .line 24
    .line 25
    const-wide/16 v2, 0x0

    .line 26
    .line 27
    invoke-virtual {p1, v2, v3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 28
    .line 29
    .line 30
    move-result-wide v2

    .line 31
    iput-wide v2, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->contentLength:J

    .line 32
    .line 33
    const-string v0, "filename"

    .line 34
    .line 35
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;->filename:Ljava/lang/String;

    .line 40
    .line 41
    return-void

    .line 42
    :cond_0
    const-string p0, "URI cannot be null"

    .line 43
    .line 44
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw v1
.end method
