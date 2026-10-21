.class public final Lrj0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lq80;


# instance fields
.field public final a:J

.field public final b:Lam;

.field public final c:I

.field public final d:Liu0;

.field public final e:Lqj0;

.field public volatile f:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lk9;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Liu0;

    .line 5
    .line 6
    iget-object v1, p1, Lk9;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v1, Lxl;

    .line 9
    .line 10
    invoke-direct {v0, v1}, Liu0;-><init>(Lxl;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lrj0;->d:Liu0;

    .line 14
    .line 15
    iget-object v0, p1, Lk9;->k:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v0, Lam;

    .line 18
    .line 19
    iput-object v0, p0, Lrj0;->b:Lam;

    .line 20
    .line 21
    const/4 v0, 0x4

    .line 22
    iput v0, p0, Lrj0;->c:I

    .line 23
    .line 24
    iget-object p1, p1, Lk9;->l:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Lqj0;

    .line 27
    .line 28
    iput-object p1, p0, Lrj0;->e:Lqj0;

    .line 29
    .line 30
    sget-object p1, Ln80;->c:Ljava/util/concurrent/atomic/AtomicLong;

    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    .line 33
    .line 34
    .line 35
    move-result-wide v0

    .line 36
    iput-wide v0, p0, Lrj0;->a:J

    .line 37
    .line 38
    return-void
.end method

.method public constructor <init>(Lxl;Lam;ILqj0;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Liu0;

    invoke-direct {v0, p1}, Liu0;-><init>(Lxl;)V

    iput-object v0, p0, Lrj0;->d:Liu0;

    .line 41
    iput-object p2, p0, Lrj0;->b:Lam;

    .line 42
    iput p3, p0, Lrj0;->c:I

    .line 43
    iput-object p4, p0, Lrj0;->e:Lqj0;

    .line 44
    sget-object p1, Ln80;->c:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide p1

    .line 45
    iput-wide p1, p0, Lrj0;->a:J

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lrj0;->d:Liu0;

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    iput-wide v1, v0, Liu0;->b:J

    .line 6
    .line 7
    new-instance v0, Lzl;

    .line 8
    .line 9
    iget-object v1, p0, Lrj0;->d:Liu0;

    .line 10
    .line 11
    iget-object v2, p0, Lrj0;->b:Lam;

    .line 12
    .line 13
    invoke-direct {v0, v1, v2}, Lzl;-><init>(Lxl;Lam;)V

    .line 14
    .line 15
    .line 16
    :try_start_0
    invoke-virtual {v0}, Lzl;->b()V

    .line 17
    .line 18
    .line 19
    iget-object v1, p0, Lrj0;->d:Liu0;

    .line 20
    .line 21
    iget-object v1, v1, Liu0;->a:Lxl;

    .line 22
    .line 23
    invoke-interface {v1}, Lxl;->getUri()Landroid/net/Uri;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    iget-object v2, p0, Lrj0;->e:Lqj0;

    .line 31
    .line 32
    invoke-interface {v2, v1, v0}, Lqj0;->d(Landroid/net/Uri;Lzl;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iput-object v1, p0, Lrj0;->f:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    .line 38
    sget-object p0, Lb11;->a:Ljava/lang/String;

    .line 39
    .line 40
    :try_start_1
    invoke-virtual {v0}, Lzl;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 41
    .line 42
    .line 43
    :catch_0
    return-void

    .line 44
    :catchall_0
    move-exception p0

    .line 45
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 46
    .line 47
    :try_start_2
    invoke-virtual {v0}, Lzl;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 48
    .line 49
    .line 50
    :catch_1
    throw p0
.end method

.method public final b()V
    .locals 0

    .line 1
    return-void
.end method
