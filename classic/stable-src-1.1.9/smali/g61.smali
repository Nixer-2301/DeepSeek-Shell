.class public final Lg61;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/gecko/util/IXPCOMEventTarget;


# instance fields
.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lg61;->c:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .locals 3

    .line 1
    iget-object p0, p0, Lg61;->c:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->l(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    instance-of v1, v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 16
    .line 17
    const-class v1, Ljava/lang/String;

    .line 18
    .line 19
    const-class v2, Ljava/lang/Runnable;

    .line 20
    .line 21
    filled-new-array {v1, p0, v2, p1}, [Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-class p1, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 26
    .line 27
    const-string v1, "resolveAndDispatchNative"

    .line 28
    .line 29
    invoke-static {v0, p1, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final isOnCurrentThread()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lg61;->c:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->l(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    instance-of v0, p0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return p0

    .line 13
    :cond_0
    invoke-interface {p0}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->isOnCurrentThread()Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method
