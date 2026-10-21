.class final Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ConnectionManager"
.end annotation


# instance fields
.field private final mContentConnections:Le7;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le7;"
        }
    .end annotation
.end field

.field private final mContentPids:Lvs0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lvs0;"
        }
    .end annotation
.end field

.field private mIsObservingNetwork:Z

.field private final mNonContentConnections:Ld7;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7;"
        }
    .end annotation
.end field

.field private final mNonStartedContentConnections:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lry;",
            ">;"
        }
    .end annotation
.end field

.field private final mServiceAllocator:Lls0;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    .line 6
    .line 7
    new-instance v1, Ld7;

    .line 8
    .line 9
    invoke-direct {v1, v0}, Lvs0;-><init>(I)V

    .line 10
    .line 11
    .line 12
    iput-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 13
    .line 14
    new-instance v1, Lvs0;

    .line 15
    .line 16
    invoke-direct {v1, v0}, Lvs0;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Lvs0;

    .line 20
    .line 21
    new-instance v1, Le7;

    .line 22
    .line 23
    invoke-direct {v1, v0}, Le7;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Le7;

    .line 27
    .line 28
    new-instance v0, Ljava/util/ArrayDeque;

    .line 29
    .line 30
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    .line 34
    .line 35
    new-instance v0, Lls0;

    .line 36
    .line 37
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    const/4 v1, 0x0

    .line 41
    iput-object v1, v0, Lls0;->a:Lis0;

    .line 42
    .line 43
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lls0;

    .line 44
    .line 45
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 46
    .line 47
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    if-eqz v1, :cond_0

    .line 52
    .line 53
    invoke-static {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_0
    const-string v1, "attachTo"

    .line 58
    .line 59
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    const-class v2, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 64
    .line 65
    invoke-static {v0, v2, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    return-void
.end method

.method public static synthetic M(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onNetworkStateChange$3(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic N(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onForeground$2()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static native attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private enableNetworkNotifications()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/gecko/process/e;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 15
    .line 16
    .line 17
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->observeNetworkNotifications()V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method private getContentConnectionForStart()Lorg/mozilla/gecko/process/c;
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 13
    .line 14
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lry;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0

    .line 19
    :cond_0
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    .line 20
    .line 21
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    check-cast p0, Lorg/mozilla/gecko/process/c;

    .line 26
    .line 27
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    invoke-virtual {p0, v0, v1}, Lks0;->d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 31
    .line 32
    .line 33
    return-object p0
.end method

.method private getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lry;
    .locals 1

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 5
    .line 6
    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Lvs0;

    .line 13
    .line 14
    iget p1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->b:I

    .line 15
    .line 16
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Lry;

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_0
    const-string p0, "Selector is not for content!"

    .line 28
    .line 29
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    const/4 p0, 0x0

    .line 33
    return-object p0
.end method

.method private getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lry;
    .locals 3

    .line 1
    new-instance v0, Lry;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lls0;

    .line 4
    .line 5
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessType;->determineContentProcessType()Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-direct {v0, v1, v2, p1}, Lorg/mozilla/gecko/process/c;-><init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Le7;

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Le7;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    return-object v0
.end method

.method private getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/c;
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_3

    .line 9
    .line 10
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Luy;

    .line 17
    .line 18
    if-nez v0, :cond_2

    .line 19
    .line 20
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 21
    .line 22
    if-ne p1, v0, :cond_0

    .line 23
    .line 24
    new-instance v1, Lorg/mozilla/gecko/process/g;

    .line 25
    .line 26
    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lls0;

    .line 27
    .line 28
    invoke-direct {v1, v2, v0}, Luy;-><init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 29
    .line 30
    .line 31
    const/4 v0, 0x1

    .line 32
    iput-boolean v0, v1, Lorg/mozilla/gecko/process/g;->n:Z

    .line 33
    .line 34
    iput-boolean v0, v1, Lorg/mozilla/gecko/process/g;->o:Z

    .line 35
    .line 36
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 37
    .line 38
    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 39
    .line 40
    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->enableNetworkNotifications()V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 45
    .line 46
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lls0;

    .line 47
    .line 48
    if-ne p1, v0, :cond_1

    .line 49
    .line 50
    new-instance v0, Lsy;

    .line 51
    .line 52
    invoke-direct {v0, v1}, Lsy;-><init>(Lls0;)V

    .line 53
    .line 54
    .line 55
    :goto_0
    move-object v1, v0

    .line 56
    goto :goto_1

    .line 57
    :cond_1
    new-instance v0, Luy;

    .line 58
    .line 59
    invoke-direct {v0, v1, p1}, Luy;-><init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 60
    .line 61
    .line 62
    goto :goto_0

    .line 63
    :goto_1
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 64
    .line 65
    invoke-virtual {p0, p1, v1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    return-object v1

    .line 69
    :cond_2
    return-object v0

    .line 70
    :cond_3
    const-string p0, "Content processes not supported by this method"

    .line 71
    .line 72
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    const/4 p0, 0x0

    .line 76
    return-object p0
.end method

.method public static synthetic i(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onBackground$1()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic l()V
    .locals 0

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$enableNetworkNotifications$0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static lambda$enableNetworkNotifications$0()V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->b()Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x3

    .line 6
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/GeckoNetworkManager;->d(I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private synthetic lambda$onBackground$1()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppBackgroundInternal()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$onForeground$2()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppForegroundInternal()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$onNetworkStateChange$3(Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onNetworkStateChangeInternal(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private native observeNetworkNotifications()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private onAppBackgroundInternal()V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 5
    .line 6
    invoke-virtual {p0}, Ld7;->values()Ljava/util/Collection;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lc7;

    .line 11
    .line 12
    invoke-virtual {p0}, Lc7;->iterator()Ljava/util/Iterator;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    :goto_0
    move-object v0, p0

    .line 17
    check-cast v0, Lz6;

    .line 18
    .line 19
    invoke-virtual {v0}, Lz6;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    invoke-virtual {v0}, Lz6;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Luy;

    .line 30
    .line 31
    invoke-virtual {v0}, Luy;->i()V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    return-void
.end method

.method private onAppForegroundInternal()V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 5
    .line 6
    invoke-virtual {p0}, Ld7;->values()Ljava/util/Collection;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lc7;

    .line 11
    .line 12
    invoke-virtual {p0}, Lc7;->iterator()Ljava/util/Iterator;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    :goto_0
    move-object v0, p0

    .line 17
    check-cast v0, Lz6;

    .line 18
    .line 19
    invoke-virtual {v0}, Lz6;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    invoke-virtual {v0}, Lz6;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Luy;

    .line 30
    .line 31
    invoke-virtual {v0}, Luy;->j()V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    return-void
.end method

.method private onBackground()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/d;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/process/d;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private onForeground()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/d;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/process/d;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private onNetworkStateChange(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/f;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/process/f;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;Z)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private onNetworkStateChangeInternal(Z)V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 5
    .line 6
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Lorg/mozilla/gecko/process/g;

    .line 13
    .line 14
    if-nez p0, :cond_0

    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/g;->o:Z

    .line 18
    .line 19
    sget-object v0, Lorg/mozilla/gecko/process/g;->p:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 20
    .line 21
    iget-boolean v1, p0, Lorg/mozilla/gecko/process/g;->n:Z

    .line 22
    .line 23
    aget-object v0, v0, v1

    .line 24
    .line 25
    aget-object p1, v0, p1

    .line 26
    .line 27
    const/4 v0, 0x0

    .line 28
    invoke-virtual {p0, p1, v0}, Lks0;->d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private removeContentConnection(Lorg/mozilla/gecko/process/c;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Le7;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Le7;->remove(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_3

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/c;->a()I

    .line 15
    .line 16
    .line 17
    move-result v0
    :try_end_0
    .catch Lty; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Lvs0;

    .line 22
    .line 23
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-virtual {p0, v1}, Lvs0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Lorg/mozilla/gecko/process/c;

    .line 32
    .line 33
    if-eqz p0, :cond_2

    .line 34
    .line 35
    if-ne p0, p1, :cond_1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    .line 39
    .line 40
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    const-string v1, "Integrity error - connection mismatch for pid "

    .line 47
    .line 48
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    throw p0

    .line 62
    :catch_0
    :cond_2
    :goto_0
    return-void

    .line 63
    :cond_3
    const-string p0, "Attempt to remove non-registered connection"

    .line 64
    .line 65
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    return-void
.end method


# virtual methods
.method public native disposeNative()V
.end method

.method public getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/c;
    .locals 1

    .line 1
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    sget-object p1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 8
    .line 9
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lry;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-object p1

    .line 19
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/c;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/c;
    .locals 1

    .line 1
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getContentConnectionForStart()Lorg/mozilla/gecko/process/c;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/c;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/c;
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 5
    .line 6
    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lry;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0

    .line 17
    :cond_0
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    check-cast p0, Lorg/mozilla/gecko/process/c;

    .line 24
    .line 25
    return-object p0
.end method

.method public onBindComplete(Lorg/mozilla/gecko/process/c;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lks0;->b:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/c;->a()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Lvs0;

    .line 16
    .line 17
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast p1, Lry;

    .line 22
    .line 23
    invoke-virtual {p0, v0, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_0
    const-string p0, "PID is invalid even though our caller just successfully retrieved it after binding"

    .line 28
    .line 29
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    return-void
.end method

.method public removeConnection(Lorg/mozilla/gecko/process/c;)V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lks0;->b:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 5
    .line 6
    iget-object v1, p1, Lks0;->b:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 7
    .line 8
    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->removeContentConnection(Lorg/mozilla/gecko/process/c;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Ld7;

    .line 19
    .line 20
    invoke-virtual {p0, v1}, Lvs0;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Lorg/mozilla/gecko/process/c;

    .line 25
    .line 26
    if-ne p0, p1, :cond_1

    .line 27
    .line 28
    return-void

    .line 29
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    .line 30
    .line 31
    new-instance p1, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string v0, "Integrity error - connection mismatch for process type "

    .line 34
    .line 35
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessType;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw p0
.end method
