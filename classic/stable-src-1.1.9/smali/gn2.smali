.class public final Lgn2;
.super Ltf0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Llx0;


# instance fields
.field public final n:Lmg;


# direct methods
.method public constructor <init>(Lmx0;Ljava/util/concurrent/Executor;Ldy2;Lmg;)V
    .locals 6

    .line 1
    invoke-direct {p0, p1, p2}, Ltf0;-><init>(Lmx0;Ljava/util/concurrent/Executor;)V

    .line 2
    .line 3
    .line 4
    iput-object p4, p0, Lgn2;->n:Lmg;

    .line 5
    .line 6
    new-instance p0, Lh5;

    .line 7
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p4}, Lmg;->a()Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-eqz p1, :cond_0

    .line 16
    .line 17
    sget-object p1, Lsp2;->k:Lsp2;

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    sget-object p1, Lsp2;->j:Lsp2;

    .line 21
    .line 22
    :goto_0
    iput-object p1, p0, Lh5;->k:Ljava/lang/Object;

    .line 23
    .line 24
    new-instance p1, Liw1;

    .line 25
    .line 26
    const/16 p2, 0x9

    .line 27
    .line 28
    invoke-direct {p1, p2}, Liw1;-><init>(I)V

    .line 29
    .line 30
    .line 31
    new-instance p2, Lrp2;

    .line 32
    .line 33
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    sget-object p4, Lev2;->j:Lev2;

    .line 37
    .line 38
    iput-object p4, p2, Lrp2;->a:Ljava/lang/Object;

    .line 39
    .line 40
    new-instance p4, Lhv2;

    .line 41
    .line 42
    invoke-direct {p4, p2}, Lhv2;-><init>(Lrp2;)V

    .line 43
    .line 44
    .line 45
    iput-object p4, p1, Liw1;->l:Ljava/lang/Object;

    .line 46
    .line 47
    new-instance p2, Lyu2;

    .line 48
    .line 49
    invoke-direct {p2, p1}, Lyu2;-><init>(Liw1;)V

    .line 50
    .line 51
    .line 52
    iput-object p2, p0, Lh5;->l:Ljava/lang/Object;

    .line 53
    .line 54
    new-instance v3, La0;

    .line 55
    .line 56
    const/4 p1, 0x1

    .line 57
    invoke-direct {v3, p0, p1}, La0;-><init>(Lh5;I)V

    .line 58
    .line 59
    .line 60
    sget-object v4, Lup2;->p:Lup2;

    .line 61
    .line 62
    invoke-virtual {p3}, Ldy2;->c()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    new-instance v0, Lqf;

    .line 67
    .line 68
    const/4 v1, 0x5

    .line 69
    move-object v2, p3

    .line 70
    invoke-direct/range {v0 .. v5}, Lqf;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    sget-object p0, Lm92;->c:Lm92;

    .line 74
    .line 75
    invoke-virtual {p0, v0}, Lm92;->execute(Ljava/lang/Runnable;)V

    .line 76
    .line 77
    .line 78
    return-void
.end method


# virtual methods
.method public final b()[Lhv;
    .locals 0

    .line 1
    iget-object p0, p0, Lgn2;->n:Lmg;

    .line 2
    .line 3
    invoke-virtual {p0}, Lmg;->a()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    sget-object p0, Lsi0;->a:[Lhv;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    sget-object p0, Lsi0;->b:Lhv;

    .line 13
    .line 14
    filled-new-array {p0}, [Lhv;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
.end method

.method public final d(Lk50;)Lwz2;
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Ltf0;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 3
    .line 4
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    new-instance p1, Lpf0;

    .line 11
    .line 12
    const-string v0, "This detector is already closed!"

    .line 13
    .line 14
    const/16 v1, 0xe

    .line 15
    .line 16
    invoke-direct {p1, v0, v1}, Lpf0;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    new-instance v0, Lwz2;

    .line 20
    .line 21
    invoke-direct {v0}, Lwz2;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p1}, Lwz2;->j(Ljava/lang/Exception;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    .line 26
    .line 27
    monitor-exit p0

    .line 28
    return-object v0

    .line 29
    :catchall_0
    move-exception p1

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    :try_start_1
    iget v0, p1, Lk50;->b:I

    .line 32
    .line 33
    const/16 v1, 0x20

    .line 34
    .line 35
    if-lt v0, v1, :cond_1

    .line 36
    .line 37
    iget v0, p1, Lk50;->c:I

    .line 38
    .line 39
    if-lt v0, v1, :cond_1

    .line 40
    .line 41
    iget-object v0, p0, Ltf0;->j:Lmx0;

    .line 42
    .line 43
    iget-object v1, p0, Ltf0;->l:Ljava/util/concurrent/Executor;

    .line 44
    .line 45
    new-instance v2, Leq1;

    .line 46
    .line 47
    const/4 v3, 0x0

    .line 48
    invoke-direct {v2, v3, p0, p1}, Leq1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    iget-object p1, p0, Ltf0;->k:Ly31;

    .line 52
    .line 53
    iget-object p1, p1, Ly31;->j:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast p1, Ly71;

    .line 56
    .line 57
    invoke-virtual {v0, v1, v2, p1}, Lmx0;->a(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Callable;Ly71;)Lwz2;

    .line 58
    .line 59
    .line 60
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    monitor-exit p0

    .line 62
    return-object p1

    .line 63
    :cond_1
    :try_start_2
    new-instance p1, Lpf0;

    .line 64
    .line 65
    const-string v0, "InputImage width and height should be at least 32!"

    .line 66
    .line 67
    const/4 v1, 0x3

    .line 68
    invoke-direct {p1, v0, v1}, Lpf0;-><init>(Ljava/lang/String;I)V

    .line 69
    .line 70
    .line 71
    new-instance v0, Lwz2;

    .line 72
    .line 73
    invoke-direct {v0}, Lwz2;-><init>()V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v0, p1}, Lwz2;->j(Ljava/lang/Exception;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 77
    .line 78
    .line 79
    monitor-exit p0

    .line 80
    return-object v0

    .line 81
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 82
    throw p1
.end method
