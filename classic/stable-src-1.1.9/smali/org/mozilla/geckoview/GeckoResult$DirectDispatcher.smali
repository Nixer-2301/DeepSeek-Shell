.class Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Dispatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DirectDispatcher"
.end annotation


# static fields
.field static sInstance:Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;->sInstance:Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;

    .line 7
    .line 8
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public dispatch(Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 2
    .line 3
    .line 4
    return-void
.end method
