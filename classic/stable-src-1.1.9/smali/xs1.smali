.class public final Lxs1;
.super Ldt1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Lmq1;


# direct methods
.method public constructor <init>(Llq1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lxs1;->c:Lmq1;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    .line 1
    const/16 p0, 0x40

    .line 2
    .line 3
    invoke-static {p0}, Ldt1;->e(B)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .locals 2

    .line 1
    check-cast p1, Ldt1;

    .line 2
    .line 3
    invoke-virtual {p1}, Ldt1;->b()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/16 v1, 0x40

    .line 8
    .line 9
    invoke-static {v1}, Ldt1;->e(B)I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eq v1, v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p1}, Ldt1;->b()I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    sub-int/2addr v1, p0

    .line 20
    return v1

    .line 21
    :cond_0
    check-cast p1, Lxs1;

    .line 22
    .line 23
    iget-object p0, p0, Lxs1;->c:Lmq1;

    .line 24
    .line 25
    invoke-virtual {p0}, Lmq1;->b()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    iget-object p1, p1, Lxs1;->c:Lmq1;

    .line 30
    .line 31
    invoke-virtual {p1}, Lmq1;->b()I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eq v0, v1, :cond_1

    .line 36
    .line 37
    invoke-virtual {p0}, Lmq1;->b()I

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    invoke-virtual {p1}, Lmq1;->b()I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    sub-int/2addr p0, p1

    .line 46
    return p0

    .line 47
    :cond_1
    invoke-virtual {p0}, Lmq1;->m()[B

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p1}, Lmq1;->m()[B

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    sget-object v0, Ll03;->a:Lk03;

    .line 56
    .line 57
    invoke-virtual {v0, p0, p1}, Lk03;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    .line 58
    .line 59
    .line 60
    move-result p0

    .line 61
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    if-ne p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_0
    const/4 v0, 0x0

    .line 6
    if-nez p1, :cond_1

    .line 7
    .line 8
    return v0

    .line 9
    :cond_1
    const-class v1, Lxs1;

    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    if-eq v1, v2, :cond_2

    .line 16
    .line 17
    return v0

    .line 18
    :cond_2
    check-cast p1, Lxs1;

    .line 19
    .line 20
    iget-object p0, p0, Lxs1;->c:Lmq1;

    .line 21
    .line 22
    iget-object p1, p1, Lxs1;->c:Lmq1;

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Lmq1;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    return p0
.end method

.method public final hashCode()I
    .locals 1

    .line 1
    const/16 v0, 0x40

    .line 2
    .line 3
    invoke-static {v0}, Ldt1;->e(B)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget-object p0, p0, Lxs1;->c:Lmq1;

    .line 12
    .line 13
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 14

    .line 1
    sget-object v0, Lh03;->e:Lf03;

    .line 2
    .line 3
    iget-object v1, v0, Lh03;->c:Lh03;

    .line 4
    .line 5
    if-nez v1, :cond_c

    .line 6
    .line 7
    iget-object v1, v0, Lh03;->a:Le03;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    move v3, v2

    .line 11
    :goto_0
    iget-object v4, v1, Le03;->b:[C

    .line 12
    .line 13
    array-length v5, v4

    .line 14
    if-ge v3, v5, :cond_9

    .line 15
    .line 16
    aget-char v6, v4, v3

    .line 17
    .line 18
    const/16 v7, 0x61

    .line 19
    .line 20
    if-lt v6, v7, :cond_8

    .line 21
    .line 22
    const/16 v8, 0x7a

    .line 23
    .line 24
    if-gt v6, v8, :cond_8

    .line 25
    .line 26
    move v3, v2

    .line 27
    :goto_1
    const/16 v6, 0x5a

    .line 28
    .line 29
    const/16 v9, 0x41

    .line 30
    .line 31
    const/4 v10, 0x1

    .line 32
    if-ge v3, v5, :cond_1

    .line 33
    .line 34
    aget-char v11, v4, v3

    .line 35
    .line 36
    if-lt v11, v9, :cond_0

    .line 37
    .line 38
    if-gt v11, v6, :cond_0

    .line 39
    .line 40
    move v3, v10

    .line 41
    goto :goto_2

    .line 42
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    move v3, v2

    .line 46
    :goto_2
    xor-int/2addr v3, v10

    .line 47
    const-string v5, "Cannot call upperCase() on a mixed-case alphabet"

    .line 48
    .line 49
    invoke-static {v5, v3}, Lai2;->c(Ljava/lang/String;Z)V

    .line 50
    .line 51
    .line 52
    array-length v3, v4

    .line 53
    new-array v3, v3, [C

    .line 54
    .line 55
    :goto_3
    array-length v5, v4

    .line 56
    if-ge v2, v5, :cond_3

    .line 57
    .line 58
    aget-char v5, v4, v2

    .line 59
    .line 60
    if-lt v5, v7, :cond_2

    .line 61
    .line 62
    if-gt v5, v8, :cond_2

    .line 63
    .line 64
    xor-int/lit8 v5, v5, 0x20

    .line 65
    .line 66
    :cond_2
    int-to-char v5, v5

    .line 67
    aput-char v5, v3, v2

    .line 68
    .line 69
    add-int/lit8 v2, v2, 0x1

    .line 70
    .line 71
    goto :goto_3

    .line 72
    :cond_3
    iget-object v2, v1, Le03;->a:Ljava/lang/String;

    .line 73
    .line 74
    new-instance v4, Le03;

    .line 75
    .line 76
    const-string v5, ".upperCase()"

    .line 77
    .line 78
    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    invoke-direct {v4, v2, v3}, Le03;-><init>(Ljava/lang/String;[C)V

    .line 83
    .line 84
    .line 85
    iget-boolean v2, v1, Le03;->h:Z

    .line 86
    .line 87
    if-eqz v2, :cond_a

    .line 88
    .line 89
    iget-boolean v2, v4, Le03;->h:Z

    .line 90
    .line 91
    if-eqz v2, :cond_4

    .line 92
    .line 93
    goto :goto_6

    .line 94
    :cond_4
    iget-object v2, v4, Le03;->g:[B

    .line 95
    .line 96
    array-length v3, v2

    .line 97
    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    :goto_4
    if-gt v9, v6, :cond_7

    .line 102
    .line 103
    or-int/lit8 v5, v9, 0x20

    .line 104
    .line 105
    aget-byte v7, v2, v9

    .line 106
    .line 107
    aget-byte v8, v2, v5

    .line 108
    .line 109
    const/4 v11, -0x1

    .line 110
    if-ne v7, v11, :cond_5

    .line 111
    .line 112
    aput-byte v8, v3, v9

    .line 113
    .line 114
    goto :goto_5

    .line 115
    :cond_5
    int-to-char v12, v9

    .line 116
    int-to-char v13, v5

    .line 117
    if-ne v8, v11, :cond_6

    .line 118
    .line 119
    aput-byte v7, v3, v5

    .line 120
    .line 121
    :goto_5
    add-int/lit8 v9, v9, 0x1

    .line 122
    .line 123
    goto :goto_4

    .line 124
    :cond_6
    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    invoke-static {v13}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    const-string v0, "Can\'t ignoreCase() since \'%s\' and \'%s\' encode different values"

    .line 137
    .line 138
    invoke-static {v0, p0}, Lci2;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    const/4 p0, 0x0

    .line 146
    return-object p0

    .line 147
    :cond_7
    iget-object v2, v4, Le03;->a:Ljava/lang/String;

    .line 148
    .line 149
    iget-object v4, v4, Le03;->b:[C

    .line 150
    .line 151
    new-instance v5, Le03;

    .line 152
    .line 153
    const-string v6, ".ignoreCase()"

    .line 154
    .line 155
    invoke-virtual {v2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v2

    .line 159
    invoke-direct {v5, v2, v4, v3, v10}, Le03;-><init>(Ljava/lang/String;[C[BZ)V

    .line 160
    .line 161
    .line 162
    move-object v4, v5

    .line 163
    goto :goto_6

    .line 164
    :cond_8
    add-int/lit8 v3, v3, 0x1

    .line 165
    .line 166
    goto/16 :goto_0

    .line 167
    .line 168
    :cond_9
    move-object v4, v1

    .line 169
    :cond_a
    :goto_6
    if-ne v4, v1, :cond_b

    .line 170
    .line 171
    move-object v1, v0

    .line 172
    goto :goto_7

    .line 173
    :cond_b
    new-instance v1, Lf03;

    .line 174
    .line 175
    invoke-direct {v1, v4}, Lf03;-><init>(Le03;)V

    .line 176
    .line 177
    .line 178
    :goto_7
    iput-object v1, v0, Lh03;->c:Lh03;

    .line 179
    .line 180
    :cond_c
    iget-object p0, p0, Lxs1;->c:Lmq1;

    .line 181
    .line 182
    invoke-virtual {p0}, Lmq1;->m()[B

    .line 183
    .line 184
    .line 185
    move-result-object p0

    .line 186
    array-length v0, p0

    .line 187
    invoke-virtual {v1, v0, p0}, Lh03;->c(I[B)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object p0

    .line 191
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 192
    .line 193
    .line 194
    move-result v0

    .line 195
    new-instance v1, Ljava/lang/StringBuilder;

    .line 196
    .line 197
    add-int/lit8 v0, v0, 0x3

    .line 198
    .line 199
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 200
    .line 201
    .line 202
    const-string v0, "h\'"

    .line 203
    .line 204
    const-string v2, "\'"

    .line 205
    .line 206
    invoke-static {v1, v0, p0, v2}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object p0

    .line 210
    return-object p0
.end method
