.class public final Ly82;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lua;

.field public final synthetic j:Lk23;

.field public final synthetic k:J


# direct methods
.method public constructor <init>(Lf92;Lua;Lk23;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Ly82;->c:Lua;

    .line 5
    .line 6
    iput-object p3, p0, Ly82;->j:Lk23;

    .line 7
    .line 8
    iput-wide p4, p0, Ly82;->k:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Ly82;->c:Lua;

    .line 2
    .line 3
    invoke-virtual {v0}, Lua;->run()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ly82;->j:Lk23;

    .line 7
    .line 8
    iget-object v0, v0, Lk23;->j:Ljava/util/concurrent/ScheduledExecutorService;

    .line 9
    .line 10
    new-instance v1, Lo23;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-static {p0, v2}, Ljava/util/concurrent/Executors;->callable(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Callable;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-direct {v1, v2}, Lo23;-><init>(Ljava/util/concurrent/Callable;)V

    .line 18
    .line 19
    .line 20
    iget-wide v2, p0, Ly82;->k:J

    .line 21
    .line 22
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    .line 23
    .line 24
    invoke-interface {v0, v1, v2, v3, p0}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    new-instance v0, Li23;

    .line 29
    .line 30
    invoke-direct {v0, v1, p0}, Li23;-><init>(Lx03;Ljava/util/concurrent/ScheduledFuture;)V

    .line 31
    .line 32
    .line 33
    new-instance p0, Lua;

    .line 34
    .line 35
    const/16 v1, 0x16

    .line 36
    .line 37
    invoke-direct {p0, v0, v1}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 38
    .line 39
    .line 40
    sget-object v1, Lr13;->c:Lr13;

    .line 41
    .line 42
    invoke-virtual {v0, p0, v1}, Li23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 43
    .line 44
    .line 45
    return-void
.end method
