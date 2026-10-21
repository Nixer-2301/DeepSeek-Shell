.class public final Lk00;
.super Lo;


# instance fields
.field public final c:[B

.field public final j:[B

.field public final k:[B


# direct methods
.method public constructor <init>(Ly;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ly;->size()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x0

    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x0

    .line 11
    const/4 v4, 0x2

    .line 12
    if-ne v0, v4, :cond_0

    .line 13
    .line 14
    invoke-virtual {p1, v3}, Ly;->w(I)Lh;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {v0}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iget-object v0, v0, Ls;->c:[B

    .line 23
    .line 24
    invoke-static {v0}, Low1;->a([B)[B

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iput-object v0, p0, Lk00;->c:[B

    .line 29
    .line 30
    invoke-virtual {p1, v2}, Ly;->w(I)Lh;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-static {p1}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iget-object p1, p1, Ls;->c:[B

    .line 39
    .line 40
    invoke-static {p1}, Low1;->a([B)[B

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iput-object p1, p0, Lk00;->k:[B

    .line 45
    .line 46
    iput-object v1, p0, Lk00;->j:[B

    .line 47
    .line 48
    return-void

    .line 49
    :cond_0
    invoke-virtual {p1}, Ly;->size()I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    const/4 v5, 0x3

    .line 54
    if-ne v0, v5, :cond_1

    .line 55
    .line 56
    invoke-virtual {p1, v3}, Ly;->w(I)Lh;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-static {v0}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    iget-object v0, v0, Ls;->c:[B

    .line 65
    .line 66
    invoke-static {v0}, Low1;->a([B)[B

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    iput-object v0, p0, Lk00;->c:[B

    .line 71
    .line 72
    invoke-virtual {p1, v2}, Ly;->w(I)Lh;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-static {v0}, Lc0;->s(Lh;)Lc0;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    sget-object v1, Ls;->j:Lc;

    .line 81
    .line 82
    invoke-virtual {v1, v0, v3}, Le0;->g(Lc0;Z)Lv;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    check-cast v0, Ls;

    .line 87
    .line 88
    iget-object v0, v0, Ls;->c:[B

    .line 89
    .line 90
    invoke-static {v0}, Low1;->a([B)[B

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    iput-object v0, p0, Lk00;->j:[B

    .line 95
    .line 96
    invoke-virtual {p1, v4}, Ly;->w(I)Lh;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    invoke-static {p1}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    iget-object p1, p1, Ls;->c:[B

    .line 105
    .line 106
    invoke-static {p1}, Low1;->a([B)[B

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    iput-object p1, p0, Lk00;->k:[B

    .line 111
    .line 112
    return-void

    .line 113
    :cond_1
    const-string p0, "unknown sequence length: "

    .line 114
    .line 115
    invoke-virtual {p1}, Ly;->size()I

    .line 116
    .line 117
    .line 118
    move-result p1

    .line 119
    invoke-static {p1, p0}, Lw9;->b(ILjava/lang/String;)V

    .line 120
    .line 121
    .line 122
    throw v1
.end method


# virtual methods
.method public final b()Lv;
    .locals 5

    .line 1
    new-instance v0, Li;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Li;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, Lcl;

    .line 8
    .line 9
    iget-object v2, p0, Lk00;->c:[B

    .line 10
    .line 11
    invoke-direct {v1, v2}, Ls;-><init>([B)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lk00;->j:[B

    .line 18
    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    new-instance v1, Lyb;

    .line 22
    .line 23
    new-instance v3, Lcl;

    .line 24
    .line 25
    invoke-direct {v3, v2}, Ls;-><init>([B)V

    .line 26
    .line 27
    .line 28
    const/4 v2, 0x1

    .line 29
    const/4 v4, 0x0

    .line 30
    invoke-direct {v1, v4, v4, v3, v2}, Lyb;-><init>(ZILh;I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 34
    .line 35
    .line 36
    :cond_0
    new-instance v1, Lcl;

    .line 37
    .line 38
    iget-object p0, p0, Lk00;->k:[B

    .line 39
    .line 40
    invoke-direct {v1, p0}, Ls;-><init>([B)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 44
    .line 45
    .line 46
    new-instance p0, Lfl;

    .line 47
    .line 48
    const/4 v1, 0x0

    .line 49
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 50
    .line 51
    .line 52
    const/4 v0, -0x1

    .line 53
    iput v0, p0, Lfl;->l:I

    .line 54
    .line 55
    return-object p0
.end method
