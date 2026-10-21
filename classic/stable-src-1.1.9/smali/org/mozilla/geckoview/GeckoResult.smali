.class public Lorg/mozilla/geckoview/GeckoResult;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$Dispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$OnValueListener;,
        Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;,
        Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;,
        Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;,
        Lorg/mozilla/geckoview/GeckoResult$Consumer;,
        Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;,
        Lorg/mozilla/geckoview/GeckoResult$AllOfResult;,
        Lorg/mozilla/geckoview/GeckoResult$UncaughtException;,
        Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoResult"


# instance fields
.field private mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

.field private mComplete:Z

.field private final mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

.field private mError:Ljava/lang/Throwable;

.field private mIsUncaughtError:Z

.field private mListeners:Lvs0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lvs0;"
        }
    .end annotation
.end field

.field private mParent:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "*>;"
        }
    .end annotation
.end field

.field private mValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lvs0;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Lvs0;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 11
    .line 12
    sget-object v0, Lux0;->a:Ljava/lang/Thread;

    .line 13
    .line 14
    invoke-static {v0}, Lux0;->d(Ljava/lang/Thread;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    .line 21
    .line 22
    sget-object v1, Lux0;->b:Landroid/os/Handler;

    .line 23
    .line 24
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;-><init>(Landroid/os/Handler;)V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 28
    .line 29
    return-void

    .line 30
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    .line 37
    .line 38
    new-instance v1, Landroid/os/Handler;

    .line 39
    .line 40
    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;-><init>(Landroid/os/Handler;)V

    .line 44
    .line 45
    .line 46
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 47
    .line 48
    return-void

    .line 49
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {v0}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->isOnCurrentThread()Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_2

    .line 58
    .line 59
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;

    .line 60
    .line 61
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;-><init>(Lorg/mozilla/gecko/util/IXPCOMEventTarget;)V

    .line 66
    .line 67
    .line 68
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 69
    .line 70
    return-void

    .line 71
    :cond_2
    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 73
    .line 74
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .locals 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Lvs0;

    const/4 v1, 0x0

    .line 77
    invoke-direct {v0, v1}, Lvs0;-><init>(I)V

    .line 78
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 79
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 81
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$accept$2(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static allOf(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TV;>;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "TV;>;>;"
        }
    .end annotation

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0

    .line 9
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;-><init>(Ljava/util/List;)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public static varargs allOf([Lorg/mozilla/geckoview/GeckoResult;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">([",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TV;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "TV;>;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 15
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->allOf(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static allow()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$map$0(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->lambda$thenInternal$6(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d(Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$map$1(Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static deny()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method private dispatchLocked()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 6
    .line 7
    invoke-virtual {v0}, Lvs0;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;

    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 21
    .line 22
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;-><init>(Ljava/lang/Throwable;)V

    .line 23
    .line 24
    .line 25
    throw v0

    .line 26
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 27
    .line 28
    if-eqz v0, :cond_3

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 32
    .line 33
    iget v2, v1, Lvs0;->k:I

    .line 34
    .line 35
    if-ge v0, v2, :cond_2

    .line 36
    .line 37
    invoke-virtual {v1, v0}, Lvs0;->f(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    check-cast v1, Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 42
    .line 43
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 44
    .line 45
    invoke-virtual {v2, v0}, Lvs0;->i(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Ljava/util/ArrayList;

    .line 50
    .line 51
    new-instance v3, Lx2;

    .line 52
    .line 53
    const/16 v4, 0x13

    .line 54
    .line 55
    invoke-direct {v3, v2, v4}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 56
    .line 57
    .line 58
    invoke-interface {v1, v3}, Lorg/mozilla/geckoview/GeckoResult$Dispatcher;->dispatch(Ljava/lang/Runnable;)V

    .line 59
    .line 60
    .line 61
    add-int/lit8 v0, v0, 0x1

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_2
    invoke-virtual {v1}, Lvs0;->clear()V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :cond_3
    const-string p0, "Shouldn\'t have listeners with null dispatcher"

    .line 69
    .line 70
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :cond_4
    const-string p0, "Cannot dispatch unless result is complete"

    .line 75
    .line 76
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    return-void
.end method

.method public static synthetic e(Ljava/lang/Runnable;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$finally_$5(Ljava/lang/Runnable;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic f(Ljava/lang/Runnable;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$finally_$4(Ljava/lang/Runnable;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method

.method public static fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(TU;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method

.method public static synthetic g(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$cancel$9(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private haveError()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method private haveValue()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 6
    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public static synthetic i(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$accept$3(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic j(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$completeFrom$8(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic k(Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->lambda$dispatchLocked$7(Ljava/util/ArrayList;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$accept$2(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$accept$3(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    return-object p0
.end method

.method private synthetic lambda$cancel$9(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    :try_start_0
    new-instance v0, Ljava/util/concurrent/CancellationException;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/util/concurrent/CancellationException;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    .line 14
    .line 15
    :catch_0
    :cond_0
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method

.method private synthetic lambda$completeFrom$8(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 1
    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 14
    .line 15
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 16
    .line 17
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 18
    .line 19
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method private static synthetic lambda$dispatchLocked$7(Ljava/util/ArrayList;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_0
    if-ge v1, v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    add-int/lit8 v1, v1, 0x1

    .line 13
    .line 14
    check-cast v2, Ljava/lang/Runnable;

    .line 15
    .line 16
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    return-void
.end method

.method private static synthetic lambda$finally_$4(Ljava/lang/Runnable;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$finally_$5(Ljava/lang/Runnable;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$map$0(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;->onValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method private static synthetic lambda$map$1(Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;->onException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method private synthetic lambda$thenInternal$6(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V
    .locals 1

    .line 1
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    if-eqz p2, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-interface {p2, p0}, Lorg/mozilla/geckoview/GeckoResult$OnValueListener;->onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception p0

    .line 17
    goto :goto_1

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    :goto_0
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    .line 24
    .line 25
    .line 26
    move-result p2

    .line 27
    if-eqz p2, :cond_3

    .line 28
    .line 29
    if-eqz p3, :cond_2

    .line 30
    .line 31
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 32
    .line 33
    invoke-interface {p3, p0}, Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;->onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_2
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 42
    .line 43
    iput-boolean p2, p1, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 44
    .line 45
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 46
    .line 47
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 48
    .line 49
    .line 50
    return-void

    .line 51
    :cond_3
    new-instance p0, Ljava/lang/AssertionError;

    .line 52
    .line 53
    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    .line 54
    .line 55
    .line 56
    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    :goto_1
    iget-boolean p2, p1, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 58
    .line 59
    if-nez p2, :cond_4

    .line 60
    .line 61
    const/4 p2, 0x1

    .line 62
    iput-boolean p2, p1, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 63
    .line 64
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :cond_4
    instance-of p1, p0, Ljava/lang/RuntimeException;

    .line 69
    .line 70
    if-nez p1, :cond_5

    .line 71
    .line 72
    :goto_2
    return-void

    .line 73
    :cond_5
    check-cast p0, Ljava/lang/RuntimeException;

    .line 74
    .line 75
    throw p0
.end method

.method private nativeThen(Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;->sInstance:Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;

    .line 2
    .line 3
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$1;

    .line 4
    .line 5
    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoResult$1;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V

    .line 6
    .line 7
    .line 8
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult$2;

    .line 9
    .line 10
    invoke-direct {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoResult$2;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V

    .line 11
    .line 12
    .line 13
    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method private static objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 1
    if-eq p0, p1, :cond_1

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return p0

    .line 14
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 15
    return p0
.end method

.method private thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$Dispatcher;",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
            "TT;TU;>;",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
            "TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    const-string p0, "At least one listener should be non-null"

    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 47
    :cond_1
    :goto_0
    new-instance v3, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v3}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 48
    iput-object p0, v3, Lorg/mozilla/geckoview/GeckoResult;->mParent:Lorg/mozilla/geckoview/GeckoResult;

    .line 49
    new-instance v0, Lzy;

    const/4 v1, 0x0

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lzy;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v2, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Ljava/lang/Runnable;)V

    return-object v3
.end method

.method private declared-synchronized thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Ljava/lang/Runnable;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoResult$Dispatcher;->dispatch(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    goto :goto_0

    .line 10
    :catchall_0
    move-exception p1

    .line 11
    goto :goto_1

    .line 12
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 13
    .line 14
    invoke-virtual {v0, p1}, Lvs0;->containsKey(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 21
    .line 22
    new-instance v1, Ljava/util/ArrayList;

    .line 23
    .line 24
    const/4 v2, 0x1

    .line 25
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, p1, v1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Lvs0;

    .line 32
    .line 33
    invoke-virtual {v0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    check-cast p1, Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    :goto_0
    monitor-exit p0

    .line 43
    return-void

    .line 44
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    throw p1
.end method


# virtual methods
.method public accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 24
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    move-object v1, v0

    .line 5
    goto :goto_0

    .line 6
    :cond_0
    new-instance v1, Lxy;

    .line 7
    .line 8
    invoke-direct {v1, p1}, Lxy;-><init>(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 9
    .line 10
    .line 11
    :goto_0
    if-nez p2, :cond_1

    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_1
    new-instance v0, Lxy;

    .line 15
    .line 16
    invoke-direct {v0, p2}, Lxy;-><init>(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 17
    .line 18
    .line 19
    :goto_1
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public declared-synchronized cancel()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-nez v0, :cond_3

    .line 7
    .line 8
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;->cancel()Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    new-instance v1, Lqy;

    .line 24
    .line 25
    const/4 v2, 0x1

    .line 26
    invoke-direct {v1, p0, v2}, Lqy;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    .line 32
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    monitor-exit p0

    .line 34
    return-object v0

    .line 35
    :catchall_0
    move-exception v0

    .line 36
    goto :goto_1

    .line 37
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mParent:Lorg/mozilla/geckoview/GeckoResult;

    .line 38
    .line 39
    if-eqz v0, :cond_2

    .line 40
    .line 41
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoResult;->cancel()Lorg/mozilla/geckoview/GeckoResult;

    .line 42
    .line 43
    .line 44
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    monitor-exit p0

    .line 46
    return-object v0

    .line 47
    :cond_2
    :try_start_2
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 48
    .line 49
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 50
    .line 51
    .line 52
    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 53
    monitor-exit p0

    .line 54
    return-object v0

    .line 55
    :cond_3
    :goto_0
    :try_start_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 56
    .line 57
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 58
    .line 59
    .line 60
    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 61
    monitor-exit p0

    .line 62
    return-object v0

    .line 63
    :goto_1
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 64
    throw v0
.end method

.method public declared-synchronized complete(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 7
    .line 8
    const/4 p1, 0x1

    .line 9
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 10
    .line 11
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->dispatchLocked()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    .line 16
    .line 17
    monitor-exit p0

    .line 18
    return-void

    .line 19
    :catchall_0
    move-exception p1

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 22
    .line 23
    const-string v0, "result is already complete"

    .line 24
    .line 25
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    throw p1

    .line 29
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    throw p1
.end method

.method public declared-synchronized completeExceptionally(Ljava/lang/Throwable;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 3
    .line 4
    if-nez v0, :cond_1

    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 9
    .line 10
    const/4 p1, 0x1

    .line 11
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 12
    .line 13
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->dispatchLocked()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    .line 18
    .line 19
    monitor-exit p0

    .line 20
    return-void

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 24
    .line 25
    const-string v0, "Throwable must not be null"

    .line 26
    .line 27
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw p1

    .line 31
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 32
    .line 33
    const-string v0, "result is already complete"

    .line 34
    .line 35
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw p1

    .line 39
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    throw p1
.end method

.method public completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;)V"
        }
    .end annotation

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    .line 11
    .line 12
    sget-object v0, Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;->sInstance:Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;

    .line 13
    .line 14
    new-instance v1, Ll7;

    .line 15
    .line 16
    const/16 v2, 0xa

    .line 17
    .line 18
    invoke-direct {v1, v2, p0, p1}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    invoke-direct {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Ljava/lang/Runnable;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public declared-synchronized equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoResult;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    check-cast p1, Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 10
    .line 11
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 12
    .line 13
    if-ne v0, v2, :cond_0

    .line 14
    .line 15
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 16
    .line 17
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 18
    .line 19
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoResult;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 26
    .line 27
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-static {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    if-eqz p1, :cond_0

    .line 34
    .line 35
    const/4 v1, 0x1

    .line 36
    goto :goto_0

    .line 37
    :catchall_0
    move-exception p1

    .line 38
    goto :goto_1

    .line 39
    :cond_0
    :goto_0
    monitor-exit p0

    .line 40
    return v1

    .line 41
    :cond_1
    monitor-exit p0

    .line 42
    return v1

    .line 43
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    throw p1
.end method

.method public exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
            "TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lyy;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lyy;-><init>(Ljava/lang/Runnable;)V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lyy;

    .line 7
    .line 8
    invoke-direct {v1, p1}, Lyy;-><init>(Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public getLooper()Landroid/os/Looper;
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 2
    .line 3
    if-eqz p0, :cond_1

    .line 4
    .line 5
    instance-of v0, p0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;->mHandler:Landroid/os/Handler;

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0

    .line 19
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 20
    return-object p0
.end method

.method public getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 43
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 11
    .line 12
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    if-eqz p2, :cond_1

    .line 27
    .line 28
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 29
    .line 30
    invoke-interface {p2, p0}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0

    .line 38
    :cond_1
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
.end method

.method public declared-synchronized hashCode()I
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 3
    .line 4
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 9
    .line 10
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 11
    .line 12
    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 17
    .line 18
    .line 19
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    monitor-exit p0

    .line 21
    return v0

    .line 22
    :catchall_0
    move-exception v0

    .line 23
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    throw v0
.end method

.method public map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueMapper<",
            "TT;TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 27
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueMapper<",
            "TT;TU;>;",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p1, :cond_0

    .line 3
    .line 4
    new-instance v1, Laa;

    .line 5
    .line 6
    const/16 v2, 0x11

    .line 7
    .line 8
    invoke-direct {v1, p1, v2}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 9
    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move-object v1, v0

    .line 13
    :goto_0
    if-eqz p2, :cond_1

    .line 14
    .line 15
    new-instance v0, Laa;

    .line 16
    .line 17
    const/16 p1, 0x12

    .line 18
    .line 19
    invoke-direct {v0, p2, p1}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 20
    .line 21
    .line 22
    :cond_1
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public declared-synchronized poll()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    monitor-enter p0

    .line 54
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    .line 55
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->poll(J)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 56
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    const-string v1, "Cannot poll indefinitely from thread with Looper"

    invoke-direct {v0, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized poll(J)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 3
    .line 4
    .line 5
    move-result-wide v0

    .line 6
    move-wide v2, p1

    .line 7
    :goto_0
    iget-boolean v4, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    .line 9
    if-nez v4, :cond_0

    .line 10
    .line 11
    const-wide/16 v5, 0x0

    .line 12
    .line 13
    cmp-long v5, v2, v5

    .line 14
    .line 15
    if-lez v5, :cond_0

    .line 16
    .line 17
    :try_start_1
    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    .line 19
    .line 20
    goto :goto_1

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    goto :goto_2

    .line 23
    :catch_0
    :goto_1
    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 24
    .line 25
    .line 26
    move-result-wide v2

    .line 27
    sub-long/2addr v2, v0

    .line 28
    sub-long v2, p1, v2

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    if-eqz v4, :cond_2

    .line 32
    .line 33
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    if-nez p1, :cond_1

    .line 38
    .line 39
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 40
    .line 41
    monitor-exit p0

    .line 42
    return-object p1

    .line 43
    :cond_1
    :try_start_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 44
    .line 45
    throw p1

    .line 46
    :cond_2
    new-instance p1, Ljava/util/concurrent/TimeoutException;

    .line 47
    .line 48
    invoke-direct {p1}, Ljava/util/concurrent/TimeoutException;-><init>()V

    .line 49
    .line 50
    .line 51
    throw p1

    .line 52
    :goto_2
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 53
    throw p1
.end method

.method public sendSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public setCancellationDelegate(Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    .line 2
    .line 3
    return-void
.end method

.method public then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
            "TT;TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 18
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
            "TT;TU;>;",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
            "TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance p0, Ljava/lang/IllegalThreadStateException;

    .line 11
    .line 12
    const-string p1, "Must have a Handler"

    .line 13
    .line 14
    invoke-direct {p0, p1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    throw p0
.end method

.method public withHandler(Landroid/os/Handler;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Handler;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>(Landroid/os/Handler;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method
