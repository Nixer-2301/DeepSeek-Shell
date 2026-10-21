.class public final synthetic Lv01;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final c:Lgr;

.field public final j:Lkb;

.field public final k:I

.field public final l:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lgr;Lkb;ILjava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lv01;->c:Lgr;

    .line 5
    .line 6
    iput-object p2, p0, Lv01;->j:Lkb;

    .line 7
    .line 8
    iput p3, p0, Lv01;->k:I

    .line 9
    .line 10
    iput-object p4, p0, Lv01;->l:Ljava/lang/Runnable;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget-object v0, p0, Lv01;->c:Lgr;

    .line 2
    .line 3
    iget-object v1, v0, Lgr;->n:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lfq0;

    .line 6
    .line 7
    iget-object v2, p0, Lv01;->j:Lkb;

    .line 8
    .line 9
    iget v3, p0, Lv01;->k:I

    .line 10
    .line 11
    iget-object p0, p0, Lv01;->l:Ljava/lang/Runnable;

    .line 12
    .line 13
    :try_start_0
    iget-object v4, v0, Lgr;->k:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v4, Lfq0;

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    new-instance v5, Lor1;

    .line 21
    .line 22
    const/16 v6, 0x14

    .line 23
    .line 24
    invoke-direct {v5, v4, v6}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1, v5}, Lfq0;->g(Llw0;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    iget-object v4, v0, Lgr;->c:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v4, Landroid/content/Context;

    .line 33
    .line 34
    const-string v5, "connectivity"

    .line 35
    .line 36
    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    check-cast v4, Landroid/net/ConnectivityManager;

    .line 41
    .line 42
    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    if-eqz v4, :cond_0

    .line 47
    .line 48
    invoke-virtual {v4}, Landroid/net/NetworkInfo;->isConnected()Z

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    if-eqz v4, :cond_0

    .line 53
    .line 54
    invoke-virtual {v0, v2, v3}, Lgr;->e(Lkb;I)V

    .line 55
    .line 56
    .line 57
    goto :goto_0

    .line 58
    :catchall_0
    move-exception v0

    .line 59
    goto :goto_1

    .line 60
    :cond_0
    new-instance v4, La0;

    .line 61
    .line 62
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 63
    .line 64
    .line 65
    iput-object v0, v4, La0;->j:Ljava/lang/Object;

    .line 66
    .line 67
    iput-object v2, v4, La0;->k:Ljava/lang/Object;

    .line 68
    .line 69
    iput v3, v4, La0;->c:I

    .line 70
    .line 71
    invoke-virtual {v1, v4}, Lfq0;->g(Llw0;)Ljava/lang/Object;
    :try_end_0
    .catch Lkw0; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    .line 73
    .line 74
    :goto_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :catch_0
    :try_start_1
    iget-object v0, v0, Lgr;->l:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v0, Lv6;

    .line 81
    .line 82
    add-int/lit8 v3, v3, 0x1

    .line 83
    .line 84
    const/4 v1, 0x0

    .line 85
    invoke-virtual {v0, v2, v3, v1}, Lv6;->G(Lkb;IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    .line 87
    .line 88
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :goto_1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 93
    .line 94
    .line 95
    throw v0
.end method
