.class public Lcom/tom_roush/pdfbox/contentstream/operator/graphics/CurveToReplicateInitialPoint;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "v"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 11

    .line 1
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x4

    .line 6
    if-lt v0, v1, :cond_2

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
    move-object v3, v2

    .line 46
    check-cast v3, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 47
    .line 48
    iget-object v3, v3, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->t:Landroid/graphics/PointF;

    .line 49
    .line 50
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    invoke-virtual {v2, p1, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 63
    .line 64
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 65
    .line 66
    .line 67
    move-result v1

    .line 68
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 69
    .line 70
    .line 71
    move-result p2

    .line 72
    invoke-virtual {v0, v1, p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    if-nez v3, :cond_1

    .line 77
    .line 78
    new-instance p1, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    const-string v0, "curveTo ("

    .line 81
    .line 82
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    iget v0, p2, Landroid/graphics/PointF;->x:F

    .line 86
    .line 87
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    const-string v0, ","

    .line 91
    .line 92
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    iget v0, p2, Landroid/graphics/PointF;->y:F

    .line 96
    .line 97
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string v0, ") without initial MoveTo"

    .line 101
    .line 102
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    const-string v0, "PdfBox-Android"

    .line 110
    .line 111
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 115
    .line 116
    iget p1, p2, Landroid/graphics/PointF;->x:F

    .line 117
    .line 118
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 119
    .line 120
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 121
    .line 122
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->t:Landroid/graphics/PointF;

    .line 123
    .line 124
    invoke-virtual {v0, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    .line 125
    .line 126
    .line 127
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 128
    .line 129
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 130
    .line 131
    .line 132
    return-void

    .line 133
    :cond_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 134
    .line 135
    iget v5, v3, Landroid/graphics/PointF;->x:F

    .line 136
    .line 137
    iget v6, v3, Landroid/graphics/PointF;->y:F

    .line 138
    .line 139
    iget v7, p1, Landroid/graphics/PointF;->x:F

    .line 140
    .line 141
    iget v8, p1, Landroid/graphics/PointF;->y:F

    .line 142
    .line 143
    iget v9, p2, Landroid/graphics/PointF;->x:F

    .line 144
    .line 145
    iget v10, p2, Landroid/graphics/PointF;->y:F

    .line 146
    .line 147
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 148
    .line 149
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->t:Landroid/graphics/PointF;

    .line 150
    .line 151
    invoke-virtual {p1, v9, v10}, Landroid/graphics/PointF;->set(FF)V

    .line 152
    .line 153
    .line 154
    iget-object v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 155
    .line 156
    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 157
    .line 158
    .line 159
    return-void

    .line 160
    :cond_2
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 161
    .line 162
    .line 163
    return-void
.end method
