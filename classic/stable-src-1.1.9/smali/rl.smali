.class public final Lrl;
.super Lzb;


# instance fields
.field public final l:Z


# direct methods
.method public constructor <init>(IIZLa0;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p4}, Lzb;-><init>(IILa0;)V

    .line 2
    .line 3
    .line 4
    iput-boolean p3, p0, Lrl;->l:Z

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final e()Lv;
    .locals 8

    .line 1
    iget-boolean v0, p0, Lrl;->l:Z

    .line 2
    .line 3
    iget-object v1, p0, Lzb;->k:La0;

    .line 4
    .line 5
    iget v4, p0, Lzb;->c:I

    .line 6
    .line 7
    iget v5, p0, Lzb;->j:I

    .line 8
    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-object p0, v1, La0;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lp70;

    .line 14
    .line 15
    check-cast p0, Lzo;

    .line 16
    .line 17
    invoke-virtual {p0}, Lzo;->c()[B

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    new-instance v2, Lyb;

    .line 22
    .line 23
    new-instance v6, Lcl;

    .line 24
    .line 25
    invoke-direct {v6, p0}, Ls;-><init>([B)V

    .line 26
    .line 27
    .line 28
    const/4 v7, 0x2

    .line 29
    const/4 v3, 0x4

    .line 30
    invoke-direct/range {v2 .. v7}, Lyb;-><init>(IIILh;I)V

    .line 31
    .line 32
    .line 33
    const/16 p0, 0x40

    .line 34
    .line 35
    if-eq v4, p0, :cond_0

    .line 36
    .line 37
    return-object v2

    .line 38
    :cond_0
    new-instance p0, Lml;

    .line 39
    .line 40
    invoke-direct {p0, v2}, Lb;-><init>(Lc0;)V

    .line 41
    .line 42
    .line 43
    return-object p0

    .line 44
    :cond_1
    invoke-virtual {v1}, La0;->m()Li;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-static {v4, v5, p0}, Lc0;->r(IILi;)Lc0;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method
