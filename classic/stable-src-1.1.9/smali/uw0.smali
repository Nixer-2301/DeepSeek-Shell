.class public final Luw0;
.super Lo;


# instance fields
.field public c:Ly;

.field public j:Ln;

.field public k:Ln;

.field public l:Ls3;

.field public m:Lb61;

.field public n:Lvx0;

.field public o:Lvx0;

.field public p:Lb61;

.field public q:Lev0;

.field public r:Luk;

.field public s:Luk;

.field public t:Lbv;


# virtual methods
.method public final b()Lv;
    .locals 15

    .line 1
    iget-object v0, p0, Luw0;->j:Ln;

    .line 2
    .line 3
    iget-object v1, p0, Luw0;->c:Ly;

    .line 4
    .line 5
    const-string v2, "org.bouncycastle.x509.allow_non-der_tbscert"

    .line 6
    .line 7
    invoke-static {v2}, Lwl0;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    if-eqz v3, :cond_6

    .line 12
    .line 13
    invoke-static {v2}, Lwl0;->b(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    goto/16 :goto_2

    .line 20
    .line 21
    :cond_0
    new-instance v1, Li;

    .line 22
    .line 23
    invoke-direct {v1}, Li;-><init>()V

    .line 24
    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    invoke-virtual {v0, v2}, Ln;->r(I)Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    const/4 v4, 0x1

    .line 32
    const/4 v8, 0x1

    .line 33
    if-nez v3, :cond_1

    .line 34
    .line 35
    new-instance v3, Lyb;

    .line 36
    .line 37
    invoke-direct {v3, v8, v2, v0, v4}, Lyb;-><init>(ZILh;I)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, v3}, Li;->d(Lh;)V

    .line 41
    .line 42
    .line 43
    :cond_1
    iget-object v0, p0, Luw0;->k:Ln;

    .line 44
    .line 45
    invoke-virtual {v1, v0}, Li;->d(Lh;)V

    .line 46
    .line 47
    .line 48
    iget-object v0, p0, Luw0;->l:Ls3;

    .line 49
    .line 50
    invoke-virtual {v1, v0}, Li;->d(Lh;)V

    .line 51
    .line 52
    .line 53
    iget-object v0, p0, Luw0;->m:Lb61;

    .line 54
    .line 55
    invoke-virtual {v1, v0}, Li;->d(Lh;)V

    .line 56
    .line 57
    .line 58
    new-instance v0, Li;

    .line 59
    .line 60
    const/4 v6, 0x2

    .line 61
    invoke-direct {v0, v6}, Li;-><init>(I)V

    .line 62
    .line 63
    .line 64
    iget-object v3, p0, Luw0;->n:Lvx0;

    .line 65
    .line 66
    invoke-virtual {v0, v3}, Li;->d(Lh;)V

    .line 67
    .line 68
    .line 69
    iget-object v3, p0, Luw0;->o:Lvx0;

    .line 70
    .line 71
    invoke-virtual {v0, v3}, Li;->d(Lh;)V

    .line 72
    .line 73
    .line 74
    new-instance v3, Lfl;

    .line 75
    .line 76
    invoke-direct {v3, v0, v2}, Lfl;-><init>(Li;I)V

    .line 77
    .line 78
    .line 79
    const/4 v0, -0x1

    .line 80
    iput v0, v3, Lfl;->l:I

    .line 81
    .line 82
    invoke-virtual {v1, v3}, Li;->d(Lh;)V

    .line 83
    .line 84
    .line 85
    iget-object v3, p0, Luw0;->p:Lb61;

    .line 86
    .line 87
    if-eqz v3, :cond_2

    .line 88
    .line 89
    :goto_0
    invoke-virtual {v1, v3}, Li;->d(Lh;)V

    .line 90
    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_2
    new-instance v3, Lfl;

    .line 94
    .line 95
    invoke-direct {v3, v2}, Lfl;-><init>(I)V

    .line 96
    .line 97
    .line 98
    iput v0, v3, Lfl;->l:I

    .line 99
    .line 100
    goto :goto_0

    .line 101
    :goto_1
    iget-object v3, p0, Luw0;->q:Lev0;

    .line 102
    .line 103
    invoke-virtual {v1, v3}, Li;->d(Lh;)V

    .line 104
    .line 105
    .line 106
    iget-object v9, p0, Luw0;->r:Luk;

    .line 107
    .line 108
    const/16 v7, 0x80

    .line 109
    .line 110
    if-eqz v9, :cond_3

    .line 111
    .line 112
    new-instance v5, Lyb;

    .line 113
    .line 114
    const/4 v10, 0x1

    .line 115
    invoke-direct/range {v5 .. v10}, Lyb;-><init>(IIILh;I)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {v1, v5}, Li;->d(Lh;)V

    .line 119
    .line 120
    .line 121
    :cond_3
    iget-object v13, p0, Luw0;->s:Luk;

    .line 122
    .line 123
    if-eqz v13, :cond_4

    .line 124
    .line 125
    new-instance v9, Lyb;

    .line 126
    .line 127
    const/4 v14, 0x1

    .line 128
    move v12, v6

    .line 129
    move v10, v6

    .line 130
    move v11, v7

    .line 131
    invoke-direct/range {v9 .. v14}, Lyb;-><init>(IIILh;I)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v1, v9}, Li;->d(Lh;)V

    .line 135
    .line 136
    .line 137
    :cond_4
    iget-object p0, p0, Luw0;->t:Lbv;

    .line 138
    .line 139
    if-eqz p0, :cond_5

    .line 140
    .line 141
    new-instance v3, Lyb;

    .line 142
    .line 143
    const/4 v5, 0x3

    .line 144
    invoke-direct {v3, v8, v5, p0, v4}, Lyb;-><init>(ZILh;I)V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v1, v3}, Li;->d(Lh;)V

    .line 148
    .line 149
    .line 150
    :cond_5
    new-instance p0, Lfl;

    .line 151
    .line 152
    invoke-direct {p0, v1, v2}, Lfl;-><init>(Li;I)V

    .line 153
    .line 154
    .line 155
    iput v0, p0, Lfl;->l:I

    .line 156
    .line 157
    return-object p0

    .line 158
    :cond_6
    :goto_2
    return-object v1
.end method
