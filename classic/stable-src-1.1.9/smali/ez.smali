.class public final Lez;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Ljava/lang/String;

.field public final synthetic j:[Ljava/lang/String;

.field public final synthetic k:Landroid/os/Bundle;

.field public final synthetic l:I

.field public final synthetic m:Ljava/lang/String;

.field public final synthetic n:[I


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;[I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lez;->c:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lez;->j:[Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lez;->k:Landroid/os/Bundle;

    .line 9
    .line 10
    iput p4, p0, Lez;->l:I

    .line 11
    .line 12
    iput-object p5, p0, Lez;->m:Ljava/lang/String;

    .line 13
    .line 14
    iput-object p6, p0, Lez;->n:[I

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lez;->c:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;

    .line 10
    .line 11
    const-class v1, Lorg/mozilla/gecko/GeckoAppShell;

    .line 12
    .line 13
    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    :try_start_1
    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->c:Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 15
    .line 16
    :try_start_2
    monitor-exit v1

    .line 17
    const-class v1, Lorg/mozilla/gecko/GeckoAppShell;

    .line 18
    .line 19
    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_0

    .line 20
    :try_start_3
    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->b:Ljx;

    .line 21
    .line 22
    if-nez v2, :cond_0

    .line 23
    .line 24
    new-instance v2, Ljx;

    .line 25
    .line 26
    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Ljava/lang/Class;)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lorg/mozilla/gecko/GeckoAppShell;->b:Ljx;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception v0

    .line 33
    goto :goto_1

    .line 34
    :cond_0
    :goto_0
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_0

    .line 35
    goto :goto_2

    .line 36
    :goto_1
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 37
    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6 .. :try_end_6} :catch_0

    .line 38
    :catchall_1
    move-exception v0

    .line 39
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 40
    :try_start_8
    throw v0
    :try_end_8
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_8} :catch_0

    .line 41
    :catch_0
    const-string v0, "ServiceChildProcess"

    .line 42
    .line 43
    new-instance v1, Ljava/lang/StringBuilder;

    .line 44
    .line 45
    const-string v2, "Couldn\'t find crash handler service "

    .line 46
    .line 47
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    iget-object v2, p0, Lez;->c:Ljava/lang/String;

    .line 51
    .line 52
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    :cond_1
    :goto_2
    new-instance v0, Lnz;

    .line 63
    .line 64
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    iget-object v1, p0, Lez;->j:[Ljava/lang/String;

    .line 68
    .line 69
    iput-object v1, v0, Lnz;->a:[Ljava/lang/String;

    .line 70
    .line 71
    iget-object v1, p0, Lez;->k:Landroid/os/Bundle;

    .line 72
    .line 73
    iput-object v1, v0, Lnz;->b:Landroid/os/Bundle;

    .line 74
    .line 75
    iget v1, p0, Lez;->l:I

    .line 76
    .line 77
    or-int/lit8 v1, v1, 0x10

    .line 78
    .line 79
    iput v1, v0, Lnz;->c:I

    .line 80
    .line 81
    iget-object v1, p0, Lez;->m:Ljava/lang/String;

    .line 82
    .line 83
    iput-object v1, v0, Lnz;->e:Ljava/lang/String;

    .line 84
    .line 85
    iget-object p0, p0, Lez;->n:[I

    .line 86
    .line 87
    iput-object p0, v0, Lnz;->g:[I

    .line 88
    .line 89
    new-instance p0, Loz;

    .line 90
    .line 91
    invoke-direct {p0, v0}, Loz;-><init>(Lnz;)V

    .line 92
    .line 93
    .line 94
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->a(Loz;)Z

    .line 95
    .line 96
    .line 97
    move-result p0

    .line 98
    if-eqz p0, :cond_2

    .line 99
    .line 100
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->d()Z

    .line 101
    .line 102
    .line 103
    :cond_2
    return-void
.end method
