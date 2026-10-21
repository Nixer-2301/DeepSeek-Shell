.class public abstract Ltf0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;
.implements Lj70;


# static fields
.field public static final m:Ley;


# instance fields
.field public final c:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final j:Lmx0;

.field public final k:Ly31;

.field public final l:Ljava/util/concurrent/Executor;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ley;

    .line 2
    .line 3
    const-string v1, "MobileVisionBase"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ley;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Ltf0;->m:Ley;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Lmx0;Ljava/util/concurrent/Executor;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Ltf0;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 11
    .line 12
    iput-object p1, p0, Ltf0;->j:Lmx0;

    .line 13
    .line 14
    new-instance v0, Ly31;

    .line 15
    .line 16
    const/4 v2, 0x7

    .line 17
    invoke-direct {v0, v2, v1}, Ly31;-><init>(IB)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Ltf0;->k:Ly31;

    .line 21
    .line 22
    iput-object p2, p0, Ltf0;->l:Ljava/util/concurrent/Executor;

    .line 23
    .line 24
    iget-object p0, p1, Lmx0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 27
    .line 28
    .line 29
    sget-object p0, Lkv1;->b:Lkv1;

    .line 30
    .line 31
    iget-object v0, v0, Ly31;->j:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v0, Ly71;

    .line 34
    .line 35
    invoke-virtual {p1, p2, p0, v0}, Lmx0;->a(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Callable;Ly71;)Lwz2;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    sget-object p1, Ltm2;->l:Ltm2;

    .line 40
    .line 41
    invoke-virtual {p0, p1}, Lwz2;->a(Lji0;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 6
    .annotation runtime Lki0;
        value = .enum Le70;->ON_DESTROY:Le70;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Ltf0;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-object v0, p0, Ltf0;->k:Ly31;

    .line 12
    .line 13
    invoke-virtual {v0}, Ly31;->f()V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Ltf0;->j:Lmx0;

    .line 17
    .line 18
    iget-object v1, p0, Ltf0;->l:Ljava/util/concurrent/Executor;

    .line 19
    .line 20
    iget-object v2, v0, Lmx0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 21
    .line 22
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-lez v2, :cond_0

    .line 27
    .line 28
    new-instance v2, Lyw0;

    .line 29
    .line 30
    invoke-direct {v2}, Lyw0;-><init>()V

    .line 31
    .line 32
    .line 33
    new-instance v3, Ll2;

    .line 34
    .line 35
    const/16 v4, 0x14

    .line 36
    .line 37
    const/4 v5, 0x0

    .line 38
    invoke-direct {v3, v0, v2, v4, v5}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 39
    .line 40
    .line 41
    iget-object v0, v0, Lmx0;->a:Lb8;

    .line 42
    .line 43
    invoke-virtual {v0, v3, v1}, Lb8;->f(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    .line 45
    .line 46
    monitor-exit p0

    .line 47
    return-void

    .line 48
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 49
    .line 50
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 51
    .line 52
    .line 53
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    :catchall_0
    move-exception v0

    .line 55
    goto :goto_0

    .line 56
    :cond_1
    monitor-exit p0

    .line 57
    return-void

    .line 58
    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 59
    throw v0
.end method
