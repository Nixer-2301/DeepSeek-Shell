.class public final Lmf;
.super Lxc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final B:Lgm;

.field public final C:Lij0;

.field public D:Llf;

.field public E:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    const/4 v0, 0x6

    .line 2
    invoke-direct {p0, v0}, Lxc;-><init>(I)V

    .line 3
    .line 4
    .line 5
    new-instance v0, Lgm;

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-direct {v0, v1}, Lgm;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lmf;->B:Lgm;

    .line 12
    .line 13
    new-instance v0, Lij0;

    .line 14
    .line 15
    invoke-direct {v0}, Lij0;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lmf;->C:Lij0;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final D(Llw;)I
    .locals 0

    .line 1
    const-string p0, "application/x-camera-motion"

    .line 2
    .line 3
    iget-object p1, p1, Llw;->o:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    const/4 p1, 0x0

    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x4

    .line 13
    invoke-static {p0, p1, p1, p1}, Lxc;->a(IIII)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0

    .line 18
    :cond_0
    invoke-static {p1, p1, p1, p1}, Lxc;->a(IIII)I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0
.end method

.method public final c(JJ)V
    .locals 9

    .line 1
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lxc;->p()Z

    .line 2
    .line 3
    .line 4
    move-result p3

    .line 5
    if-nez p3, :cond_7

    .line 6
    .line 7
    iget-wide p3, p0, Lmf;->E:J

    .line 8
    .line 9
    const-wide/32 v0, 0x186a0

    .line 10
    .line 11
    .line 12
    add-long/2addr v0, p1

    .line 13
    cmp-long p3, p3, v0

    .line 14
    .line 15
    if-gez p3, :cond_7

    .line 16
    .line 17
    iget-object p3, p0, Lmf;->B:Lgm;

    .line 18
    .line 19
    invoke-virtual {p3}, Lgm;->d()V

    .line 20
    .line 21
    .line 22
    iget-object p4, p0, Lxc;->k:Lm5;

    .line 23
    .line 24
    invoke-virtual {p4}, Lm5;->c()V

    .line 25
    .line 26
    .line 27
    const/4 v0, 0x0

    .line 28
    invoke-virtual {p0, p4, p3, v0}, Lxc;->A(Lm5;Lgm;I)I

    .line 29
    .line 30
    .line 31
    move-result p4

    .line 32
    const/4 v1, -0x4

    .line 33
    if-ne p4, v1, :cond_7

    .line 34
    .line 35
    const/4 p4, 0x4

    .line 36
    invoke-virtual {p3, p4}, Lwd;->c(I)Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_1

    .line 41
    .line 42
    goto/16 :goto_4

    .line 43
    .line 44
    :cond_1
    iget-wide v1, p3, Lgm;->n:J

    .line 45
    .line 46
    iput-wide v1, p0, Lmf;->E:J

    .line 47
    .line 48
    iget-wide v3, p0, Lxc;->t:J

    .line 49
    .line 50
    cmp-long v1, v1, v3

    .line 51
    .line 52
    if-gez v1, :cond_2

    .line 53
    .line 54
    const/4 v1, 0x1

    .line 55
    goto :goto_1

    .line 56
    :cond_2
    move v1, v0

    .line 57
    :goto_1
    iget-object v2, p0, Lmf;->D:Llf;

    .line 58
    .line 59
    if-eqz v2, :cond_0

    .line 60
    .line 61
    if-eqz v1, :cond_3

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_3
    invoke-virtual {p3}, Lgm;->i()V

    .line 65
    .line 66
    .line 67
    iget-object p3, p3, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 68
    .line 69
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 70
    .line 71
    invoke-virtual {p3}, Ljava/nio/Buffer;->remaining()I

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    const/16 v2, 0x10

    .line 76
    .line 77
    if-eq v1, v2, :cond_4

    .line 78
    .line 79
    const/4 p3, 0x0

    .line 80
    goto :goto_3

    .line 81
    :cond_4
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->array()[B

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    invoke-virtual {p3}, Ljava/nio/Buffer;->limit()I

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    iget-object v4, p0, Lmf;->C:Lij0;

    .line 90
    .line 91
    invoke-virtual {v4, v3, v1}, Lij0;->D(I[B)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    .line 95
    .line 96
    .line 97
    move-result p3

    .line 98
    add-int/2addr p3, p4

    .line 99
    invoke-virtual {v4, p3}, Lij0;->F(I)V

    .line 100
    .line 101
    .line 102
    const/4 p3, 0x3

    .line 103
    new-array v1, p3, [F

    .line 104
    .line 105
    :goto_2
    if-ge v0, p3, :cond_5

    .line 106
    .line 107
    invoke-virtual {v4, p4}, Lij0;->e(I)V

    .line 108
    .line 109
    .line 110
    iget-object v3, v4, Lij0;->a:[B

    .line 111
    .line 112
    iget v5, v4, Lij0;->b:I

    .line 113
    .line 114
    add-int/lit8 v6, v5, 0x1

    .line 115
    .line 116
    iput v6, v4, Lij0;->b:I

    .line 117
    .line 118
    aget-byte v7, v3, v5

    .line 119
    .line 120
    and-int/lit16 v7, v7, 0xff

    .line 121
    .line 122
    add-int/lit8 v8, v5, 0x2

    .line 123
    .line 124
    iput v8, v4, Lij0;->b:I

    .line 125
    .line 126
    aget-byte v6, v3, v6

    .line 127
    .line 128
    and-int/lit16 v6, v6, 0xff

    .line 129
    .line 130
    shl-int/lit8 v6, v6, 0x8

    .line 131
    .line 132
    or-int/2addr v6, v7

    .line 133
    add-int/lit8 v7, v5, 0x3

    .line 134
    .line 135
    iput v7, v4, Lij0;->b:I

    .line 136
    .line 137
    aget-byte v8, v3, v8

    .line 138
    .line 139
    and-int/lit16 v8, v8, 0xff

    .line 140
    .line 141
    shl-int/2addr v8, v2

    .line 142
    or-int/2addr v6, v8

    .line 143
    add-int/2addr v5, p4

    .line 144
    iput v5, v4, Lij0;->b:I

    .line 145
    .line 146
    aget-byte v3, v3, v7

    .line 147
    .line 148
    and-int/lit16 v3, v3, 0xff

    .line 149
    .line 150
    shl-int/lit8 v3, v3, 0x18

    .line 151
    .line 152
    or-int/2addr v3, v6

    .line 153
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 154
    .line 155
    .line 156
    move-result v3

    .line 157
    aput v3, v1, v0

    .line 158
    .line 159
    add-int/lit8 v0, v0, 0x1

    .line 160
    .line 161
    goto :goto_2

    .line 162
    :cond_5
    move-object p3, v1

    .line 163
    :goto_3
    if-nez p3, :cond_6

    .line 164
    .line 165
    goto/16 :goto_0

    .line 166
    .line 167
    :cond_6
    iget-object p4, p0, Lmf;->D:Llf;

    .line 168
    .line 169
    iget-wide v0, p0, Lmf;->E:J

    .line 170
    .line 171
    iget-wide v2, p0, Lxc;->s:J

    .line 172
    .line 173
    sub-long/2addr v0, v2

    .line 174
    invoke-interface {p4, v0, v1, p3}, Llf;->a(J[F)V

    .line 175
    .line 176
    .line 177
    goto/16 :goto_0

    .line 178
    .line 179
    :cond_7
    :goto_4
    return-void
.end method

.method public final d()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final g(ILjava/lang/Object;)V
    .locals 1

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    check-cast p2, Llf;

    .line 6
    .line 7
    iput-object p2, p0, Lmf;->D:Llf;

    .line 8
    .line 9
    :cond_0
    return-void
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "CameraMotionRenderer"

    .line 2
    .line 3
    return-object p0
.end method

.method public final r()V
    .locals 0

    .line 1
    iget-object p0, p0, Lmf;->D:Llf;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Llf;->f()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final t(JZZ)V
    .locals 0

    .line 1
    const-wide/high16 p1, -0x8000000000000000L

    .line 2
    .line 3
    iput-wide p1, p0, Lmf;->E:J

    .line 4
    .line 5
    iget-object p0, p0, Lmf;->D:Llf;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    invoke-interface {p0}, Llf;->f()V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method
