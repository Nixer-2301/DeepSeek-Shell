.class public final Le1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcv;


# instance fields
.field public final a:Lf1;

.field public final b:Lij0;

.field public c:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lf1;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    const-string v4, "audio/ac3"

    .line 10
    .line 11
    invoke-direct {v0, v3, v1, v2, v4}, Lf1;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Le1;->a:Lf1;

    .line 15
    .line 16
    new-instance v0, Lij0;

    .line 17
    .line 18
    const/16 v1, 0xae2

    .line 19
    .line 20
    invoke-direct {v0, v1}, Lij0;-><init>(I)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Le1;->b:Lij0;

    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Le1;->c:Z

    .line 3
    .line 4
    iget-object p0, p0, Le1;->a:Lf1;

    .line 5
    .line 6
    invoke-virtual {p0}, Lf1;->a()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final b(Lin;)Z
    .locals 12

    .line 1
    new-instance p0, Lij0;

    .line 2
    .line 3
    const/16 v0, 0xa

    .line 4
    .line 5
    invoke-direct {p0, v0}, Lij0;-><init>(I)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    move v2, v1

    .line 10
    :goto_0
    iget-object v3, p0, Lij0;->a:[B

    .line 11
    .line 12
    invoke-virtual {p1, v3, v1, v0, v1}, Lin;->e([BIIZ)Z

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, v1}, Lij0;->F(I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Lij0;->w()I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    const v4, 0x494433

    .line 23
    .line 24
    .line 25
    const/4 v5, 0x3

    .line 26
    if-eq v3, v4, :cond_6

    .line 27
    .line 28
    iput v1, p1, Lin;->f:I

    .line 29
    .line 30
    invoke-virtual {p1, v2, v1}, Lin;->d(IZ)Z

    .line 31
    .line 32
    .line 33
    move v3, v1

    .line 34
    move v4, v2

    .line 35
    :goto_1
    iget-object v6, p0, Lij0;->a:[B

    .line 36
    .line 37
    const/4 v7, 0x6

    .line 38
    invoke-virtual {p1, v6, v1, v7, v1}, Lin;->e([BIIZ)Z

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, v1}, Lij0;->F(I)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Lij0;->A()I

    .line 45
    .line 46
    .line 47
    move-result v6

    .line 48
    const/16 v8, 0xb77

    .line 49
    .line 50
    if-eq v6, v8, :cond_1

    .line 51
    .line 52
    iput v1, p1, Lin;->f:I

    .line 53
    .line 54
    add-int/lit8 v4, v4, 0x1

    .line 55
    .line 56
    sub-int v3, v4, v2

    .line 57
    .line 58
    const/16 v6, 0x2000

    .line 59
    .line 60
    if-lt v3, v6, :cond_0

    .line 61
    .line 62
    goto :goto_3

    .line 63
    :cond_0
    invoke-virtual {p1, v4, v1}, Lin;->d(IZ)Z

    .line 64
    .line 65
    .line 66
    move v3, v1

    .line 67
    goto :goto_1

    .line 68
    :cond_1
    const/4 v6, 0x1

    .line 69
    add-int/2addr v3, v6

    .line 70
    const/4 v8, 0x4

    .line 71
    if-lt v3, v8, :cond_2

    .line 72
    .line 73
    return v6

    .line 74
    :cond_2
    iget-object v9, p0, Lij0;->a:[B

    .line 75
    .line 76
    array-length v10, v9

    .line 77
    const/4 v11, -0x1

    .line 78
    if-ge v10, v7, :cond_3

    .line 79
    .line 80
    move v8, v11

    .line 81
    goto :goto_2

    .line 82
    :cond_3
    const/4 v10, 0x5

    .line 83
    aget-byte v10, v9, v10

    .line 84
    .line 85
    and-int/lit16 v10, v10, 0xf8

    .line 86
    .line 87
    shr-int/2addr v10, v5

    .line 88
    if-le v10, v0, :cond_4

    .line 89
    .line 90
    const/4 v7, 0x2

    .line 91
    aget-byte v8, v9, v7

    .line 92
    .line 93
    and-int/lit8 v8, v8, 0x7

    .line 94
    .line 95
    shl-int/lit8 v8, v8, 0x8

    .line 96
    .line 97
    aget-byte v9, v9, v5

    .line 98
    .line 99
    and-int/lit16 v9, v9, 0xff

    .line 100
    .line 101
    or-int/2addr v8, v9

    .line 102
    add-int/2addr v8, v6

    .line 103
    mul-int/2addr v8, v7

    .line 104
    goto :goto_2

    .line 105
    :cond_4
    aget-byte v6, v9, v8

    .line 106
    .line 107
    and-int/lit16 v8, v6, 0xc0

    .line 108
    .line 109
    shr-int/lit8 v7, v8, 0x6

    .line 110
    .line 111
    and-int/lit8 v6, v6, 0x3f

    .line 112
    .line 113
    invoke-static {v7, v6}, Lmd;->b(II)I

    .line 114
    .line 115
    .line 116
    move-result v8

    .line 117
    :goto_2
    if-ne v8, v11, :cond_5

    .line 118
    .line 119
    :goto_3
    return v1

    .line 120
    :cond_5
    add-int/lit8 v8, v8, -0x6

    .line 121
    .line 122
    invoke-virtual {p1, v8, v1}, Lin;->d(IZ)Z

    .line 123
    .line 124
    .line 125
    goto :goto_1

    .line 126
    :cond_6
    invoke-virtual {p0, v5}, Lij0;->G(I)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {p0}, Lij0;->s()I

    .line 130
    .line 131
    .line 132
    move-result v3

    .line 133
    add-int/lit8 v4, v3, 0xa

    .line 134
    .line 135
    add-int/2addr v2, v4

    .line 136
    invoke-virtual {p1, v3, v1}, Lin;->d(IZ)Z

    .line 137
    .line 138
    .line 139
    goto/16 :goto_0
.end method

.method public final c(Lin;)I
    .locals 6

    .line 1
    iget-object v0, p0, Le1;->b:Lij0;

    .line 2
    .line 3
    iget-object v1, v0, Lij0;->a:[B

    .line 4
    .line 5
    const/16 v2, 0xae2

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-virtual {p1, v1, v3, v2}, Lin;->read([BII)I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    const/4 v1, -0x1

    .line 13
    if-ne p1, v1, :cond_0

    .line 14
    .line 15
    return v1

    .line 16
    :cond_0
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1}, Lij0;->E(I)V

    .line 20
    .line 21
    .line 22
    iget-boolean p1, p0, Le1;->c:Z

    .line 23
    .line 24
    iget-object v1, p0, Le1;->a:Lf1;

    .line 25
    .line 26
    if-nez p1, :cond_1

    .line 27
    .line 28
    const-wide/16 v4, 0x0

    .line 29
    .line 30
    iput-wide v4, v1, Lf1;->o:J

    .line 31
    .line 32
    const/4 p1, 0x1

    .line 33
    iput-boolean p1, p0, Le1;->c:Z

    .line 34
    .line 35
    :cond_1
    invoke-virtual {v1, v0}, Lf1;->b(Lij0;)V

    .line 36
    .line 37
    .line 38
    return v3
.end method

.method public final d(Ldv;)V
    .locals 3

    .line 1
    new-instance v0, Ltz0;

    .line 2
    .line 3
    invoke-direct {v0}, Ltz0;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Le1;->a:Lf1;

    .line 7
    .line 8
    invoke-virtual {p0, p1, v0}, Lf1;->f(Ldv;Ltz0;)V

    .line 9
    .line 10
    .line 11
    invoke-interface {p1}, Ldv;->b()V

    .line 12
    .line 13
    .line 14
    new-instance p0, Lvr0;

    .line 15
    .line 16
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-direct {p0, v0, v1, v2}, Lvr0;-><init>(JI)V

    .line 23
    .line 24
    .line 25
    invoke-interface {p1, p0}, Ldv;->s(Lwr0;)V

    .line 26
    .line 27
    .line 28
    return-void
.end method
