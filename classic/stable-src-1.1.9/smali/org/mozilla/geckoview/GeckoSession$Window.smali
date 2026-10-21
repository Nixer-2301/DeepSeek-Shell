.class final Lorg/mozilla/geckoview/GeckoSession$Window;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Window"
.end annotation


# instance fields
.field private mBinder:Landroid/os/Binder;

.field private mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private mOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field public final runtime:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 5
    .line 6
    new-instance p1, Ljava/lang/ref/WeakReference;

    .line 7
    .line 8
    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 12
    .line 13
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 14
    .line 15
    return-void
.end method

.method public static synthetic M(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->lambda$onShowDynamicToolbar$1(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic N(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->lambda$onHideDynamicToolbar$2(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic O(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoResult;J)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$Window;->printToPdf(Lorg/mozilla/geckoview/GeckoResult;J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic i(Lorg/mozilla/geckoview/GeckoSession$Window;I)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Window;->lambda$performHapticFeedback$3(Lorg/mozilla/geckoview/GeckoSession$Window;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic l(Ljava/lang/Double;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->lambda$onLoadRequest$0(Ljava/lang/Double;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$onHideDynamicToolbar$2(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onHideDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    :goto_0
    return-void
.end method

.method private static synthetic lambda$onLoadRequest$0(Ljava/lang/Double;)V
    .locals 1

    .line 1
    const-string v0, "GeckoSession.onLoadRequest"

    .line 2
    .line 3
    invoke-static {v0, p0}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private static synthetic lambda$onShowDynamicToolbar$1(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onShowDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    :goto_0
    return-void
.end method

.method private static lambda$performHapticFeedback$3(Lorg/mozilla/geckoview/GeckoSession$Window;I)V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Ly00;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-static {}, Lux0;->c()V

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Ly00;->a:Landroid/view/View;

    .line 23
    .line 24
    if-nez p0, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    if-eqz p1, :cond_5

    .line 28
    .line 29
    const/4 v0, 0x1

    .line 30
    if-eq p1, v0, :cond_4

    .line 31
    .line 32
    const/4 v0, 0x2

    .line 33
    if-eq p1, v0, :cond_2

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_2
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 37
    .line 38
    const/16 v0, 0x1b

    .line 39
    .line 40
    if-ge p1, v0, :cond_3

    .line 41
    .line 42
    :goto_0
    return-void

    .line 43
    :cond_3
    const/16 p1, 0x9

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_4
    const/4 p1, 0x0

    .line 47
    goto :goto_1

    .line 48
    :cond_5
    const/4 p1, 0x6

    .line 49
    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method private native nativeClose()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private native nativeDisposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private native nativeTransfer(Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private onHideDynamicToolbar()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/j;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/j;-><init>(Ljava/lang/Object;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private onLoadRequest(Ljava/lang/String;IILjava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "ZZ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/ProfilerController;->getProfilerTime()Ljava/lang/Double;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v5, Lorg/mozilla/geckoview/j;

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    invoke-direct {v5, v0, v1}, Lorg/mozilla/geckoview/j;-><init>(Ljava/lang/Object;I)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    move-object v3, v0

    .line 18
    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;

    .line 19
    .line 20
    if-nez v3, :cond_0

    .line 21
    .line 22
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 23
    .line 24
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0

    .line 29
    :cond_0
    new-instance v4, Lorg/mozilla/geckoview/GeckoResult;

    .line 30
    .line 31
    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 32
    .line 33
    .line 34
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$Window$1;

    .line 35
    .line 36
    move-object v2, p0

    .line 37
    move-object v6, p1

    .line 38
    move v8, p2

    .line 39
    move v9, p3

    .line 40
    move-object/from16 v7, p4

    .line 41
    .line 42
    move/from16 v10, p5

    .line 43
    .line 44
    move/from16 v11, p6

    .line 45
    .line 46
    invoke-direct/range {v1 .. v11}, Lorg/mozilla/geckoview/GeckoSession$Window$1;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 47
    .line 48
    .line 49
    sget-object p0, Lux0;->b:Landroid/os/Handler;

    .line 50
    .line 51
    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 52
    .line 53
    .line 54
    return-object v4
.end method

.method private declared-synchronized onReady(Lorg/mozilla/gecko/NativeQueue;)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "zerdatime "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    if-nez p1, :cond_0

    .line 5
    .line 6
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 7
    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :catchall_0
    move-exception p1

    .line 12
    goto :goto_1

    .line 13
    :cond_0
    :goto_0
    if-eqz p1, :cond_2

    .line 14
    .line 15
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    if-eq v1, p1, :cond_2

    .line 18
    .line 19
    :cond_1
    monitor-exit p0

    .line 20
    return-void

    .line 21
    :cond_2
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 22
    .line 23
    sget-object v2, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 24
    .line 25
    sget-object v3, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 26
    .line 27
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/gecko/NativeQueue;->a(Lch0;Lch0;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_3

    .line 32
    .line 33
    if-nez p1, :cond_3

    .line 34
    .line 35
    const-string p1, "GeckoSession"

    .line 36
    .line 37
    new-instance v1, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 43
    .line 44
    .line 45
    move-result-wide v2

    .line 46
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string v0, " - chrome startup finished"

    .line 50
    .line 51
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    .line 60
    .line 61
    :cond_3
    monitor-exit p0

    .line 62
    return-void

    .line 63
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 64
    throw p1
.end method

.method private onShowDynamicToolbar()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/j;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/j;-><init>(Ljava/lang/Object;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static native open(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/String;Ljava/lang/String;Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private passExternalWebResponse(Lorg/mozilla/geckoview/WebResponse;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-interface {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    :goto_0
    return-void
.end method

.method private performHapticFeedback(I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/k;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/k;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;I)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private native printToPdf(Lorg/mozilla/geckoview/GeckoResult;J)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;J)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method


# virtual methods
.method public asBinder()Landroid/os/Binder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroid/os/Binder;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    .line 11
    .line 12
    const-class v1, Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    invoke-virtual {v0, p0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    .line 22
    .line 23
    return-object p0
.end method

.method public bridge synthetic asBinder()Landroid/os/IBinder;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->asBinder()Landroid/os/Binder;

    move-result-object p0

    return-object p0
.end method

.method public native attachAccessibility(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native attachEditable(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public close()V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :catchall_0
    move-exception v0

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    sget-object v1, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 11
    .line 12
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    :try_start_1
    iget-object v2, v0, Lorg/mozilla/gecko/NativeQueue;->c:Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 16
    .line 17
    .line 18
    iput-object v1, v0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 19
    .line 20
    :try_start_2
    monitor-exit v0

    .line 21
    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 23
    .line 24
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 25
    .line 26
    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 30
    .line 31
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 32
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->asBinder()Landroid/os/Binder;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    const-class v2, Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 37
    .line 38
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual {v1, v0, v2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 46
    .line 47
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    if-eqz v1, :cond_1

    .line 52
    .line 53
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->nativeClose()V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_1
    const-string v1, "nativeClose"

    .line 58
    .line 59
    const/4 v2, 0x0

    .line 60
    new-array v2, v2, [Ljava/lang/Object;

    .line 61
    .line 62
    invoke-static {v0, p0, v1, v2}, Lorg/mozilla/gecko/GeckoThread;->i(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :catchall_1
    move-exception v1

    .line 67
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 68
    :try_start_4
    throw v1

    .line 69
    :goto_0
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 70
    throw v0
.end method

.method public disposeNative()V
    .locals 3

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->nativeDisposeNative()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    new-array v1, v1, [Ljava/lang/Object;

    .line 15
    .line 16
    const-string v2, "nativeDisposeNative"

    .line 17
    .line 18
    invoke-static {v0, p0, v2, v1}, Lorg/mozilla/gecko/GeckoThread;->i(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public finalize()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->close()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->disposeNative()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public native printToPdf(Lorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method
