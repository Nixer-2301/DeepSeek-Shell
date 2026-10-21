.class public final Lco0;
.super Ld50;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final transient l:Lz40;

.field public final transient m:Ldo0;


# direct methods
.method public constructor <init>(Lz40;Ldo0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lco0;->l:Lz40;

    .line 5
    .line 6
    iput-object p2, p0, Lco0;->m:Ldo0;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Lv40;
    .locals 0

    .line 1
    iget-object p0, p0, Lco0;->m:Ldo0;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b(I[Ljava/lang/Object;)I
    .locals 0

    .line 1
    iget-object p0, p0, Lco0;->m:Ldo0;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lv40;->b(I[Ljava/lang/Object;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lco0;->l:Lz40;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lz40;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final f()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final g()Lq01;
    .locals 1

    .line 1
    iget-object p0, p0, Lco0;->m:Ldo0;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, v0}, Lv40;->l(I)Ls40;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final size()I
    .locals 0

    .line 1
    iget-object p0, p0, Lco0;->l:Lz40;

    .line 2
    .line 3
    check-cast p0, Leo0;

    .line 4
    .line 5
    iget p0, p0, Leo0;->n:I

    .line 6
    .line 7
    return p0
.end method

.method public writeReplace()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-super {p0}, Ld50;->writeReplace()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
