.class public Lorg/mozilla/geckoview/ContentBlockingController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;,
        Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;,
        Lorg/mozilla/geckoview/ContentBlockingController$Event;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoContentBlocking"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Long;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlockingController;->lambda$getTrackingDbEarliestRecordedDate$1(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Long;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/ContentBlockingController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlockingController;->logFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlockingController;->lambda$sumAllTrackingDbEvents$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Lorg/mozilla/geckoview/ContentBlockingController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlockingController;->eventsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private eventsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;",
            ">;"
        }
    .end annotation

    .line 1
    const-string p0, "events"

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    .line 13
    .line 14
    array-length v0, p0

    .line 15
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 16
    .line 17
    .line 18
    array-length v0, p0

    .line 19
    const/4 v1, 0x0

    .line 20
    :goto_0
    if-ge v1, v0, :cond_1

    .line 21
    .line 22
    aget-object v2, p0, v1

    .line 23
    .line 24
    new-instance v3, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;

    .line 25
    .line 26
    invoke-direct {v3, v2}, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    add-int/lit8 v1, v1, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0
.end method

.method private static synthetic lambda$getTrackingDbEarliestRecordedDate$1(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Long;
    .locals 3

    .line 1
    const-string v0, "date"

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    invoke-virtual {p0, v1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method private static synthetic lambda$sumAllTrackingDbEvents$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;
    .locals 2

    .line 1
    const-string v0, "sum"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method private logFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;",
            ">;"
        }
    .end annotation

    .line 1
    const-string p0, "log"

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    new-instance p1, Ljava/util/ArrayList;

    .line 8
    .line 9
    array-length v0, p0

    .line 10
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 11
    .line 12
    .line 13
    array-length v0, p0

    .line 14
    const/4 v1, 0x0

    .line 15
    :goto_0
    if-ge v1, v0, :cond_0

    .line 16
    .line 17
    aget-object v2, p0, v1

    .line 18
    .line 19
    new-instance v3, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;

    .line 20
    .line 21
    invoke-direct {v3, v2}, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method


# virtual methods
.method public clearTrackingDb()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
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
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:TrackingDB:ClearAll"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public getLog(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;",
            ">;>;"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const-string v0, "ContentBlocking:RequestLog"

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    new-instance v0, Lmj;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-direct {v0, p0, v1}, Lmj;-><init>(Lorg/mozilla/geckoview/ContentBlockingController;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public getTrackingDbEarliestRecordedDate()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Long;",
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
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:TrackingDB:GetEarliestRecordedDate"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Lw9;

    .line 15
    .line 16
    const/16 v1, 0xc

    .line 17
    .line 18
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public getTrackingDbEventsByDateRange(JJ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;",
            ">;>;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "dateFrom"

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "dateTo"

    .line 16
    .line 17
    invoke-virtual {v0, p3, p4, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-string p2, "GeckoView:TrackingDB:GetEventsByDateRange"

    .line 25
    .line 26
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    new-instance p2, Lmj;

    .line 31
    .line 32
    const/4 p3, 0x1

    .line 33
    invoke-direct {p2, p0, p3}, Lmj;-><init>(Lorg/mozilla/geckoview/ContentBlockingController;I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0
.end method

.method public sumAllTrackingDbEvents()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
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
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:TrackingDB:SumAllEvents"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Lw9;

    .line 15
    .line 16
    const/16 v1, 0xd

    .line 17
    .line 18
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method
