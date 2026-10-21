.class public final Lco1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lho1;


# instance fields
.field public final a:Llm1;

.field public final b:Ly62;

.field public final c:Z


# direct methods
.method public constructor <init>(Ly62;Llm1;)V
    .locals 1

    .line 1
    sget-object v0, Lym1;->a:Lkw2;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lco1;->b:Ly62;

    .line 7
    .line 8
    instance-of p1, p2, Lgn1;

    .line 9
    .line 10
    iput-boolean p1, p0, Lco1;->c:Z

    .line 11
    .line 12
    iput-object p2, p0, Lco1;->a:Llm1;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final a(Ljn1;Ljn1;)Z
    .locals 2

    .line 1
    iget-object v0, p1, Ljn1;->zbc:Loo1;

    .line 2
    .line 3
    iget-object v1, p2, Ljn1;->zbc:Loo1;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Loo1;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return p0

    .line 13
    :cond_0
    iget-boolean p0, p0, Lco1;->c:Z

    .line 14
    .line 15
    if-eqz p0, :cond_1

    .line 16
    .line 17
    check-cast p1, Lgn1;

    .line 18
    .line 19
    iget-object p0, p1, Lgn1;->zbb:Lzm1;

    .line 20
    .line 21
    check-cast p2, Lgn1;

    .line 22
    .line 23
    iget-object p1, p2, Lgn1;->zbb:Lzm1;

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lzm1;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    return p0

    .line 30
    :cond_1
    const/4 p0, 0x1

    .line 31
    return p0
.end method

