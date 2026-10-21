.class abstract Lcom/tom_roush/pdfbox/pdmodel/font/PDType1FontEmbedder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Lcom/tom_roush/fontbox/afm/FontMetrics;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->d:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "FontSpecific"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 10
    .line 11
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;-><init>()V

    .line 12
    .line 13
    .line 14
    iget-object v2, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->a:Ljava/lang/String;

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    invoke-static {v2}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    move-object v2, v3

    .line 25
    :goto_0
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->S1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 26
    .line 27
    iget-object v5, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 28
    .line 29
    invoke-virtual {v5, v4, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 30
    .line 31
    .line 32
    iget-object v2, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->b:Ljava/lang/String;

    .line 33
    .line 34
    if-eqz v2, :cond_1

    .line 35
    .line 36
    new-instance v4, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 37
    .line 38
    invoke-direct {v4, v2}, Lcom/tom_roush/pdfbox/cos/COSString;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_1
    move-object v4, v3

    .line 43
    :goto_1
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->N1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 44
    .line 45
    invoke-virtual {v5, v2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 46
    .line 47
    .line 48
    xor-int/lit8 v2, v0, 0x1

    .line 49
    .line 50
    const/16 v4, 0x20

    .line 51
    .line 52
    invoke-virtual {v1, v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 53
    .line 54
    .line 55
    const/4 v2, 0x4

    .line 56
    invoke-virtual {v1, v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 57
    .line 58
    .line 59
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 60
    .line 61
    iget-object v2, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->c:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 62
    .line 63
    invoke-direct {v0, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(Lcom/tom_roush/fontbox/util/BoundingBox;)V

    .line 64
    .line 65
    .line 66
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 67
    .line 68
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->L1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 69
    .line 70
    invoke-virtual {v5, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 71
    .line 72
    .line 73
    iget v0, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->k:F

    .line 74
    .line 75
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->y2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 76
    .line 77
    invoke-virtual {v5, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 78
    .line 79
    .line 80
    iget v0, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->h:F

    .line 81
    .line 82
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->D:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 83
    .line 84
    invoke-virtual {v5, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 85
    .line 86
    .line 87
    iget v0, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->i:F

    .line 88
    .line 89
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->c1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 90
    .line 91
    invoke-virtual {v5, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 92
    .line 93
    .line 94
    iget v0, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->f:F

    .line 95
    .line 96
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->m0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 97
    .line 98
    invoke-virtual {v5, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 99
    .line 100
    .line 101
    iput v0, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 102
    .line 103
    iget v0, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->g:F

    .line 104
    .line 105
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->o5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 106
    .line 107
    invoke-virtual {v5, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/FontMetrics;->a()F

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->K:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 115
    .line 116
    invoke-virtual {v5, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 117
    .line 118
    .line 119
    iget-object p0, p0, Lcom/tom_roush/fontbox/afm/FontMetrics;->e:Ljava/lang/String;

    .line 120
    .line 121
    if-eqz p0, :cond_2

    .line 122
    .line 123
    new-instance v3, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 124
    .line 125
    invoke-direct {v3, p0}, Lcom/tom_roush/pdfbox/cos/COSString;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    :cond_2
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->t0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 129
    .line 130
    invoke-virtual {v5, p0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 131
    .line 132
    .line 133
    const/4 p0, 0x0

    .line 134
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->F4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 135
    .line 136
    invoke-virtual {v5, v0, p0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 137
    .line 138
    .line 139
    return-object v1
.end method
