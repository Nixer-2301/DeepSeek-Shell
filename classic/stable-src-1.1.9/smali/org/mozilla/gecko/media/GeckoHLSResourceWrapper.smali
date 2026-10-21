.class public Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper$Callbacks;
    }
.end annotation


# instance fields
.field public a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

.field public b:Z


# direct methods
.method public static create(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-object v1, v0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    iput-boolean v2, v0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->b:Z

    .line 11
    .line 12
    sget-object v2, Lny;->a:Ljava/util/ArrayList;

    .line 13
    .line 14
    const-class v2, Lny;

    .line 15
    .line 16
    monitor-enter v2

    .line 17
    :try_start_0
    const-class v3, Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 18
    .line 19
    sget v4, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->a:I

    .line 20
    .line 21
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    check-cast v3, Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 26
    .line 27
    sget-object v4, Lny;->a:Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    .line 31
    .line 32
    monitor-exit v2

    .line 33
    move-object v1, v3

    .line 34
    goto :goto_0

    .line 35
    :catchall_0
    move-exception p0

    .line 36
    goto :goto_2

    .line 37
    :catch_0
    move-exception v3

    .line 38
    :try_start_1
    const-string v4, "GeckoPlayerFactory"

    .line 39
    .line 40
    const-string v5, "Class GeckoHlsPlayer not found or failed to create"

    .line 41
    .line 42
    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 43
    .line 44
    .line 45
    monitor-exit v2

    .line 46
    :goto_0
    iput-object v1, v0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 47
    .line 48
    :try_start_2
    invoke-virtual {v1, p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->init(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :catch_1
    move-exception p0

    .line 53
    const-string v1, "GeckoHLSResourceWrapper"

    .line 54
    .line 55
    const-string v2, "Failed to create GeckoHlsResourceWrapper !"

    .line 56
    .line 57
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    .line 59
    .line 60
    const/16 p0, -0x65

    .line 61
    .line 62
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onError(I)V

    .line 63
    .line 64
    .line 65
    :goto_1
    return-object v0

    .line 66
    :goto_2
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 67
    throw p0
.end method

.method private destroy()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->b:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->b:Z

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    invoke-static {v0}, Lny;->b(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 17
    .line 18
    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->release()V

    .line 19
    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 23
    .line 24
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getPlayerId()I
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getId()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public pause()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->pause()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public play()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->play()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public resume()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resume()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public suspend()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspend()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method
