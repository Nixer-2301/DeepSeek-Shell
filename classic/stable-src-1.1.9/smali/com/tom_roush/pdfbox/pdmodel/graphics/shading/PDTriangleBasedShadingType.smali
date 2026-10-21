.class abstract Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public m:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public n:I

.field public o:I

.field public p:I


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->m:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 6
    .line 7
    const/4 p1, -0x1

    .line 8
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->n:I

    .line 9
    .line 10
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->o:I

    .line 11
    .line 12
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p:I

    .line 13
    .line 14
    return-void
.end method

.method public static j(FJFF)F
    .locals 0

    .line 1
    sub-float/2addr p4, p3

    .line 2
    mul-float/2addr p4, p0

    .line 3
    long-to-float p0, p1

    .line 4
    div-float/2addr p4, p0

    .line 5
    add-float/2addr p4, p3

    .line 6
    return p4
.end method


# virtual methods
.method public c(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/RectF;
    .locals 4

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->e(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const/4 p1, 0x0

    .line 10
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result p2

    .line 14
    if-eqz p2, :cond_1

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    check-cast p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    if-nez p1, :cond_0

    .line 24
    .line 25
    new-instance p1, Landroid/graphics/RectF;

    .line 26
    .line 27
    iget-object v1, p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 28
    .line 29
    aget-object v1, v1, v0

    .line 30
    .line 31
    iget v2, v1, Landroid/graphics/PointF;->x:F

    .line 32
    .line 33
    iget v1, v1, Landroid/graphics/PointF;->y:F

    .line 34
    .line 35
    const/4 v3, 0x0

    .line 36
    invoke-direct {p1, v2, v1, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 37
    .line 38
    .line 39
    :cond_0
    iget-object p2, p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 40
    .line 41
    aget-object v0, p2, v0

    .line 42
    .line 43
    iget v1, v0, Landroid/graphics/PointF;->x:F

    .line 44
    .line 45
    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 46
    .line 47
    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->union(FF)V

    .line 48
    .line 49
    .line 50
    const/4 v0, 0x1

    .line 51
    aget-object v0, p2, v0

    .line 52
    .line 53
    iget v1, v0, Landroid/graphics/PointF;->x:F

    .line 54
    .line 55
    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 56
    .line 57
    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->union(FF)V

    .line 58
    .line 59
    .line 60
    const/4 v0, 0x2

    .line 61
    aget-object p2, p2, v0

    .line 62
    .line 63
    iget v0, p2, Landroid/graphics/PointF;->x:F

    .line 64
    .line 65
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 66
    .line 67
    invoke-virtual {p1, v0, p2}, Landroid/graphics/RectF;->union(FF)V

    .line 68
    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_1
    if-nez p1, :cond_2

    .line 72
    .line 73
    new-instance p0, Landroid/graphics/RectF;

    .line 74
    .line 75
    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    .line 76
    .line 77
    .line 78
    return-object p0

    .line 79
    :cond_2
    return-object p1
.end method

.method public abstract e(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Ljava/util/List;
.end method

.method public f()I
    .locals 5

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->n:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-ne v0, v1, :cond_0

    .line 5
    .line 6
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->U:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 10
    .line 11
    invoke-virtual {v3, v0, v2, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->n:I

    .line 16
    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "bitsPerCoordinate: "

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    iget v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->n:I

    .line 25
    .line 26
    int-to-double v1, v1

    .line 27
    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    .line 28
    .line 29
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    .line 30
    .line 31
    .line 32
    move-result-wide v1

    .line 33
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 34
    .line 35
    sub-double/2addr v1, v3

    .line 36
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    const-string v1, "PdfBox-Android"

    .line 44
    .line 45
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    .line 47
    .line 48
    :cond_0
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->n:I

    .line 49
    .line 50
    return p0
.end method

.method public h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->m:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->V0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 14
    .line 15
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->m:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 16
    .line 17
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->m:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 18
    .line 19
    if-eqz p0, :cond_1

    .line 20
    .line 21
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    mul-int/lit8 v1, p1, 0x2

    .line 28
    .line 29
    add-int/lit8 v1, v1, 0x1

    .line 30
    .line 31
    if-lt v0, v1, :cond_1

    .line 32
    .line 33
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 34
    .line 35
    invoke-direct {v0, p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_1
    const/4 p0, 0x0

    .line 40
    return-object p0
.end method

.method public i()I
    .locals 3

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-ne v0, v1, :cond_3

    .line 5
    .line 6
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->l:Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 13
    .line 14
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->e(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->l:Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 25
    .line 26
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->l:Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 27
    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    const/4 v0, 0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 33
    .line 34
    if-nez v0, :cond_2

    .line 35
    .line 36
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->P0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 37
    .line 38
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 39
    .line 40
    invoke-virtual {v1, v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->G(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const/4 v1, 0x0

    .line 45
    const/4 v2, 0x0

    .line 46
    invoke-static {v0, v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 51
    .line 52
    :cond_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 53
    .line 54
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->h()I

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    :goto_0
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p:I

    .line 59
    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v1, "numberOfColorComponents: "

    .line 63
    .line 64
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    iget v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p:I

    .line 68
    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    const-string v1, "PdfBox-Android"

    .line 77
    .line 78
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    :cond_3
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p:I

    .line 82
    .line 83
    return p0
.end method

.method public final k(Lbe0;JJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;
    .locals 11

    .line 1
    iget v2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p:I

    .line 2
    .line 3
    new-array v2, v2, [F

    .line 4
    .line 5
    iget v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->n:I

    .line 6
    .line 7
    invoke-virtual {p1, v3}, Lf40;->c(I)J

    .line 8
    .line 9
    .line 10
    move-result-wide v3

    .line 11
    iget v5, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->n:I

    .line 12
    .line 13
    invoke-virtual {p1, v5}, Lf40;->c(I)J

    .line 14
    .line 15
    .line 16
    move-result-wide v5

    .line 17
    long-to-float v7, v3

    .line 18
    invoke-virtual/range {p6 .. p6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 19
    .line 20
    .line 21
    move-result v8

    .line 22
    invoke-virtual/range {p6 .. p6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 23
    .line 24
    .line 25
    move-result v9

    .line 26
    invoke-static {v7, p2, p3, v8, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->j(FJFF)F

    .line 27
    .line 28
    .line 29
    move-result v7

    .line 30
    long-to-float v8, v5

    .line 31
    invoke-virtual/range {p7 .. p7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 32
    .line 33
    .line 34
    move-result v9

    .line 35
    invoke-virtual/range {p7 .. p7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 36
    .line 37
    .line 38
    move-result v10

    .line 39
    invoke-static {v8, p2, p3, v9, v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->j(FJFF)F

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 56
    .line 57
    .line 58
    move-result-object v5

    .line 59
    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    const-string v3, "[%06X,%06X] -> [%f,%f]"

    .line 64
    .line 65
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    const-string v3, "coord: "

    .line 70
    .line 71
    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    const-string v3, "PdfBox-Android"

    .line 76
    .line 77
    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    move-object/from16 v1, p9

    .line 81
    .line 82
    invoke-virtual {v1, v7, v0}, Lcom/tom_roush/pdfbox/util/Matrix;->o(FF)Landroid/graphics/PointF;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    move-object/from16 v1, p10

    .line 87
    .line 88
    invoke-virtual {v1, v0, v0}, Li3;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 89
    .line 90
    .line 91
    const/4 v1, 0x0

    .line 92
    :goto_0
    iget v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p:I

    .line 93
    .line 94
    if-ge v1, v4, :cond_0

    .line 95
    .line 96
    iget v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->o:I

    .line 97
    .line 98
    invoke-virtual {p1, v4}, Lf40;->c(I)J

    .line 99
    .line 100
    .line 101
    move-result-wide v4

    .line 102
    long-to-int v4, v4

    .line 103
    int-to-float v5, v4

    .line 104
    aget-object v6, p8, v1

    .line 105
    .line 106
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 107
    .line 108
    .line 109
    move-result v6

    .line 110
    aget-object v7, p8, v1

    .line 111
    .line 112
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 113
    .line 114
    .line 115
    move-result v7

    .line 116
    move-wide v8, p4

    .line 117
    invoke-static {v5, v8, v9, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->j(FJFF)F

    .line 118
    .line 119
    .line 120
    move-result v5

    .line 121
    aput v5, v2, v1

    .line 122
    .line 123
    const-string v5, "color["

    .line 124
    .line 125
    const-string v6, "/"

    .line 126
    .line 127
    const-string v7, "]: "

    .line 128
    .line 129
    invoke-static {v1, v5, v7, v6, v4}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    move-result-object v5

    .line 133
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 134
    .line 135
    .line 136
    move-result-object v4

    .line 137
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v4

    .line 141
    const-string v6, "%02x"

    .line 142
    .line 143
    invoke-static {v6, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    const-string v4, "-> color["

    .line 151
    .line 152
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    aget v4, v2, v1

    .line 162
    .line 163
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v4

    .line 170
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    .line 172
    .line 173
    add-int/lit8 v1, v1, 0x1

    .line 174
    .line 175
    goto :goto_0

    .line 176
    :cond_0
    invoke-virtual {p1}, Lf40;->a()V

    .line 177
    .line 178
    .line 179
    iget p0, p1, Lf40;->l:I

    .line 180
    .line 181
    if-eqz p0, :cond_1

    .line 182
    .line 183
    rsub-int/lit8 p0, p0, 0x8

    .line 184
    .line 185
    invoke-virtual {p1, p0}, Lf40;->c(I)J

    .line 186
    .line 187
    .line 188
    :cond_1
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 189
    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    .line 192
    .line 193
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 194
    .line 195
    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    move-result-object p1

    .line 199
    check-cast p1, [F

    .line 200
    .line 201
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 202
    .line 203
    return-object p0
.end method

.method public p()I
    .locals 4

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->o:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-ne v0, v1, :cond_0

    .line 5
    .line 6
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->T:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 10
    .line 11
    invoke-virtual {v3, v0, v2, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->o:I

    .line 16
    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "bitsPerColorComponent: "

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    iget v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->o:I

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const-string v1, "PdfBox-Android"

    .line 34
    .line 35
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    :cond_0
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->o:I

    .line 39
    .line 40
    return p0
.end method
