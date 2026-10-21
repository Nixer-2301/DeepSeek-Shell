.class public final Lcom/tom_roush/pdfbox/contentstream/operator/graphics/MoveTo;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "m"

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
    if-lt v0, v1, :cond_2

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
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 16
    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/4 v0, 0x1

    .line 21
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p2

    .line 25
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 26
    .line 27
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
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 33
    .line 34
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 35
    .line 36
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 37
    .line 38
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 43
    .line 44
    .line 45
    move-result p2

    .line 46
    invoke-virtual {v0, p1, p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->w(FF)Landroid/graphics/PointF;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 51
    .line 52
    iget p2, p1, Landroid/graphics/PointF;->x:F

    .line 53
    .line 54
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 55
    .line 56
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 57
    .line 58
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->t:Landroid/graphics/PointF;

    .line 59
    .line 60
    invoke-virtual {v0, p2, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 61
    .line 62
    .line 63
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 64
    .line 65
    invoke-virtual {p0, p2, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :cond_2
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 70
    .line 71
    .line 72
    return-void
.end method
