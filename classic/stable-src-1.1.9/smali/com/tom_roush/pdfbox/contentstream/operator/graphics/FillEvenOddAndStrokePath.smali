.class public final Lcom/tom_roush/pdfbox/contentstream/operator/graphics/FillEvenOddAndStrokePath;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "B*"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 2
    .line 3
    sget-object p1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    .line 4
    .line 5
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    new-instance p2, Landroid/graphics/Path;

    .line 11
    .line 12
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 13
    .line 14
    invoke-direct {p2, v0}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->y(Landroid/graphics/Path$FillType;)V

    .line 18
    .line 19
    .line 20
    iput-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 21
    .line 22
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->z()V

    .line 23
    .line 24
    .line 25
    return-void
.end method
