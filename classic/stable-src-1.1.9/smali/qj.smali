.class public final Lqj;
.super Lo;

# interfaces
.implements Lhe;


# instance fields
.field public final c:Lr;

.field public final j:Lv;

.field public final k:Z


# direct methods
.method public constructor <init>(Ly;)V
    .locals 4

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
    if-lt v0, v2, :cond_2

    .line 11
    .line 12
    invoke-virtual {p1}, Ly;->size()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v3, 0x2

    .line 17
    if-gt v0, v3, :cond_2

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    invoke-virtual {p1, v0}, Ly;->w(I)Lh;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Lr;

    .line 25
    .line 26
    iput-object v0, p0, Lqj;->c:Lr;

    .line 27
    .line 28
    invoke-virtual {p1}, Ly;->size()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-le v0, v2, :cond_1

    .line 33
    .line 34
    invoke-virtual {p1, v2}, Ly;->w(I)Lh;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Lc0;

    .line 39
    .line 40
    invoke-virtual {v0}, Lc0;->v()Z

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    if-eqz v3, :cond_0

    .line 45
    .line 46
    iget v3, v0, Lc0;->k:I

    .line 47
    .line 48
    if-nez v3, :cond_0

    .line 49
    .line 50
    invoke-virtual {v0}, Lc0;->u()Lv;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    iput-object v0, p0, Lqj;->j:Lv;

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_0
    const-string p0, "Bad tag for \'content\'"

    .line 58
    .line 59
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw v1

    .line 63
    :cond_1
    iput-object v1, p0, Lqj;->j:Lv;

    .line 64
    .line 65
    :goto_0
    instance-of p1, p1, Lvb;

    .line 66
    .line 67
    xor-int/2addr p1, v2

    .line 68
    iput-boolean p1, p0, Lqj;->k:Z

    .line 69
    .line 70
    return-void

    .line 71
    :cond_2
    const-string p0, "Bad sequence size: "

    .line 72
    .line 73
    invoke-virtual {p1}, Ly;->size()I

    .line 74
    .line 75
    .line 76
    move-result p1

    .line 77
    invoke-static {p1, p0}, Lw9;->b(ILjava/lang/String;)V

    .line 78
    .line 79
    .line 80
    throw v1
.end method

.method public static i(Lv;)Lqj;
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    new-instance v0, Lqj;

    .line 4
    .line 5
    invoke-static {p0}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-direct {v0, p0}, Lqj;-><init>(Ly;)V

    .line 10
    .line 11
    .line 12
    return-object v0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return-object p0
.end method


# virtual methods
.method public final b()Lv;
    .locals 6

    .line 1
    new-instance v0, Li;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, v1}, Li;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v2, p0, Lqj;->c:Lr;

    .line 8
    .line 9
    invoke-virtual {v0, v2}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    iget-boolean v3, p0, Lqj;->k:Z

    .line 14
    .line 15
    iget-object p0, p0, Lqj;->j:Lv;

    .line 16
    .line 17
    if-eqz p0, :cond_1

    .line 18
    .line 19
    const/4 v4, 0x0

    .line 20
    if-eqz v3, :cond_0

    .line 21
    .line 22
    new-instance v5, Lyb;

    .line 23
    .line 24
    invoke-direct {v5, v2, v4, p0, v1}, Lyb;-><init>(ZILh;I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v5}, Li;->d(Lh;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    new-instance v1, Lyb;

    .line 32
    .line 33
    invoke-direct {v1, v2, v4, p0, v4}, Lyb;-><init>(ZILh;I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 37
    .line 38
    .line 39
    :cond_1
    :goto_0
    if-eqz v3, :cond_2

    .line 40
    .line 41
    new-instance p0, Lfl;

    .line 42
    .line 43
    invoke-direct {p0, v0, v2}, Lfl;-><init>(Li;I)V

    .line 44
    .line 45
    .line 46
    const/4 v0, -0x1

    .line 47
    iput v0, p0, Lfl;->l:I

    .line 48
    .line 49
    return-object p0

    .line 50
    :cond_2
    new-instance p0, Lvb;

    .line 51
    .line 52
    invoke-direct {p0, v0}, Ly;-><init>(Li;)V

    .line 53
    .line 54
    .line 55
    return-object p0
.end method
