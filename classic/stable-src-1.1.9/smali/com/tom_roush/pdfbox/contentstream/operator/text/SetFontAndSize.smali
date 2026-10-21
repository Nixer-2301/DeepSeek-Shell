.class public Lcom/tom_roush/pdfbox/contentstream/operator/text/SetFontAndSize;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "Tf"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 2

    .line 1
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x2

    .line 6
    if-lt v0, v1, :cond_3

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 21
    .line 22
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 23
    .line 24
    if-nez v0, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    instance-of v0, p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 28
    .line 29
    if-nez v0, :cond_1

    .line 30
    .line 31
    :goto_0
    return-void

    .line 32
    :cond_1
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 33
    .line 34
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 35
    .line 36
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 47
    .line 48
    iput p2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->n:F

    .line 49
    .line 50
    iget-object p2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 51
    .line 52
    iget-object p2, p2, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 53
    .line 54
    invoke-virtual {p2, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    if-nez p2, :cond_2

    .line 59
    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v1, "font \'"

    .line 63
    .line 64
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 68
    .line 69
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string p1, "\' not found in resources"

    .line 73
    .line 74
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    const-string v0, "PdfBox-Android"

    .line 82
    .line 83
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    :cond_2
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 87
    .line 88
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 93
    .line 94
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->m:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 95
    .line 96
    return-void

    .line 97
    :cond_3
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 98
    .line 99
    .line 100
    return-void
.end method
