.class public final Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;


# instance fields
.field public final c:I

.field public final j:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->j:[F

    .line 15
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->c:I

    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->j:[F

    .line 9
    .line 10
    iput p2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->c:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 7

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 7
    .line 8
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v2, v1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 14
    .line 15
    .line 16
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->j:[F

    .line 17
    .line 18
    array-length v3, v2

    .line 19
    const/4 v4, 0x0

    .line 20
    :goto_0
    if-ge v4, v3, :cond_0

    .line 21
    .line 22
    aget v5, v2, v4

    .line 23
    .line 24
    new-instance v6, Lcom/tom_roush/pdfbox/cos/COSFloat;

    .line 25
    .line 26
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/cos/COSFloat;-><init>(F)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 30
    .line 31
    .line 32
    add-int/lit8 v4, v4, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 36
    .line 37
    .line 38
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->c:I

    .line 39
    .line 40
    int-to-long v1, p0

    .line 41
    invoke-static {v1, v2}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 46
    .line 47
    .line 48
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "PDLineDashPattern{array="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->j:[F

    .line 9
    .line 10
    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v1, ", phase="

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->c:I

    .line 23
    .line 24
    const-string v1, "}"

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
