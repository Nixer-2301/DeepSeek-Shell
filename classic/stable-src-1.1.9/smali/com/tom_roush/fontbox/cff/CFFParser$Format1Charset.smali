.class Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;
.super Lcom/tom_roush/fontbox/cff/CFFParser$EmbeddedCharset;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/fontbox/cff/CFFParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Format1Charset"
.end annotation


# instance fields
.field public g:I

.field public h:Ljava/util/ArrayList;


# virtual methods
.method public final c(I)I
    .locals 7

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/fontbox/cff/CFFCharset;->a:Z

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;->h:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x0

    .line 12
    move v3, v2

    .line 13
    :cond_0
    if-ge v3, v1, :cond_2

    .line 14
    .line 15
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    add-int/lit8 v3, v3, 0x1

    .line 20
    .line 21
    check-cast v4, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;

    .line 22
    .line 23
    iget v5, v4, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;->c:I

    .line 24
    .line 25
    if-lt p1, v5, :cond_0

    .line 26
    .line 27
    iget v6, v4, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;->d:I

    .line 28
    .line 29
    if-gt p1, v6, :cond_0

    .line 30
    .line 31
    if-lt p1, v5, :cond_1

    .line 32
    .line 33
    if-gt p1, v6, :cond_1

    .line 34
    .line 35
    iget p0, v4, Lcom/tom_roush/fontbox/cff/CFFParser$RangeMapping;->a:I

    .line 36
    .line 37
    sub-int/2addr p1, v5

    .line 38
    add-int/2addr p1, p0

    .line 39
    return p1

    .line 40
    :cond_1
    return v2

    .line 41
    :cond_2
    invoke-super {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFCharset;->c(I)I

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    return p0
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
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v1, "[format="

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    iget p0, p0, Lcom/tom_roush/fontbox/cff/CFFParser$Format1Charset;->g:I

    .line 23
    .line 24
    const-string v1, "]"

    .line 25
    .line 26
    invoke-static {v0, p0, v1}, Lyh;->k(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method
