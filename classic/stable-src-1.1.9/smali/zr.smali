.class public final Lzr;
.super Lq02;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:Lpg0;


# direct methods
.method public constructor <init>(Lpg0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lzr;->a:Lpg0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lzr;->a:Lpg0;

    .line 2
    .line 3
    iget-object p0, p0, Lpg0;->a:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lds;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lds;->d(Ljava/lang/Throwable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final b(Lk9;)V
    .locals 3

    .line 1
    iget-object p0, p0, Lzr;->a:Lpg0;

    .line 2
    .line 3
    iput-object p1, p0, Lpg0;->c:Ljava/lang/Object;

    .line 4
    .line 5
    new-instance p1, Lm5;

    .line 6
    .line 7
    iget-object v0, p0, Lpg0;->c:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Lk9;

    .line 10
    .line 11
    new-instance v1, Ltm2;

    .line 12
    .line 13
    const/4 v2, 0x6

    .line 14
    invoke-direct {v1, v2}, Ltm2;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iget-object v2, p0, Lpg0;->a:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v2, Lds;

    .line 20
    .line 21
    iget-object v2, v2, Lds;->h:Lkn;

    .line 22
    .line 23
    invoke-direct {p1, v0, v1, v2}, Lm5;-><init>(Lk9;Ltm2;Lkn;)V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Lpg0;->b:Ljava/lang/Object;

    .line 27
    .line 28
    iget-object p0, p0, Lpg0;->a:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p0, Lds;

    .line 31
    .line 32
    new-instance p1, Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 35
    .line 36
    .line 37
    iget-object v0, p0, Lds;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 44
    .line 45
    .line 46
    const/4 v0, 0x1

    .line 47
    :try_start_0
    iput v0, p0, Lds;->c:I

    .line 48
    .line 49
    iget-object v0, p0, Lds;->b:Le7;

    .line 50
    .line 51
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 52
    .line 53
    .line 54
    iget-object v0, p0, Lds;->b:Le7;

    .line 55
    .line 56
    invoke-virtual {v0}, Le7;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    .line 58
    .line 59
    iget-object v0, p0, Lds;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 66
    .line 67
    .line 68
    iget-object v0, p0, Lds;->d:Landroid/os/Handler;

    .line 69
    .line 70
    new-instance v1, Lbs;

    .line 71
    .line 72
    iget p0, p0, Lds;->c:I

    .line 73
    .line 74
    const/4 v2, 0x0

    .line 75
    invoke-direct {v1, p1, p0, v2}, Lbs;-><init>(Ljava/util/List;ILjava/lang/Throwable;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :catchall_0
    move-exception p1

    .line 83
    iget-object p0, p0, Lds;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 90
    .line 91
    .line 92
    throw p1
.end method