.method public final b(Ljava/lang/Object;[BIILpm1;)V
    .locals 9

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Ljn1;

    .line 3
    .line 4
    iget-object v1, v0, Ljn1;->zbc:Loo1;

    .line 5
    .line 6
    sget-object v2, Loo1;->f:Loo1;

    .line 7
    .line 8
    if-ne v1, v2, :cond_0

    .line 9
    .line 10
    invoke-static {}, Loo1;->b()Loo1;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iput-object v1, v0, Ljn1;->zbc:Loo1;

    .line 15
    .line 16
    :cond_0
    move-object v6, v1

    .line 17
    check-cast p1, Lgn1;

    .line 18
    .line 19
    iget-object v0, p1, Lgn1;->zbb:Lzm1;

    .line 20
    .line 21
    iget-boolean v1, v0, Lzm1;->b:Z

    .line 22
    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0}, Lzm1;->b()Lzm1;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iput-object v0, p1, Lgn1;->zbb:Lzm1;

    .line 30
    .line 31
    :cond_1
    :goto_0
    if-ge p3, p4, :cond_a

    .line 32
    .line 33
    invoke-static {p2, p3, p5}, Lrf2;->h([BILpm1;)I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    iget v2, p5, Lpm1;->a:I

    .line 38
    .line 39
    iget-object p1, p5, Lpm1;->d:Lxm1;

    .line 40
    .line 41
    const/16 p3, 0xb

    .line 42
    .line 43
    iget-object v0, p0, Lco1;->a:Llm1;

    .line 44
    .line 45
    const/4 v1, 0x2

    .line 46
    if-eq v2, p3, :cond_3

    .line 47
    .line 48
    and-int/lit8 p3, v2, 0x7

    .line 49
    .line 50
    if-ne p3, v1, :cond_2

    .line 51
    .line 52
    ushr-int/lit8 p3, v2, 0x3

    .line 53
    .line 54
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    new-instance v1, Lwm1;

    .line 58
    .line 59
    invoke-direct {v1, v0, p3}, Lwm1;-><init>(Llm1;I)V

    .line 60
    .line 61
    .line 62
    iget-object p1, p1, Lxm1;->a:Ljava/util/Map;

    .line 63
    .line 64
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    check-cast p1, Lin1;

    .line 69
    .line 70
    move-object v3, p2

    .line 71
    move v5, p4

    .line 72
    move-object v7, p5

    .line 73
    invoke-static/range {v2 .. v7}, Lrf2;->g(I[BIILoo1;Lpm1;)I

    .line 74
    .line 75
    .line 76
    move-result p3

    .line 77
    goto :goto_0

    .line 78
    :cond_2
    move-object v3, p2

    .line 79
    move v5, p4

    .line 80
    move-object v7, p5

    .line 81
    invoke-static {v2, v3, v4, v5, v7}, Lrf2;->n(I[BIILpm1;)I

    .line 82
    .line 83
    .line 84
    move-result p3

    .line 85
    goto :goto_0

    .line 86
    :cond_3
    move-object v3, p2

    .line 87
    move v5, p4

    .line 88
    move-object v7, p5

    .line 89
    const/4 p2, 0x0

    .line 90
    const/4 p3, 0x0

    .line 91
    :goto_1
    if-ge v4, v5, :cond_7

    .line 92
    .line 93
    invoke-static {v3, v4, v7}, Lrf2;->h([BILpm1;)I

    .line 94
    .line 95
    .line 96
    move-result p4

    .line 97
    iget p5, v7, Lpm1;->a:I

    .line 98
    .line 99
    ushr-int/lit8 v2, p5, 0x3

    .line 100
    .line 101
    and-int/lit8 v4, p5, 0x7

    .line 102
    .line 103
    if-eq v2, v1, :cond_5

    .line 104
    .line 105
    const/4 v8, 0x3

    .line 106
    if-eq v2, v8, :cond_4

    .line 107
    .line 108
    goto :goto_2

    .line 109
    :cond_4
    if-ne v4, v1, :cond_6

    .line 110
    .line 111
    invoke-static {v3, p4, v7}, Lrf2;->a([BILpm1;)I

    .line 112
    .line 113
    .line 114
    move-result v4

    .line 115
    iget-object p2, v7, Lpm1;->c:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast p2, Lum1;

    .line 118
    .line 119
    goto :goto_1

    .line 120
    :cond_5
    if-nez v4, :cond_6

    .line 121
    .line 122
    invoke-static {v3, p4, v7}, Lrf2;->h([BILpm1;)I

    .line 123
    .line 124
    .line 125
    move-result v4

    .line 126
    iget p3, v7, Lpm1;->a:I

    .line 127
    .line 128
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 129
    .line 130
    .line 131
    new-instance p4, Lwm1;

    .line 132
    .line 133
    invoke-direct {p4, v0, p3}, Lwm1;-><init>(Llm1;I)V

    .line 134
    .line 135
    .line 136
    iget-object p5, p1, Lxm1;->a:Ljava/util/Map;

    .line 137
    .line 138
    invoke-interface {p5, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object p4

    .line 142
    check-cast p4, Lin1;

    .line 143
    .line 144
    goto :goto_1

    .line 145
    :cond_6
    :goto_2
    const/16 v2, 0xc

    .line 146
    .line 147
    if-eq p5, v2, :cond_8

    .line 148
    .line 149
    invoke-static {p5, v3, p4, v5, v7}, Lrf2;->n(I[BIILpm1;)I

    .line 150
    .line 151
    .line 152
    move-result v4

    .line 153
    goto :goto_1

    .line 154
    :cond_7
    move p4, v4

    .line 155
    :cond_8
    if-eqz p2, :cond_9

    .line 156
    .line 157
    shl-int/lit8 p1, p3, 0x3

    .line 158
    .line 159
    or-int/2addr p1, v1

    .line 160
    invoke-virtual {v6, p1, p2}, Loo1;->c(ILjava/lang/Object;)V

    .line 161
    .line 162
    .line 163
    :cond_9
    move p3, p4

    .line 164
    move-object p2, v3

    .line 165
    move p4, v5

    .line 166
    move-object p5, v7

    .line 167
    goto/16 :goto_0

    .line 168
    .line 169
    :cond_a
    move v5, p4

    .line 170
    if-ne p3, v5, :cond_b

    .line 171
    .line 172
    return-void

    .line 173
    :cond_b
    const-string p0, "Failed to parse the message."

    .line 174
    .line 175
    invoke-static {p0}, Ls31;->i(Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    return-void
.end method

.method public final c(Ljn1;)I
    .locals 1

    .line 1
    iget-object v0, p1, Ljn1;->zbc:Loo1;

    .line 2
    .line 3
    invoke-virtual {v0}, Loo1;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-boolean p0, p0, Lco1;->c:Z

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    check-cast p1, Lgn1;

    .line 12
    .line 13
    iget-object p0, p1, Lgn1;->zbb:Lzm1;

    .line 14
    .line 15
    mul-int/lit8 v0, v0, 0x35

    .line 16
    .line 17
    iget-object p0, p0, Lzm1;->a:Lko1;

    .line 18
    .line 19
    invoke-virtual {p0}, Lko1;->hashCode()I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    add-int/2addr p0, v0

    .line 24
    return p0

    .line 25
    :cond_0
    return v0
.end method

.method public final d(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    check-cast p1, Lgn1;

    .line 2
    .line 3
    iget-object p0, p1, Lgn1;->zbb:Lzm1;

    .line 4
    .line 5
    invoke-virtual {p0}, Lzm1;->f()Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final e(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lio1;->p(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    iget-boolean p0, p0, Lco1;->c:Z

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    sget-object p0, Lym1;->a:Lkw2;

    .line 9
    .line 10
    invoke-static {p1, p2}, Lio1;->o(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public final f(Llm1;)I
    .locals 8

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Ljn1;

    .line 3
    .line 4
    iget-object v0, v0, Ljn1;->zbc:Loo1;

    .line 5
    .line 6
    iget v1, v0, Loo1;->d:I

    .line 7
    .line 8
    const/4 v2, -0x1

    .line 9
    const/4 v3, 0x0

    .line 10
    if-ne v1, v2, :cond_1

    .line 11
    .line 12
    move v1, v3

    .line 13
    move v2, v1

    .line 14
    :goto_0
    iget v4, v0, Loo1;->a:I

    .line 15
    .line 16
    if-ge v2, v4, :cond_0

    .line 17
    .line 18
    iget-object v4, v0, Loo1;->b:[I

    .line 19
    .line 20
    aget v4, v4, v2

    .line 21
    .line 22
    ushr-int/lit8 v4, v4, 0x3

    .line 23
    .line 24
    iget-object v5, v0, Loo1;->c:[Ljava/lang/Object;

    .line 25
    .line 26
    aget-object v5, v5, v2

    .line 27
    .line 28
    check-cast v5, Lum1;

    .line 29
    .line 30
    const/16 v6, 0x8

    .line 31
    .line 32
    invoke-static {v6}, Lvm1;->b(I)I

    .line 33
    .line 34
    .line 35
    move-result v6

    .line 36
    add-int/2addr v6, v6

    .line 37
    const/16 v7, 0x10

    .line 38
    .line 39
    invoke-static {v7}, Lvm1;->b(I)I

    .line 40
    .line 41
    .line 42
    move-result v7

    .line 43
    invoke-static {v4}, Lvm1;->b(I)I

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    add-int/2addr v4, v7

    .line 48
    const/16 v7, 0x18

    .line 49
    .line 50
    invoke-static {v7}, Lvm1;->b(I)I

    .line 51
    .line 52
    .line 53
    move-result v7

    .line 54
    invoke-virtual {v5}, Lum1;->c()I

    .line 55
    .line 56
    .line 57
    move-result v5

    .line 58
    invoke-static {v5, v5, v7}, Lj01;->b(III)I

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    invoke-static {v6, v4, v5, v1}, Lqt0;->b(IIII)I

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    add-int/lit8 v2, v2, 0x1

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_0
    iput v1, v0, Loo1;->d:I

    .line 70
    .line 71
    :cond_1
    iget-boolean p0, p0, Lco1;->c:Z

    .line 72
    .line 73
    if-eqz p0, :cond_4

    .line 74
    .line 75
    check-cast p1, Lgn1;

    .line 76
    .line 77
    iget-object p0, p1, Lgn1;->zbb:Lzm1;

    .line 78
    .line 79
    iget-object p0, p0, Lzm1;->a:Lko1;

    .line 80
    .line 81
    iget p1, p0, Lko1;->j:I

    .line 82
    .line 83
    const/4 v0, 0x0

    .line 84
    if-gtz p1, :cond_3

    .line 85
    .line 86
    invoke-virtual {p0}, Lko1;->a()Ljava/util/Set;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 95
    .line 96
    .line 97
    move-result p1

    .line 98
    if-nez p1, :cond_2

    .line 99
    .line 100
    goto :goto_1

    .line 101
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Ljava/util/Map$Entry;

    .line 106
    .line 107
    invoke-static {p0}, Lzm1;->i(Ljava/util/Map$Entry;)I

    .line 108
    .line 109
    .line 110
    throw v0

    .line 111
    :cond_3
    invoke-virtual {p0, v3}, Lko1;->c(I)Llo1;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-static {p0}, Lzm1;->i(Ljava/util/Map$Entry;)I

    .line 116
    .line 117
    .line 118
    throw v0

    .line 119
    :cond_4
    :goto_1
    return v1
.end method

.method public final g(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lco1;->b:Ly62;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    move-object p0, p1

    .line 7
    check-cast p0, Ljn1;

    .line 8
    .line 9
    iget-object p0, p0, Ljn1;->zbc:Loo1;

    .line 10
    .line 11
    iget-boolean v0, p0, Loo1;->e:Z

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Loo1;->e:Z

    .line 17
    .line 18
    :cond_0
    sget-object p0, Lym1;->a:Lkw2;

    .line 19
    .line 20
    check-cast p1, Lgn1;

    .line 21
    .line 22
    iget-object p0, p1, Lgn1;->zbb:Lzm1;

    .line 23
    .line 24
    invoke-virtual {p0}, Lzm1;->d()V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public final h()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object p0, p0, Lco1;->a:Llm1;

    .line 2
    .line 3
    instance-of v0, p0, Ljn1;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    check-cast p0, Ljn1;

    .line 9
    .line 10
    const/4 v0, 0x4

    .line 11
    invoke-virtual {p0, v0, v1}, Ljn1;->i(ILjn1;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Ljn1;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    check-cast p0, Ljn1;

    .line 19
    .line 20
    const/4 v0, 0x5

    .line 21
    invoke-virtual {p0, v0, v1}, Ljn1;->i(ILjn1;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    check-cast p0, Ldn1;

    .line 26
    .line 27
    invoke-virtual {p0}, Ldn1;->d()Llm1;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    return-object p0
.end method

.method public final i(Ljava/lang/Object;Ly31;)V
    .locals 8

    .line 1
    move-object p0, p1

    .line 2
    check-cast p0, Lgn1;

    .line 3
    .line 4
    iget-object p0, p0, Lgn1;->zbb:Lzm1;

    .line 5
    .line 6
    invoke-virtual {p0}, Lzm1;->c()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_2

    .line 15
    .line 16
    check-cast p1, Ljn1;

    .line 17
    .line 18
    iget-object p0, p1, Ljn1;->zbc:Loo1;

    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    :goto_0
    iget v0, p0, Loo1;->a:I

    .line 22
    .line 23
    if-ge p1, v0, :cond_1

    .line 24
    .line 25
    iget-object v0, p0, Loo1;->b:[I

    .line 26
    .line 27
    aget v0, v0, p1

    .line 28
    .line 29
    ushr-int/lit8 v0, v0, 0x3

    .line 30
    .line 31
    iget-object v1, p0, Loo1;->c:[Ljava/lang/Object;

    .line 32
    .line 33
    aget-object v1, v1, p1

    .line 34
    .line 35
    instance-of v2, v1, Lum1;

    .line 36
    .line 37
    iget-object v3, p2, Ly31;->j:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v3, Lvm1;

    .line 40
    .line 41
    const/16 v4, 0x1a

    .line 42
    .line 43
    const/16 v5, 0xc

    .line 44
    .line 45
    const/4 v6, 0x2

    .line 46
    const/16 v7, 0xb

    .line 47
    .line 48
    if-eqz v2, :cond_0

    .line 49
    .line 50
    check-cast v1, Lum1;

    .line 51
    .line 52
    invoke-virtual {v3, v7}, Lvm1;->p(I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v3, v6, v0}, Lvm1;->o(II)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v3, v4}, Lvm1;->p(I)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v3, v1}, Lvm1;->f(Lum1;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3, v5}, Lvm1;->p(I)V

    .line 65
    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_0
    check-cast v1, Llm1;

    .line 69
    .line 70
    invoke-virtual {v3, v7}, Lvm1;->p(I)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3, v6, v0}, Lvm1;->o(II)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v3, v4}, Lvm1;->p(I)V

    .line 77
    .line 78
    .line 79
    check-cast v1, Ljn1;

    .line 80
    .line 81
    invoke-virtual {v1}, Ljn1;->j()I

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    invoke-virtual {v3, v0}, Lvm1;->p(I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1, v3}, Ljn1;->h(Lvm1;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v3, v5}, Lvm1;->p(I)V

    .line 92
    .line 93
    .line 94
    :goto_1
    add-int/lit8 p1, p1, 0x1

    .line 95
    .line 96
    goto :goto_0

    .line 97
    :cond_1
    return-void

    .line 98
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    check-cast p0, Ljava/util/Map$Entry;

    .line 103
    .line 104
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    check-cast p0, Lhn1;

    .line 109
    .line 110
    const/4 p0, 0x0

    .line 111
    throw p0
.end method
