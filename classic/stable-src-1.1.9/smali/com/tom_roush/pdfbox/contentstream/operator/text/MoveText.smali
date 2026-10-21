.class public Lcom/tom_roush/pdfbox/contentstream/operator/text/MoveText;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "Td"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 8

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
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 9
    .line 10
    iget-object p1, p1, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 11
    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    const-string p0, "PdfBox-Android"

    .line 15
    .line 16
    const-string p1, "TextLineMatrix is null, Td operator will be ignored"

    .line 17
    .line 18
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    const/4 v0, 0x0

    .line 23
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 28
    .line 29
    const/4 v1, 0x1

    .line 30
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p2

    .line 34
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 35
    .line 36
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 37
    .line 38
    if-nez v1, :cond_1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    instance-of v1, p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 42
    .line 43
    if-nez v1, :cond_2

    .line 44
    .line 45
    :goto_0
    return-void

    .line 46
    :cond_2
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 47
    .line 48
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 49
    .line 50
    new-instance v1, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 51
    .line 52
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 53
    .line 54
    .line 55
    move-result v6

    .line 56
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 57
    .line 58
    .line 59
    move-result v7

    .line 60
    const/high16 v2, 0x3f800000    # 1.0f

    .line 61
    .line 62
    const/4 v3, 0x0

    .line 63
    const/4 v4, 0x0

    .line 64
    const/high16 v5, 0x3f800000    # 1.0f

    .line 65
    .line 66
    invoke-direct/range {v1 .. v7}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1, p1, p1}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 70
    .line 71
    .line 72
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 73
    .line 74
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/util/Matrix;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 79
    .line 80
    return-void

    .line 81
    :cond_3
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 82
    .line 83
    .line 84
    return-void
.end method
