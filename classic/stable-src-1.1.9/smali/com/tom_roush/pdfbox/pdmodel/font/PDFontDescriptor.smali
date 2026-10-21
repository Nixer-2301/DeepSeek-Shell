.class public final Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public j:F

.field public k:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    .line 5
    .line 6
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 7
    .line 8
    const/4 v0, -0x1

    .line 9
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 10
    .line 11
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 17
    .line 18
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 19
    .line 20
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->M1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    invoke-virtual {v0, p0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    .line 27
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    const/4 v0, -0x1

    .line 28
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 29
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    return-void
.end method


# virtual methods
.method public final a()F
    .locals 3

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 2
    .line 3
    const/high16 v1, -0x800000    # Float.NEGATIVE_INFINITY

    .line 4
    .line 5
    cmpl-float v0, v0, v1

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->m0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 13
    .line 14
    invoke-virtual {v2, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 23
    .line 24
    :cond_0
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 25
    .line 26
    return p0
.end method

.method public final c()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->L1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 14
    .line 15
    .line 16
    return-object v0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return-object p0
.end method

.method public final e()Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->Q1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 14
    .line 15
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 16
    .line 17
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 18
    .line 19
    .line 20
    return-object v0

    .line 21
    :cond_0
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->S1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 14
    .line 15
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return-object p0
.end method

.method public final g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    return-object p0
.end method

.method public final h()Lcom/tom_roush/pdfbox/pdmodel/font/PDPanose;
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->I4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->M3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 20
    .line 21
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 22
    .line 23
    array-length v0, p0

    .line 24
    const/16 v1, 0xc

    .line 25
    .line 26
    if-lt v0, v1, :cond_0

    .line 27
    .line 28
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDPanose;

    .line 29
    .line 30
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDPanose;-><init>([B)V

    .line 31
    .line 32
    .line 33
    return-object v0

    .line 34
    :cond_0
    const/4 p0, 0x0

    .line 35
    return-object p0
.end method

.method public final i(I)Z
    .locals 4

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->H1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 11
    .line 12
    invoke-virtual {v3, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 17
    .line 18
    :cond_0
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 19
    .line 20
    and-int/2addr p0, p1

    .line 21
    if-eqz p0, :cond_1

    .line 22
    .line 23
    const/4 p0, 0x1

    .line 24
    return p0

    .line 25
    :cond_1
    return v2
.end method

.method public final j(IZ)V
    .locals 4

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 5
    .line 6
    if-ne v0, v1, :cond_0

    .line 7
    .line 8
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->H1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    const/4 v3, 0x0

    .line 12
    invoke-virtual {v2, v0, v3, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 17
    .line 18
    :cond_0
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 19
    .line 20
    if-eqz p2, :cond_1

    .line 21
    .line 22
    or-int/2addr p1, v0

    .line 23
    goto :goto_0

    .line 24
    :cond_1
    not-int p1, p1

    .line 25
    and-int/2addr p1, v0

    .line 26
    :goto_0
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->H1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 27
    .line 28
    invoke-virtual {v2, p2, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 29
    .line 30
    .line 31
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->k:I

    .line 32
    .line 33
    return-void
.end method
