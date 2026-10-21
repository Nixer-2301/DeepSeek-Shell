.class public abstract Lzz;
.super Ltc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final y:Ljava/util/Set;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;ILgr;Le00;Lf00;I)V
    .locals 8

    .line 1
    sget-object p7, Lvr2;->g:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter p7

    .line 4
    :try_start_0
    sget-object v0, Lvr2;->h:Lvr2;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lvr2;

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-direct {v0, v1, v2}, Lvr2;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 19
    .line 20
    .line 21
    sput-object v0, Lvr2;->h:Lvr2;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    move-object p0, v0

    .line 26
    goto :goto_2

    .line 27
    :cond_0
    :goto_0
    monitor-exit p7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    sget-object v3, Lvr2;->h:Lvr2;

    .line 29
    .line 30
    sget-object p7, Lc00;->c:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-static {p5}, Lxa2;->f(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    invoke-static {p6}, Lxa2;->f(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    new-instance v5, Lor1;

    .line 39
    .line 40
    const/16 p7, 0x16

    .line 41
    .line 42
    invoke-direct {v5, p5, p7}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 43
    .line 44
    .line 45
    new-instance v6, Lup0;

    .line 46
    .line 47
    const/16 p5, 0x1a

    .line 48
    .line 49
    invoke-direct {v6, p6, p5}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 50
    .line 51
    .line 52
    iget-object p5, p4, Lgr;->m:Ljava/lang/Object;

    .line 53
    .line 54
    move-object v7, p5

    .line 55
    check-cast v7, Ljava/lang/String;

    .line 56
    .line 57
    move-object v0, p0

    .line 58
    move-object v1, p1

    .line 59
    move-object v2, p2

    .line 60
    move v4, p3

    .line 61
    invoke-direct/range {v0 .. v7}, Ltc;-><init>(Landroid/content/Context;Landroid/os/Looper;Lvr2;ILor1;Lup0;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    iget-object p0, p4, Lgr;->j:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast p0, Ljava/util/Set;

    .line 67
    .line 68
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 73
    .line 74
    .line 75
    move-result p2

    .line 76
    if-eqz p2, :cond_2

    .line 77
    .line 78
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p2

    .line 82
    check-cast p2, Lcom/google/android/gms/common/api/Scope;

    .line 83
    .line 84
    invoke-interface {p0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result p2

    .line 88
    if-eqz p2, :cond_1

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_1
    const-string p0, "Expanding scopes is not permitted, use implied scopes instead"

    .line 92
    .line 93
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    const/4 p0, 0x0

    .line 97
    throw p0

    .line 98
    :cond_2
    iput-object p0, v0, Lzz;->y:Ljava/util/Set;

    .line 99
    .line 100
    return-void

    .line 101
    :goto_2
    :try_start_1
    monitor-exit p7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 102
    throw p0
.end method
