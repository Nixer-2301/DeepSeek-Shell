.class Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;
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
    name = "XPCOMEventTargetDispatcher"
.end annotation


# instance fields
.field private mEventTarget:Lorg/mozilla/gecko/util/IXPCOMEventTarget;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/util/IXPCOMEventTarget;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;->mEventTarget:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public dispatch(Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;->mEventTarget:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
