.class public final Lcom/tom_roush/pdfbox/contentstream/operator/graphics/CurveToReplicateFinalPoint;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "y"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 7

    .line 1
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x4

    .line 6
    if-lt v0, v1, :cond_1

    .line 7
    .line 8
    invoke-static {p2}, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a(Ljava/util/List;)Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    const/4 p1, 0x0

    .line 16
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 21
    .line 22
    const/4 v0, 0x1

    .line 23
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 28
    .line 29
    const/4 v1, 0x2

    .line 30
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 35
    .line 36
    const/4 v2, 0x3

    .line 37
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p2

    .line 41
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 42
    .line 43
    iget-object v2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 44
    .line 45
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    invoke-virtual {v2, p1, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 58
    .line 59
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 60
    .line 61
    .line 62
    move-result v1

    .line 63
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 64
    .line 65
    .line 66
    move-result p2

    .line 67
    invoke-virtual {v0, v1, p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 68
    .line 69
    .line 70
    move-result-object p2

    .line 71
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 72
    .line 73
    iget v1, p1, Landroid/graphics/PointF;->x:F

    .line 74
    .line 75
    iget v2, p1, Landroid/graphics/PointF;->y:F

    .line 76
    .line 77
    iget v3, p2, Landroid/graphics/PointF;->x:F

    .line 78
    .line 79
    iget v4, p2, Landroid/graphics/PointF;->y:F

    .line 80
    .line 81
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 82
    .line 83
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->t:Landroid/graphics/PointF;

    .line 84
    .line 85
    invoke-virtual {p1, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 86
    .line 87
    .line 88
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 89
    .line 90
    move v5, v3

    .line 91
    move v6, v4

    .line 92
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :cond_1
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 97
    .line 98
    .line 99
    return-void
.end method
