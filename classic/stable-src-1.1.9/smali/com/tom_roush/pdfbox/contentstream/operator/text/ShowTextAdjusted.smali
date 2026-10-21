.class public Lcom/tom_roush/pdfbox/contentstream/operator/text/ShowTextAdjusted;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "TJ"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 9

    .line 1
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    goto/16 :goto_3

    .line 8
    .line 9
    :cond_0
    const/4 p1, 0x0

    .line 10
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 15
    .line 16
    instance-of v0, p2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 17
    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    goto/16 :goto_3

    .line 21
    .line 22
    :cond_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 23
    .line 24
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 25
    .line 26
    if-nez v0, :cond_2

    .line 27
    .line 28
    goto/16 :goto_3

    .line 29
    .line 30
    :cond_2
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 31
    .line 32
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 37
    .line 38
    iget v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->n:F

    .line 39
    .line 40
    iget v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->k:F

    .line 41
    .line 42
    const/high16 v3, 0x42c80000    # 100.0f

    .line 43
    .line 44
    div-float/2addr v2, v3

    .line 45
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->m:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 46
    .line 47
    if-eqz v0, :cond_3

    .line 48
    .line 49
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->F()Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    goto :goto_0

    .line 54
    :cond_3
    move v0, p1

    .line 55
    :goto_0
    iget-object p2, p2, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    :goto_1
    if-ge p1, v3, :cond_8

    .line 62
    .line 63
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    add-int/lit8 p1, p1, 0x1

    .line 68
    .line 69
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 70
    .line 71
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 72
    .line 73
    if-eqz v5, :cond_5

    .line 74
    .line 75
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 76
    .line 77
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    const/high16 v5, 0x447a0000    # 1000.0f

    .line 82
    .line 83
    const/4 v6, 0x0

    .line 84
    if-eqz v0, :cond_4

    .line 85
    .line 86
    neg-float v4, v4

    .line 87
    div-float/2addr v4, v5

    .line 88
    mul-float/2addr v4, v1

    .line 89
    goto :goto_2

    .line 90
    :cond_4
    neg-float v4, v4

    .line 91
    div-float/2addr v4, v5

    .line 92
    mul-float/2addr v4, v1

    .line 93
    mul-float/2addr v4, v2

    .line 94
    move v8, v6

    .line 95
    move v6, v4

    .line 96
    move v4, v8

    .line 97
    :goto_2
    iget-object v5, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 98
    .line 99
    invoke-static {v6, v4}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    invoke-virtual {v4, v5, v5}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 107
    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_5
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 111
    .line 112
    if-eqz v5, :cond_6

    .line 113
    .line 114
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 115
    .line 116
    iget-object v4, v4, Lcom/tom_roush/pdfbox/cos/COSString;->c:[B

    .line 117
    .line 118
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->s([B)V

    .line 119
    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_6
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 123
    .line 124
    const-string v6, "PdfBox-Android"

    .line 125
    .line 126
    if-eqz v5, :cond_7

    .line 127
    .line 128
    new-instance v5, Ljava/lang/StringBuilder;

    .line 129
    .line 130
    const-string v7, "Nested arrays are not allowed in an array for TJ operation: "

    .line 131
    .line 132
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v4

    .line 142
    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    goto :goto_1

    .line 146
    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    .line 147
    .line 148
    const-string v7, "Unknown type "

    .line 149
    .line 150
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    move-result-object v7

    .line 157
    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v7

    .line 161
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    .line 163
    .line 164
    const-string v7, " in array for TJ operation: "

    .line 165
    .line 166
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v4

    .line 176
    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    .line 178
    .line 179
    goto :goto_1

    .line 180
    :cond_8
    :goto_3
    return-void
.end method
