.class public final Lqi;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lrd0;
.implements Lkq;


# instance fields
.field public a:Ljq;

.field public b:Ljq;

.field public final synthetic c:Lub0;


# direct methods
.method public constructor <init>(Lub0;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lqi;->c:Lub0;

    .line 5
    .line 6
    iget-object v0, p1, Lvc;->c:Ljq;

    .line 7
    .line 8
    new-instance v1, Ljq;

    .line 9
    .line 10
    iget-object v0, v0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    const/4 v3, 0x0

    .line 14
    invoke-direct {v1, v0, v2, v3}, Ljq;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V

    .line 15
    .line 16
    .line 17
    iput-object v1, p0, Lqi;->a:Ljq;

    .line 18
    .line 19
    iget-object p1, p1, Lvc;->d:Ljq;

    .line 20
    .line 21
    new-instance v0, Ljq;

    .line 22
    .line 23
    iget-object p1, p1, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 24
    .line 25
    invoke-direct {v0, p1, v2, v3}, Ljq;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lqi;->b:Ljq;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public final a(ILmd0;Lbd0;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lqi;->g(ILmd0;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lqi;->a:Ljq;

    .line 5
    .line 6
    invoke-virtual {p0, p3}, Lqi;->h(Lbd0;)Lbd0;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    new-instance p2, Lqm;

    .line 14
    .line 15
    const/4 p3, 0x6

    .line 16
    invoke-direct {p2, p3, p1, p0}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, p2}, Ljq;->a(Lkj;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final b(ILmd0;Lbd0;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lqi;->g(ILmd0;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lqi;->a:Ljq;

    .line 5
    .line 6
    invoke-virtual {p0, p3}, Lqi;->h(Lbd0;)Lbd0;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    iget-object p2, p1, Ljq;->b:Lmd0;

    .line 11
    .line 12
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    new-instance p3, Ljo;

    .line 16
    .line 17
    invoke-direct {p3, p1, p2, p0}, Ljo;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, p3}, Ljq;->a(Lkj;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final c(ILmd0;Ln80;Lbd0;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lqi;->g(ILmd0;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lqi;->a:Ljq;

    .line 5
    .line 6
    invoke-virtual {p0, p4}, Lqi;->h(Lbd0;)Lbd0;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    new-instance p2, Lod0;

    .line 14
    .line 15
    const/4 p4, 0x1

    .line 16
    invoke-direct {p2, p1, p3, p0, p4}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, p2}, Ljq;->a(Lkj;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final d(ILmd0;Ln80;Lbd0;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lqi;->g(ILmd0;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lqi;->a:Ljq;

    .line 5
    .line 6
    invoke-virtual {p0, p4}, Lqi;->h(Lbd0;)Lbd0;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    new-instance p2, Lod0;

    .line 14
    .line 15
    const/4 p4, 0x0

    .line 16
    invoke-direct {p2, p1, p3, p0, p4}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, p2}, Ljq;->a(Lkj;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final e(ILmd0;Ln80;Lbd0;Ljava/io/IOException;Z)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lqi;->g(ILmd0;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lqi;->a:Ljq;

    .line 5
    .line 6
    invoke-virtual {p0, p4}, Lqi;->h(Lbd0;)Lbd0;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    move-object p2, p3

    .line 14
    move-object p3, p0

    .line 15
    new-instance p0, Lpd0;

    .line 16
    .line 17
    move-object p4, p5

    .line 18
    move p5, p6

    .line 19
    invoke-direct/range {p0 .. p5}, Lpd0;-><init>(Ljq;Ln80;Lbd0;Ljava/io/IOException;Z)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, p0}, Ljq;->a(Lkj;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final f(ILmd0;Ln80;Lbd0;I)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lqi;->g(ILmd0;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lqi;->a:Ljq;

    .line 5
    .line 6
    invoke-virtual {p0, p4}, Lqi;->h(Lbd0;)Lbd0;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    new-instance p2, Lnd0;

    .line 14
    .line 15
    invoke-direct {p2, p1, p3, p0, p5}, Lnd0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, p2}, Ljq;->a(Lkj;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final g(ILmd0;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lqi;->c:Lub0;

    .line 2
    .line 3
    if-eqz p2, :cond_1

    .line 4
    .line 5
    iget-object v1, p2, Lmd0;->a:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v2, v0, Lub0;->o:Lsb0;

    .line 8
    .line 9
    iget-object v2, v2, Lsb0;->d:Ljava/lang/Object;

    .line 10
    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    sget-object v1, Lsb0;->e:Ljava/lang/Object;

    .line 20
    .line 21
    :cond_0
    invoke-virtual {p2, v1}, Lmd0;->a(Ljava/lang/Object;)Lmd0;

    .line 22
    .line 23
    .line 24
    move-result-object p2

    .line 25
    goto :goto_0

    .line 26
    :cond_1
    const/4 p2, 0x0

    .line 27
    :goto_0
    iget-object v1, p0, Lqi;->a:Ljq;

    .line 28
    .line 29
    iget v2, v1, Ljq;->a:I

    .line 30
    .line 31
    if-ne v2, p1, :cond_2

    .line 32
    .line 33
    iget-object v1, v1, Ljq;->b:Lmd0;

    .line 34
    .line 35
    invoke-static {v1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-nez v1, :cond_3

    .line 40
    .line 41
    :cond_2
    iget-object v1, v0, Lvc;->c:Ljq;

    .line 42
    .line 43
    new-instance v2, Ljq;

    .line 44
    .line 45
    iget-object v1, v1, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 46
    .line 47
    invoke-direct {v2, v1, p1, p2}, Ljq;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V

    .line 48
    .line 49
    .line 50
    iput-object v2, p0, Lqi;->a:Ljq;

    .line 51
    .line 52
    :cond_3
    iget-object v1, p0, Lqi;->b:Ljq;

    .line 53
    .line 54
    iget v2, v1, Ljq;->a:I

    .line 55
    .line 56
    if-ne v2, p1, :cond_4

    .line 57
    .line 58
    iget-object v1, v1, Ljq;->b:Lmd0;

    .line 59
    .line 60
    invoke-static {v1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    if-nez v1, :cond_5

    .line 65
    .line 66
    :cond_4
    iget-object v0, v0, Lvc;->d:Ljq;

    .line 67
    .line 68
    new-instance v1, Ljq;

    .line 69
    .line 70
    iget-object v0, v0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 71
    .line 72
    invoke-direct {v1, v0, p1, p2}, Ljq;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V

    .line 73
    .line 74
    .line 75
    iput-object v1, p0, Lqi;->b:Ljq;

    .line 76
    .line 77
    :cond_5
    return-void
.end method

.method public final h(Lbd0;)Lbd0;
    .locals 10

    .line 1
    iget-wide v6, p1, Lbd0;->f:J

    .line 2
    .line 3
    iget-wide v8, p1, Lbd0;->g:J

    .line 4
    .line 5
    cmp-long p0, v6, v6

    .line 6
    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    cmp-long p0, v8, v8

    .line 10
    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    return-object p1

    .line 14
    :cond_0
    new-instance v0, Lbd0;

    .line 15
    .line 16
    iget v1, p1, Lbd0;->a:I

    .line 17
    .line 18
    iget v2, p1, Lbd0;->b:I

    .line 19
    .line 20
    iget-object v3, p1, Lbd0;->c:Llw;

    .line 21
    .line 22
    iget v4, p1, Lbd0;->d:I

    .line 23
    .line 24
    iget-object v5, p1, Lbd0;->e:Ljava/lang/Object;

    .line 25
    .line 26
    invoke-direct/range {v0 .. v9}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 27
    .line 28
    .line 29
    return-object v0
.end method
