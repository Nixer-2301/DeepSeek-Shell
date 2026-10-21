.class Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:[F

.field public b:F


# direct methods
.method public static a(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;)Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;
    .locals 7

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    iput v2, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 11
    .line 12
    if-nez p1, :cond_1

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->f()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    iget-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    const/4 v4, 0x3

    .line 25
    if-lt v3, v4, :cond_0

    .line 26
    .line 27
    const/4 v3, 0x2

    .line 28
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    instance-of v5, v5, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 33
    .line 34
    if-eqz v5, :cond_0

    .line 35
    .line 36
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 41
    .line 42
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    iput v3, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 47
    .line 48
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    if-le p1, v4, :cond_5

    .line 53
    .line 54
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    instance-of p1, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 59
    .line 60
    if-eqz p1, :cond_5

    .line 61
    .line 62
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 63
    .line 64
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    iput-object p0, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_1
    iget-object p0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 72
    .line 73
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c()F

    .line 74
    .line 75
    .line 76
    move-result v3

    .line 77
    iput v3, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 78
    .line 79
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->r4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 80
    .line 81
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    const-string v5, "S"

    .line 86
    .line 87
    if-nez v4, :cond_2

    .line 88
    .line 89
    move-object v4, v5

    .line 90
    :cond_2
    const-string v6, "D"

    .line 91
    .line 92
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    move-result v4

    .line 96
    if-eqz v4, :cond_3

    .line 97
    .line 98
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    iget-object p1, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->j:[F

    .line 103
    .line 104
    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    check-cast p1, [F

    .line 109
    .line 110
    iput-object p1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 111
    .line 112
    :cond_3
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    if-nez p0, :cond_4

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_4
    move-object v5, p0

    .line 120
    :goto_0
    const-string p0, "U"

    .line 121
    .line 122
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    :cond_5
    :goto_1
    iget-object p0, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 126
    .line 127
    if-eqz p0, :cond_8

    .line 128
    .line 129
    array-length p1, p0

    .line 130
    const/4 v3, 0x0

    .line 131
    :goto_2
    if-ge v3, p1, :cond_7

    .line 132
    .line 133
    aget v4, p0, v3

    .line 134
    .line 135
    invoke-static {v4, v2}, Ljava/lang/Float;->compare(FF)I

    .line 136
    .line 137
    .line 138
    move-result v4

    .line 139
    if-eqz v4, :cond_6

    .line 140
    .line 141
    goto :goto_3

    .line 142
    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_7
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 146
    .line 147
    :cond_8
    :goto_3
    return-object v0
.end method
