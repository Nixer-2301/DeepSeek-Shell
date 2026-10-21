.class abstract Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:[[Landroid/graphics/PointF;

.field public final b:[[F

.field public c:[I

.field public d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>([[F)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, [[F->clone()Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    check-cast p1, [[F

    .line 9
    .line 10
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->b:[[F

    .line 11
    .line 12
    return-void
.end method

.method public static a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D
    .locals 3

    .line 1
    iget v0, p2, Landroid/graphics/PointF;->y:F

    .line 2
    .line 3
    iget v1, p1, Landroid/graphics/PointF;->y:F

    .line 4
    .line 5
    sub-float/2addr v0, v1

    .line 6
    iget v2, p0, Landroid/graphics/PointF;->x:F

    .line 7
    .line 8
    iget p1, p1, Landroid/graphics/PointF;->x:F

    .line 9
    .line 10
    sub-float/2addr v2, p1

    .line 11
    mul-float/2addr v2, v0

    .line 12
    iget p2, p2, Landroid/graphics/PointF;->x:F

    .line 13
    .line 14
    sub-float/2addr p2, p1

    .line 15
    iget p0, p0, Landroid/graphics/PointF;->y:F

    .line 16
    .line 17
    sub-float/2addr p0, v1

    .line 18
    mul-float/2addr p0, p2

    .line 19
    sub-float/2addr v2, p0

    .line 20
    float-to-double p0, v2

    .line 21
    return-wide p0
.end method

.method public static h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D
    .locals 2

    .line 1
    iget v0, p1, Landroid/graphics/PointF;->x:F

    .line 2
    .line 3
    iget v1, p0, Landroid/graphics/PointF;->x:F

    .line 4
    .line 5
    sub-float/2addr v0, v1

    .line 6
    float-to-double v0, v0

    .line 7
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 8
    .line 9
    iget p0, p0, Landroid/graphics/PointF;->y:F

    .line 10
    .line 11
    sub-float/2addr p1, p0

    .line 12
    float-to-double p0, p1

    .line 13
    mul-double/2addr v0, v0

    .line 14
    mul-double/2addr p0, p0

    .line 15
    add-double/2addr p0, v0

    .line 16
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    .line 17
    .line 18
    .line 19
    move-result-wide p0

    .line 20
    return-wide p0
.end method

.method public static i([[Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;)Ljava/util/ArrayList;
    .locals 15

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    array-length v1, p0

    .line 7
    const/4 v2, 0x0

    .line 8
    aget-object v2, p0, v2

    .line 9
    .line 10
    array-length v2, v2

    .line 11
    const/4 v3, 0x1

    .line 12
    move v4, v3

    .line 13
    :goto_0
    if-ge v4, v1, :cond_4

    .line 14
    .line 15
    move v5, v3

    .line 16
    :goto_1
    if-ge v5, v2, :cond_3

    .line 17
    .line 18
    add-int/lit8 v6, v4, -0x1

    .line 19
    .line 20
    aget-object v7, p0, v6

    .line 21
    .line 22
    add-int/lit8 v8, v5, -0x1

    .line 23
    .line 24
    aget-object v9, v7, v8

    .line 25
    .line 26
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->a:Landroid/graphics/PointF;

    .line 27
    .line 28
    aget-object v7, v7, v5

    .line 29
    .line 30
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->a:Landroid/graphics/PointF;

    .line 31
    .line 32
    aget-object v10, p0, v4

    .line 33
    .line 34
    aget-object v11, v10, v5

    .line 35
    .line 36
    iget-object v11, v11, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->a:Landroid/graphics/PointF;

    .line 37
    .line 38
    aget-object v10, v10, v8

    .line 39
    .line 40
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->a:Landroid/graphics/PointF;

    .line 41
    .line 42
    invoke-static {v9, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->k(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z

    .line 43
    .line 44
    .line 45
    move-result v12

    .line 46
    if-nez v12, :cond_1

    .line 47
    .line 48
    invoke-static {v9, v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->k(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z

    .line 49
    .line 50
    .line 51
    move-result v12

    .line 52
    if-eqz v12, :cond_0

    .line 53
    .line 54
    goto :goto_2

    .line 55
    :cond_0
    filled-new-array {v9, v7, v10}, [Landroid/graphics/PointF;

    .line 56
    .line 57
    .line 58
    move-result-object v9

    .line 59
    aget-object v12, p0, v6

    .line 60
    .line 61
    aget-object v13, v12, v8

    .line 62
    .line 63
    iget-object v13, v13, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->b:[F

    .line 64
    .line 65
    aget-object v12, v12, v5

    .line 66
    .line 67
    iget-object v12, v12, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->b:[F

    .line 68
    .line 69
    aget-object v14, p0, v4

    .line 70
    .line 71
    aget-object v14, v14, v8

    .line 72
    .line 73
    iget-object v14, v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->b:[F

    .line 74
    .line 75
    filled-new-array {v13, v12, v14}, [[F

    .line 76
    .line 77
    .line 78
    move-result-object v12

    .line 79
    new-instance v13, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 80
    .line 81
    invoke-direct {v13, v9, v12}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;-><init>([Landroid/graphics/PointF;[[F)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    invoke-static {v11, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->k(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z

    .line 88
    .line 89
    .line 90
    move-result v9

    .line 91
    if-nez v9, :cond_2

    .line 92
    .line 93
    invoke-static {v11, v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->k(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    if-eqz v9, :cond_1

    .line 98
    .line 99
    goto :goto_3

    .line 100
    :cond_1
    :goto_2
    filled-new-array {v10, v7, v11}, [Landroid/graphics/PointF;

    .line 101
    .line 102
    .line 103
    move-result-object v7

    .line 104
    aget-object v9, p0, v4

    .line 105
    .line 106
    aget-object v8, v9, v8

    .line 107
    .line 108
    iget-object v8, v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->b:[F

    .line 109
    .line 110
    aget-object v6, p0, v6

    .line 111
    .line 112
    aget-object v6, v6, v5

    .line 113
    .line 114
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->b:[F

    .line 115
    .line 116
    aget-object v9, v9, v5

    .line 117
    .line 118
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;->b:[F

    .line 119
    .line 120
    filled-new-array {v8, v6, v9}, [[F

    .line 121
    .line 122
    .line 123
    move-result-object v6

    .line 124
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 125
    .line 126
    invoke-direct {v8, v7, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;-><init>([Landroid/graphics/PointF;[[F)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    .line 131
    .line 132
    :cond_2
    :goto_3
    add-int/lit8 v5, v5, 0x1

    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 136
    .line 137
    goto :goto_0

    .line 138
    :cond_4
    return-object v0
.end method

.method public static j([Landroid/graphics/PointF;)Z
    .locals 11

    .line 1
    const/4 v0, 0x1

    .line 2
    aget-object v1, p0, v0

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    aget-object v3, p0, v2

    .line 6
    .line 7
    const/4 v4, 0x3

    .line 8
    aget-object v5, p0, v4

    .line 9
    .line 10
    invoke-static {v1, v3, v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 11
    .line 12
    .line 13
    move-result-wide v5

    .line 14
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    .line 15
    .line 16
    .line 17
    move-result-wide v5

    .line 18
    const/4 v1, 0x2

    .line 19
    aget-object v1, p0, v1

    .line 20
    .line 21
    aget-object v3, p0, v2

    .line 22
    .line 23
    aget-object v7, p0, v4

    .line 24
    .line 25
    invoke-static {v1, v3, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 26
    .line 27
    .line 28
    move-result-wide v7

    .line 29
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    .line 30
    .line 31
    .line 32
    move-result-wide v7

    .line 33
    aget-object v1, p0, v2

    .line 34
    .line 35
    iget v1, v1, Landroid/graphics/PointF;->x:F

    .line 36
    .line 37
    aget-object v3, p0, v4

    .line 38
    .line 39
    iget v3, v3, Landroid/graphics/PointF;->x:F

    .line 40
    .line 41
    sub-float/2addr v1, v3

    .line 42
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    float-to-double v9, v1

    .line 47
    aget-object v1, p0, v2

    .line 48
    .line 49
    iget v1, v1, Landroid/graphics/PointF;->y:F

    .line 50
    .line 51
    aget-object p0, p0, v4

    .line 52
    .line 53
    iget p0, p0, Landroid/graphics/PointF;->y:F

    .line 54
    .line 55
    sub-float/2addr v1, p0

    .line 56
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    float-to-double v3, p0

    .line 61
    cmpg-double p0, v5, v9

    .line 62
    .line 63
    if-gtz p0, :cond_0

    .line 64
    .line 65
    cmpg-double p0, v7, v9

    .line 66
    .line 67
    if-lez p0, :cond_1

    .line 68
    .line 69
    :cond_0
    cmpg-double p0, v5, v3

    .line 70
    .line 71
    if-gtz p0, :cond_2

    .line 72
    .line 73
    cmpg-double p0, v7, v3

    .line 74
    .line 75
    if-gtz p0, :cond_2

    .line 76
    .line 77
    :cond_1
    return v0

    .line 78
    :cond_2
    return v2
.end method

.method public static k(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z
    .locals 4

    .line 1
    iget v0, p0, Landroid/graphics/PointF;->x:F

    .line 2
    .line 3
    iget v1, p1, Landroid/graphics/PointF;->x:F

    .line 4
    .line 5
    sub-float/2addr v0, v1

    .line 6
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    float-to-double v0, v0

    .line 11
    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    cmpg-double v0, v0, v2

    .line 17
    .line 18
    if-gez v0, :cond_0

    .line 19
    .line 20
    iget p0, p0, Landroid/graphics/PointF;->y:F

    .line 21
    .line 22
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 23
    .line 24
    sub-float/2addr p0, p1

    .line 25
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    float-to-double p0, p0

    .line 30
    cmpg-double p0, p0, v2

    .line 31
    .line 32
    if-gez p0, :cond_0

    .line 33
    .line 34
    const/4 p0, 0x1

    .line 35
    return p0

    .line 36
    :cond_0
    const/4 p0, 0x0

    .line 37
    return p0
.end method


# virtual methods
.method public final b()[[F
    .locals 8

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->b:[[F

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    aget-object v1, p0, v0

    .line 5
    .line 6
    array-length v1, v1

    .line 7
    const/4 v2, 0x2

    .line 8
    new-array v3, v2, [I

    .line 9
    .line 10
    const/4 v4, 0x1

    .line 11
    aput v1, v3, v4

    .line 12
    .line 13
    aput v2, v3, v0

    .line 14
    .line 15
    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 16
    .line 17
    invoke-static {v5, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    check-cast v3, [[F

    .line 22
    .line 23
    move v5, v0

    .line 24
    :goto_0
    if-ge v5, v1, :cond_0

    .line 25
    .line 26
    aget-object v6, v3, v0

    .line 27
    .line 28
    aget-object v7, p0, v4

    .line 29
    .line 30
    aget v7, v7, v5

    .line 31
    .line 32
    aput v7, v6, v5

    .line 33
    .line 34
    aget-object v6, v3, v4

    .line 35
    .line 36
    aget-object v7, p0, v2

    .line 37
    .line 38
    aget v7, v7, v5

    .line 39
    .line 40
    aput v7, v6, v5

    .line 41
    .line 42
    add-int/lit8 v5, v5, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_0
    return-object v3
.end method

.method public abstract c()[Landroid/graphics/PointF;
.end method

.method public final d()[[F
    .locals 8

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->b:[[F

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    aget-object v1, p0, v0

    .line 5
    .line 6
    array-length v1, v1

    .line 7
    const/4 v2, 0x2

    .line 8
    new-array v3, v2, [I

    .line 9
    .line 10
    const/4 v4, 0x1

    .line 11
    aput v1, v3, v4

    .line 12
    .line 13
    aput v2, v3, v0

    .line 14
    .line 15
    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 16
    .line 17
    invoke-static {v5, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    check-cast v3, [[F

    .line 22
    .line 23
    move v5, v0

    .line 24
    :goto_0
    if-ge v5, v1, :cond_0

    .line 25
    .line 26
    aget-object v6, v3, v0

    .line 27
    .line 28
    aget-object v7, p0, v2

    .line 29
    .line 30
    aget v7, v7, v5

    .line 31
    .line 32
    aput v7, v6, v5

    .line 33
    .line 34
    aget-object v6, v3, v4

    .line 35
    .line 36
    const/4 v7, 0x3

    .line 37
    aget-object v7, p0, v7

    .line 38
    .line 39
    aget v7, v7, v5

    .line 40
    .line 41
    aput v7, v6, v5

    .line 42
    .line 43
    add-int/lit8 v5, v5, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    return-object v3
.end method

.method public abstract e()[Landroid/graphics/PointF;
.end method

.method public final f()[[F
    .locals 7

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->b:[[F

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    aget-object v1, p0, v0

    .line 5
    .line 6
    array-length v1, v1

    .line 7
    const/4 v2, 0x2

    .line 8
    new-array v3, v2, [I

    .line 9
    .line 10
    const/4 v4, 0x1

    .line 11
    aput v1, v3, v4

    .line 12
    .line 13
    aput v2, v3, v0

    .line 14
    .line 15
    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 16
    .line 17
    invoke-static {v2, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, [[F

    .line 22
    .line 23
    move v3, v0

    .line 24
    :goto_0
    if-ge v3, v1, :cond_0

    .line 25
    .line 26
    aget-object v5, v2, v0

    .line 27
    .line 28
    const/4 v6, 0x3

    .line 29
    aget-object v6, p0, v6

    .line 30
    .line 31
    aget v6, v6, v3

    .line 32
    .line 33
    aput v6, v5, v3

    .line 34
    .line 35
    aget-object v5, v2, v4

    .line 36
    .line 37
    aget-object v6, p0, v0

    .line 38
    .line 39
    aget v6, v6, v3

    .line 40
    .line 41
    aput v6, v5, v3

    .line 42
    .line 43
    add-int/lit8 v3, v3, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    return-object v2
.end method

.method public abstract g()[Landroid/graphics/PointF;
.end method
