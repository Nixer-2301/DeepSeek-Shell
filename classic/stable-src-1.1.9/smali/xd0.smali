.class public final Lxd0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lrd0;
.implements Lkq;


# instance fields
.field public final a:Lzd0;

.field public final synthetic b:Lae0;


# direct methods
.method public constructor <init>(Lae0;Lzd0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lxd0;->b:Lae0;

    .line 5
    .line 6
    iput-object p2, p0, Lxd0;->a:Lzd0;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(ILmd0;Lbd0;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lxd0;->g(ILmd0;)Landroid/util/Pair;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p2, p0, Lxd0;->b:Lae0;

    .line 8
    .line 9
    iget-object p2, p2, Lae0;->j:Ltw0;

    .line 10
    .line 11
    new-instance v0, Ltd0;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    invoke-direct {v0, p0, p1, p3, v1}, Ltd0;-><init>(Lxd0;Landroid/util/Pair;Lbd0;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p2, v0}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final b(ILmd0;Lbd0;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lxd0;->g(ILmd0;)Landroid/util/Pair;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p2, p0, Lxd0;->b:Lae0;

    .line 8
    .line 9
    iget-object p2, p2, Lae0;->j:Ltw0;

    .line 10
    .line 11
    new-instance v0, Ltd0;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-direct {v0, p0, p1, p3, v1}, Ltd0;-><init>(Lxd0;Landroid/util/Pair;Lbd0;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p2, v0}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final c(ILmd0;Ln80;Lbd0;)V
    .locals 6

    .line 1
    invoke-virtual {p0, p1, p2}, Lxd0;->g(ILmd0;)Landroid/util/Pair;

    .line 2
    .line 3
    .line 4
    move-result-object v2

    .line 5
    if-eqz v2, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Lxd0;->b:Lae0;

    .line 8
    .line 9
    iget-object p1, p1, Lae0;->j:Ltw0;

    .line 10
    .line 11
    new-instance v0, Lud0;

    .line 12
    .line 13
    const/4 v5, 0x0

    .line 14
    move-object v1, p0

    .line 15
    move-object v3, p3

    .line 16
    move-object v4, p4

    .line 17
    invoke-direct/range {v0 .. v5}, Lud0;-><init>(Lxd0;Landroid/util/Pair;Ln80;Lbd0;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public final d(ILmd0;Ln80;Lbd0;)V
    .locals 6

    .line 1
    invoke-virtual {p0, p1, p2}, Lxd0;->g(ILmd0;)Landroid/util/Pair;

    .line 2
    .line 3
    .line 4
    move-result-object v2

    .line 5
    if-eqz v2, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Lxd0;->b:Lae0;

    .line 8
    .line 9
    iget-object p1, p1, Lae0;->j:Ltw0;

    .line 10
    .line 11
    new-instance v0, Lud0;

    .line 12
    .line 13
    const/4 v5, 0x1

    .line 14
    move-object v1, p0

    .line 15
    move-object v3, p3

    .line 16
    move-object v4, p4

    .line 17
    invoke-direct/range {v0 .. v5}, Lud0;-><init>(Lxd0;Landroid/util/Pair;Ln80;Lbd0;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public final e(ILmd0;Ln80;Lbd0;Ljava/io/IOException;Z)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Lxd0;->g(ILmd0;)Landroid/util/Pair;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Lxd0;->b:Lae0;

    .line 8
    .line 9
    iget-object v0, p1, Lae0;->j:Ltw0;

    .line 10
    .line 11
    move-object p1, p0

    .line 12
    new-instance p0, Lwd0;

    .line 13
    .line 14
    invoke-direct/range {p0 .. p6}, Lwd0;-><init>(Lxd0;Landroid/util/Pair;Ln80;Lbd0;Ljava/io/IOException;Z)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final f(ILmd0;Ln80;Lbd0;I)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Lxd0;->g(ILmd0;)Landroid/util/Pair;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Lxd0;->b:Lae0;

    .line 8
    .line 9
    iget-object v0, p1, Lae0;->j:Ltw0;

    .line 10
    .line 11
    move-object p1, p0

    .line 12
    new-instance p0, Lvd0;

    .line 13
    .line 14
    invoke-direct/range {p0 .. p5}, Lvd0;-><init>(Lxd0;Landroid/util/Pair;Ln80;Lbd0;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final g(ILmd0;)Landroid/util/Pair;
    .locals 6

    .line 1
    iget-object p0, p0, Lxd0;->a:Lzd0;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p2, :cond_3

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    :goto_0
    iget-object v2, p0, Lzd0;->c:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-ge v1, v2, :cond_1

    .line 14
    .line 15
    iget-object v2, p0, Lzd0;->c:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, Lmd0;

    .line 22
    .line 23
    iget-wide v2, v2, Lmd0;->d:J

    .line 24
    .line 25
    iget-wide v4, p2, Lmd0;->d:J

    .line 26
    .line 27
    cmp-long v2, v2, v4

    .line 28
    .line 29
    if-nez v2, :cond_0

    .line 30
    .line 31
    iget-object v1, p2, Lmd0;->a:Ljava/lang/Object;

    .line 32
    .line 33
    iget-object v2, p0, Lzd0;->b:Ljava/lang/Object;

    .line 34
    .line 35
    sget v3, Lwk0;->k:I

    .line 36
    .line 37
    invoke-static {v2, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {p2, v1}, Lmd0;->a(Ljava/lang/Object;)Lmd0;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    goto :goto_1

    .line 46
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    move-object p2, v0

    .line 50
    :goto_1
    if-nez p2, :cond_2

    .line 51
    .line 52
    return-object v0

    .line 53
    :cond_2
    move-object v0, p2

    .line 54
    :cond_3
    iget p0, p0, Lzd0;->d:I

    .line 55
    .line 56
    add-int/2addr p1, p0

    .line 57
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0
.end method
