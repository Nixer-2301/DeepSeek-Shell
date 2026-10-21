.class public Lcom/tom_roush/pdfbox/contentstream/operator/text/EndText;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "ET"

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
    const/4 p1, 0x0

    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 5
    .line 6
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f()V

    .line 9
    .line 10
    .line 11
    return-void
.end method
