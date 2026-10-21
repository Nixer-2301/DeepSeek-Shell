.class public final Lm00;
.super Lo;


# instance fields
.field public final c:Lr;

.field public final j:Lev0;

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
    invoke-static {v0}, Lr;->u(Lh;)Lr;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iput-object v0, p0, Lm00;->c:Lr;

    .line 23
    .line 24
    invoke-virtual {p1, v2}, Ly;->w(I)Lh;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-static {p1}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-object p1, p1, Ls;->c:[B

    .line 33
    .line 34
    iput-object p1, p0, Lm00;->k:[B

    .line 35
    .line 36
    iput-object v1, p0, Lm00;->j:Lev0;

    .line 37
    .line 38
    return-void

    .line 39
    :cond_0
    invoke-virtual {p1}, Ly;->size()I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    const/4 v5, 0x3

    .line 44
    if-ne v0, v5, :cond_1

    .line 45
    .line 46
    invoke-virtual {p1, v3}, Ly;->w(I)Lh;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-static {v0}, Lr;->u(Lh;)Lr;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    iput-object v0, p0, Lm00;->c:Lr;

    .line 55
    .line 56
    invoke-virtual {p1, v2}, Ly;->w(I)Lh;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-static {v0}, Lc0;->s(Lh;)Lc0;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-static {v0, v3}, Ly;->u(Lc0;Z)Ly;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    invoke-static {v0}, Lev0;->i(Lh;)Lev0;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    iput-object v0, p0, Lm00;->j:Lev0;

    .line 73
    .line 74
    invoke-virtual {p1, v4}, Ly;->w(I)Lh;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    invoke-static {p1}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    iget-object p1, p1, Ls;->c:[B

    .line 83
    .line 84
    iput-object p1, p0, Lm00;->k:[B

    .line 85
    .line 86
    return-void

    .line 87
    :cond_1
    const-string p0, "unknown sequence length: "

    .line 88
    .line 89
    invoke-virtual {p1}, Ly;->size()I

    .line 90
    .line 91
    .line 92
    move-result p1

    .line 93
    invoke-static {p1, p0}, Lw9;->b(ILjava/lang/String;)V

    .line 94
    .line 95
    .line 96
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
    iget-object v1, p0, Lm00;->c:Lr;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lm00;->j:Lev0;

    .line 13
    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    new-instance v2, Lyb;

    .line 17
    .line 18
    const/4 v3, 0x1

    .line 19
    const/4 v4, 0x0

    .line 20
    invoke-direct {v2, v4, v4, v1, v3}, Lyb;-><init>(ZILh;I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v2}, Li;->d(Lh;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    new-instance v1, Lcl;

    .line 27
    .line 28
    iget-object p0, p0, Lm00;->k:[B

    .line 29
    .line 30
    invoke-direct {v1, p0}, Ls;-><init>([B)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 34
    .line 35
    .line 36
    new-instance p0, Lfl;

    .line 37
    .line 38
    const/4 v1, 0x0

    .line 39
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 40
    .line 41
    .line 42
    const/4 v0, -0x1

    .line 43
    iput v0, p0, Lfl;->l:I

    .line 44
    .line 45
    return-object p0
.end method
