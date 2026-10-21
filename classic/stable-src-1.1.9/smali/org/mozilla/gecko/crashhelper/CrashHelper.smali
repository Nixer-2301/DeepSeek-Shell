.class public final Lorg/mozilla/gecko/crashhelper/CrashHelper;
.super Landroid/app/Service;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static j:Z = false

.field public static k:Z = false


# instance fields
.field public final c:Lbk;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lbk;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    .line 7
    .line 8
    .line 9
    const-string v1, "org.mozilla.gecko.crashhelper.ICrashHelper"

    .line 10
    .line 11
    invoke-virtual {v0, v0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->c:Lbk;

    .line 15
    .line 16
    return-void
.end method

.method public static native crash_generator(Ljava/lang/String;IILjava/lang/String;I)V
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->c:Lbk;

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
    sget-boolean v0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->j:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    const-string v0, "crashhelper"

    .line 7
    .line 8
    invoke-static {v0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->a(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    sput-boolean v0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception v0

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    :goto_0
    monitor-exit p0

    .line 18
    return-void

    .line 19
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    throw v0
.end method
