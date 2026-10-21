.class public Lcom/tom_roush/pdfbox/contentstream/operator/DrawObject;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "Do"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 2

    .line 1
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_8

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 13
    .line 14
    instance-of v0, p2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 15
    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    goto/16 :goto_3

    .line 19
    .line 20
    :cond_0
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 23
    .line 24
    iget-object v0, v0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->p5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 30
    .line 31
    invoke-virtual {v0, v1, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    if-nez v0, :cond_1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 39
    .line 40
    if-eqz v1, :cond_2

    .line 41
    .line 42
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 43
    .line 44
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 45
    .line 46
    :cond_2
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 47
    .line 48
    if-nez v1, :cond_3

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_3
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 52
    .line 53
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->q2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 54
    .line 55
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 56
    .line 57
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    :goto_0
    if-eqz p1, :cond_4

    .line 66
    .line 67
    goto :goto_3

    .line 68
    :cond_4
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 69
    .line 70
    iget-object p1, p1, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 71
    .line 72
    invoke-virtual {p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->k(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    instance-of p2, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;

    .line 77
    .line 78
    if-eqz p2, :cond_7

    .line 79
    .line 80
    :try_start_0
    iget-object p2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 81
    .line 82
    iget v0, p2, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g:I

    .line 83
    .line 84
    add-int/lit8 v0, v0, 0x1

    .line 85
    .line 86
    iput v0, p2, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g:I

    .line 87
    .line 88
    const/16 v1, 0x32

    .line 89
    .line 90
    if-le v0, v1, :cond_5

    .line 91
    .line 92
    const-string p1, "PdfBox-Android"

    .line 93
    .line 94
    const-string p2, "recursion is too deep, skipping form XObject"

    .line 95
    .line 96
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    .line 98
    .line 99
    :goto_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 100
    .line 101
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d()V

    .line 102
    .line 103
    .line 104
    return-void

    .line 105
    :catchall_0
    move-exception p1

    .line 106
    goto :goto_2

    .line 107
    :cond_5
    :try_start_1
    instance-of v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;

    .line 108
    .line 109
    if-eqz v0, :cond_6

    .line 110
    .line 111
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;

    .line 112
    .line 113
    invoke-virtual {p2, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->t(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;)V

    .line 114
    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_6
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;

    .line 118
    .line 119
    invoke-virtual {p2, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->q(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 120
    .line 121
    .line 122
    goto :goto_1

    .line 123
    :goto_2
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 124
    .line 125
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d()V

    .line 126
    .line 127
    .line 128
    throw p1

    .line 129
    :cond_7
    :goto_3
    return-void

    .line 130
    :cond_8
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 131
    .line 132
    .line 133
    return-void
.end method
