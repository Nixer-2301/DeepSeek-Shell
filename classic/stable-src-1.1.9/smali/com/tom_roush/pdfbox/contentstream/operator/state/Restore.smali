.class public Lcom/tom_roush/pdfbox/contentstream/operator/state/Restore;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "Q"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 2
    .line 3
    iget-object p1, p1, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 4
    .line 5
    invoke-interface {p1}, Ljava/util/Deque;->size()I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    const/4 p2, 0x1

    .line 10
    if-le p1, p2, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 13
    .line 14
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    new-instance p0, Lcom/tom_roush/pdfbox/contentstream/operator/state/EmptyGraphicsStackException;

    .line 21
    .line 22
    const-string p1, "Cannot execute restore, the graphics stack is empty"

    .line 23
    .line 24
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    throw p0
.end method
