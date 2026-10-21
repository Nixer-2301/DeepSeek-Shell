.class public Lcom/tom_roush/pdfbox/contentstream/operator/state/Save;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "q"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 10
    .line 11
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-interface {p0, p1}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
