.class public final Lcom/tom_roush/pdfbox/contentstream/operator/graphics/ClosePath;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "h"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 2
    .line 3
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 4
    .line 5
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->t:Landroid/graphics/PointF;

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    const-string p0, "PdfBox-Android"

    .line 10
    .line 11
    const-string p1, "ClosePath without initial MoveTo"

    .line 12
    .line 13
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 18
    .line 19
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 20
    .line 21
    .line 22
    return-void
.end method
