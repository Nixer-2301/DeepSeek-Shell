.class public Lcom/tom_roush/pdfbox/contentstream/operator/text/BeginText;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "BT"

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
    new-instance p1, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 4
    .line 5
    invoke-direct {p1}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 9
    .line 10
    new-instance p1, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 11
    .line 12
    invoke-direct {p1}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c()V

    .line 18
    .line 19
    .line 20
    return-void
.end method
