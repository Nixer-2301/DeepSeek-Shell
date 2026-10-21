.class public final Lxu0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:I

.field public b:Ljava/lang/Object;

.field public c:I

.field public d:I

.field public e:J

.field public f:Z

.field public g:J

.field public final synthetic h:Lav0;


# direct methods
.method public constructor <init>(Lav0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lxu0;->h:Lav0;

    .line 5
    .line 6
    iput p2, p0, Lxu0;->a:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 14

    .line 1
    iget-object v0, p0, Lxu0;->h:Lav0;

    .line 2
    .line 3
    iget-object v1, v0, Lav0;->f:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Ltw0;

    .line 6
    .line 7
    iget-object v2, v0, Lav0;->a:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Lqu;

    .line 10
    .line 11
    invoke-virtual {v2}, Lqu;->o()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    const/4 v4, 0x3

    .line 16
    const/4 v5, 0x2

    .line 17
    if-ne v3, v4, :cond_4

    .line 18
    .line 19
    invoke-virtual {v2}, Lqu;->n()Z

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-eqz v3, :cond_4

    .line 24
    .line 25
    invoke-virtual {v2}, Lqu;->C()V

    .line 26
    .line 27
    .line 28
    iget-object v3, v2, Lqu;->Y:Ldk0;

    .line 29
    .line 30
    iget v3, v3, Ldk0;->n:I

    .line 31
    .line 32
    if-nez v3, :cond_4

    .line 33
    .line 34
    invoke-virtual {v2}, Lqu;->k()Lzx0;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    if-eqz v4, :cond_0

    .line 43
    .line 44
    const/4 v4, 0x0

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    invoke-virtual {v2}, Lqu;->h()I

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    invoke-virtual {v3, v4}, Lzx0;->l(I)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    :goto_0
    invoke-virtual {v2}, Lqu;->e()I

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    invoke-virtual {v2}, Lqu;->f()I

    .line 59
    .line 60
    .line 61
    move-result v7

    .line 62
    invoke-virtual {v2}, Lqu;->i()J

    .line 63
    .line 64
    .line 65
    move-result-wide v8

    .line 66
    if-eqz v4, :cond_1

    .line 67
    .line 68
    const/4 v2, -0x1

    .line 69
    if-ne v6, v2, :cond_1

    .line 70
    .line 71
    iget-object v2, v0, Lav0;->e:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v2, Lxx0;

    .line 74
    .line 75
    invoke-virtual {v3, v4, v2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    iget-wide v2, v2, Lxx0;->e:J

    .line 80
    .line 81
    invoke-static {v2, v3}, Lb11;->T(J)J

    .line 82
    .line 83
    .line 84
    move-result-wide v2

    .line 85
    sub-long/2addr v8, v2

    .line 86
    :cond_1
    iget-object v2, v0, Lav0;->d:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast v2, Lrw0;

    .line 89
    .line 90
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 94
    .line 95
    .line 96
    move-result-wide v2

    .line 97
    iget-boolean v10, p0, Lxu0;->f:Z

    .line 98
    .line 99
    iget v11, p0, Lxu0;->a:I

    .line 100
    .line 101
    if-eqz v10, :cond_3

    .line 102
    .line 103
    iget-object v10, p0, Lxu0;->b:Ljava/lang/Object;

    .line 104
    .line 105
    invoke-static {v4, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    move-result v10

    .line 109
    if-eqz v10, :cond_3

    .line 110
    .line 111
    iget v10, p0, Lxu0;->c:I

    .line 112
    .line 113
    if-ne v6, v10, :cond_3

    .line 114
    .line 115
    iget v10, p0, Lxu0;->d:I

    .line 116
    .line 117
    if-ne v7, v10, :cond_3

    .line 118
    .line 119
    iget-wide v12, p0, Lxu0;->e:J

    .line 120
    .line 121
    cmp-long v10, v8, v12

    .line 122
    .line 123
    if-nez v10, :cond_3

    .line 124
    .line 125
    iget-wide v6, p0, Lxu0;->g:J

    .line 126
    .line 127
    sub-long/2addr v2, v6

    .line 128
    int-to-long v6, v11

    .line 129
    cmp-long p0, v2, v6

    .line 130
    .line 131
    if-ltz p0, :cond_2

    .line 132
    .line 133
    iget-object p0, v0, Lav0;->c:Ljava/lang/Object;

    .line 134
    .line 135
    check-cast p0, Llu;

    .line 136
    .line 137
    new-instance v0, Lbv0;

    .line 138
    .line 139
    invoke-direct {v0, v5, v11}, Lbv0;-><init>(II)V

    .line 140
    .line 141
    .line 142
    iget-object p0, p0, Llu;->c:Lqu;

    .line 143
    .line 144
    new-instance v1, Lzt;

    .line 145
    .line 146
    const/16 v2, 0x3eb

    .line 147
    .line 148
    invoke-direct {v1, v5, v0, v2}, Lzt;-><init>(ILjava/lang/Exception;I)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0, v1}, Lqu;->y(Lzt;)V

    .line 152
    .line 153
    .line 154
    :cond_2
    return-void

    .line 155
    :cond_3
    const/4 v0, 0x1

    .line 156
    iput-boolean v0, p0, Lxu0;->f:Z

    .line 157
    .line 158
    iput-wide v2, p0, Lxu0;->g:J

    .line 159
    .line 160
    iput-object v4, p0, Lxu0;->b:Ljava/lang/Object;

    .line 161
    .line 162
    iput v6, p0, Lxu0;->c:I

    .line 163
    .line 164
    iput v7, p0, Lxu0;->d:I

    .line 165
    .line 166
    iput-wide v8, p0, Lxu0;->e:J

    .line 167
    .line 168
    invoke-virtual {v1, v5}, Ltw0;->f(I)V

    .line 169
    .line 170
    .line 171
    iget-object p0, v1, Ltw0;->a:Landroid/os/Handler;

    .line 172
    .line 173
    int-to-long v0, v11

    .line 174
    invoke-virtual {p0, v5, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 175
    .line 176
    .line 177
    return-void

    .line 178
    :cond_4
    iget-boolean v0, p0, Lxu0;->f:Z

    .line 179
    .line 180
    if-eqz v0, :cond_5

    .line 181
    .line 182
    invoke-virtual {v1, v5}, Ltw0;->f(I)V

    .line 183
    .line 184
    .line 185
    :cond_5
    const/4 v0, 0x0

    .line 186
    iput-boolean v0, p0, Lxu0;->f:Z

    .line 187
    .line 188
    return-void
.end method
