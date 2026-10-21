.class public final Lms0;
.super Lq01;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public j:I

.field public k:Ljava/lang/Object;

.field public final l:Ljava/util/Iterator;

.field public final synthetic m:Lns0;


# direct methods
.method public constructor <init>(Lns0;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lms0;->m:Lns0;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-direct {p0, v0}, Lq01;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const/4 v0, 0x2

    .line 8
    iput v0, p0, Lms0;->j:I

    .line 9
    .line 10
    iget-object p1, p1, Lns0;->c:Ljava/util/Set;

    .line 11
    .line 12
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iput-object p1, p0, Lms0;->l:Ljava/util/Iterator;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 5

    .line 1
    iget v0, p0, Lms0;->j:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x4

    .line 6
    if-eq v0, v3, :cond_0

    .line 7
    .line 8
    move v0, v2

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    move v0, v1

    .line 11
    :goto_0
    invoke-static {v0}, Lza2;->p(Z)V

    .line 12
    .line 13
    .line 14
    iget v0, p0, Lms0;->j:I

    .line 15
    .line 16
    invoke-static {v0}, Lqt0;->x(I)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_4

    .line 21
    .line 22
    const/4 v4, 0x2

    .line 23
    if-eq v0, v4, :cond_3

    .line 24
    .line 25
    iput v3, p0, Lms0;->j:I

    .line 26
    .line 27
    :cond_1
    iget-object v0, p0, Lms0;->l:Ljava/util/Iterator;

    .line 28
    .line 29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    const/4 v4, 0x3

    .line 34
    if-eqz v3, :cond_2

    .line 35
    .line 36
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    iget-object v3, p0, Lms0;->m:Lns0;

    .line 41
    .line 42
    iget-object v3, v3, Lns0;->j:Ljava/util/Set;

    .line 43
    .line 44
    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    if-eqz v3, :cond_1

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_2
    iput v4, p0, Lms0;->j:I

    .line 52
    .line 53
    const/4 v0, 0x0

    .line 54
    :goto_1
    iput-object v0, p0, Lms0;->k:Ljava/lang/Object;

    .line 55
    .line 56
    iget v0, p0, Lms0;->j:I

    .line 57
    .line 58
    if-eq v0, v4, :cond_3

    .line 59
    .line 60
    iput v2, p0, Lms0;->j:I

    .line 61
    .line 62
    return v2

    .line 63
    :cond_3
    return v1

    .line 64
    :cond_4
    return v2
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lms0;->hasNext()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x2

    .line 8
    iput v0, p0, Lms0;->j:I

    .line 9
    .line 10
    iget-object v0, p0, Lms0;->k:Ljava/lang/Object;

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    iput-object v1, p0, Lms0;->k:Ljava/lang/Object;

    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    invoke-static {}, Loy;->d()V

    .line 17
    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return-object p0
.end method
