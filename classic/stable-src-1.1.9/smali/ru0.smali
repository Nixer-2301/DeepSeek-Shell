.class public final Lru0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lp01;

.field public b:[I

.field public c:I

.field public d:I

.field public e:Z

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public final j:[C


# direct methods
.method public constructor <init>(Lp01;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lru0;->d:I

    .line 6
    .line 7
    iput v0, p0, Lru0;->f:I

    .line 8
    .line 9
    iput v0, p0, Lru0;->g:I

    .line 10
    .line 11
    iput v0, p0, Lru0;->h:I

    .line 12
    .line 13
    iput v0, p0, Lru0;->i:I

    .line 14
    .line 15
    new-array v1, v0, [I

    .line 16
    .line 17
    iput-object v1, p0, Lru0;->b:[I

    .line 18
    .line 19
    iput v0, p0, Lru0;->c:I

    .line 20
    .line 21
    iput-object p1, p0, Lru0;->a:Lp01;

    .line 22
    .line 23
    iput-boolean v0, p0, Lru0;->e:Z

    .line 24
    .line 25
    const/16 p1, 0x401

    .line 26
    .line 27
    new-array p1, p1, [C

    .line 28
    .line 29
    iput-object p1, p0, Lru0;->j:[C

    .line 30
    .line 31
    return-void
.end method


# virtual methods
.method public final a(I)Z
    .locals 10

    .line 1
    iget-boolean v0, p0, Lru0;->e:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    if-nez v0, :cond_a

    .line 6
    .line 7
    iget v0, p0, Lru0;->d:I

    .line 8
    .line 9
    add-int/2addr v0, p1

    .line 10
    iget v3, p0, Lru0;->c:I

    .line 11
    .line 12
    if-lt v0, v3, :cond_a

    .line 13
    .line 14
    iget-object v0, p0, Lru0;->a:Lp01;

    .line 15
    .line 16
    iget-object v3, p0, Lru0;->j:[C

    .line 17
    .line 18
    const/16 v4, 0x400

    .line 19
    .line 20
    :try_start_0
    invoke-virtual {v0, v3, v2, v4}, Lp01;->read([CII)I

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    if-lez v4, :cond_9

    .line 25
    .line 26
    iget v5, p0, Lru0;->c:I

    .line 27
    .line 28
    iget v6, p0, Lru0;->d:I

    .line 29
    .line 30
    sub-int v7, v5, v6

    .line 31
    .line 32
    iget-object v8, p0, Lru0;->b:[I

    .line 33
    .line 34
    add-int/2addr v5, v4

    .line 35
    invoke-static {v8, v6, v5}, Ljava/util/Arrays;->copyOfRange([III)[I

    .line 36
    .line 37
    .line 38
    move-result-object v5

    .line 39
    iput-object v5, p0, Lru0;->b:[I

    .line 40
    .line 41
    add-int/lit8 v5, v4, -0x1

    .line 42
    .line 43
    aget-char v5, v3, v5

    .line 44
    .line 45
    invoke-static {v5}, Ljava/lang/Character;->isHighSurrogate(C)Z

    .line 46
    .line 47
    .line 48
    move-result v5

    .line 49
    if-eqz v5, :cond_1

    .line 50
    .line 51
    invoke-virtual {v0, v3, v4, v1}, Lp01;->read([CII)I

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    const/4 v5, -0x1

    .line 56
    if-ne v0, v5, :cond_0

    .line 57
    .line 58
    iput-boolean v1, p0, Lru0;->e:Z

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 62
    .line 63
    :cond_1
    :goto_0
    const/16 v0, 0x20

    .line 64
    .line 65
    move v6, v0

    .line 66
    move v5, v2

    .line 67
    :goto_1
    if-ge v5, v4, :cond_7

    .line 68
    .line 69
    invoke-static {v3, v5}, Ljava/lang/Character;->codePointAt([CI)I

    .line 70
    .line 71
    .line 72
    move-result v8

    .line 73
    iget-object v9, p0, Lru0;->b:[I

    .line 74
    .line 75
    aput v8, v9, v7

    .line 76
    .line 77
    if-lt v8, v0, :cond_2

    .line 78
    .line 79
    const/16 v9, 0x7e

    .line 80
    .line 81
    if-le v8, v9, :cond_6

    .line 82
    .line 83
    :cond_2
    const/16 v9, 0x9

    .line 84
    .line 85
    if-eq v8, v9, :cond_6

    .line 86
    .line 87
    const/16 v9, 0xa

    .line 88
    .line 89
    if-eq v8, v9, :cond_6

    .line 90
    .line 91
    const/16 v9, 0xd

    .line 92
    .line 93
    if-eq v8, v9, :cond_6

    .line 94
    .line 95
    const/16 v9, 0x85

    .line 96
    .line 97
    if-eq v8, v9, :cond_6

    .line 98
    .line 99
    const/16 v9, 0xa0

    .line 100
    .line 101
    if-lt v8, v9, :cond_3

    .line 102
    .line 103
    const v9, 0xd7ff

    .line 104
    .line 105
    .line 106
    if-le v8, v9, :cond_6

    .line 107
    .line 108
    :cond_3
    const v9, 0xe000

    .line 109
    .line 110
    .line 111
    if-lt v8, v9, :cond_4

    .line 112
    .line 113
    const v9, 0xfffd

    .line 114
    .line 115
    .line 116
    if-le v8, v9, :cond_6

    .line 117
    .line 118
    :cond_4
    const/high16 v9, 0x10000

    .line 119
    .line 120
    if-lt v8, v9, :cond_5

    .line 121
    .line 122
    const v9, 0x10ffff

    .line 123
    .line 124
    .line 125
    if-gt v8, v9, :cond_5

    .line 126
    .line 127
    goto :goto_2

    .line 128
    :cond_5
    move v5, v4

    .line 129
    move v6, v8

    .line 130
    goto :goto_3

    .line 131
    :cond_6
    :goto_2
    invoke-static {v8}, Ljava/lang/Character;->charCount(I)I

    .line 132
    .line 133
    .line 134
    move-result v8

    .line 135
    add-int/2addr v5, v8

    .line 136
    :goto_3
    add-int/lit8 v7, v7, 0x1

    .line 137
    .line 138
    goto :goto_1

    .line 139
    :cond_7
    iput v7, p0, Lru0;->c:I

    .line 140
    .line 141
    iput v2, p0, Lru0;->d:I

    .line 142
    .line 143
    if-ne v6, v0, :cond_8

    .line 144
    .line 145
    goto :goto_4

    .line 146
    :cond_8
    new-instance p0, Lpn0;

    .line 147
    .line 148
    sub-int/2addr v7, v1

    .line 149
    invoke-direct {p0, v7, v6}, Lpn0;-><init>(II)V

    .line 150
    .line 151
    .line 152
    throw p0

    .line 153
    :cond_9
    iput-boolean v1, p0, Lru0;->e:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 154
    .line 155
    goto :goto_4

    .line 156
    :catch_0
    move-exception p0

    .line 157
    new-instance p1, Lj61;

    .line 158
    .line 159
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 160
    .line 161
    .line 162
    throw p1

    .line 163
    :cond_a
    :goto_4
    iget v0, p0, Lru0;->d:I

    .line 164
    .line 165
    add-int/2addr v0, p1

    .line 166
    iget p0, p0, Lru0;->c:I

    .line 167
    .line 168
    if-ge v0, p0, :cond_b

    .line 169
    .line 170
    return v1

    .line 171
    :cond_b
    return v2
.end method

.method public final b(I)V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    if-ge v1, p1, :cond_3

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lru0;->a(I)Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-eqz v2, :cond_3

    .line 10
    .line 11
    iget-object v2, p0, Lru0;->b:[I

    .line 12
    .line 13
    iget v3, p0, Lru0;->d:I

    .line 14
    .line 15
    add-int/lit8 v4, v3, 0x1

    .line 16
    .line 17
    iput v4, p0, Lru0;->d:I

    .line 18
    .line 19
    aget v2, v2, v3

    .line 20
    .line 21
    iget v3, p0, Lru0;->f:I

    .line 22
    .line 23
    add-int/lit8 v3, v3, 0x1

    .line 24
    .line 25
    iput v3, p0, Lru0;->f:I

    .line 26
    .line 27
    iget v3, p0, Lru0;->g:I

    .line 28
    .line 29
    add-int/lit8 v3, v3, 0x1

    .line 30
    .line 31
    iput v3, p0, Lru0;->g:I

    .line 32
    .line 33
    sget-object v3, Lbj;->d:Lbj;

    .line 34
    .line 35
    invoke-virtual {v3, v2}, Lbj;->a(I)Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-nez v3, :cond_1

    .line 40
    .line 41
    const/16 v3, 0xd

    .line 42
    .line 43
    if-ne v2, v3, :cond_0

    .line 44
    .line 45
    invoke-virtual {p0, v0}, Lru0;->a(I)Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_0

    .line 50
    .line 51
    iget-object v3, p0, Lru0;->b:[I

    .line 52
    .line 53
    iget v4, p0, Lru0;->d:I

    .line 54
    .line 55
    aget v3, v3, v4

    .line 56
    .line 57
    const/16 v4, 0xa

    .line 58
    .line 59
    if-eq v3, v4, :cond_0

    .line 60
    .line 61
    goto :goto_1

    .line 62
    :cond_0
    const v3, 0xfeff

    .line 63
    .line 64
    .line 65
    if-eq v2, v3, :cond_2

    .line 66
    .line 67
    iget v2, p0, Lru0;->i:I

    .line 68
    .line 69
    add-int/lit8 v2, v2, 0x1

    .line 70
    .line 71
    iput v2, p0, Lru0;->i:I

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_1
    :goto_1
    iget v2, p0, Lru0;->h:I

    .line 75
    .line 76
    add-int/lit8 v2, v2, 0x1

    .line 77
    .line 78
    iput v2, p0, Lru0;->h:I

    .line 79
    .line 80
    iput v0, p0, Lru0;->i:I

    .line 81
    .line 82
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_3
    return-void
.end method

.method public final c()Lpb0;
    .locals 4

    .line 1
    new-instance v0, Lpb0;

    .line 2
    .line 3
    iget v1, p0, Lru0;->h:I

    .line 4
    .line 5
    iget v2, p0, Lru0;->i:I

    .line 6
    .line 7
    iget-object v3, p0, Lru0;->b:[I

    .line 8
    .line 9
    iget p0, p0, Lru0;->d:I

    .line 10
    .line 11
    invoke-direct {v0, v3, v1, v2, p0}, Lpb0;-><init>([IIII)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public final d()I
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lru0;->a(I)Z

    .line 3
    .line 4
    .line 5
    move-result v1

    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-object v0, p0, Lru0;->b:[I

    .line 9
    .line 10
    iget p0, p0, Lru0;->d:I

    .line 11
    .line 12
    aget p0, v0, p0

    .line 13
    .line 14
    return p0

    .line 15
    :cond_0
    return v0
.end method

.method public final e(I)I
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lru0;->a(I)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lru0;->b:[I

    .line 8
    .line 9
    iget p0, p0, Lru0;->d:I

    .line 10
    .line 11
    add-int/2addr p0, p1

    .line 12
    aget p0, v0, p0

    .line 13
    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public final f(I)Ljava/lang/String;
    .locals 3

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const-string p0, ""

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    invoke-virtual {p0, p1}, Lru0;->a(I)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    iget-object v1, p0, Lru0;->b:[I

    .line 11
    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    new-instance v0, Ljava/lang/String;

    .line 15
    .line 16
    iget p0, p0, Lru0;->d:I

    .line 17
    .line 18
    invoke-direct {v0, v1, p0, p1}, Ljava/lang/String;-><init>([III)V

    .line 19
    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_1
    new-instance v0, Ljava/lang/String;

    .line 23
    .line 24
    iget v2, p0, Lru0;->d:I

    .line 25
    .line 26
    iget p0, p0, Lru0;->c:I

    .line 27
    .line 28
    sub-int/2addr p0, v2

    .line 29
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    invoke-direct {v0, v1, v2, p0}, Ljava/lang/String;-><init>([III)V

    .line 34
    .line 35
    .line 36
    return-object v0
.end method

.method public final g(I)Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lru0;->f(I)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v1, p0, Lru0;->d:I

    .line 6
    .line 7
    add-int/2addr v1, p1

    .line 8
    iput v1, p0, Lru0;->d:I

    .line 9
    .line 10
    iget v1, p0, Lru0;->f:I

    .line 11
    .line 12
    add-int/2addr v1, p1

    .line 13
    iput v1, p0, Lru0;->f:I

    .line 14
    .line 15
    iget v1, p0, Lru0;->g:I

    .line 16
    .line 17
    add-int/2addr v1, p1

    .line 18
    iput v1, p0, Lru0;->g:I

    .line 19
    .line 20
    iget v1, p0, Lru0;->i:I

    .line 21
    .line 22
    add-int/2addr v1, p1

    .line 23
    iput v1, p0, Lru0;->i:I

    .line 24
    .line 25
    return-object v0
.end method
