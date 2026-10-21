.class public final Lop2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public c:Ljava/lang/String;

.field public j:I

.field public final k:Ljava/lang/String;

.field public final l:Z

.field public m:I

.field public n:I

.field public final synthetic o:Lpo2;


# direct methods
.method public constructor <init>(Luv;Ljava/lang/String;Lpo2;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lop2;->o:Lpo2;

    .line 5
    .line 6
    const/4 p3, 0x2

    .line 7
    iput p3, p0, Lop2;->j:I

    .line 8
    .line 9
    const/4 p3, 0x0

    .line 10
    iput p3, p0, Lop2;->m:I

    .line 11
    .line 12
    iget-boolean p1, p1, Luv;->a:Z

    .line 13
    .line 14
    iput-boolean p1, p0, Lop2;->l:Z

    .line 15
    .line 16
    const p1, 0x7fffffff

    .line 17
    .line 18
    .line 19
    iput p1, p0, Lop2;->n:I

    .line 20
    .line 21
    iput-object p2, p0, Lop2;->k:Ljava/lang/String;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 11

    .line 1
    iget v0, p0, Lop2;->j:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x4

    .line 5
    if-eq v0, v2, :cond_e

    .line 6
    .line 7
    add-int/lit8 v3, v0, -0x1

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    if-eqz v0, :cond_d

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    if-eqz v3, :cond_c

    .line 14
    .line 15
    const/4 v5, 0x2

    .line 16
    if-eq v3, v5, :cond_b

    .line 17
    .line 18
    iput v2, p0, Lop2;->j:I

    .line 19
    .line 20
    iget v2, p0, Lop2;->m:I

    .line 21
    .line 22
    :cond_0
    :goto_0
    iget v3, p0, Lop2;->m:I

    .line 23
    .line 24
    const/4 v5, 0x3

    .line 25
    const/4 v6, -0x1

    .line 26
    if-eq v3, v6, :cond_a

    .line 27
    .line 28
    iget-object v7, p0, Lop2;->k:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 31
    .line 32
    .line 33
    move-result v8

    .line 34
    invoke-static {v3, v8}, Lai2;->f(II)V

    .line 35
    .line 36
    .line 37
    :goto_1
    if-ge v3, v8, :cond_2

    .line 38
    .line 39
    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    .line 40
    .line 41
    .line 42
    move-result v9

    .line 43
    iget-object v10, p0, Lop2;->o:Lpo2;

    .line 44
    .line 45
    iget-char v10, v10, Lpo2;->a:C

    .line 46
    .line 47
    if-ne v9, v10, :cond_1

    .line 48
    .line 49
    goto :goto_2

    .line 50
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_2
    move v3, v6

    .line 54
    :goto_2
    if-ne v3, v6, :cond_3

    .line 55
    .line 56
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    iput v6, p0, Lop2;->m:I

    .line 61
    .line 62
    move v8, v6

    .line 63
    goto :goto_3

    .line 64
    :cond_3
    add-int/lit8 v8, v3, 0x1

    .line 65
    .line 66
    iput v8, p0, Lop2;->m:I

    .line 67
    .line 68
    :goto_3
    if-ne v8, v2, :cond_4

    .line 69
    .line 70
    add-int/lit8 v8, v8, 0x1

    .line 71
    .line 72
    iput v8, p0, Lop2;->m:I

    .line 73
    .line 74
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    if-le v8, v3, :cond_0

    .line 79
    .line 80
    iput v6, p0, Lop2;->m:I

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_4
    if-ge v2, v3, :cond_5

    .line 84
    .line 85
    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    .line 86
    .line 87
    .line 88
    :cond_5
    if-ge v2, v3, :cond_6

    .line 89
    .line 90
    add-int/lit8 v8, v3, -0x1

    .line 91
    .line 92
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    .line 93
    .line 94
    .line 95
    :cond_6
    iget-boolean v8, p0, Lop2;->l:Z

    .line 96
    .line 97
    if-eqz v8, :cond_7

    .line 98
    .line 99
    if-ne v2, v3, :cond_7

    .line 100
    .line 101
    iget v2, p0, Lop2;->m:I

    .line 102
    .line 103
    goto :goto_0

    .line 104
    :cond_7
    iget v4, p0, Lop2;->n:I

    .line 105
    .line 106
    if-ne v4, v0, :cond_8

    .line 107
    .line 108
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    iput v6, p0, Lop2;->m:I

    .line 113
    .line 114
    if-le v3, v2, :cond_9

    .line 115
    .line 116
    add-int/lit8 v4, v3, -0x1

    .line 117
    .line 118
    invoke-virtual {v7, v4}, Ljava/lang/String;->charAt(I)C

    .line 119
    .line 120
    .line 121
    goto :goto_4

    .line 122
    :cond_8
    add-int/2addr v4, v6

    .line 123
    iput v4, p0, Lop2;->n:I

    .line 124
    .line 125
    :cond_9
    :goto_4
    invoke-virtual {v7, v2, v3}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    .line 126
    .line 127
    .line 128
    move-result-object v2

    .line 129
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v4

    .line 133
    goto :goto_5

    .line 134
    :cond_a
    iput v5, p0, Lop2;->j:I

    .line 135
    .line 136
    :goto_5
    iput-object v4, p0, Lop2;->c:Ljava/lang/String;

    .line 137
    .line 138
    iget v2, p0, Lop2;->j:I

    .line 139
    .line 140
    if-eq v2, v5, :cond_b

    .line 141
    .line 142
    iput v0, p0, Lop2;->j:I

    .line 143
    .line 144
    return v0

    .line 145
    :cond_b
    return v1

    .line 146
    :cond_c
    return v0

    .line 147
    :cond_d
    throw v4

    .line 148
    :cond_e
    invoke-static {}, Lyf0;->n()V

    .line 149
    .line 150
    .line 151
    return v1
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lop2;->hasNext()Z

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
    iput v0, p0, Lop2;->j:I

    .line 9
    .line 10
    iget-object v0, p0, Lop2;->c:Ljava/lang/String;

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    iput-object v1, p0, Lop2;->c:Ljava/lang/String;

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

.method public final remove()V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 4
    .line 5
    .line 6
    throw p0
.end method
