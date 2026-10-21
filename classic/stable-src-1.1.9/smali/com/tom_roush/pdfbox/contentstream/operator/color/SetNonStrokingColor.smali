.class public Lcom/tom_roush/pdfbox/contentstream/operator/color/SetNonStrokingColor;
.super Lcom/tom_roush/pdfbox/contentstream/operator/color/SetColor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "sc"

    .line 2
    .line 3
    return-object p0
.end method

.method public final e()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->p:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 8
    .line 9
    return-object p0
.end method

.method public final f(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 8
    .line 9
    return-void
.end method
