.class public final Ljt;
.super Lorg/mozilla/geckoview/GeckoResult;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/gecko/util/EventCallback;


# instance fields
.field public final synthetic c:Lorg/mozilla/gecko/EventDispatcher;

.field public final synthetic j:Lorg/mozilla/gecko/EventDispatcher;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/EventDispatcher;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ljt;->j:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    iput-object p1, p0, Ljt;->c:Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final sendError(Ljava/lang/Object;)V
    .locals 1

    .line 1
    new-instance v0, Lnt;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lnt;-><init>(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
