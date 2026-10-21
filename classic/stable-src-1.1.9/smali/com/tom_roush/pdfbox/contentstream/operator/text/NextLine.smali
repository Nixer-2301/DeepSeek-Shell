.class public Lcom/tom_roush/pdfbox/contentstream/operator/text/NextLine;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "T*"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 1

    .line 1
    new-instance p1, Ljava/util/ArrayList;

    .line 2
    .line 3
    const/4 p2, 0x2

    .line 4
    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance p2, Lcom/tom_roush/pdfbox/cos/COSFloat;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-direct {p2, v0}, Lcom/tom_roush/pdfbox/cos/COSFloat;-><init>(F)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    new-instance p2, Lcom/tom_roush/pdfbox/cos/COSFloat;

    .line 17
    .line 18
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 19
    .line 20
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 25
    .line 26
    iget v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->l:F

    .line 27
    .line 28
    neg-float v0, v0

    .line 29
    invoke-direct {p2, v0}, Lcom/tom_roush/pdfbox/cos/COSFloat;-><init>(F)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    const-string p2, "Td"

    .line 41
    .line 42
    invoke-static {p2}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    invoke-virtual {p0, p2, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->h(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method
