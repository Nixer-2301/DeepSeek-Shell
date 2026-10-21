.class public final Lwk0;
.super Lzx0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final synthetic k:I


# instance fields
.field public final b:I

.field public final c:Lrs0;

.field public final d:I

.field public final e:I

.field public final f:[I

.field public final g:[I

.field public final h:[Lzx0;

.field public final i:[Ljava/lang/Object;

.field public final j:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Lrs0;)V
    .locals 7

    .line 88
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lzx0;

    .line 89
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lsd0;

    add-int/lit8 v6, v3, 0x1

    .line 90
    invoke-interface {v5}, Lsd0;->b()Lzx0;

    move-result-object v5

    aput-object v5, v0, v3

    move v3, v6

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Object;

    .line 92
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v2

    :goto_1
    if-ge v4, v3, :cond_1

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lsd0;

    add-int/lit8 v6, v2, 0x1

    .line 93
    invoke-interface {v5}, Lsd0;->a()Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v1, v2

    move v2, v6

    goto :goto_1

    .line 94
    :cond_1
    invoke-direct {p0, v0, v1, p2}, Lwk0;-><init>([Lzx0;[Ljava/lang/Object;Lrs0;)V

    return-void
.end method

.method public constructor <init>([Lzx0;[Ljava/lang/Object;Lrs0;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lwk0;->c:Lrs0;

    .line 5
    .line 6
    iget-object p3, p3, Lrs0;->b:[I

    .line 7
    .line 8
    array-length p3, p3

    .line 9
    iput p3, p0, Lwk0;->b:I

    .line 10
    .line 11
    array-length p3, p1

    .line 12
    iput-object p1, p0, Lwk0;->h:[Lzx0;

    .line 13
    .line 14
    new-array v0, p3, [I

    .line 15
    .line 16
    iput-object v0, p0, Lwk0;->f:[I

    .line 17
    .line 18
    new-array p3, p3, [I

    .line 19
    .line 20
    iput-object p3, p0, Lwk0;->g:[I

    .line 21
    .line 22
    iput-object p2, p0, Lwk0;->i:[Ljava/lang/Object;

    .line 23
    .line 24
    new-instance p3, Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p3, p0, Lwk0;->j:Ljava/util/HashMap;

    .line 30
    .line 31
    array-length p3, p1

    .line 32
    const/4 v0, 0x0

    .line 33
    move v1, v0

    .line 34
    move v2, v1

    .line 35
    move v3, v2

    .line 36
    :goto_0
    if-ge v0, p3, :cond_0

    .line 37
    .line 38
    aget-object v4, p1, v0

    .line 39
    .line 40
    iget-object v5, p0, Lwk0;->h:[Lzx0;

    .line 41
    .line 42
    aput-object v4, v5, v3

    .line 43
    .line 44
    iget-object v5, p0, Lwk0;->g:[I

    .line 45
    .line 46
    aput v1, v5, v3

    .line 47
    .line 48
    iget-object v5, p0, Lwk0;->f:[I

    .line 49
    .line 50
    aput v2, v5, v3

    .line 51
    .line 52
    invoke-virtual {v4}, Lzx0;->o()I

    .line 53
    .line 54
    .line 55
    move-result v4

    .line 56
    add-int/2addr v1, v4

    .line 57
    iget-object v4, p0, Lwk0;->h:[Lzx0;

    .line 58
    .line 59
    aget-object v4, v4, v3

    .line 60
    .line 61
    invoke-virtual {v4}, Lzx0;->h()I

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    add-int/2addr v2, v4

    .line 66
    iget-object v4, p0, Lwk0;->j:Ljava/util/HashMap;

    .line 67
    .line 68
    aget-object v5, p2, v3

    .line 69
    .line 70
    add-int/lit8 v6, v3, 0x1

    .line 71
    .line 72
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 73
    .line 74
    .line 75
    move-result-object v3

    .line 76
    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    add-int/lit8 v0, v0, 0x1

    .line 80
    .line 81
    move v3, v6

    .line 82
    goto :goto_0

    .line 83
    :cond_0
    iput v1, p0, Lwk0;->d:I

    .line 84
    .line 85
    iput v2, p0, Lwk0;->e:I

    .line 86
    .line 87
    return-void
.end method


# virtual methods
.method public final a(Z)I
    .locals 4

    .line 1
    iget v0, p0, Lwk0;->b:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    goto :goto_1

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    if-eqz p1, :cond_2

    .line 9
    .line 10
    iget-object v2, p0, Lwk0;->c:Lrs0;

    .line 11
    .line 12
    iget-object v2, v2, Lrs0;->b:[I

    .line 13
    .line 14
    array-length v3, v2

    .line 15
    if-lez v3, :cond_1

    .line 16
    .line 17
    aget v0, v2, v0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    move v0, v1

    .line 21
    :cond_2
    :goto_0
    iget-object v2, p0, Lwk0;->h:[Lzx0;

    .line 22
    .line 23
    aget-object v3, v2, v0

    .line 24
    .line 25
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-eqz v3, :cond_3

    .line 30
    .line 31
    invoke-virtual {p0, v0, p1}, Lwk0;->q(IZ)I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-ne v0, v1, :cond_2

    .line 36
    .line 37
    :goto_1
    return v1

    .line 38
    :cond_3
    iget-object p0, p0, Lwk0;->g:[I

    .line 39
    .line 40
    aget p0, p0, v0

    .line 41
    .line 42
    aget-object v0, v2, v0

    .line 43
    .line 44
    invoke-virtual {v0, p1}, Lzx0;->a(Z)I

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    add-int/2addr p1, p0

    .line 49
    return p1
.end method

.method public final b(Ljava/lang/Object;)I
    .locals 3

    .line 1
    instance-of v0, p1, Landroid/util/Pair;

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    goto :goto_1

    .line 7
    :cond_0
    check-cast p1, Landroid/util/Pair;

    .line 8
    .line 9
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 10
    .line 11
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 12
    .line 13
    iget-object v2, p0, Lwk0;->j:Ljava/util/HashMap;

    .line 14
    .line 15
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Ljava/lang/Integer;

    .line 20
    .line 21
    if-nez v0, :cond_1

    .line 22
    .line 23
    move v0, v1

    .line 24
    goto :goto_0

    .line 25
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    :goto_0
    if-ne v0, v1, :cond_2

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_2
    iget-object v2, p0, Lwk0;->h:[Lzx0;

    .line 33
    .line 34
    aget-object v2, v2, v0

    .line 35
    .line 36
    invoke-virtual {v2, p1}, Lzx0;->b(Ljava/lang/Object;)I

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    if-ne p1, v1, :cond_3

    .line 41
    .line 42
    :goto_1
    return v1

    .line 43
    :cond_3
    iget-object p0, p0, Lwk0;->f:[I

    .line 44
    .line 45
    aget p0, p0, v0

    .line 46
    .line 47
    add-int/2addr p0, p1

    .line 48
    return p0
.end method

.method public final c(Z)I
    .locals 4

    .line 1
    const/4 v0, -0x1

    .line 2
    iget v1, p0, Lwk0;->b:I

    .line 3
    .line 4
    if-nez v1, :cond_0

    .line 5
    .line 6
    goto :goto_1

    .line 7
    :cond_0
    if-eqz p1, :cond_2

    .line 8
    .line 9
    iget-object v1, p0, Lwk0;->c:Lrs0;

    .line 10
    .line 11
    iget-object v1, v1, Lrs0;->b:[I

    .line 12
    .line 13
    array-length v2, v1

    .line 14
    if-lez v2, :cond_1

    .line 15
    .line 16
    array-length v2, v1

    .line 17
    add-int/lit8 v2, v2, -0x1

    .line 18
    .line 19
    aget v1, v1, v2

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    move v1, v0

    .line 23
    goto :goto_0

    .line 24
    :cond_2
    add-int/lit8 v1, v1, -0x1

    .line 25
    .line 26
    :cond_3
    :goto_0
    iget-object v2, p0, Lwk0;->h:[Lzx0;

    .line 27
    .line 28
    aget-object v3, v2, v1

    .line 29
    .line 30
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    if-eqz v3, :cond_4

    .line 35
    .line 36
    invoke-virtual {p0, v1, p1}, Lwk0;->r(IZ)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-ne v1, v0, :cond_3

    .line 41
    .line 42
    :goto_1
    return v0

    .line 43
    :cond_4
    iget-object p0, p0, Lwk0;->g:[I

    .line 44
    .line 45
    aget p0, p0, v1

    .line 46
    .line 47
    aget-object v0, v2, v1

    .line 48
    .line 49
    invoke-virtual {v0, p1}, Lzx0;->c(Z)I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    add-int/2addr p1, p0

    .line 54
    return p1
.end method

.method public final e(IIZ)I
    .locals 7

    .line 1
    add-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    iget-object v1, p0, Lwk0;->g:[I

    .line 4
    .line 5
    invoke-static {v0, v1}, Lb11;->c(I[I)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    aget v2, v1, v0

    .line 10
    .line 11
    iget-object v3, p0, Lwk0;->h:[Lzx0;

    .line 12
    .line 13
    aget-object v4, v3, v0

    .line 14
    .line 15
    sub-int/2addr p1, v2

    .line 16
    const/4 v5, 0x2

    .line 17
    if-ne p2, v5, :cond_0

    .line 18
    .line 19
    const/4 v6, 0x0

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move v6, p2

    .line 22
    :goto_0
    invoke-virtual {v4, p1, v6, p3}, Lzx0;->e(IIZ)I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    const/4 v4, -0x1

    .line 27
    if-eq p1, v4, :cond_1

    .line 28
    .line 29
    add-int/2addr v2, p1

    .line 30
    return v2

    .line 31
    :cond_1
    invoke-virtual {p0, v0, p3}, Lwk0;->q(IZ)I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    :goto_1
    if-eq p1, v4, :cond_2

    .line 36
    .line 37
    aget-object v0, v3, p1

    .line 38
    .line 39
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    invoke-virtual {p0, p1, p3}, Lwk0;->q(IZ)I

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    goto :goto_1

    .line 50
    :cond_2
    if-eq p1, v4, :cond_3

    .line 51
    .line 52
    aget p0, v1, p1

    .line 53
    .line 54
    aget-object p1, v3, p1

    .line 55
    .line 56
    invoke-virtual {p1, p3}, Lzx0;->a(Z)I

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    add-int/2addr p1, p0

    .line 61
    return p1

    .line 62
    :cond_3
    if-ne p2, v5, :cond_4

    .line 63
    .line 64
    invoke-virtual {p0, p3}, Lwk0;->a(Z)I

    .line 65
    .line 66
    .line 67
    move-result p0

    .line 68
    return p0

    .line 69
    :cond_4
    return v4
.end method

.method public final f(ILxx0;Z)Lxx0;
    .locals 4

    .line 1
    add-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    iget-object v1, p0, Lwk0;->f:[I

    .line 4
    .line 5
    invoke-static {v0, v1}, Lb11;->c(I[I)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object v2, p0, Lwk0;->g:[I

    .line 10
    .line 11
    aget v2, v2, v0

    .line 12
    .line 13
    aget v1, v1, v0

    .line 14
    .line 15
    iget-object v3, p0, Lwk0;->h:[Lzx0;

    .line 16
    .line 17
    aget-object v3, v3, v0

    .line 18
    .line 19
    sub-int/2addr p1, v1

    .line 20
    invoke-virtual {v3, p1, p2, p3}, Lzx0;->f(ILxx0;Z)Lxx0;

    .line 21
    .line 22
    .line 23
    iget p1, p2, Lxx0;->c:I

    .line 24
    .line 25
    add-int/2addr p1, v2

    .line 26
    iput p1, p2, Lxx0;->c:I

    .line 27
    .line 28
    if-eqz p3, :cond_0

    .line 29
    .line 30
    iget-object p0, p0, Lwk0;->i:[Ljava/lang/Object;

    .line 31
    .line 32
    aget-object p0, p0, v0

    .line 33
    .line 34
    iget-object p1, p2, Lxx0;->b:Ljava/lang/Object;

    .line 35
    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    invoke-static {p0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    iput-object p0, p2, Lxx0;->b:Ljava/lang/Object;

    .line 44
    .line 45
    :cond_0
    return-object p2
.end method

.method public final g(Ljava/lang/Object;Lxx0;)Lxx0;
    .locals 3

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Landroid/util/Pair;

    .line 3
    .line 4
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 5
    .line 6
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 7
    .line 8
    iget-object v2, p0, Lwk0;->j:Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    check-cast v1, Ljava/lang/Integer;

    .line 15
    .line 16
    if-nez v1, :cond_0

    .line 17
    .line 18
    const/4 v1, -0x1

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    :goto_0
    iget-object v2, p0, Lwk0;->g:[I

    .line 25
    .line 26
    aget v2, v2, v1

    .line 27
    .line 28
    iget-object p0, p0, Lwk0;->h:[Lzx0;

    .line 29
    .line 30
    aget-object p0, p0, v1

    .line 31
    .line 32
    invoke-virtual {p0, v0, p2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 33
    .line 34
    .line 35
    iget p0, p2, Lxx0;->c:I

    .line 36
    .line 37
    add-int/2addr p0, v2

    .line 38
    iput p0, p2, Lxx0;->c:I

    .line 39
    .line 40
    iput-object p1, p2, Lxx0;->b:Ljava/lang/Object;

    .line 41
    .line 42
    return-object p2
.end method

.method public final h()I
    .locals 0

    .line 1
    iget p0, p0, Lwk0;->e:I

    .line 2
    .line 3
    return p0
.end method

.method public final k(II)I
    .locals 8

    .line 1
    add-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    iget-object v1, p0, Lwk0;->g:[I

    .line 4
    .line 5
    invoke-static {v0, v1}, Lb11;->c(I[I)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    aget v2, v1, v0

    .line 10
    .line 11
    iget-object v3, p0, Lwk0;->h:[Lzx0;

    .line 12
    .line 13
    aget-object v4, v3, v0

    .line 14
    .line 15
    sub-int/2addr p1, v2

    .line 16
    const/4 v5, 0x0

    .line 17
    const/4 v6, 0x2

    .line 18
    if-ne p2, v6, :cond_0

    .line 19
    .line 20
    move v7, v5

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    move v7, p2

    .line 23
    :goto_0
    invoke-virtual {v4, p1, v7}, Lzx0;->k(II)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    const/4 v4, -0x1

    .line 28
    if-eq p1, v4, :cond_1

    .line 29
    .line 30
    add-int/2addr v2, p1

    .line 31
    return v2

    .line 32
    :cond_1
    invoke-virtual {p0, v0, v5}, Lwk0;->r(IZ)I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    :goto_1
    if-eq p1, v4, :cond_2

    .line 37
    .line 38
    aget-object v0, v3, p1

    .line 39
    .line 40
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    invoke-virtual {p0, p1, v5}, Lwk0;->r(IZ)I

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    goto :goto_1

    .line 51
    :cond_2
    if-eq p1, v4, :cond_3

    .line 52
    .line 53
    aget p0, v1, p1

    .line 54
    .line 55
    aget-object p1, v3, p1

    .line 56
    .line 57
    invoke-virtual {p1, v5}, Lzx0;->c(Z)I

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    add-int/2addr p1, p0

    .line 62
    return p1

    .line 63
    :cond_3
    if-ne p2, v6, :cond_4

    .line 64
    .line 65
    invoke-virtual {p0, v5}, Lwk0;->c(Z)I

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    return p0

    .line 70
    :cond_4
    return v4
.end method

.method public final l(I)Ljava/lang/Object;
    .locals 3

    .line 1
    add-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    iget-object v1, p0, Lwk0;->f:[I

    .line 4
    .line 5
    invoke-static {v0, v1}, Lb11;->c(I[I)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    aget v1, v1, v0

    .line 10
    .line 11
    iget-object v2, p0, Lwk0;->h:[Lzx0;

    .line 12
    .line 13
    aget-object v2, v2, v0

    .line 14
    .line 15
    sub-int/2addr p1, v1

    .line 16
    invoke-virtual {v2, p1}, Lzx0;->l(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    iget-object p0, p0, Lwk0;->i:[Ljava/lang/Object;

    .line 21
    .line 22
    aget-object p0, p0, v0

    .line 23
    .line 24
    invoke-static {p0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public final m(ILyx0;J)Lyx0;
    .locals 4

    .line 1
    add-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    iget-object v1, p0, Lwk0;->g:[I

    .line 4
    .line 5
    invoke-static {v0, v1}, Lb11;->c(I[I)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    aget v1, v1, v0

    .line 10
    .line 11
    iget-object v2, p0, Lwk0;->f:[I

    .line 12
    .line 13
    aget v2, v2, v0

    .line 14
    .line 15
    iget-object v3, p0, Lwk0;->h:[Lzx0;

    .line 16
    .line 17
    aget-object v3, v3, v0

    .line 18
    .line 19
    sub-int/2addr p1, v1

    .line 20
    invoke-virtual {v3, p1, p2, p3, p4}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 21
    .line 22
    .line 23
    iget-object p0, p0, Lwk0;->i:[Ljava/lang/Object;

    .line 24
    .line 25
    aget-object p0, p0, v0

    .line 26
    .line 27
    sget-object p1, Lyx0;->p:Ljava/lang/Object;

    .line 28
    .line 29
    iget-object p3, p2, Lyx0;->a:Ljava/lang/Object;

    .line 30
    .line 31
    if-eq p1, p3, :cond_0

    .line 32
    .line 33
    invoke-static {p0, p3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    :cond_0
    iput-object p0, p2, Lyx0;->a:Ljava/lang/Object;

    .line 38
    .line 39
    iget p0, p2, Lyx0;->m:I

    .line 40
    .line 41
    add-int/2addr p0, v2

    .line 42
    iput p0, p2, Lyx0;->m:I

    .line 43
    .line 44
    iget p0, p2, Lyx0;->n:I

    .line 45
    .line 46
    add-int/2addr p0, v2

    .line 47
    iput p0, p2, Lyx0;->n:I

    .line 48
    .line 49
    return-object p2
.end method

.method public final o()I
    .locals 0

    .line 1
    iget p0, p0, Lwk0;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final q(IZ)I
    .locals 1

    .line 1
    const/4 v0, -0x1

    .line 2
    if-eqz p2, :cond_1

    .line 3
    .line 4
    iget-object p0, p0, Lwk0;->c:Lrs0;

    .line 5
    .line 6
    iget-object p2, p0, Lrs0;->c:[I

    .line 7
    .line 8
    aget p1, p2, p1

    .line 9
    .line 10
    add-int/lit8 p1, p1, 0x1

    .line 11
    .line 12
    iget-object p0, p0, Lrs0;->b:[I

    .line 13
    .line 14
    array-length p2, p0

    .line 15
    if-ge p1, p2, :cond_0

    .line 16
    .line 17
    aget p0, p0, p1

    .line 18
    .line 19
    return p0

    .line 20
    :cond_0
    return v0

    .line 21
    :cond_1
    iget p0, p0, Lwk0;->b:I

    .line 22
    .line 23
    add-int/lit8 p0, p0, -0x1

    .line 24
    .line 25
    if-ge p1, p0, :cond_2

    .line 26
    .line 27
    add-int/lit8 p1, p1, 0x1

    .line 28
    .line 29
    return p1

    .line 30
    :cond_2
    return v0
.end method

.method public final r(IZ)I
    .locals 1

    .line 1
    const/4 v0, -0x1

    .line 2
    if-eqz p2, :cond_1

    .line 3
    .line 4
    iget-object p0, p0, Lwk0;->c:Lrs0;

    .line 5
    .line 6
    iget-object p2, p0, Lrs0;->c:[I

    .line 7
    .line 8
    aget p1, p2, p1

    .line 9
    .line 10
    add-int/2addr p1, v0

    .line 11
    if-ltz p1, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Lrs0;->b:[I

    .line 14
    .line 15
    aget p0, p0, p1

    .line 16
    .line 17
    return p0

    .line 18
    :cond_0
    return v0

    .line 19
    :cond_1
    if-lez p1, :cond_2

    .line 20
    .line 21
    add-int/lit8 p1, p1, -0x1

    .line 22
    .line 23
    return p1

    .line 24
    :cond_2
    return v0
.end method
