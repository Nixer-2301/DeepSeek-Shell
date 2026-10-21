.class public final Lorg/mozilla/geckoview/SessionPdfFileSaver;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoPdfFileSaver"


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->lambda$save$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 1
    :try_start_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoWebExecutor;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoWebExecutor;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 8
    .line 9
    .line 10
    new-instance p0, Lorg/mozilla/geckoview/WebRequest;

    .line 11
    .line 12
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebRequest;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoWebExecutor;->fetch(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;

    .line 20
    .line 21
    move-object v2, p1

    .line 22
    move-object v5, p2

    .line 23
    move-object v1, p3

    .line 24
    move v3, p4

    .line 25
    move v4, p5

    .line 26
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;-><init>(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    .line 32
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    return-object p0

    .line 34
    :catch_0
    move-exception v0

    .line 35
    move-object p0, v0

    .line 36
    const-string p1, "GeckoPdfFileSaver"

    .line 37
    .line 38
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    const/4 p0, 0x0

    .line 46
    return-object p0
.end method

.method private lambda$save$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    const-string p0, "url"

    .line 4
    .line 5
    const/4 v6, 0x0

    .line 6
    invoke-virtual {p2, p0, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string p0, "filename"

    .line 11
    .line 12
    invoke-virtual {p2, p0, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    const-string p0, "originalUrl"

    .line 17
    .line 18
    invoke-virtual {p2, p0, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    const/4 v4, 0x1

    .line 23
    const/4 v5, 0x0

    .line 24
    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 29
    .line 30
    .line 31
    return-object v6
.end method


# virtual methods
.method public save()Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 7
    .line 8
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    const-string v2, "GeckoView:PDFSave"

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    new-instance v2, Lqm;

    .line 20
    .line 21
    const/4 v3, 0x7

    .line 22
    invoke-direct {v2, v3, p0, v0}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 26
    .line 27
    .line 28
    return-object v0
.end method
