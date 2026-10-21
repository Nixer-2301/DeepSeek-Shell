.class public abstract Lcom/tom_roush/pdfbox/contentstream/operator/color/SetColor;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/operator/color/SetColor;->e()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->h()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-lt v1, v2, :cond_1

    .line 14
    .line 15
    invoke-static {p2}, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a(Ljava/util/List;)Z

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    if-nez p1, :cond_0

    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    new-instance p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 23
    .line 24
    invoke-direct {p1}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 25
    .line 26
    .line 27
    iget-object v1, p1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 30
    .line 31
    .line 32
    new-instance p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 33
    .line 34
    invoke-direct {p2, p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/contentstream/operator/color/SetColor;->f(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_1
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public abstract e()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;
.end method

.method public abstract f(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V
.end method
