.class public final Ll9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Llw;

.field public final b:Lq40;

.field public final c:Lzx0;

.field public final d:Lmd0;


# direct methods
.method public constructor <init>(Lk9;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lk9;->j:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v0, Llw;

    .line 7
    .line 8
    iput-object v0, p0, Ll9;->a:Llw;

    .line 9
    .line 10
    iget-object v0, p1, Lk9;->k:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Lq40;

    .line 13
    .line 14
    iput-object v0, p0, Ll9;->b:Lq40;

    .line 15
    .line 16
    iget-object v0, p1, Lk9;->l:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Lzx0;

    .line 19
    .line 20
    iput-object v0, p0, Ll9;->c:Lzx0;

    .line 21
    .line 22
    iget-object p1, p1, Lk9;->m:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast p1, Lmd0;

    .line 25
    .line 26
    iput-object p1, p0, Ll9;->d:Lmd0;

    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, Ll9;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    return v2

    .line 11
    :cond_1
    check-cast p1, Ll9;

    .line 12
    .line 13
    iget-object v1, p0, Ll9;->a:Llw;

    .line 14
    .line 15
    iget-object v3, p1, Ll9;->a:Llw;

    .line 16
    .line 17
    invoke-virtual {v1, v3}, Llw;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_2

    .line 22
    .line 23
    iget-object v1, p0, Ll9;->b:Lq40;

    .line 24
    .line 25
    iget-object v3, p1, Ll9;->b:Lq40;

    .line 26
    .line 27
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_2

    .line 32
    .line 33
    iget-object v1, p0, Ll9;->c:Lzx0;

    .line 34
    .line 35
    iget-object v3, p1, Ll9;->c:Lzx0;

    .line 36
    .line 37
    invoke-virtual {v1, v3}, Lzx0;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_2

    .line 42
    .line 43
    iget-object p0, p0, Ll9;->d:Lmd0;

    .line 44
    .line 45
    iget-object p1, p1, Ll9;->d:Lmd0;

    .line 46
    .line 47
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    if-eqz p0, :cond_2

    .line 52
    .line 53
    return v0

    .line 54
    :cond_2
    return v2
.end method

.method public final hashCode()I
    .locals 3

    .line 1
    iget-object v0, p0, Ll9;->a:Llw;

    .line 2
    .line 3
    invoke-virtual {v0}, Llw;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    mul-int/lit16 v0, v0, 0x3c1

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    iget-object v2, p0, Ll9;->b:Lq40;

    .line 11
    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    move v2, v1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    invoke-virtual {v2}, Lq40;->hashCode()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    :goto_0
    add-int/2addr v0, v2

    .line 21
    mul-int/lit8 v0, v0, 0x1f

    .line 22
    .line 23
    iget-object v2, p0, Ll9;->c:Lzx0;

    .line 24
    .line 25
    invoke-virtual {v2}, Lzx0;->hashCode()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    add-int/2addr v2, v0

    .line 30
    mul-int/lit8 v2, v2, 0x1f

    .line 31
    .line 32
    iget-object p0, p0, Ll9;->d:Lmd0;

    .line 33
    .line 34
    if-nez p0, :cond_1

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_1
    invoke-virtual {p0}, Lmd0;->hashCode()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    :goto_1
    add-int/2addr v2, v1

    .line 42
    return v2
.end method
