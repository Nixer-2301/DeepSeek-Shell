.class public final Ljq;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:I

.field public final b:Lmd0;

.field public final c:Ljava/util/concurrent/CopyOnWriteArrayList;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 2
    .line 3
    iput p2, p0, Ljq;->a:I

    .line 4
    .line 5
    iput-object p3, p0, Ljq;->b:Lmd0;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public a(Lkj;)V
    .locals 4

    .line 1
    iget-object p0, p0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lqd0;

    .line 18
    .line 19
    iget-object v1, v0, Lqd0;->b:Lrd0;

    .line 20
    .line 21
    iget-object v0, v0, Lqd0;->a:Landroid/os/Handler;

    .line 22
    .line 23
    new-instance v2, Ll7;

    .line 24
    .line 25
    const/16 v3, 0x15

    .line 26
    .line 27
    invoke-direct {v2, v3, p1, v1}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    invoke-static {v0, v2}, Lb11;->M(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    return-void
.end method

.method public b(Ln80;ILjava/io/IOException;Z)V
    .locals 12

    .line 1
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 7
    .line 8
    .line 9
    move-result-wide v8

    .line 10
    new-instance v2, Lbd0;

    .line 11
    .line 12
    const/4 v4, -0x1

    .line 13
    const/4 v5, 0x0

    .line 14
    const/4 v6, 0x0

    .line 15
    const/4 v7, 0x0

    .line 16
    move-wide v10, v8

    .line 17
    move v3, p2

    .line 18
    invoke-direct/range {v2 .. v11}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 19
    .line 20
    .line 21
    new-instance v0, Lpd0;

    .line 22
    .line 23
    move-object v1, p0

    .line 24
    move-object v4, p3

    .line 25
    move/from16 v5, p4

    .line 26
    .line 27
    move-object v3, v2

    .line 28
    move-object v2, p1

    .line 29
    invoke-direct/range {v0 .. v5}, Lpd0;-><init>(Ljq;Ln80;Lbd0;Ljava/io/IOException;Z)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v0}, Ljq;->a(Lkj;)V

    .line 33
    .line 34
    .line 35
    return-void
.end method
