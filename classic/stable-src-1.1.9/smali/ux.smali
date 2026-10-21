.class public final synthetic Lux;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lvx;


# direct methods
.method public synthetic constructor <init>(Lvx;Llw;I)V
    .locals 0

    .line 1
    iput p3, p0, Lux;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lux;->j:Lvx;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget v0, p0, Lux;->c:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iget-object p0, p0, Lux;->j:Lvx;

    .line 5
    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lvx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 10
    .line 11
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iget-object v0, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 16
    .line 17
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->q(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->s(Z)V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 25
    .line 26
    monitor-enter v0

    .line 27
    :try_start_0
    iget-object v2, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 28
    .line 29
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->m(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-nez v2, :cond_0

    .line 34
    .line 35
    monitor-exit v0

    .line 36
    goto :goto_0

    .line 37
    :catchall_0
    move-exception p0

    .line 38
    goto :goto_1

    .line 39
    :cond_0
    iget-object v2, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 40
    .line 41
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->p(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lxx;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    iput-boolean v1, v2, Lxx;->c:Z

    .line 46
    .line 47
    iget-object p0, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 48
    .line 49
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->checkInitDone()V

    .line 50
    .line 51
    .line 52
    monitor-exit v0

    .line 53
    :goto_0
    return-void

    .line 54
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    throw p0

    .line 56
    :pswitch_0
    iget-object p0, p0, Lvx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 57
    .line 58
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    iget-object v0, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 63
    .line 64
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->q(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->s(Z)V

    .line 69
    .line 70
    .line 71
    iget-object v0, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 72
    .line 73
    monitor-enter v0

    .line 74
    :try_start_1
    iget-object v2, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 75
    .line 76
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->m(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    if-nez v2, :cond_1

    .line 81
    .line 82
    monitor-exit v0

    .line 83
    goto :goto_2

    .line 84
    :catchall_1
    move-exception p0

    .line 85
    goto :goto_3

    .line 86
    :cond_1
    iget-object v2, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 87
    .line 88
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->p(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lxx;

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    iput-boolean v1, v2, Lxx;->d:Z

    .line 93
    .line 94
    iget-object p0, p0, Lwx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 95
    .line 96
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->checkInitDone()V

    .line 97
    .line 98
    .line 99
    monitor-exit v0

    .line 100
    :goto_2
    return-void

    .line 101
    :goto_3
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 102
    throw p0

    .line 103
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
