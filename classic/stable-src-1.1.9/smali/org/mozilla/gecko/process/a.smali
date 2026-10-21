.class public final synthetic Lorg/mozilla/gecko/process/a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/gecko/process/a;->c:I

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/gecko/process/a;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lorg/mozilla/gecko/process/a;->k:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget v0, p0, Lorg/mozilla/gecko/process/a;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/gecko/process/a;->k:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/gecko/process/a;->j:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 11
    .line 12
    check-cast v1, [Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 13
    .line 14
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->m:Ljava/util/ArrayDeque;

    .line 15
    .line 16
    array-length v2, v1

    .line 17
    const/4 v3, 0x0

    .line 18
    :goto_0
    if-ge v3, v2, :cond_1

    .line 19
    .line 20
    aget-object v4, v1, v3

    .line 21
    .line 22
    iget-object v5, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 23
    .line 24
    invoke-virtual {v5, v4}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/c;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-virtual {v0, v4}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    .line 32
    .line 33
    .line 34
    move-result v5

    .line 35
    const/4 v6, 0x1

    .line 36
    if-ne v5, v6, :cond_0

    .line 37
    .line 38
    invoke-virtual {v4}, Lorg/mozilla/gecko/process/c;->g()Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    new-instance v5, Lx2;

    .line 43
    .line 44
    const/16 v6, 0x11

    .line 45
    .line 46
    invoke-direct {v5, p0, v6}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 50
    .line 51
    .line 52
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    return-void

    .line 56
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 57
    .line 58
    check-cast v1, Landroid/os/IBinder;

    .line 59
    .line 60
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 61
    .line 62
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    .line 63
    .line 64
    sget-object v2, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 65
    .line 66
    const/4 v3, 0x0

    .line 67
    invoke-direct {v0, v2, v3}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    sget-object v2, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 71
    .line 72
    iget-object v2, v2, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 73
    .line 74
    invoke-virtual {v2, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/c;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    check-cast v0, Lsy;

    .line 79
    .line 80
    if-eqz v0, :cond_3

    .line 81
    .line 82
    iget-object v2, v0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 83
    .line 84
    if-eqz v2, :cond_2

    .line 85
    .line 86
    :try_start_0
    iget v0, v0, Lsy;->o:I

    .line 87
    .line 88
    invoke-interface {v2, v0, v1}, Lw20;->I(ILandroid/os/IBinder;)Lw30;

    .line 89
    .line 90
    .line 91
    move-result-object v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    :catch_0
    :cond_2
    invoke-virtual {p0, v3}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_3
    invoke-virtual {p0, v3}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    :goto_1
    return-void

    .line 100
    nop

    .line 101
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
