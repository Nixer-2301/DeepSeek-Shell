.class public Lcom/tom_roush/pdfbox/contentstream/operator/text/SetTextRenderingMode;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "Tr"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 1

    .line 1
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_3

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 13
    .line 14
    instance-of p2, p1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 15
    .line 16
    if-nez p2, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 20
    .line 21
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->A()I

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    if-ltz p1, :cond_2

    .line 26
    .line 27
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->values()[Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    array-length p2, p2

    .line 32
    if-lt p1, p2, :cond_1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->q:[Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 36
    .line 37
    aget-object p1, p2, p1

    .line 38
    .line 39
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 40
    .line 41
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 46
    .line 47
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 48
    .line 49
    :cond_2
    :goto_0
    return-void

    .line 50
    :cond_3
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 51
    .line 52
    .line 53
    return-void
.end method
