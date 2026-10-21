.class public abstract Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAppearanceHandler;


# static fields
.field public static final c:Ljava/util/Set;

.field public static final d:D

.field public static final e:Ljava/util/Set;

.field public static final f:Ljava/util/Set;


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

.field public final b:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "OpenArrow"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    const-string v2, "ClosedArrow"

    .line 12
    .line 13
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    const-string v3, "Square"

    .line 17
    .line 18
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    const-string v4, "Circle"

    .line 22
    .line 23
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    const-string v5, "Diamond"

    .line 27
    .line 28
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c:Ljava/util/Set;

    .line 36
    .line 37
    const-wide/high16 v6, 0x403e000000000000L    # 30.0

    .line 38
    .line 39
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    .line 40
    .line 41
    .line 42
    move-result-wide v6

    .line 43
    sput-wide v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->d:D

    .line 44
    .line 45
    new-instance v0, Ljava/util/HashSet;

    .line 46
    .line 47
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    const-string v4, "RClosedArrow"

    .line 60
    .line 61
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->e:Ljava/util/Set;

    .line 72
    .line 73
    new-instance v0, Ljava/util/HashSet;

    .line 74
    .line 75
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    const-string v1, "ROpenArrow"

    .line 88
    .line 89
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    const-string v1, "Butt"

    .line 93
    .line 94
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    const-string v1, "Slash"

    .line 98
    .line 99
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->f:Ljava/util/Set;

    .line 107
    .line 108
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->b:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 7
    .line 8
    return-void
.end method

