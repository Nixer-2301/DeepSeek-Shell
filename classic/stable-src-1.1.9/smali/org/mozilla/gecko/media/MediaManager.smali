.class public final Lorg/mozilla/gecko/media/MediaManager;
.super Landroid/app/Service;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static k:Z


# instance fields
.field public c:I

.field public final j:Lcd0;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 6
    .line 7
    new-instance v0, Lcd0;

    .line 8
    .line 9
    invoke-direct {v0, p0}, Lcd0;-><init>(Lorg/mozilla/gecko/media/MediaManager;)V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lorg/mozilla/gecko/media/MediaManager;->j:Lcd0;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaManager;->j:Lcd0;

    .line 2
    .line 3
    return-object p0
.end method

.method public final declared-synchronized onCreate()V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget-boolean v0, Lorg/mozilla/gecko/media/MediaManager;->k:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    const-string v0, "mozglue"

    .line 7
    .line 8
    invoke-static {v0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->a(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->suppressCrashDialog()V

    .line 12
    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    sput-boolean v0, Lorg/mozilla/gecko/media/MediaManager;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception v0

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    :goto_0
    monitor-exit p0

    .line 21
    return-void

    .line 22
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    throw v0
.end method

.method public final onUnbind(Landroid/content/Intent;)Z
    .locals 1

    .line 1
    const-string p1, "Media service has been unbound. Stopping."

    .line 2
    .line 3
    const-string v0, "GeckoMediaManager"

    .line 4
    .line 5
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    .line 9
    .line 10
    .line 11
    iget p0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const-string p0, "unbound while client still active."

    .line 16
    .line 17
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    .line 25
    .line 26
    .line 27
    :cond_0
    const/4 p0, 0x0

    .line 28
    return p0
.end method
