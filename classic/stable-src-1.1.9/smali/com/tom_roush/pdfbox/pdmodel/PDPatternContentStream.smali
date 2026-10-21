.class public final Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;
.super Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/graphics/pattern/PDTilingPattern;)V
    .locals 2

    .line 1
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/pattern/PDAbstractPattern;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSStream;->a0(Lcom/tom_roush/pdfbox/cos/COSBase;)Ljava/io/OutputStream;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/pattern/PDTilingPattern;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-direct {p0, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;-><init>(Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final w(I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->o:Ljava/text/NumberFormat;

    .line 2
    .line 3
    const-wide/16 v0, 0x1

    .line 4
    .line 5
    invoke-virtual {p1, v0, v1}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->r(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 13
    .line 14
    const/16 v0, 0x20

    .line 15
    .line 16
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 17
    .line 18
    .line 19
    const-string p1, "J"

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final x(I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->o:Ljava/text/NumberFormat;

    .line 2
    .line 3
    const-wide/16 v0, 0x1

    .line 4
    .line 5
    invoke-virtual {p1, v0, v1}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->r(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->c:Ljava/io/OutputStream;

    .line 13
    .line 14
    const/16 v0, 0x20

    .line 15
    .line 16
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 17
    .line 18
    .line 19
    const-string p1, "j"

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final y(F)V
    .locals 0

    .line 1
    const/high16 p1, 0x3f800000    # 1.0f

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 4
    .line 5
    .line 6
    const-string p1, "w"

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final z(F)V
    .locals 0

    .line 1
    const/high16 p1, 0x41200000    # 10.0f

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->t(F)V

    .line 4
    .line 5
    .line 6
    const-string p1, "M"

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAbstractContentStream;->v(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method
