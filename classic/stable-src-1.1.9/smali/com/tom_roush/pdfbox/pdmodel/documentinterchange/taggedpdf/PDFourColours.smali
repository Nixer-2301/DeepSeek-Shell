.class public Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;


# instance fields
.field private final c:Lcom/tom_roush/pdfbox/cos/COSArray;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 38
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 39
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 40
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 41
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 5
    .line 6
    iget-object v0, p1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/4 v1, 0x4

    .line 13
    if-ge v0, v1, :cond_0

    .line 14
    .line 15
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    add-int/lit8 p1, p1, -0x1

    .line 22
    .line 23
    :goto_0
    if-ge p1, v1, :cond_0

    .line 24
    .line 25
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 26
    .line 27
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 28
    .line 29
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 30
    .line 31
    .line 32
    add-int/lit8 p1, p1, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    return-void
.end method

.method private e(I)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    instance-of p1, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;

    .line 12
    .line 13
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 14
    .line 15
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 16
    .line 17
    .line 18
    return-object p1

    .line 19
    :cond_0
    const/4 p0, 0x0

    .line 20
    return-object p0
.end method

.method private k(ILcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V
    .locals 0

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget-object p2, p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 7
    .line 8
    :goto_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/pdfbox/cos/COSArray;->F(ILcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public a()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->e(I)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public c()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->e(I)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public f()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;
    .locals 1

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->e(I)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    return-object p0
.end method

.method public h()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->e(I)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public i(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->k(ILcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public j(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->k(ILcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public l(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V
    .locals 1

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->k(ILcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public o(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/taggedpdf/PDFourColours;->k(ILcom/tom_roush/pdfbox/pdmodel/graphics/color/PDGamma;)V

    .line 3
    .line 4
    .line 5
    return-void
.end method
