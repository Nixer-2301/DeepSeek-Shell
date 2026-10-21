.class public final Lf3;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcv;


# instance fields
.field public final a:Lg3;

.field public final b:Lij0;

.field public final c:Lij0;

.field public final d:Lag;

.field public e:Ldv;

.field public f:J

.field public g:Z

.field public h:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lg3;

    .line 5
    .line 6
    const-string v1, "audio/mp4a-latm"

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    const/4 v3, 0x0

    .line 10
    const/4 v4, 0x1

    .line 11
    invoke-direct {v0, v2, v1, v3, v4}, Lg3;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lf3;->a:Lg3;

    .line 15
    .line 16
    new-instance v0, Lij0;

    .line 17
    .line 18
    const/16 v1, 0x800

    .line 19
    .line 20
    invoke-direct {v0, v1}, Lij0;-><init>(I)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lf3;->b:Lij0;

    .line 24
    .line 25
    const-wide/16 v0, -0x1

    .line 26
    .line 27
    iput-wide v0, p0, Lf3;->f:J

    .line 28
    .line 29
    new-instance v0, Lij0;

    .line 30
    .line 31
    const/16 v1, 0xa

    .line 32
    .line 33
    invoke-direct {v0, v1}, Lij0;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Lf3;->c:Lij0;

    .line 37
    .line 38
    new-instance v1, Lag;

    .line 39
    .line 40
    iget-object v0, v0, Lij0;->a:[B

    .line 41
    .line 42
    array-length v2, v0

    .line 43
    invoke-direct {v1, v0, v2}, Lag;-><init>([BI)V

    .line 44
    .line 45
    .line 46
    iput-object v1, p0, Lf3;->d:Lag;

    .line 47
    .line 48
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lf3;->g:Z

    .line 3
    .line 4
    iget-object p0, p0, Lf3;->a:Lg3;

    .line 5
    .line 6
    invoke-virtual {p0}, Lg3;->a()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final b(Lin;)Z
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, Lf3;->c:Lij0;

    .line 4
    .line 5
    iget-object v3, v2, Lij0;->a:[B

    .line 6
    .line 7
    const/16 v4, 0xa

    .line 8
    .line 9
    invoke-virtual {p1, v3, v0, v4, v0}, Lin;->e([BIIZ)Z

    .line 10
    .line 11
    .line 12
    invoke-virtual {v2, v0}, Lij0;->F(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v2}, Lij0;->w()I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    const v4, 0x494433

    .line 20
    .line 21
    .line 22
    if-eq v3, v4, :cond_5

    .line 23
    .line 24
    iput v0, p1, Lin;->f:I

    .line 25
    .line 26
    invoke-virtual {p1, v1, v0}, Lin;->d(IZ)Z

    .line 27
    .line 28
    .line 29
    iget-wide v3, p0, Lf3;->f:J

    .line 30
    .line 31
    const-wide/16 v5, -0x1

    .line 32
    .line 33
    cmp-long v3, v3, v5

    .line 34
    .line 35
    if-nez v3, :cond_0

    .line 36
    .line 37
    int-to-long v3, v1

    .line 38
    iput-wide v3, p0, Lf3;->f:J

    .line 39
    .line 40
    :cond_0
    move v3, v0

    .line 41
    move v5, v3

    .line 42
    move v4, v1

    .line 43
    :cond_1
    iget-object v6, v2, Lij0;->a:[B

    .line 44
    .line 45
    const/4 v7, 0x2

    .line 46
    invoke-virtual {p1, v6, v0, v7, v0}, Lin;->e([BIIZ)Z

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2, v0}, Lij0;->F(I)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2}, Lij0;->A()I

    .line 53
    .line 54
    .line 55
    move-result v6

    .line 56
    const v7, 0xfff6

    .line 57
    .line 58
    .line 59
    and-int/2addr v6, v7

    .line 60
    const v7, 0xfff0

    .line 61
    .line 62
    .line 63
    if-ne v6, v7, :cond_4

    .line 64
    .line 65
    const/4 v6, 0x1

    .line 66
    add-int/2addr v3, v6

    .line 67
    const/4 v7, 0x4

    .line 68
    if-lt v3, v7, :cond_2

    .line 69
    .line 70
    const/16 v8, 0xbc

    .line 71
    .line 72
    if-le v5, v8, :cond_2

    .line 73
    .line 74
    return v6

    .line 75
    :cond_2
    iget-object v6, v2, Lij0;->a:[B

    .line 76
    .line 77
    invoke-virtual {p1, v6, v0, v7, v0}, Lin;->e([BIIZ)Z

    .line 78
    .line 79
    .line 80
    const/16 v6, 0xe

    .line 81
    .line 82
    iget-object v7, p0, Lf3;->d:Lag;

    .line 83
    .line 84
    invoke-virtual {v7, v6}, Lag;->m(I)V

    .line 85
    .line 86
    .line 87
    const/16 v6, 0xd

    .line 88
    .line 89
    invoke-virtual {v7, v6}, Lag;->g(I)I

    .line 90
    .line 91
    .line 92
    move-result v6

    .line 93
    const/4 v7, 0x6

    .line 94
    if-gt v6, v7, :cond_3

    .line 95
    .line 96
    add-int/lit8 v4, v4, 0x1

    .line 97
    .line 98
    iput v0, p1, Lin;->f:I

    .line 99
    .line 100
    invoke-virtual {p1, v4, v0}, Lin;->d(IZ)Z

    .line 101
    .line 102
    .line 103
    :goto_1
    move v3, v0

    .line 104
    move v5, v3

    .line 105
    goto :goto_2

    .line 106
    :cond_3
    add-int/lit8 v7, v6, -0x6

    .line 107
    .line 108
    invoke-virtual {p1, v7, v0}, Lin;->d(IZ)Z

    .line 109
    .line 110
    .line 111
    add-int/2addr v5, v6

    .line 112
    goto :goto_2

    .line 113
    :cond_4
    add-int/lit8 v4, v4, 0x1

    .line 114
    .line 115
    iput v0, p1, Lin;->f:I

    .line 116
    .line 117
    invoke-virtual {p1, v4, v0}, Lin;->d(IZ)Z

    .line 118
    .line 119
    .line 120
    goto :goto_1

    .line 121
    :goto_2
    sub-int v6, v4, v1

    .line 122
    .line 123
    const/16 v7, 0x2000

    .line 124
    .line 125
    if-lt v6, v7, :cond_1

    .line 126
    .line 127
    return v0

    .line 128
    :cond_5
    const/4 v3, 0x3

    .line 129
    invoke-virtual {v2, v3}, Lij0;->G(I)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v2}, Lij0;->s()I

    .line 133
    .line 134
    .line 135
    move-result v2

    .line 136
    add-int/lit8 v3, v2, 0xa

    .line 137
    .line 138
    add-int/2addr v1, v3

    .line 139
    invoke-virtual {p1, v2, v0}, Lin;->d(IZ)Z

    .line 140
    .line 141
    .line 142
    goto/16 :goto_0
.end method

.method public final c(Lin;)I
    .locals 9

    .line 1
    iget-object v0, p0, Lf3;->e:Ldv;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lf3;->b:Lij0;

    .line 7
    .line 8
    iget-object v1, v0, Lij0;->a:[B

    .line 9
    .line 10
    const/16 v2, 0x800

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    invoke-virtual {p1, v1, v3, v2}, Lin;->read([BII)I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    const/4 v1, 0x1

    .line 18
    const/4 v2, -0x1

    .line 19
    if-ne p1, v2, :cond_0

    .line 20
    .line 21
    move v4, v1

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    move v4, v3

    .line 24
    :goto_0
    iget-boolean v5, p0, Lf3;->h:Z

    .line 25
    .line 26
    if-eqz v5, :cond_1

    .line 27
    .line 28
    goto :goto_1

    .line 29
    :cond_1
    iget-object v5, p0, Lf3;->e:Ldv;

    .line 30
    .line 31
    new-instance v6, Lvr0;

    .line 32
    .line 33
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    invoke-direct {v6, v7, v8, v3}, Lvr0;-><init>(JI)V

    .line 39
    .line 40
    .line 41
    invoke-interface {v5, v6}, Ldv;->s(Lwr0;)V

    .line 42
    .line 43
    .line 44
    iput-boolean v1, p0, Lf3;->h:Z

    .line 45
    .line 46
    :goto_1
    if-eqz v4, :cond_2

    .line 47
    .line 48
    return v2

    .line 49
    :cond_2
    invoke-virtual {v0, v3}, Lij0;->F(I)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, p1}, Lij0;->E(I)V

    .line 53
    .line 54
    .line 55
    iget-boolean p1, p0, Lf3;->g:Z

    .line 56
    .line 57
    iget-object v2, p0, Lf3;->a:Lg3;

    .line 58
    .line 59
    if-nez p1, :cond_3

    .line 60
    .line 61
    const-wide/16 v4, 0x0

    .line 62
    .line 63
    iput-wide v4, v2, Lg3;->u:J

    .line 64
    .line 65
    iput-boolean v1, p0, Lf3;->g:Z

    .line 66
    .line 67
    :cond_3
    invoke-virtual {v2, v0}, Lg3;->b(Lij0;)V

    .line 68
    .line 69
    .line 70
    return v3
.end method

.method public final d(Ldv;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lf3;->e:Ldv;

    .line 2
    .line 3
    new-instance v0, Ltz0;

    .line 4
    .line 5
    invoke-direct {v0}, Ltz0;-><init>()V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lf3;->a:Lg3;

    .line 9
    .line 10
    invoke-virtual {p0, p1, v0}, Lg3;->f(Ldv;Ltz0;)V

    .line 11
    .line 12
    .line 13
    invoke-interface {p1}, Ldv;->b()V

    .line 14
    .line 15
    .line 16
    return-void
.end method
