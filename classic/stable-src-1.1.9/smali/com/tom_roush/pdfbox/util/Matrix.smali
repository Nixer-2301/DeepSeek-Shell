.class public final Lcom/tom_roush/pdfbox/util/Matrix;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public c:[F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    .line 65
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(FFFFFF)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    .line 56
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    const/4 p0, 0x0

    .line 57
    aput p1, v0, p0

    const/4 p0, 0x1

    .line 58
    aput p2, v0, p0

    const/4 p0, 0x3

    .line 59
    aput p3, v0, p0

    const/4 p0, 0x4

    .line 60
    aput p4, v0, p0

    const/4 p0, 0x6

    .line 61
    aput p5, v0, p0

    const/4 p0, 0x7

    .line 62
    aput p6, v0, p0

    const/16 p0, 0x8

    const/high16 p1, 0x3f800000    # 1.0f

    .line 63
    aput p1, v0, p0

    return-void
.end method

.method public constructor <init>(Li3;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x9

    .line 5
    .line 6
    new-array v0, v0, [F

    .line 7
    .line 8
    iput-object v0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 9
    .line 10
    iget-wide v1, p1, Li3;->c:D

    .line 11
    .line 12
    double-to-float p0, v1

    .line 13
    const/4 v1, 0x0

    .line 14
    aput p0, v0, v1

    .line 15
    .line 16
    iget-wide v1, p1, Li3;->j:D

    .line 17
    .line 18
    double-to-float p0, v1

    .line 19
    const/4 v1, 0x1

    .line 20
    aput p0, v0, v1

    .line 21
    .line 22
    iget-wide v1, p1, Li3;->k:D

    .line 23
    .line 24
    double-to-float p0, v1

    .line 25
    const/4 v1, 0x3

    .line 26
    aput p0, v0, v1

    .line 27
    .line 28
    iget-wide v1, p1, Li3;->l:D

    .line 29
    .line 30
    double-to-float p0, v1

    .line 31
    const/4 v1, 0x4

    .line 32
    aput p0, v0, v1

    .line 33
    .line 34
    iget-wide v1, p1, Li3;->m:D

    .line 35
    .line 36
    double-to-float p0, v1

    .line 37
    const/4 v1, 0x6

    .line 38
    aput p0, v0, v1

    .line 39
    .line 40
    iget-wide p0, p1, Li3;->n:D

    .line 41
    .line 42
    double-to-float p0, p0

    .line 43
    const/4 p1, 0x7

    .line 44
    aput p0, v0, p1

    .line 45
    .line 46
    const/16 p0, 0x8

    .line 47
    .line 48
    const/high16 p1, 0x3f800000    # 1.0f

    .line 49
    .line 50
    aput p1, v0, p0

    .line 51
    .line 52
    return-void
.end method

.method public constructor <init>([F)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    return-void
.end method

.method public static d(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 5

    .line 1
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance p0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 6
    .line 7
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 8
    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_0
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 12
    .line 13
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    const/4 v1, 0x6

    .line 20
    if-ge v0, v1, :cond_1

    .line 21
    .line 22
    new-instance p0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 23
    .line 24
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 25
    .line 26
    .line 27
    return-object p0

    .line 28
    :cond_1
    const/4 v0, 0x0

    .line 29
    move v2, v0

    .line 30
    :goto_0
    if-ge v2, v1, :cond_3

    .line 31
    .line 32
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    instance-of v3, v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 37
    .line 38
    if-nez v3, :cond_2

    .line 39
    .line 40
    new-instance p0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 41
    .line 42
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 43
    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_3
    new-instance v2, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 50
    .line 51
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 52
    .line 53
    .line 54
    const/16 v3, 0x9

    .line 55
    .line 56
    new-array v3, v3, [F

    .line 57
    .line 58
    iput-object v3, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 59
    .line 60
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 65
    .line 66
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    aput v4, v3, v0

    .line 71
    .line 72
    iget-object v0, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 73
    .line 74
    const/4 v3, 0x1

    .line 75
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 76
    .line 77
    .line 78
    move-result-object v4

    .line 79
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 80
    .line 81
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    aput v4, v0, v3

    .line 86
    .line 87
    iget-object v0, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 88
    .line 89
    const/4 v3, 0x2

    .line 90
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 95
    .line 96
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 97
    .line 98
    .line 99
    move-result v3

    .line 100
    const/4 v4, 0x3

    .line 101
    aput v3, v0, v4

    .line 102
    .line 103
    iget-object v0, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 104
    .line 105
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 106
    .line 107
    .line 108
    move-result-object v3

    .line 109
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 110
    .line 111
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    const/4 v4, 0x4

    .line 116
    aput v3, v0, v4

    .line 117
    .line 118
    iget-object v0, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 119
    .line 120
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 121
    .line 122
    .line 123
    move-result-object v3

    .line 124
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 125
    .line 126
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 127
    .line 128
    .line 129
    move-result v3

    .line 130
    aput v3, v0, v1

    .line 131
    .line 132
    iget-object v0, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 133
    .line 134
    const/4 v1, 0x5

    .line 135
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 140
    .line 141
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 142
    .line 143
    .line 144
    move-result p0

    .line 145
    const/4 v1, 0x7

    .line 146
    aput p0, v0, v1

    .line 147
    .line 148
    iget-object p0, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 149
    .line 150
    const/16 v0, 0x8

    .line 151
    .line 152
    const/high16 v1, 0x3f800000    # 1.0f

    .line 153
    .line 154
    aput v1, p0, v0

    .line 155
    .line 156
    return-object v2
.end method

.method public static e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 9

    .line 1
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    double-to-float v3, v0

    .line 6
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    .line 7
    .line 8
    .line 9
    move-result-wide p0

    .line 10
    double-to-float v4, p0

    .line 11
    new-instance v2, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 12
    .line 13
    neg-float v5, v4

    .line 14
    move v6, v3

    .line 15
    move v7, p2

    .line 16
    move v8, p3

    .line 17
    invoke-direct/range {v2 .. v8}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 18
    .line 19
    .line 20
    return-object v2
.end method

.method public static f(FF)Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 7

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    const/4 v5, 0x0

    .line 4
    const/4 v6, 0x0

    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x0

    .line 7
    move v1, p0

    .line 8
    move v4, p1

    .line 9
    invoke-direct/range {v0 .. v6}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public static i(FF)Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 7

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    const/4 v3, 0x0

    .line 4
    const/high16 v4, 0x3f800000    # 1.0f

    .line 5
    .line 6
    const/high16 v1, 0x3f800000    # 1.0f

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    move v5, p0

    .line 10
    move v6, p1

    .line 11
    invoke-direct/range {v0 .. v6}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public static l(F)Z
    .locals 1

    .line 1
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 6
    .line 7
    .line 8
    cmpg-float p0, p0, v0

    .line 9
    .line 10
    if-gtz p0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x1

    .line 13
    return p0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0
.end method


# virtual methods
.method public final a()Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 4
    .line 5
    invoke-virtual {p0}, [F->clone()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, [F

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>([F)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public final c()Li3;
    .locals 8

    .line 1
    new-instance v0, Li3;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    aget v1, p0, v1

    .line 7
    .line 8
    const/4 v2, 0x1

    .line 9
    aget v2, p0, v2

    .line 10
    .line 11
    const/4 v3, 0x3

    .line 12
    aget v3, p0, v3

    .line 13
    .line 14
    const/4 v4, 0x4

    .line 15
    aget v4, p0, v4

    .line 16
    .line 17
    const/4 v5, 0x6

    .line 18
    aget v5, p0, v5

    .line 19
    .line 20
    const/4 v6, 0x7

    .line 21
    aget p0, p0, v6

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    const/4 v6, -0x1

    .line 27
    iput v6, v0, Li3;->o:I

    .line 28
    .line 29
    float-to-double v6, v1

    .line 30
    iput-wide v6, v0, Li3;->c:D

    .line 31
    .line 32
    float-to-double v1, v2

    .line 33
    iput-wide v1, v0, Li3;->j:D

    .line 34
    .line 35
    float-to-double v1, v3

    .line 36
    iput-wide v1, v0, Li3;->k:D

    .line 37
    .line 38
    float-to-double v1, v4

    .line 39
    iput-wide v1, v0, Li3;->l:D

    .line 40
    .line 41
    float-to-double v1, v5

    .line 42
    iput-wide v1, v0, Li3;->m:D

    .line 43
    .line 44
    float-to-double v1, p0

    .line 45
    iput-wide v1, v0, Li3;->n:D

    .line 46
    .line 47
    return-object v0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/util/Matrix;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    if-ne p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_0
    const/4 v0, 0x0

    .line 6
    if-nez p1, :cond_1

    .line 7
    .line 8
    return v0

    .line 9
    :cond_1
    const-class v1, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    if-eq v1, v2, :cond_2

    .line 16
    .line 17
    return v0

    .line 18
    :cond_2
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 19
    .line 20
    check-cast p1, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 21
    .line 22
    iget-object p1, p1, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 23
    .line 24
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([F[F)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    return p0
.end method

.method public final g()F
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    aget v2, v0, v1

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    cmpl-float v2, v2, v3

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-eqz v2, :cond_0

    .line 11
    .line 12
    aget v0, v0, v3

    .line 13
    .line 14
    float-to-double v2, v0

    .line 15
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 16
    .line 17
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    .line 18
    .line 19
    .line 20
    move-result-wide v2

    .line 21
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 22
    .line 23
    aget p0, p0, v1

    .line 24
    .line 25
    float-to-double v0, p0

    .line 26
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    .line 27
    .line 28
    .line 29
    move-result-wide v0

    .line 30
    add-double/2addr v0, v2

    .line 31
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    .line 32
    .line 33
    .line 34
    move-result-wide v0

    .line 35
    double-to-float p0, v0

    .line 36
    return p0

    .line 37
    :cond_0
    aget p0, v0, v3

    .line 38
    .line 39
    return p0
.end method

.method public final h()F
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    aget v1, v0, v1

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    cmpl-float v2, v1, v2

    .line 8
    .line 9
    const/4 v3, 0x4

    .line 10
    if-eqz v2, :cond_0

    .line 11
    .line 12
    float-to-double v0, v1

    .line 13
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 14
    .line 15
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    .line 16
    .line 17
    .line 18
    move-result-wide v0

    .line 19
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 20
    .line 21
    aget p0, p0, v3

    .line 22
    .line 23
    float-to-double v2, p0

    .line 24
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    .line 25
    .line 26
    .line 27
    move-result-wide v2

    .line 28
    add-double/2addr v2, v0

    .line 29
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    .line 30
    .line 31
    .line 32
    move-result-wide v0

    .line 33
    double-to-float p0, v0

    .line 34
    return p0

    .line 35
    :cond_0
    aget p0, v0, v3

    .line 36
    .line 37
    return p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 2
    .line 3
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([F)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final j()F
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 2
    .line 3
    const/4 v0, 0x6

    .line 4
    aget p0, p0, v0

    .line 5
    .line 6
    return p0
.end method

.method public final k()F
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 2
    .line 3
    const/4 v0, 0x7

    .line 4
    aget p0, p0, v0

    .line 5
    .line 6
    return p0
.end method

.method public final m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public final n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    if-eq v2, v1, :cond_0

    .line 10
    .line 11
    if-eq v2, v0, :cond_0

    .line 12
    .line 13
    iget-object v3, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/16 v3, 0x9

    .line 17
    .line 18
    new-array v3, v3, [F

    .line 19
    .line 20
    :goto_0
    iget-object v0, v0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 21
    .line 22
    iget-object v1, v1, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 23
    .line 24
    const/4 v4, 0x0

    .line 25
    aget v5, v0, v4

    .line 26
    .line 27
    aget v6, v1, v4

    .line 28
    .line 29
    mul-float/2addr v5, v6

    .line 30
    const/4 v6, 0x1

    .line 31
    aget v7, v0, v6

    .line 32
    .line 33
    const/4 v8, 0x3

    .line 34
    aget v9, v1, v8

    .line 35
    .line 36
    mul-float v10, v7, v9

    .line 37
    .line 38
    add-float/2addr v10, v5

    .line 39
    const/4 v5, 0x2

    .line 40
    aget v11, v0, v5

    .line 41
    .line 42
    const/4 v12, 0x6

    .line 43
    aget v13, v1, v12

    .line 44
    .line 45
    mul-float v14, v11, v13

    .line 46
    .line 47
    add-float/2addr v14, v10

    .line 48
    aput v14, v3, v4

    .line 49
    .line 50
    aget v10, v0, v4

    .line 51
    .line 52
    aget v15, v1, v6

    .line 53
    .line 54
    mul-float/2addr v15, v10

    .line 55
    const/16 v16, 0x4

    .line 56
    .line 57
    aget v17, v1, v16

    .line 58
    .line 59
    mul-float v7, v7, v17

    .line 60
    .line 61
    add-float/2addr v7, v15

    .line 62
    const/4 v15, 0x7

    .line 63
    aget v18, v1, v15

    .line 64
    .line 65
    mul-float v19, v11, v18

    .line 66
    .line 67
    add-float v19, v19, v7

    .line 68
    .line 69
    aput v19, v3, v6

    .line 70
    .line 71
    aget v7, v1, v5

    .line 72
    .line 73
    mul-float/2addr v10, v7

    .line 74
    aget v7, v0, v6

    .line 75
    .line 76
    const/16 v19, 0x5

    .line 77
    .line 78
    aget v20, v1, v19

    .line 79
    .line 80
    mul-float v7, v7, v20

    .line 81
    .line 82
    add-float/2addr v7, v10

    .line 83
    const/16 v10, 0x8

    .line 84
    .line 85
    aget v21, v1, v10

    .line 86
    .line 87
    mul-float v11, v11, v21

    .line 88
    .line 89
    add-float/2addr v11, v7

    .line 90
    aput v11, v3, v5

    .line 91
    .line 92
    aget v7, v0, v8

    .line 93
    .line 94
    aget v4, v1, v4

    .line 95
    .line 96
    mul-float/2addr v7, v4

    .line 97
    aget v11, v0, v16

    .line 98
    .line 99
    mul-float/2addr v9, v11

    .line 100
    add-float/2addr v9, v7

    .line 101
    aget v7, v0, v19

    .line 102
    .line 103
    mul-float v22, v7, v13

    .line 104
    .line 105
    add-float v22, v22, v9

    .line 106
    .line 107
    aput v22, v3, v8

    .line 108
    .line 109
    aget v9, v0, v8

    .line 110
    .line 111
    aget v22, v1, v6

    .line 112
    .line 113
    mul-float v23, v9, v22

    .line 114
    .line 115
    mul-float v11, v11, v17

    .line 116
    .line 117
    add-float v11, v11, v23

    .line 118
    .line 119
    mul-float v17, v7, v18

    .line 120
    .line 121
    add-float v17, v17, v11

    .line 122
    .line 123
    aput v17, v3, v16

    .line 124
    .line 125
    aget v11, v1, v5

    .line 126
    .line 127
    mul-float/2addr v9, v11

    .line 128
    aget v17, v0, v16

    .line 129
    .line 130
    mul-float v17, v17, v20

    .line 131
    .line 132
    add-float v17, v17, v9

    .line 133
    .line 134
    mul-float v7, v7, v21

    .line 135
    .line 136
    add-float v7, v7, v17

    .line 137
    .line 138
    aput v7, v3, v19

    .line 139
    .line 140
    aget v7, v0, v12

    .line 141
    .line 142
    mul-float/2addr v7, v4

    .line 143
    aget v4, v0, v15

    .line 144
    .line 145
    aget v9, v1, v8

    .line 146
    .line 147
    mul-float/2addr v9, v4

    .line 148
    add-float/2addr v9, v7

    .line 149
    aget v7, v0, v10

    .line 150
    .line 151
    mul-float/2addr v13, v7

    .line 152
    add-float/2addr v13, v9

    .line 153
    aput v13, v3, v12

    .line 154
    .line 155
    aget v9, v0, v12

    .line 156
    .line 157
    mul-float v22, v22, v9

    .line 158
    .line 159
    aget v13, v1, v16

    .line 160
    .line 161
    mul-float/2addr v4, v13

    .line 162
    add-float v4, v4, v22

    .line 163
    .line 164
    mul-float v18, v18, v7

    .line 165
    .line 166
    add-float v18, v18, v4

    .line 167
    .line 168
    aput v18, v3, v15

    .line 169
    .line 170
    mul-float/2addr v9, v11

    .line 171
    aget v0, v0, v15

    .line 172
    .line 173
    aget v1, v1, v19

    .line 174
    .line 175
    mul-float/2addr v0, v1

    .line 176
    add-float/2addr v0, v9

    .line 177
    mul-float v7, v7, v21

    .line 178
    .line 179
    add-float/2addr v7, v0

    .line 180
    aput v7, v3, v10

    .line 181
    .line 182
    invoke-static {v14}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 183
    .line 184
    .line 185
    move-result v0

    .line 186
    if-eqz v0, :cond_2

    .line 187
    .line 188
    aget v0, v3, v6

    .line 189
    .line 190
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 191
    .line 192
    .line 193
    move-result v0

    .line 194
    if-eqz v0, :cond_2

    .line 195
    .line 196
    aget v0, v3, v5

    .line 197
    .line 198
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 199
    .line 200
    .line 201
    move-result v0

    .line 202
    if-eqz v0, :cond_2

    .line 203
    .line 204
    aget v0, v3, v8

    .line 205
    .line 206
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 207
    .line 208
    .line 209
    move-result v0

    .line 210
    if-eqz v0, :cond_2

    .line 211
    .line 212
    aget v0, v3, v16

    .line 213
    .line 214
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 215
    .line 216
    .line 217
    move-result v0

    .line 218
    if-eqz v0, :cond_2

    .line 219
    .line 220
    aget v0, v3, v19

    .line 221
    .line 222
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 223
    .line 224
    .line 225
    move-result v0

    .line 226
    if-eqz v0, :cond_2

    .line 227
    .line 228
    aget v0, v3, v12

    .line 229
    .line 230
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 231
    .line 232
    .line 233
    move-result v0

    .line 234
    if-eqz v0, :cond_2

    .line 235
    .line 236
    aget v0, v3, v15

    .line 237
    .line 238
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 239
    .line 240
    .line 241
    move-result v0

    .line 242
    if-eqz v0, :cond_2

    .line 243
    .line 244
    aget v0, v3, v10

    .line 245
    .line 246
    invoke-static {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->l(F)Z

    .line 247
    .line 248
    .line 249
    move-result v0

    .line 250
    if-eqz v0, :cond_2

    .line 251
    .line 252
    if-nez v2, :cond_1

    .line 253
    .line 254
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 255
    .line 256
    invoke-direct {v0, v3}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>([F)V

    .line 257
    .line 258
    .line 259
    return-object v0

    .line 260
    :cond_1
    iput-object v3, v2, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 261
    .line 262
    return-object v2

    .line 263
    :cond_2
    const-string v0, "Multiplying two matrices produces illegal values"

    .line 264
    .line 265
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 266
    .line 267
    .line 268
    const/4 v0, 0x0

    .line 269
    return-object v0
.end method

.method public final o(FF)Landroid/graphics/PointF;
    .locals 6

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    aget v0, p0, v0

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    aget v1, p0, v1

    .line 8
    .line 9
    const/4 v2, 0x3

    .line 10
    aget v2, p0, v2

    .line 11
    .line 12
    const/4 v3, 0x4

    .line 13
    aget v3, p0, v3

    .line 14
    .line 15
    const/4 v4, 0x6

    .line 16
    aget v4, p0, v4

    .line 17
    .line 18
    const/4 v5, 0x7

    .line 19
    aget p0, p0, v5

    .line 20
    .line 21
    new-instance v5, Landroid/graphics/PointF;

    .line 22
    .line 23
    mul-float/2addr v0, p1

    .line 24
    mul-float/2addr v2, p2

    .line 25
    add-float/2addr v2, v0

    .line 26
    add-float/2addr v2, v4

    .line 27
    mul-float/2addr p1, v1

    .line 28
    mul-float/2addr p2, v3

    .line 29
    add-float/2addr p2, p1

    .line 30
    add-float/2addr p2, p0

    .line 31
    invoke-direct {v5, v2, p2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 32
    .line 33
    .line 34
    return-object v5
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "["

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    aget v1, v1, v2

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    const-string v1, ","

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    iget-object v2, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 22
    .line 23
    const/4 v3, 0x1

    .line 24
    aget v2, v2, v3

    .line 25
    .line 26
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    iget-object v2, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 33
    .line 34
    const/4 v3, 0x3

    .line 35
    aget v2, v2, v3

    .line 36
    .line 37
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    iget-object v2, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 44
    .line 45
    const/4 v3, 0x4

    .line 46
    aget v2, v2, v3

    .line 47
    .line 48
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    iget-object v2, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 55
    .line 56
    const/4 v3, 0x6

    .line 57
    aget v2, v2, v3

    .line 58
    .line 59
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 66
    .line 67
    const/4 v1, 0x7

    .line 68
    aget p0, p0, v1

    .line 69
    .line 70
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-string p0, "]"

    .line 74
    .line 75
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    return-object p0
.end method
