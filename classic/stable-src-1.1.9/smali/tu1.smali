.class public final Ltu1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public c:I

.field public j:I

.field public k:I

.field public final synthetic l:Lqv1;

.field public final synthetic m:I

.field public final synthetic n:Lqv1;


# direct methods
.method public constructor <init>(Lqv1;I)V
    .locals 0

    .line 1
    iput p2, p0, Ltu1;->m:I

    .line 2
    .line 3
    iput-object p1, p0, Ltu1;->n:Lqv1;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Ltu1;->l:Lqv1;

    .line 9
    .line 10
    iget p2, p1, Lqv1;->m:I

    .line 11
    .line 12
    iput p2, p0, Ltu1;->c:I

    .line 13
    .line 14
    invoke-virtual {p1}, Lqv1;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    const/4 p2, -0x1

    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    move p1, p2

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    const/4 p1, 0x0

    .line 24
    :goto_0
    iput p1, p0, Ltu1;->j:I

    .line 25
    .line 26
    iput p2, p0, Ltu1;->k:I

    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 0

    .line 1
    iget p0, p0, Ltu1;->j:I

    .line 2
    .line 3
    if-ltz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, Ltu1;->l:Lqv1;

    .line 2
    .line 3
    iget v1, v0, Lqv1;->m:I

    .line 4
    .line 5
    iget v2, p0, Ltu1;->c:I

    .line 6
    .line 7
    if-ne v1, v2, :cond_2

    .line 8
    .line 9
    invoke-virtual {p0}, Ltu1;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    iget v1, p0, Ltu1;->j:I

    .line 16
    .line 17
    iput v1, p0, Ltu1;->k:I

    .line 18
    .line 19
    iget v2, p0, Ltu1;->m:I

    .line 20
    .line 21
    iget-object v3, p0, Ltu1;->n:Lqv1;

    .line 22
    .line 23
    packed-switch v2, :pswitch_data_0

    .line 24
    .line 25
    .line 26
    sget-object v2, Lqv1;->r:Ljava/lang/Object;

    .line 27
    .line 28
    invoke-virtual {v3}, Lqv1;->c()[Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    aget-object v1, v2, v1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :pswitch_0
    new-instance v2, Lhv1;

    .line 36
    .line 37
    invoke-direct {v2, v3, v1}, Lhv1;-><init>(Lqv1;I)V

    .line 38
    .line 39
    .line 40
    move-object v1, v2

    .line 41
    goto :goto_0

    .line 42
    :pswitch_1
    sget-object v2, Lqv1;->r:Ljava/lang/Object;

    .line 43
    .line 44
    invoke-virtual {v3}, Lqv1;->b()[Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    aget-object v1, v2, v1

    .line 49
    .line 50
    :goto_0
    iget v2, p0, Ltu1;->j:I

    .line 51
    .line 52
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    iget v0, v0, Lqv1;->n:I

    .line 55
    .line 56
    if-ge v2, v0, :cond_0

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_0
    const/4 v2, -0x1

    .line 60
    :goto_1
    iput v2, p0, Ltu1;->j:I

    .line 61
    .line 62
    return-object v1

    .line 63
    :cond_1
    invoke-static {}, Loy;->d()V

    .line 64
    .line 65
    .line 66
    const/4 p0, 0x0

    .line 67
    return-object p0

    .line 68
    :cond_2
    new-instance p0, Ljava/util/ConcurrentModificationException;

    .line 69
    .line 70
    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    .line 71
    .line 72
    .line 73
    throw p0

    .line 74
    nop

    .line 75
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 4

    .line 1
    iget-object v0, p0, Ltu1;->l:Lqv1;

    .line 2
    .line 3
    iget v1, v0, Lqv1;->m:I

    .line 4
    .line 5
    iget v2, p0, Ltu1;->c:I

    .line 6
    .line 7
    if-ne v1, v2, :cond_2

    .line 8
    .line 9
    iget v1, p0, Ltu1;->k:I

    .line 10
    .line 11
    if-ltz v1, :cond_0

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v3, 0x0

    .line 16
    :goto_0
    if-eqz v3, :cond_1

    .line 17
    .line 18
    add-int/lit8 v2, v2, 0x20

    .line 19
    .line 20
    iput v2, p0, Ltu1;->c:I

    .line 21
    .line 22
    invoke-virtual {v0}, Lqv1;->b()[Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    aget-object v1, v2, v1

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Lqv1;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    iget v0, p0, Ltu1;->j:I

    .line 32
    .line 33
    const/4 v1, -0x1

    .line 34
    add-int/2addr v0, v1

    .line 35
    iput v0, p0, Ltu1;->j:I

    .line 36
    .line 37
    iput v1, p0, Ltu1;->k:I

    .line 38
    .line 39
    return-void

    .line 40
    :cond_1
    const-string p0, "no calls to next() since the last call to remove()"

    .line 41
    .line 42
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2
    new-instance p0, Ljava/util/ConcurrentModificationException;

    .line 47
    .line 48
    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    .line 49
    .line 50
    .line 51
    throw p0
.end method
