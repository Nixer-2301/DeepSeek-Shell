.class Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static l(I)[[D
    .locals 19

    .line 1
    const/4 v0, 0x1

    .line 2
    shl-int v1, v0, p0

    .line 3
    .line 4
    add-int/lit8 v2, v1, 0x1

    .line 5
    .line 6
    const/4 v3, 0x2

    .line 7
    new-array v4, v3, [I

    .line 8
    .line 9
    aput v2, v4, v0

    .line 10
    .line 11
    const/4 v5, 0x0

    .line 12
    const/4 v6, 0x4

    .line 13
    aput v6, v4, v5

    .line 14
    .line 15
    sget-object v6, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 16
    .line 17
    invoke-static {v6, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    check-cast v4, [[D

    .line 22
    .line 23
    int-to-double v6, v1

    .line 24
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    .line 25
    .line 26
    div-double v6, v8, v6

    .line 27
    .line 28
    neg-double v10, v6

    .line 29
    move v1, v5

    .line 30
    :goto_0
    if-ge v1, v2, :cond_0

    .line 31
    .line 32
    add-double/2addr v10, v6

    .line 33
    aget-object v12, v4, v5

    .line 34
    .line 35
    sub-double v13, v8, v10

    .line 36
    .line 37
    mul-double v15, v13, v13

    .line 38
    .line 39
    mul-double/2addr v15, v13

    .line 40
    aput-wide v15, v12, v1

    .line 41
    .line 42
    aget-object v12, v4, v0

    .line 43
    .line 44
    const-wide/high16 v15, 0x4008000000000000L    # 3.0

    .line 45
    .line 46
    mul-double/2addr v15, v10

    .line 47
    mul-double v17, v15, v13

    .line 48
    .line 49
    mul-double v17, v17, v13

    .line 50
    .line 51
    aput-wide v17, v12, v1

    .line 52
    .line 53
    aget-object v12, v4, v3

    .line 54
    .line 55
    mul-double/2addr v15, v10

    .line 56
    mul-double/2addr v15, v13

    .line 57
    aput-wide v15, v12, v1

    .line 58
    .line 59
    const/4 v12, 0x3

    .line 60
    aget-object v12, v4, v12

    .line 61
    .line 62
    mul-double v13, v10, v10

    .line 63
    .line 64
    mul-double/2addr v13, v10

    .line 65
    aput-wide v13, v12, v1

    .line 66
    .line 67
    add-int/lit8 v1, v1, 0x1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_0
    return-object v4
.end method


# virtual methods
.method public final c()[Landroid/graphics/PointF;
    .locals 5

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v1, v0, [Landroid/graphics/PointF;

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v0, :cond_0

    .line 6
    .line 7
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 8
    .line 9
    aget-object v3, v3, v2

    .line 10
    .line 11
    const/4 v4, 0x3

    .line 12
    aget-object v3, v3, v4

    .line 13
    .line 14
    aput-object v3, v1, v2

    .line 15
    .line 16
    add-int/lit8 v2, v2, 0x1

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    return-object v1
.end method

.method public final e()[Landroid/graphics/PointF;
    .locals 5

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v1, v0, [Landroid/graphics/PointF;

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v0, :cond_0

    .line 6
    .line 7
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 8
    .line 9
    const/4 v4, 0x3

    .line 10
    aget-object v3, v3, v4

    .line 11
    .line 12
    rsub-int/lit8 v4, v2, 0x3

    .line 13
    .line 14
    aget-object v3, v3, v4

    .line 15
    .line 16
    aput-object v3, v1, v2

    .line 17
    .line 18
    add-int/lit8 v2, v2, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    return-object v1
.end method

.method public final g()[Landroid/graphics/PointF;
    .locals 6

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v1, v0, [Landroid/graphics/PointF;

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    move v3, v2

    .line 6
    :goto_0
    if-ge v3, v0, :cond_0

    .line 7
    .line 8
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 9
    .line 10
    rsub-int/lit8 v5, v3, 0x3

    .line 11
    .line 12
    aget-object v4, v4, v5

    .line 13
    .line 14
    aget-object v4, v4, v2

    .line 15
    .line 16
    aput-object v4, v1, v3

    .line 17
    .line 18
    add-int/lit8 v3, v3, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    return-object v1
.end method

.method public final m(Landroid/graphics/PointF;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    aget-object v2, v0, v1

    .line 5
    .line 6
    aget-object v2, v2, v1

    .line 7
    .line 8
    const/4 v3, 0x3

    .line 9
    aget-object v0, v0, v3

    .line 10
    .line 11
    aget-object v0, v0, v1

    .line 12
    .line 13
    invoke-static {p1, v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 14
    .line 15
    .line 16
    move-result-wide v4

    .line 17
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 18
    .line 19
    aget-object v0, p0, v1

    .line 20
    .line 21
    aget-object v0, v0, v3

    .line 22
    .line 23
    aget-object p0, p0, v3

    .line 24
    .line 25
    aget-object p0, p0, v3

    .line 26
    .line 27
    invoke-static {p1, v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 28
    .line 29
    .line 30
    move-result-wide p0

    .line 31
    mul-double/2addr v4, p0

    .line 32
    const-wide/16 p0, 0x0

    .line 33
    .line 34
    cmpl-double p0, v4, p0

    .line 35
    .line 36
    if-lez p0, :cond_0

    .line 37
    .line 38
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_0
    return v1
.end method

.method public final n(Landroid/graphics/PointF;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    aget-object v0, v0, v1

    .line 5
    .line 6
    aget-object v2, v0, v1

    .line 7
    .line 8
    const/4 v3, 0x3

    .line 9
    aget-object v0, v0, v3

    .line 10
    .line 11
    invoke-static {p1, v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 12
    .line 13
    .line 14
    move-result-wide v4

    .line 15
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 16
    .line 17
    aget-object p0, p0, v3

    .line 18
    .line 19
    aget-object v0, p0, v1

    .line 20
    .line 21
    aget-object p0, p0, v3

    .line 22
    .line 23
    invoke-static {p1, v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 24
    .line 25
    .line 26
    move-result-wide p0

    .line 27
    mul-double/2addr v4, p0

    .line 28
    const-wide/16 p0, 0x0

    .line 29
    .line 30
    cmpl-double p0, v4, p0

    .line 31
    .line 32
    if-lez p0, :cond_0

    .line 33
    .line 34
    const/4 p0, 0x1

    .line 35
    return p0

    .line 36
    :cond_0
    return v1
.end method
