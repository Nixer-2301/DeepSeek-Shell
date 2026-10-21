.class public Lcom/tom_roush/pdfbox/contentstream/operator/color/SetNonStrokingDeviceCMYKColor;
.super Lcom/tom_roush/pdfbox/contentstream/operator/color/SetNonStrokingColor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "k"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 4
    .line 5
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->e1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->e(Lcom/tom_roush/pdfbox/cos/COSName;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iget-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 13
    .line 14
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    iput-object v0, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->p:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 19
    .line 20
    invoke-super {p0, p1, p2}, Lcom/tom_roush/pdfbox/contentstream/operator/color/SetColor;->c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method
