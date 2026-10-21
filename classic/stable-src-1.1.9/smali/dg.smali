.class public final Ldg;
.super Lhm;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lhv0;


# instance fields
.field public m:Lhv0;

.field public n:J

.field public final synthetic o:I

.field public p:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 10
    const/4 v0, 0x0

    iput v0, p0, Ldg;->o:I

    invoke-direct {p0}, Lwd;-><init>()V

    return-void
.end method

.method public constructor <init>(Lap;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Ldg;->o:I

    .line 3
    .line 4
    invoke-direct {p0}, Lwd;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Ldg;->p:Ljava/lang/Object;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final a(J)I
    .locals 3

    .line 1
    iget-object v0, p0, Ldg;->m:Lhv0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-wide v1, p0, Ldg;->n:J

    .line 7
    .line 8
    sub-long/2addr p1, v1

    .line 9
    invoke-interface {v0, p1, p2}, Lhv0;->a(J)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public final d()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lwd;->j:I

    .line 3
    .line 4
    const-wide/16 v1, 0x0

    .line 5
    .line 6
    iput-wide v1, p0, Lhm;->k:J

    .line 7
    .line 8
    iput-boolean v0, p0, Lhm;->l:Z

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Ldg;->m:Lhv0;

    .line 12
    .line 13
    return-void
.end method

.method public final e(I)J
    .locals 2

    .line 1
    iget-object v0, p0, Ldg;->m:Lhv0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-interface {v0, p1}, Lhv0;->e(I)J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    iget-wide p0, p0, Ldg;->n:J

    .line 11
    .line 12
    add-long/2addr v0, p0

    .line 13
    return-wide v0
.end method

.method public final f()V
    .locals 1

    .line 1
    iget v0, p0, Ldg;->o:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ldg;->p:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lap;

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Lws0;->n(Lhm;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    iget-object v0, p0, Ldg;->p:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Laa;

    .line 17
    .line 18
    iget-object v0, v0, Laa;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Leg;

    .line 21
    .line 22
    invoke-virtual {p0}, Ldg;->d()V

    .line 23
    .line 24
    .line 25
    iget-object v0, v0, Leg;->b:Ljava/util/ArrayDeque;

    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final h(J)Ljava/util/List;
    .locals 3

    .line 1
    iget-object v0, p0, Ldg;->m:Lhv0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-wide v1, p0, Ldg;->n:J

    .line 7
    .line 8
    sub-long/2addr p1, v1

    .line 9
    invoke-interface {v0, p1, p2}, Lhv0;->h(J)Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public final n()I
    .locals 0

    .line 1
    iget-object p0, p0, Ldg;->m:Lhv0;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Lhv0;->n()I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0
.end method
