.class public final Lcom/tom_roush/pdfbox/contentstream/operator/graphics/BeginInlineImage;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "BI"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 2

    .line 1
    iget-object p2, p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->b:[B

    .line 2
    .line 3
    if-eqz p2, :cond_1

    .line 4
    .line 5
    array-length v0, p2

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;

    .line 10
    .line 11
    iget-object p1, p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 14
    .line 15
    iget-object v1, v1, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 16
    .line 17
    invoke-direct {v0, p1, p2, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;[BLcom/tom_roush/pdfbox/pdmodel/PDResources;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;->x(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;)V

    .line 23
    .line 24
    .line 25
    :cond_1
    :goto_0
    return-void
.end method
