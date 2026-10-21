.class public final synthetic Lio;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lqo;


# instance fields
.field public final synthetic c:Lto;

.field public final synthetic j:Loo;

.field public final synthetic k:Z

.field public final synthetic l:[I


# direct methods
.method public synthetic constructor <init>(Lto;Loo;Z[I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lio;->c:Lto;

    .line 5
    .line 6
    iput-object p2, p0, Lio;->j:Loo;

    .line 7
    .line 8
    iput-boolean p3, p0, Lio;->k:Z

    .line 9
    .line 10
    iput-object p4, p0, Lio;->l:[I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final b(ILyy0;[I)Lzn0;
    .locals 10

    .line 1
    iget-object v0, p0, Lio;->c:Lto;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v8, Lqm;

    .line 7
    .line 8
    const/4 v1, 0x2

    .line 9
    iget-object v5, p0, Lio;->j:Loo;

    .line 10
    .line 11
    invoke-direct {v8, v1, v0, v5}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lio;->l:[I

    .line 15
    .line 16
    aget v9, v0, p1

    .line 17
    .line 18
    invoke-static {}, Lv40;->i()Lr40;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const/4 v1, 0x0

    .line 23
    move v4, v1

    .line 24
    :goto_0
    iget v1, p2, Lyy0;->a:I

    .line 25
    .line 26
    if-ge v4, v1, :cond_0

    .line 27
    .line 28
    new-instance v1, Lko;

    .line 29
    .line 30
    aget v6, p3, v4

    .line 31
    .line 32
    iget-boolean v7, p0, Lio;->k:Z

    .line 33
    .line 34
    move v2, p1

    .line 35
    move-object v3, p2

    .line 36
    invoke-direct/range {v1 .. v9}, Lko;-><init>(ILyy0;ILoo;IZLqm;I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Ln40;->b(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    add-int/lit8 v4, v4, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {v0}, Lr40;->f()Lzn0;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    return-object p0
.end method
