.class public Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionPageExtractor"
.end annotation


# static fields
.field private static final GET_PAGE_METADATA_EVENT:Ljava/lang/String; = "GeckoView:PageExtractor:GetPageMetadata"

.field private static final GET_TEXT_CONTENT_EVENT:Ljava/lang/String; = "GeckoView:PageExtractor:GetTextContent"

.field private static final GET_TEXT_CONTENT_RESULT_KEY:Ljava/lang/String; = "text"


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
    iput-object p1, p0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->lambda$getPageContent$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->lambda$getPageMetadata$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->lambda$getPageMetadata$3(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->lambda$getPageContent$1(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static lambda$getPageContent$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    new-instance p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    .line 4
    .line 5
    const-string v0, "NULL_RESULT"

    .line 6
    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :cond_0
    const-string v0, "text"

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    if-nez p0, :cond_1

    .line 23
    .line 24
    new-instance p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    .line 25
    .line 26
    const-string v0, "MALFORMED_RESULT"

    .line 27
    .line 28
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :cond_1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0
.end method

.method private static synthetic lambda$getPageContent$1(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    .line 2
    .line 3
    const-string v1, "UNKNOWN_ERROR"

    .line 4
    .line 5
    invoke-direct {v0, v1, p0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    .line 7
    .line 8
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method private static synthetic lambda$getPageMetadata$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    new-instance p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    .line 4
    .line 5
    const-string v0, "NULL_RESULT"

    .line 6
    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :cond_0
    invoke-static {p0}, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method private static synthetic lambda$getPageMetadata$3(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    .line 2
    .line 3
    const-string v1, "UNKNOWN_ERROR"

    .line 4
    .line 5
    invoke-direct {v0, v1, p0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    .line 7
    .line 8
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method


# virtual methods
.method public getPageContent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 37
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;-><init>(Z)V

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->getPageContent(Lorg/mozilla/geckoview/PageExtractionController$ContentParams;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public getPageContent(Lorg/mozilla/geckoview/PageExtractionController$ContentParams;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/PageExtractionController$ContentParams;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const-string v0, "GeckoView:PageExtractor:GetTextContent"

    .line 11
    .line 12
    invoke-virtual {p1}, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    new-instance p1, Lyf0;

    .line 21
    .line 22
    const/4 v0, 0x6

    .line 23
    invoke-direct {p1, v0}, Lyf0;-><init>(I)V

    .line 24
    .line 25
    .line 26
    new-instance v0, Lyf0;

    .line 27
    .line 28
    const/4 v1, 0x7

    .line 29
    invoke-direct {v0, v1}, Lyf0;-><init>(I)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    return-object p0
.end method

.method public getPageMetadata()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const-string v0, "GeckoView:PageExtractor:GetPageMetadata"

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    new-instance v0, Lyf0;

    .line 17
    .line 18
    const/4 v1, 0x4

    .line 19
    invoke-direct {v0, v1}, Lyf0;-><init>(I)V

    .line 20
    .line 21
    .line 22
    new-instance v1, Lyf0;

    .line 23
    .line 24
    const/4 v2, 0x5

    .line 25
    invoke-direct {v1, v2}, Lyf0;-><init>(I)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method
