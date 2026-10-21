.class public final Lorg/mozilla/gecko/a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/gecko/util/EventCallback;


# instance fields
.field public final c:Ljava/lang/Thread;

.field public final j:Lorg/mozilla/gecko/util/EventCallback;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lorg/mozilla/gecko/a;->c:Ljava/lang/Thread;

    .line 9
    .line 10
    iput-object p1, p0, Lorg/mozilla/gecko/a;->j:Lorg/mozilla/gecko/util/EventCallback;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Z)V
    .locals 2

    .line 1
    instance-of v0, p1, Ljava/lang/Number;

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const-string p0, "Cannot use arrays as Java callback result"

    .line 19
    .line 20
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_1
    :goto_0
    instance-of v0, p1, Ljava/lang/Character;

    .line 25
    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    :cond_2
    iget-object v0, p0, Lorg/mozilla/gecko/a;->c:Ljava/lang/Thread;

    .line 33
    .line 34
    invoke-static {v0}, Lux0;->d(Ljava/lang/Thread;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_4

    .line 39
    .line 40
    iget-object p0, p0, Lorg/mozilla/gecko/a;->j:Lorg/mozilla/gecko/util/EventCallback;

    .line 41
    .line 42
    if-eqz p2, :cond_3

    .line 43
    .line 44
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_3
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_4
    iget-object v0, p0, Lorg/mozilla/gecko/a;->c:Ljava/lang/Thread;

    .line 53
    .line 54
    sget-object v1, Lux0;->a:Ljava/lang/Thread;

    .line 55
    .line 56
    if-ne v0, v1, :cond_5

    .line 57
    .line 58
    sget-object v0, Lux0;->b:Landroid/os/Handler;

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_5
    sget-object v1, Lux0;->d:Lorg/mozilla/gecko/GeckoThread;

    .line 62
    .line 63
    if-ne v0, v1, :cond_6

    .line 64
    .line 65
    sget-object v0, Lux0;->c:Landroid/os/Handler;

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_6
    invoke-static {}, Llx;->a()Landroid/os/Handler;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    :goto_1
    iget-object p0, p0, Lorg/mozilla/gecko/a;->j:Lorg/mozilla/gecko/util/EventCallback;

    .line 73
    .line 74
    new-instance v1, Llt;

    .line 75
    .line 76
    invoke-direct {v1, p2, p0, p1}, Llt;-><init>(ZLorg/mozilla/gecko/util/EventCallback;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_7
    const-string p0, "Cannot use number as Java callback result"

    .line 84
    .line 85
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public final sendError(Ljava/lang/Object;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/a;->a(Ljava/lang/Object;Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public final sendSuccess(Ljava/lang/Object;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/a;->a(Ljava/lang/Object;Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method
