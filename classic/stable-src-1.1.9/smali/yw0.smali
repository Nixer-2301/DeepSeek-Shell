.class public final Lyw0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lwz2;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lwz2;

    invoke-direct {v0}, Lwz2;-><init>()V

    iput-object v0, p0, Lyw0;->a:Lwz2;

    return-void
.end method

.method public constructor <init>(Ly71;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lwz2;

    .line 5
    .line 6
    invoke-direct {v0}, Lwz2;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lyw0;->a:Lwz2;

    .line 10
    .line 11
    new-instance v0, Lcv2;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lcv2;-><init>(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    new-instance p0, Lup0;

    .line 20
    .line 21
    invoke-direct {p0, p1, v0}, Lup0;-><init>(Ly71;Lcv2;)V

    .line 22
    .line 23
    .line 24
    iget-object p1, p1, Ly71;->j:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Lwz2;

    .line 27
    .line 28
    sget-object v0, Lzw0;->a:Lx00;

    .line 29
    .line 30
    invoke-virtual {p1, v0, p0}, Lwz2;->c(Ljava/util/concurrent/Executor;Lmi0;)V

    .line 31
    .line 32
    .line 33
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lyw0;->a:Lwz2;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lyw0;->a:Lwz2;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lwz2;->h(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final c(Ljava/lang/Exception;)Z
    .locals 2

    .line 1
    iget-object p0, p0, Lyw0;->a:Lwz2;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const-string v0, "Exception must not be null"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lwz2;->a:Ljava/lang/Object;

    .line 12
    .line 13
    monitor-enter v0

    .line 14
    :try_start_0
    iget-boolean v1, p0, Lwz2;->c:Z

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    monitor-exit v0

    .line 19
    const/4 p0, 0x0

    .line 20
    return p0

    .line 21
    :catchall_0
    move-exception p0

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    const/4 v1, 0x1

    .line 24
    iput-boolean v1, p0, Lwz2;->c:Z

    .line 25
    .line 26
    iput-object p1, p0, Lwz2;->f:Ljava/lang/Exception;

    .line 27
    .line 28
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    iget-object p1, p0, Lwz2;->b:Ln7;

    .line 30
    .line 31
    invoke-virtual {p1, p0}, Ln7;->d(Lwz2;)V

    .line 32
    .line 33
    .line 34
    return v1

    .line 35
    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    throw p0
.end method
