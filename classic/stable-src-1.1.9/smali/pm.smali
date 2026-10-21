.class public final synthetic Lpm;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lc80;
.implements Lkj;


# instance fields
.field public final synthetic c:J

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lov0;JI)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpm;->k:Ljava/lang/Object;

    iput-wide p2, p0, Lpm;->c:J

    iput p4, p0, Lpm;->j:I

    return-void
.end method

.method public synthetic constructor <init>(Lx3;IJJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lpm;->k:Ljava/lang/Object;

    .line 5
    .line 6
    iput p2, p0, Lpm;->j:I

    .line 7
    .line 8
    iput-wide p3, p0, Lpm;->c:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lpm;->k:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lov0;

    .line 6
    .line 7
    move-object/from16 v2, p1

    .line 8
    .line 9
    check-cast v2, Ljk;

    .line 10
    .line 11
    iget-object v3, v1, Lov0;->c:Lij0;

    .line 12
    .line 13
    iget-object v4, v1, Lov0;->h:Llw;

    .line 14
    .line 15
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    iget-object v4, v2, Ljk;->a:Lv40;

    .line 19
    .line 20
    iget-wide v5, v2, Ljk;->c:J

    .line 21
    .line 22
    new-instance v7, Lw9;

    .line 23
    .line 24
    const/16 v8, 0x11

    .line 25
    .line 26
    invoke-direct {v7, v8}, Lw9;-><init>(I)V

    .line 27
    .line 28
    .line 29
    new-instance v8, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    .line 32
    .line 33
    .line 34
    move-result v9

    .line 35
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->size()I

    .line 39
    .line 40
    .line 41
    move-result v9

    .line 42
    const/4 v10, 0x0

    .line 43
    move v11, v10

    .line 44
    :goto_0
    if-ge v11, v9, :cond_0

    .line 45
    .line 46
    invoke-interface {v4, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v12

    .line 50
    add-int/lit8 v11, v11, 0x1

    .line 51
    .line 52
    invoke-virtual {v7, v12}, Lw9;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v12

    .line 56
    check-cast v12, Landroid/os/Bundle;

    .line 57
    .line 58
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_0
    new-instance v4, Landroid/os/Bundle;

    .line 63
    .line 64
    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 65
    .line 66
    .line 67
    const-string v7, "c"

    .line 68
    .line 69
    invoke-virtual {v4, v7, v8}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 70
    .line 71
    .line 72
    const-string v7, "d"

    .line 73
    .line 74
    invoke-virtual {v4, v7, v5, v6}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    .line 75
    .line 76
    .line 77
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    invoke-virtual {v5, v4}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v5}, Landroid/os/Parcel;->marshall()[B

    .line 85
    .line 86
    .line 87
    move-result-object v4

    .line 88
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 92
    .line 93
    .line 94
    array-length v5, v4

    .line 95
    invoke-virtual {v3, v5, v4}, Lij0;->D(I[B)V

    .line 96
    .line 97
    .line 98
    iget-object v5, v1, Lov0;->a:Lbz0;

    .line 99
    .line 100
    array-length v6, v4

    .line 101
    invoke-interface {v5, v3, v6, v10}, Lbz0;->b(Lij0;II)V

    .line 102
    .line 103
    .line 104
    iget-wide v2, v2, Ljk;->b:J

    .line 105
    .line 106
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    cmp-long v5, v2, v5

    .line 112
    .line 113
    iget-object v6, v1, Lov0;->h:Llw;

    .line 114
    .line 115
    iget-wide v7, v0, Lpm;->c:J

    .line 116
    .line 117
    const-wide v11, 0x7fffffffffffffffL

    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    const/4 v9, 0x1

    .line 123
    if-nez v5, :cond_2

    .line 124
    .line 125
    iget-wide v2, v6, Llw;->t:J

    .line 126
    .line 127
    cmp-long v2, v2, v11

    .line 128
    .line 129
    if-nez v2, :cond_1

    .line 130
    .line 131
    move v10, v9

    .line 132
    :cond_1
    invoke-static {v10}, Lza2;->p(Z)V

    .line 133
    .line 134
    .line 135
    :goto_1
    move-wide v11, v7

    .line 136
    goto :goto_2

    .line 137
    :cond_2
    iget-wide v5, v6, Llw;->t:J

    .line 138
    .line 139
    cmp-long v10, v5, v11

    .line 140
    .line 141
    if-nez v10, :cond_3

    .line 142
    .line 143
    add-long/2addr v7, v2

    .line 144
    goto :goto_1

    .line 145
    :cond_3
    add-long v7, v2, v5

    .line 146
    .line 147
    goto :goto_1

    .line 148
    :goto_2
    iget-object v10, v1, Lov0;->a:Lbz0;

    .line 149
    .line 150
    iget v0, v0, Lpm;->j:I

    .line 151
    .line 152
    or-int/lit8 v13, v0, 0x1

    .line 153
    .line 154
    array-length v14, v4

    .line 155
    const/4 v15, 0x0

    .line 156
    const/16 v16, 0x0

    .line 157
    .line 158
    invoke-interface/range {v10 .. v16}, Lbz0;->a(JIIILaz0;)V

    .line 159
    .line 160
    .line 161
    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lpm;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lx3;

    .line 4
    .line 5
    check-cast p1, Ly3;

    .line 6
    .line 7
    check-cast p1, Lgd0;

    .line 8
    .line 9
    iget-object v1, p1, Lgd0;->h:Ljava/util/HashMap;

    .line 10
    .line 11
    iget-object v2, p1, Lgd0;->i:Ljava/util/HashMap;

    .line 12
    .line 13
    iget-object v3, v0, Lx3;->d:Lmd0;

    .line 14
    .line 15
    if-eqz v3, :cond_2

    .line 16
    .line 17
    iget-object p1, p1, Lgd0;->c:Lwn;

    .line 18
    .line 19
    iget-object v0, v0, Lx3;->b:Lzx0;

    .line 20
    .line 21
    invoke-virtual {p1, v0, v3}, Lwn;->c(Lzx0;Lmd0;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Ljava/lang/Long;

    .line 30
    .line 31
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    check-cast v3, Ljava/lang/Long;

    .line 36
    .line 37
    const-wide/16 v4, 0x0

    .line 38
    .line 39
    if-nez v0, :cond_0

    .line 40
    .line 41
    move-wide v6, v4

    .line 42
    goto :goto_0

    .line 43
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 44
    .line 45
    .line 46
    move-result-wide v6

    .line 47
    :goto_0
    iget-wide v8, p0, Lpm;->c:J

    .line 48
    .line 49
    add-long/2addr v6, v8

    .line 50
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-virtual {v2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    if-nez v3, :cond_1

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 61
    .line 62
    .line 63
    move-result-wide v4

    .line 64
    :goto_1
    iget p0, p0, Lpm;->j:I

    .line 65
    .line 66
    int-to-long v2, p0

    .line 67
    add-long/2addr v4, v2

    .line 68
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    :cond_2
    return-void
.end method
