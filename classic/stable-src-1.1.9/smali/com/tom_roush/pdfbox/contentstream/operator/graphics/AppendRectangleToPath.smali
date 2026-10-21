.class public final Lcom/tom_roush/pdfbox/contentstream/operator/graphics/AppendRectangleToPath;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "re"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 4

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
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    add-float/2addr v1, p1

    .line 56
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    add-float/2addr p2, v0

    .line 61
    iget-object v2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 62
    .line 63
    invoke-virtual {v2, p1, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    iget-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 68
    .line 69
    invoke-virtual {v3, v1, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    iget-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 74
    .line 75
    invoke-virtual {v3, v1, p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    iget-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 80
    .line 81
    invoke-virtual {v3, p1, p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 86
    .line 87
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 88
    .line 89
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 90
    .line 91
    iget v3, v2, Landroid/graphics/PointF;->x:F

    .line 92
    .line 93
    iget v2, v2, Landroid/graphics/PointF;->y:F

    .line 94
    .line 95
    invoke-virtual {p2, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 96
    .line 97
    .line 98
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 99
    .line 100
    iget v2, v0, Landroid/graphics/PointF;->x:F

    .line 101
    .line 102
    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 103
    .line 104
    invoke-virtual {p2, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 105
    .line 106
    .line 107
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 108
    .line 109
    iget v0, v1, Landroid/graphics/PointF;->x:F

    .line 110
    .line 111
    iget v1, v1, Landroid/graphics/PointF;->y:F

    .line 112
    .line 113
    invoke-virtual {p2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 114
    .line 115
    .line 116
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 117
    .line 118
    iget v0, p1, Landroid/graphics/PointF;->x:F

    .line 119
    .line 120
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 121
    .line 122
    invoke-virtual {p2, v0, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 123
    .line 124
    .line 125
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 126
    .line 127
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 128
    .line 129
    .line 130
    return-void

    .line 131
    :cond_1
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 132
    .line 133
    .line 134
    return-void
.end method
