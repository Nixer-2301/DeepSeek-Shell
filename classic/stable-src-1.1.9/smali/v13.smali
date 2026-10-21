.class public final Lv13;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 5
    .line 6
    sget-object v1, Lc23;->j:Lc23;

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lv13;->a:Ljava/lang/Object;

    .line 12
    .line 13
    new-instance v0, Liw1;

    .line 14
    .line 15
    const/16 v1, 0xa

    .line 16
    .line 17
    invoke-direct {v0, v1}, Liw1;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Lv13;->b:Ljava/lang/Object;

    .line 21
    .line 22
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance p1, Lmq0;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lmq0;-><init>(Z)V

    iput-object p1, p0, Lv13;->a:Ljava/lang/Object;

    .line 25
    new-instance p1, Lmq0;

    invoke-direct {p1, p2}, Lmq0;-><init>(Z)V

    iput-object p1, p0, Lv13;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ln13;Ljava/util/concurrent/Executor;)Lg23;
    .locals 7

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v5, Lu13;

    .line 5
    .line 6
    sget-object v0, Ls13;->c:Ls13;

    .line 7
    .line 8
    invoke-direct {v5, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iput-object p2, v5, Lu13;->j:Ljava/util/concurrent/Executor;

    .line 12
    .line 13
    iput-object p0, v5, Lu13;->c:Lv13;

    .line 14
    .line 15
    new-instance p2, Lqz0;

    .line 16
    .line 17
    invoke-direct {p2, p0, v5, p1}, Lqz0;-><init>(Lv13;Lu13;Ln13;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lv13;->a:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 23
    .line 24
    new-instance v2, Lm23;

    .line 25
    .line 26
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    move-object v3, p0

    .line 34
    check-cast v3, Lg23;

    .line 35
    .line 36
    new-instance v1, Lo23;

    .line 37
    .line 38
    invoke-direct {v1, p2}, Lo23;-><init>(Ln13;)V

    .line 39
    .line 40
    .line 41
    invoke-interface {v3, v1, v5}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 42
    .line 43
    .line 44
    invoke-static {v1}, Lnm2;->d(Lg23;)Lg23;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    new-instance v0, Lkt;

    .line 49
    .line 50
    const/4 v6, 0x2

    .line 51
    invoke-direct/range {v0 .. v6}, Lkt;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 52
    .line 53
    .line 54
    sget-object p0, Lr13;->c:Lr13;

    .line 55
    .line 56
    invoke-interface {v4, v0, p0}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1, v0, p0}, Lx03;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 60
    .line 61
    .line 62
    return-object v4
.end method