.method public static b(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;[F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 6

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    array-length v0, p1

    .line 4
    const/4 v1, 0x4

    .line 5
    if-eq v0, v1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const/4 v2, 0x0

    .line 15
    aget v3, p1, v2

    .line 16
    .line 17
    add-float/2addr v1, v3

    .line 18
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    const/4 v4, 0x1

    .line 23
    aget v5, p1, v4

    .line 24
    .line 25
    add-float/2addr v3, v5

    .line 26
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    aget v2, p1, v2

    .line 31
    .line 32
    sub-float/2addr v5, v2

    .line 33
    const/4 v2, 0x2

    .line 34
    aget v2, p1, v2

    .line 35
    .line 36
    sub-float/2addr v5, v2

    .line 37
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    aget v2, p1, v4

    .line 42
    .line 43
    sub-float/2addr p0, v2

    .line 44
    const/4 v2, 0x3

    .line 45
    aget p1, p1, v2

    .line 46
    .line 47
    sub-float/2addr p0, p1

    .line 48
    invoke-direct {v0, v1, v3, v5, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 49
    .line 50
    .line 51
    return-object v0

    .line 52
    :cond_1
    :goto_0
    return-object p0
.end method

.method public static d(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFF)V
    .locals 6

    .line 1
    sget-wide v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->d:D

    .line 2
    .line 3
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    .line 4
    .line 5
    .line 6
    move-result-wide v2

    .line 7
    float-to-double v4, p3

    .line 8
    mul-double/2addr v2, v4

    .line 9
    double-to-float p3, v2

    .line 10
    add-float/2addr p3, p1

    .line 11
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    mul-double/2addr v0, v4

    .line 16
    double-to-float v0, v0

    .line 17
    add-float v1, p2, v0

    .line 18
    .line 19
    invoke-virtual {p0, p3, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 23
    .line 24
    .line 25
    sub-float/2addr p2, v0

    .line 26
    invoke-virtual {p0, p3, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public static e(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFF)V
    .locals 17

    .line 1
    move/from16 v5, p1

    .line 2
    .line 3
    const v0, 0x3f0d41b7

    .line 4
    .line 5
    .line 6
    mul-float v7, p3, v0

    .line 7
    .line 8
    add-float v4, p2, p3

    .line 9
    .line 10
    move-object/from16 v0, p0

    .line 11
    .line 12
    invoke-virtual {v0, v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 13
    .line 14
    .line 15
    add-float v3, v5, v7

    .line 16
    .line 17
    add-float v1, v5, p3

    .line 18
    .line 19
    add-float v12, p2, v7

    .line 20
    .line 21
    move v13, v1

    .line 22
    move/from16 v14, p2

    .line 23
    .line 24
    move-object v8, v0

    .line 25
    move v11, v1

    .line 26
    move v9, v3

    .line 27
    move v10, v4

    .line 28
    invoke-virtual/range {v8 .. v14}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 29
    .line 30
    .line 31
    move v15, v10

    .line 32
    move/from16 v16, v12

    .line 33
    .line 34
    sub-float v12, p2, v7

    .line 35
    .line 36
    sub-float v4, p2, p3

    .line 37
    .line 38
    move v6, v4

    .line 39
    move v2, v12

    .line 40
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 41
    .line 42
    .line 43
    sub-float v3, p1, v7

    .line 44
    .line 45
    sub-float v1, p1, p3

    .line 46
    .line 47
    move v13, v1

    .line 48
    move-object/from16 v8, p0

    .line 49
    .line 50
    move v11, v1

    .line 51
    move v9, v3

    .line 52
    move v10, v4

    .line 53
    invoke-virtual/range {v8 .. v14}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 54
    .line 55
    .line 56
    move v6, v15

    .line 57
    move v4, v15

    .line 58
    move/from16 v2, v16

    .line 59
    .line 60
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 61
    .line 62
    .line 63
    invoke-virtual/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 64
    .line 65
    .line 66
    return-void
.end method

.method public static f(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFF)V
    .locals 17

    .line 1
    move/from16 v5, p1

    .line 2
    .line 3
    const v0, 0x3f0d41b7

    .line 4
    .line 5
    .line 6
    mul-float v7, p3, v0

    .line 7
    .line 8
    add-float v4, p2, p3

    .line 9
    .line 10
    move-object/from16 v0, p0

    .line 11
    .line 12
    invoke-virtual {v0, v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 13
    .line 14
    .line 15
    sub-float v3, v5, v7

    .line 16
    .line 17
    sub-float v1, v5, p3

    .line 18
    .line 19
    add-float v12, p2, v7

    .line 20
    .line 21
    move v13, v1

    .line 22
    move/from16 v14, p2

    .line 23
    .line 24
    move-object v8, v0

    .line 25
    move v11, v1

    .line 26
    move v9, v3

    .line 27
    move v10, v4

    .line 28
    invoke-virtual/range {v8 .. v14}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 29
    .line 30
    .line 31
    move v15, v10

    .line 32
    move/from16 v16, v12

    .line 33
    .line 34
    sub-float v12, p2, v7

    .line 35
    .line 36
    sub-float v4, p2, p3

    .line 37
    .line 38
    move v6, v4

    .line 39
    move v2, v12

    .line 40
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 41
    .line 42
    .line 43
    add-float v3, p1, v7

    .line 44
    .line 45
    add-float v1, p1, p3

    .line 46
    .line 47
    move v13, v1

    .line 48
    move-object/from16 v8, p0

    .line 49
    .line 50
    move v11, v1

    .line 51
    move v9, v3

    .line 52
    move v10, v4

    .line 53
    invoke-virtual/range {v8 .. v14}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 54
    .line 55
    .line 56
    move v6, v15

    .line 57
    move v4, v15

    .line 58
    move/from16 v2, v16

    .line 59
    .line 60
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 61
    .line 62
    .line 63
    invoke-virtual/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 64
    .line 65
    .line 66
    return-void
.end method

.method public static g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V
    .locals 10

    .line 1
    const/4 v1, 0x1

    .line 2
    if-eqz p7, :cond_0

    .line 3
    .line 4
    const/4 v2, -0x1

    .line 5
    goto :goto_0

    .line 6
    :cond_0
    move v2, v1

    .line 7
    :goto_0
    const-string v3, "OpenArrow"

    .line 8
    .line 9
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const-string v4, "RClosedArrow"

    .line 14
    .line 15
    const-string v5, "ClosedArrow"

    .line 16
    .line 17
    const/high16 v6, 0x41100000    # 9.0f

    .line 18
    .line 19
    if-nez v3, :cond_8

    .line 20
    .line 21
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    if-eqz v3, :cond_1

    .line 26
    .line 27
    goto/16 :goto_2

    .line 28
    .line 29
    :cond_1
    const-string v3, "Butt"

    .line 30
    .line 31
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    const/high16 v7, 0x40400000    # 3.0f

    .line 36
    .line 37
    if-eqz v3, :cond_2

    .line 38
    .line 39
    mul-float v2, p4, v7

    .line 40
    .line 41
    sub-float v3, p3, v2

    .line 42
    .line 43
    invoke-virtual {p1, p2, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 44
    .line 45
    .line 46
    add-float v0, p3, v2

    .line 47
    .line 48
    invoke-virtual {p1, p2, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 49
    .line 50
    .line 51
    goto/16 :goto_3

    .line 52
    .line 53
    :cond_2
    const-string v3, "Diamond"

    .line 54
    .line 55
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    if-eqz v3, :cond_3

    .line 60
    .line 61
    mul-float v2, p4, v7

    .line 62
    .line 63
    sub-float v3, p2, v2

    .line 64
    .line 65
    invoke-virtual {p1, v3, p3}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 66
    .line 67
    .line 68
    add-float v3, p3, v2

    .line 69
    .line 70
    invoke-virtual {p1, p2, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 71
    .line 72
    .line 73
    add-float v3, p2, v2

    .line 74
    .line 75
    invoke-virtual {p1, v3, p3}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 76
    .line 77
    .line 78
    sub-float v0, p3, v2

    .line 79
    .line 80
    invoke-virtual {p1, p2, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 84
    .line 85
    .line 86
    goto/16 :goto_3

    .line 87
    .line 88
    :cond_3
    const-string v3, "Square"

    .line 89
    .line 90
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v3

    .line 94
    if-eqz v3, :cond_4

    .line 95
    .line 96
    mul-float v2, p4, v7

    .line 97
    .line 98
    sub-float/2addr p2, v2

    .line 99
    sub-float v0, p3, v2

    .line 100
    .line 101
    const/high16 v2, 0x40c00000    # 6.0f

    .line 102
    .line 103
    mul-float/2addr v2, p4

    .line 104
    invoke-virtual {p1, p2, v0, v2, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->b(FFFF)V

    .line 105
    .line 106
    .line 107
    goto :goto_3

    .line 108
    :cond_4
    const-string v3, "Circle"

    .line 109
    .line 110
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v3

    .line 114
    if-eqz v3, :cond_5

    .line 115
    .line 116
    mul-float v2, p4, v7

    .line 117
    .line 118
    invoke-static {p1, p2, p3, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->e(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFF)V

    .line 119
    .line 120
    .line 121
    goto :goto_3

    .line 122
    :cond_5
    const-string v3, "ROpenArrow"

    .line 123
    .line 124
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move-result v3

    .line 128
    if-nez v3, :cond_7

    .line 129
    .line 130
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v3

    .line 134
    if-eqz v3, :cond_6

    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_6
    const-string v2, "Slash"

    .line 138
    .line 139
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v2

    .line 143
    if-eqz v2, :cond_9

    .line 144
    .line 145
    mul-float v2, p4, v6

    .line 146
    .line 147
    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    .line 148
    .line 149
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    .line 150
    .line 151
    .line 152
    move-result-wide v8

    .line 153
    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    .line 154
    .line 155
    .line 156
    move-result-wide v8

    .line 157
    float-to-double v2, v2

    .line 158
    mul-double/2addr v8, v2

    .line 159
    double-to-float v8, v8

    .line 160
    add-float/2addr v8, p2

    .line 161
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    .line 162
    .line 163
    .line 164
    move-result-wide v6

    .line 165
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    .line 166
    .line 167
    .line 168
    move-result-wide v6

    .line 169
    mul-double/2addr v6, v2

    .line 170
    double-to-float v6, v6

    .line 171
    add-float/2addr v6, p3

    .line 172
    invoke-virtual {p1, v8, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 173
    .line 174
    .line 175
    const-wide/high16 v6, 0x406e000000000000L    # 240.0

    .line 176
    .line 177
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    .line 178
    .line 179
    .line 180
    move-result-wide v8

    .line 181
    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    .line 182
    .line 183
    .line 184
    move-result-wide v8

    .line 185
    mul-double/2addr v8, v2

    .line 186
    double-to-float v8, v8

    .line 187
    add-float/2addr p2, v8

    .line 188
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    .line 189
    .line 190
    .line 191
    move-result-wide v6

    .line 192
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    .line 193
    .line 194
    .line 195
    move-result-wide v6

    .line 196
    mul-double/2addr v6, v2

    .line 197
    double-to-float v2, v6

    .line 198
    add-float v0, p3, v2

    .line 199
    .line 200
    invoke-virtual {p1, p2, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 201
    .line 202
    .line 203
    goto :goto_3

    .line 204
    :cond_7
    :goto_1
    neg-int v2, v2

    .line 205
    int-to-float v2, v2

    .line 206
    mul-float/2addr v2, p4

    .line 207
    add-float/2addr p2, v2

    .line 208
    mul-float/2addr v2, v6

    .line 209
    invoke-static {p1, p2, p3, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->d(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFF)V

    .line 210
    .line 211
    .line 212
    goto :goto_3

    .line 213
    :cond_8
    :goto_2
    int-to-float v2, v2

    .line 214
    mul-float/2addr v2, p4

    .line 215
    add-float/2addr p2, v2

    .line 216
    mul-float/2addr v2, v6

    .line 217
    invoke-static {p1, p2, p3, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->d(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFF)V

    .line 218
    .line 219
    .line 220
    :cond_9
    :goto_3
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    move-result p2

    .line 224
    if-nez p2, :cond_a

    .line 225
    .line 226
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 227
    .line 228
    .line 229
    move-result p2

    .line 230
    if-eqz p2, :cond_b

    .line 231
    .line 232
    :cond_a
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 233
    .line 234
    .line 235
    :cond_b
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->e:Ljava/util/Set;

    .line 236
    .line 237
    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 238
    .line 239
    .line 240
    move-result p0

    .line 241
    if-eqz p0, :cond_c

    .line 242
    .line 243
    if-eqz p6, :cond_c

    .line 244
    .line 245
    :goto_4
    move p0, p5

    .line 246
    goto :goto_5

    .line 247
    :cond_c
    const/4 v1, 0x0

    .line 248
    goto :goto_4

    .line 249
    :goto_5
    invoke-virtual {p1, p4, p5, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V

    .line 250
    .line 251
    .line 252
    return-void
.end method

.method public static j(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 5

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    add-float/2addr v1, p1

    .line 8
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    add-float/2addr v2, p1

    .line 13
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    const/high16 v4, 0x40000000    # 2.0f

    .line 18
    .line 19
    mul-float/2addr p1, v4

    .line 20
    sub-float/2addr v3, p1

    .line 21
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    sub-float/2addr p0, p1

    .line 26
    invoke-direct {v0, v1, v2, v3, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 27
    .line 28
    .line 29
    return-object v0
.end method

.method public static l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V
    .locals 2

    .line 1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 2
    .line 3
    cmpg-float v0, p1, v0

    .line 4
    .line 5
    if-gez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;

    .line 8
    .line 9
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->i(Ljava/lang/Float;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->h(Ljava/lang/Float;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->I(Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    return-void
.end method


# virtual methods
.method public final c()Lcom/tom_roush/pdfbox/cos/COSStream;
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->b:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 6
    .line 7
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/cos/COSStream;-><init>()V

    .line 8
    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 12
    .line 13
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 14
    .line 15
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->p:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 16
    .line 17
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSStream;-><init>(Lcom/tom_roush/pdfbox/io/ScratchFile;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->l:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-object v0
.end method

.method public final h()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method public final i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->e()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;

    .line 10
    .line 11
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;-><init>()V

    .line 12
    .line 13
    .line 14
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 15
    .line 16
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->A:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 17
    .line 18
    invoke-virtual {v2, v3, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;->a()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    iget-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 28
    .line 29
    instance-of v3, v3, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 30
    .line 31
    if-nez v3, :cond_2

    .line 32
    .line 33
    :cond_1
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;

    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c()Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-direct {v2, p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 40
    .line 41
    .line 42
    iget-object p0, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 43
    .line 44
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->l3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 45
    .line 46
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 47
    .line 48
    .line 49
    :cond_2
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;->a()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    neg-float v1, v1

    .line 65
    float-to-double v1, v1

    .line 66
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    neg-float v0, v0

    .line 71
    float-to-double v3, v0

    .line 72
    invoke-static {v1, v2, v3, v4}, Li3;->e(DD)Li3;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    if-nez v0, :cond_3

    .line 84
    .line 85
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 86
    .line 87
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 88
    .line 89
    .line 90
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 91
    .line 92
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 93
    .line 94
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->i4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 95
    .line 96
    invoke-virtual {v1, v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 97
    .line 98
    .line 99
    :cond_3
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 100
    .line 101
    invoke-direct {v0, p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;Z)V

    .line 102
    .line 103
    .line 104
    return-object v0
.end method

.method public final k(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 8

    .line 1
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;->D()[F

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    array-length v1, v0

    .line 6
    const/high16 v2, 0x40000000    # 2.0f

    .line 7
    .line 8
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 9
    .line 10
    if-nez v1, :cond_1

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    div-float/2addr p2, v2

    .line 17
    invoke-static {v0, p2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->j(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {p1, p2, p2, p2, p2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;->H(FFFF)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 25
    .line 26
    .line 27
    move-result-object p2

    .line 28
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;->D()[F

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    array-length v2, v1

    .line 33
    const/4 v3, 0x4

    .line 34
    if-eq v2, v3, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 38
    .line 39
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    const/4 v4, 0x0

    .line 44
    aget v5, v1, v4

    .line 45
    .line 46
    sub-float/2addr v3, v5

    .line 47
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    const/4 v6, 0x1

    .line 52
    aget v7, v1, v6

    .line 53
    .line 54
    sub-float/2addr v5, v7

    .line 55
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 56
    .line 57
    .line 58
    move-result v7

    .line 59
    aget v4, v1, v4

    .line 60
    .line 61
    add-float/2addr v7, v4

    .line 62
    const/4 v4, 0x2

    .line 63
    aget v4, v1, v4

    .line 64
    .line 65
    add-float/2addr v7, v4

    .line 66
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 67
    .line 68
    .line 69
    move-result p2

    .line 70
    aget v4, v1, v6

    .line 71
    .line 72
    add-float/2addr p2, v4

    .line 73
    const/4 v4, 0x3

    .line 74
    aget v1, v1, v4

    .line 75
    .line 76
    add-float/2addr p2, v1

    .line 77
    invoke-direct {v2, v3, v5, v7, p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 78
    .line 79
    .line 80
    move-object p2, v2

    .line 81
    :goto_0
    invoke-virtual {p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 93
    .line 94
    .line 95
    move-result p2

    .line 96
    neg-float p2, p2

    .line 97
    float-to-double v1, p2

    .line 98
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 99
    .line 100
    .line 101
    move-result p2

    .line 102
    neg-float p2, p2

    .line 103
    float-to-double v3, p2

    .line 104
    invoke-static {v1, v2, v3, v4}, Li3;->e(DD)Li3;

    .line 105
    .line 106
    .line 107
    move-result-object p2

    .line 108
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 112
    .line 113
    .line 114
    return-object v0

    .line 115
    :cond_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    invoke-static {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->b(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;[F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    div-float/2addr p2, v2

    .line 124
    invoke-static {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->j(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    return-object p0
.end method
