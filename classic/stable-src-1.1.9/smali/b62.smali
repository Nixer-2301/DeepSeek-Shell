.class public final synthetic Lb62;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lwp2;
.implements Ln13;


# instance fields
.field public c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb62;->c:Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public g()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object p0, p0, Lb62;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lwp2;

    .line 4
    .line 5
    invoke-interface {p0}, Lwp2;->g()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lk23;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    sget-object v0, Lkv1;->c:Lkv1;

    .line 15
    .line 16
    new-instance v1, Lo23;

    .line 17
    .line 18
    invoke-direct {v1, v0}, Lo23;-><init>(Ljava/util/concurrent/Callable;)V

    .line 19
    .line 20
    .line 21
    iget-object p0, p0, Lk23;->j:Ljava/util/concurrent/ScheduledExecutorService;

    .line 22
    .line 23
    const-wide/16 v2, 0x2710

    .line 24
    .line 25
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 26
    .line 27
    invoke-interface {p0, v1, v2, v3, v0}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    new-instance v0, Li23;

    .line 32
    .line 33
    invoke-direct {v0, v1, p0}, Li23;-><init>(Lx03;Ljava/util/concurrent/ScheduledFuture;)V

    .line 34
    .line 35
    .line 36
    return-object v0
.end method

.method public zza()Lg23;
    .locals 4

    .line 1
    iget-object p0, p0, Lb62;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lav0;

    .line 4
    .line 5
    new-instance v0, Lzh2;

    .line 6
    .line 7
    const/4 v1, 0x3

    .line 8
    invoke-direct {v0, p0, v1}, Lzh2;-><init>(Lav0;I)V

    .line 9
    .line 10
    .line 11
    sget v1, Lco2;->a:I

    .line 12
    .line 13
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    new-instance v2, Lh52;

    .line 18
    .line 19
    const/4 v3, 0x5

    .line 20
    invoke-direct {v2, v3, v1, v0}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    iget-object v0, p0, Lav0;->d:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v0, Ll23;

    .line 26
    .line 27
    iget-object p0, p0, Lav0;->b:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p0, Lg23;

    .line 30
    .line 31
    invoke-static {p0, v2, v0}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-static {p0}, Lnm2;->d(Lg23;)Lg23;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0
.end method
