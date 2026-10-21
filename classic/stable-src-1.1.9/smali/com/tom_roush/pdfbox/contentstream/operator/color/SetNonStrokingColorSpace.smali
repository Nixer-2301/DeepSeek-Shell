.class public Lcom/tom_roush/pdfbox/contentstream/operator/color/SetNonStrokingColorSpace;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "cs"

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
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 p1, 0x0

    .line 9
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 14
    .line 15
    instance-of v0, p2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    :goto_0
    return-void

    .line 20
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 21
    .line 22
    iget-object v0, v0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 23
    .line 24
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 25
    .line 26
    invoke-virtual {v0, p2, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->e(Lcom/tom_roush/pdfbox/cos/COSName;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    iget-object p2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 31
    .line 32
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 33
    .line 34
    .line 35
    move-result-object p2

    .line 36
    iput-object p1, p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->p:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 37
    .line 38
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->e()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 49
    .line 50
    return-void
.end method
