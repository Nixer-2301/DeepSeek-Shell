.class public final Ll00;
.super Lo;


# instance fields
.field public final c:Lk00;

.field public final j:Lm00;


# direct methods
.method public constructor <init>(Ly;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    invoke-virtual {p1, v0}, Ly;->w(I)Lh;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    instance-of v2, v1, Lk00;

    .line 10
    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    check-cast v1, Lk00;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    if-eqz v1, :cond_1

    .line 17
    .line 18
    new-instance v2, Lk00;

    .line 19
    .line 20
    invoke-static {v1}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-direct {v2, v1}, Lk00;-><init>(Ly;)V

    .line 25
    .line 26
    .line 27
    move-object v1, v2

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    const/4 v1, 0x0

    .line 30
    :goto_0
    iput-object v1, p0, Ll00;->c:Lk00;

    .line 31
    .line 32
    const/4 v1, 0x1

    .line 33
    invoke-virtual {p1, v1}, Ly;->w(I)Lh;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-static {p1}, Lc0;->s(Lh;)Lc0;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    new-instance v1, Lm00;

    .line 42
    .line 43
    invoke-static {p1, v0}, Ly;->u(Lc0;Z)Ly;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-direct {v1, p1}, Lm00;-><init>(Ly;)V

    .line 48
    .line 49
    .line 50
    iput-object v1, p0, Ll00;->j:Lm00;

    .line 51
    .line 52
    return-void
.end method


# virtual methods
.method public final b()Lv;
    .locals 4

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
    iget-object v1, p0, Ll00;->c:Lk00;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Ll00;->j:Lm00;

    .line 13
    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    new-instance v1, Lyb;

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    const/4 v3, 0x0

    .line 20
    invoke-direct {v1, v3, v3, p0, v2}, Lyb;-><init>(ZILh;I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    new-instance p0, Lfl;

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 30
    .line 31
    .line 32
    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lfl;->l:I

    .line 34
    .line 35
    return-object p0
.end method
