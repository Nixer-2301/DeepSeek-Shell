.class final Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;
.super Lcom/tom_roush/fontbox/cff/FDSelect;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/fontbox/cff/CFFParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Format3FDSelect"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:[Lcom/tom_roush/fontbox/cff/CFFParser$Range3;

.field public d:I


# virtual methods
.method public final a(I)I
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget v2, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->b:I

    .line 4
    .line 5
    if-ge v1, v2, :cond_3

    .line 6
    .line 7
    iget-object v3, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->c:[Lcom/tom_roush/fontbox/cff/CFFParser$Range3;

    .line 8
    .line 9
    aget-object v4, v3, v1

    .line 10
    .line 11
    iget v5, v4, Lcom/tom_roush/fontbox/cff/CFFParser$Range3;->a:I

    .line 12
    .line 13
    if-gt v5, p1, :cond_2

    .line 14
    .line 15
    add-int/lit8 v5, v1, 0x1

    .line 16
    .line 17
    if-ge v5, v2, :cond_0

    .line 18
    .line 19
    aget-object v2, v3, v5

    .line 20
    .line 21
    iget v2, v2, Lcom/tom_roush/fontbox/cff/CFFParser$Range3;->a:I

    .line 22
    .line 23
    if-le v2, p1, :cond_2

    .line 24
    .line 25
    iget p0, v4, Lcom/tom_roush/fontbox/cff/CFFParser$Range3;->b:I

    .line 26
    .line 27
    return p0

    .line 28
    :cond_0
    iget p0, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->d:I

    .line 29
    .line 30
    if-le p0, p1, :cond_1

    .line 31
    .line 32
    iget p0, v4, Lcom/tom_roush/fontbox/cff/CFFParser$Range3;->b:I

    .line 33
    .line 34
    return p0

    .line 35
    :cond_1
    const/4 p0, -0x1

    .line 36
    return p0

    .line 37
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_3
    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-class v1, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string v1, "[format="

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    iget v1, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->a:I

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string v1, " nbRanges="

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget v1, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->b:I

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string v1, ", range3="

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    iget-object v1, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->c:[Lcom/tom_roush/fontbox/cff/CFFParser$Range3;

    .line 41
    .line 42
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string v1, " sentinel="

    .line 50
    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    iget p0, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format3FDSelect;->d:I

    .line 55
    .line 56
    const-string v1, "]"

    .line 57
    .line 58
    invoke-static {v0, p0, v1}, Lyh;->k(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0
.end method
