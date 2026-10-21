.class public final Ll60;
.super Lo;


# instance fields
.field public c:Ln;

.field public j:Lj60;

.field public k:Ls3;

.field public l:Ls;


# direct methods
.method public static i(Lc0;Z)Ll60;
    .locals 7

    .line 1
    sget-object v0, Ly;->j:Lc;

    .line 2
    .line 3
    invoke-virtual {v0, p0, p1}, Le0;->g(Lc0;Z)Lv;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ly;

    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    if-eqz p0, :cond_7

    .line 11
    .line 12
    new-instance v0, Ll60;

    .line 13
    .line 14
    invoke-static {p0}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    invoke-virtual {p0, v1}, Ly;->w(I)Lh;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    check-cast v2, Ln;

    .line 27
    .line 28
    iput-object v2, v0, Ll60;->c:Ln;

    .line 29
    .line 30
    const/4 v2, 0x1

    .line 31
    invoke-virtual {p0, v2}, Ly;->w(I)Lh;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    const/4 v4, 0x3

    .line 36
    const/4 v5, 0x2

    .line 37
    if-eqz v3, :cond_5

    .line 38
    .line 39
    instance-of v6, v3, Lj60;

    .line 40
    .line 41
    if-eqz v6, :cond_0

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_0
    instance-of v6, v3, Ly;

    .line 45
    .line 46
    if-eqz v6, :cond_4

    .line 47
    .line 48
    new-instance v6, Lj60;

    .line 49
    .line 50
    check-cast v3, Ly;

    .line 51
    .line 52
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v3, v1}, Ly;->w(I)Lh;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    check-cast v1, Ls;

    .line 60
    .line 61
    iput-object v1, v6, Lj60;->c:Ls;

    .line 62
    .line 63
    invoke-virtual {v3}, Ly;->size()I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-eq v1, v2, :cond_6

    .line 68
    .line 69
    if-eq v1, v5, :cond_2

    .line 70
    .line 71
    if-ne v1, v4, :cond_1

    .line 72
    .line 73
    invoke-virtual {v3, v2}, Ly;->w(I)Lh;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    check-cast p1, Ll;

    .line 78
    .line 79
    iput-object p1, v6, Lj60;->j:Ll;

    .line 80
    .line 81
    invoke-virtual {v3, v5}, Ly;->w(I)Lh;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    :goto_0
    invoke-static {p1}, Laj0;->i(Lh;)Laj0;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    iput-object p1, v6, Lj60;->k:Laj0;

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_1
    const-string p0, "Invalid KEKIdentifier"

    .line 93
    .line 94
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    return-object p1

    .line 98
    :cond_2
    invoke-virtual {v3, v2}, Ly;->w(I)Lh;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    instance-of p1, p1, Ll;

    .line 103
    .line 104
    if-eqz p1, :cond_3

    .line 105
    .line 106
    invoke-virtual {v3, v2}, Ly;->w(I)Lh;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    check-cast p1, Ll;

    .line 111
    .line 112
    iput-object p1, v6, Lj60;->j:Ll;

    .line 113
    .line 114
    goto :goto_2

    .line 115
    :cond_3
    invoke-virtual {v3, v2}, Ly;->w(I)Lh;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    goto :goto_0

    .line 120
    :cond_4
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    const-string v0, "Invalid KEKIdentifier: "

    .line 129
    .line 130
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    return-object p1

    .line 138
    :cond_5
    :goto_1
    move-object v6, v3

    .line 139
    check-cast v6, Lj60;

    .line 140
    .line 141
    :cond_6
    :goto_2
    iput-object v6, v0, Ll60;->j:Lj60;

    .line 142
    .line 143
    invoke-virtual {p0, v5}, Ly;->w(I)Lh;

    .line 144
    .line 145
    .line 146
    move-result-object p1

    .line 147
    invoke-static {p1}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    iput-object p1, v0, Ll60;->k:Ls3;

    .line 152
    .line 153
    invoke-virtual {p0, v4}, Ly;->w(I)Lh;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    check-cast p0, Ls;

    .line 158
    .line 159
    iput-object p0, v0, Ll60;->l:Ls;

    .line 160
    .line 161
    return-object v0

    .line 162
    :cond_7
    return-object p1
.end method


# virtual methods
.method public final b()Lv;
    .locals 2

    .line 1
    new-instance v0, Li;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    invoke-direct {v0, v1}, Li;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Ll60;->c:Ln;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Ll60;->j:Lj60;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Ll60;->k:Ls3;

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Ll60;->l:Ls;

    .line 23
    .line 24
    invoke-virtual {v0, p0}, Li;->d(Lh;)V

    .line 25
    .line 26
    .line 27
    new-instance p0, Lfl;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 31
    .line 32
    .line 33
    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lfl;->l:I

    .line 35
    .line 36
    return-object p0
.end method
