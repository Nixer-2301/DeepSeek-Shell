.class public abstract Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/util/HashMap;

.field public b:Lcom/tom_roush/pdfbox/util/Matrix;

.field public c:Lcom/tom_roush/pdfbox/util/Matrix;

.field public d:Ljava/util/Deque;

.field public e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

.field public f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

.field public g:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    const/16 v1, 0x50

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    new-instance v0, Ljava/util/ArrayDeque;

    .line 14
    .line 15
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g:I

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V
    .locals 1

    .line 1
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->d(Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a:Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->b()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public b(Lcom/tom_roush/pdfbox/cos/COSName;)V
    .locals 0

    .line 1
    return-void
.end method

.method public c()V
    .locals 0

    .line 1
    return-void
.end method

.method public final d()V
    .locals 2

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, -0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g:I

    .line 6
    .line 7
    if-gez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v1, "level is "

    .line 12
    .line 13
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    iget p0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g:I

    .line 17
    .line 18
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-string v0, "PdfBox-Android"

    .line 26
    .line 27
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public e()V
    .locals 0

    .line 1
    return-void
.end method

.method public f()V
    .locals 0

    .line 1
    return-void
.end method

.method public final g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 8
    .line 9
    return-object p0
.end method

.method public final h(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 2

    .line 1
    iget-object v0, p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a:Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;

    .line 10
    .line 11
    if-eqz v0, :cond_4

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->d(Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;)V

    .line 14
    .line 15
    .line 16
    :try_start_0
    invoke-virtual {v0, p1, p2}, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :catch_0
    move-exception p0

    .line 21
    instance-of p2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/MissingOperandException;

    .line 22
    .line 23
    const-string v0, "PdfBox-Android"

    .line 24
    .line 25
    if-nez p2, :cond_3

    .line 26
    .line 27
    instance-of p2, p0, Lcom/tom_roush/pdfbox/pdmodel/MissingResourceException;

    .line 28
    .line 29
    if-nez p2, :cond_3

    .line 30
    .line 31
    instance-of p2, p0, Lcom/tom_roush/pdfbox/filter/MissingImageReaderException;

    .line 32
    .line 33
    if-eqz p2, :cond_0

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    instance-of p2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/state/EmptyGraphicsStackException;

    .line 37
    .line 38
    if-eqz p2, :cond_1

    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    iget-object p1, p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a:Ljava/lang/String;

    .line 49
    .line 50
    const-string p2, "Do"

    .line 51
    .line 52
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    if-eqz p1, :cond_2

    .line 57
    .line 58
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    goto :goto_1

    .line 66
    :cond_2
    throw p0

    .line 67
    :cond_3
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    :cond_4
    :goto_1
    return-void
.end method

.method public i(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V
    .locals 6

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 6
    .line 7
    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 11
    .line 12
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 13
    .line 14
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->i()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    new-instance v3, Ljava/util/ArrayList;

    .line 22
    .line 23
    const/4 v4, 0x1

    .line 24
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 25
    .line 26
    .line 27
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 28
    .line 29
    new-instance v3, Ljava/util/IdentityHashMap;

    .line 30
    .line 31
    invoke-direct {v3}, Ljava/util/IdentityHashMap;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->k:Ljava/util/IdentityHashMap;

    .line 35
    .line 36
    new-instance v3, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 37
    .line 38
    invoke-direct {v3}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 39
    .line 40
    .line 41
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 42
    .line 43
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 44
    .line 45
    iget-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 46
    .line 47
    iput-object v4, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->m:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 48
    .line 49
    iput-object v4, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 50
    .line 51
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 52
    .line 53
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->p:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 54
    .line 55
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 56
    .line 57
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 58
    .line 59
    .line 60
    const/4 v4, 0x0

    .line 61
    iput v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->c:F

    .line 62
    .line 63
    iput v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->j:F

    .line 64
    .line 65
    const/high16 v5, 0x42c80000    # 100.0f

    .line 66
    .line 67
    iput v5, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->k:F

    .line 68
    .line 69
    iput v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->l:F

    .line 70
    .line 71
    sget-object v5, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 72
    .line 73
    iput-object v5, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 74
    .line 75
    iput v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->p:F

    .line 76
    .line 77
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 78
    .line 79
    const/high16 v3, 0x3f800000    # 1.0f

    .line 80
    .line 81
    iput v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->r:F

    .line 82
    .line 83
    sget-object v3, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    .line 84
    .line 85
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->s:Landroid/graphics/Paint$Cap;

    .line 86
    .line 87
    sget-object v3, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    .line 88
    .line 89
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->t:Landroid/graphics/Paint$Join;

    .line 90
    .line 91
    const/high16 v3, 0x41200000    # 10.0f

    .line 92
    .line 93
    iput v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->u:F

    .line 94
    .line 95
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 96
    .line 97
    invoke-direct {v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;-><init>()V

    .line 98
    .line 99
    .line 100
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->v:Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 101
    .line 102
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->a:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

    .line 103
    .line 104
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 105
    .line 106
    iput-wide v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->x:D

    .line 107
    .line 108
    const/4 v3, 0x0

    .line 109
    iput-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->y:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 110
    .line 111
    iget-object v4, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 112
    .line 113
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->s()Landroid/graphics/Path;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    invoke-interface {v0, v1}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    iput-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 124
    .line 125
    iput-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 126
    .line 127
    iput-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 128
    .line 129
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->l()Z

    .line 130
    .line 131
    .line 132
    move-result v0

    .line 133
    if-eqz v0, :cond_0

    .line 134
    .line 135
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->j(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V

    .line 136
    .line 137
    .line 138
    :cond_0
    return-void

    .line 139
    :cond_1
    const-string p0, "Page cannot be null"

    .line 140
    .line 141
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    return-void
.end method

.method public final j(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V
    .locals 6

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->m(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->n()Ljava/util/Deque;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    iget-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 14
    .line 15
    invoke-interface {p1}, Lcom/tom_roush/pdfbox/contentstream/PDContentStream;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v4, v3, v3}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 23
    .line 24
    .line 25
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 26
    .line 27
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 28
    .line 29
    .line 30
    invoke-interface {p1}, Lcom/tom_roush/pdfbox/contentstream/PDContentStream;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    if-eqz v2, :cond_1

    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    iget-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 41
    .line 42
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->t(Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/Path;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    iget-boolean v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 47
    .line 48
    if-nez v4, :cond_0

    .line 49
    .line 50
    new-instance v4, Ljava/util/ArrayList;

    .line 51
    .line 52
    iget-object v5, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 55
    .line 56
    .line 57
    iput-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 58
    .line 59
    const/4 v4, 0x1

    .line 60
    iput-boolean v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 61
    .line 62
    :cond_0
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 63
    .line 64
    new-instance v4, Landroid/graphics/Path;

    .line 65
    .line 66
    invoke-direct {v4, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    :cond_1
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->k(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    .line 74
    .line 75
    iput-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 76
    .line 77
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 78
    .line 79
    return-void

    .line 80
    :catchall_0
    move-exception p1

    .line 81
    iput-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 82
    .line 83
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 84
    .line 85
    throw p1
.end method

.method public final k(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;

    .line 7
    .line 8
    invoke-direct {v1, p1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;-><init>(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    :goto_0
    if-eqz p1, :cond_1

    .line 16
    .line 17
    instance-of v2, p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 18
    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    check-cast p1, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 22
    .line 23
    invoke-virtual {p0, p1, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->h(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 27
    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_0
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    :goto_1
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    goto :goto_0

    .line 40
    :cond_1
    return-void
.end method

.method public final l(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->m(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->n()Ljava/util/Deque;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    iget-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 18
    .line 19
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/util/Matrix;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 20
    .line 21
    .line 22
    iget-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 23
    .line 24
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v4, v3, v3}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 32
    .line 33
    .line 34
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->a:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

    .line 35
    .line 36
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 37
    .line 38
    iput-wide v3, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->x:D

    .line 39
    .line 40
    const/4 v3, 0x0

    .line 41
    iput-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->w:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDSoftMask;

    .line 42
    .line 43
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    if-eqz v2, :cond_1

    .line 48
    .line 49
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    iget-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 54
    .line 55
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->t(Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/Path;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    iget-boolean v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 60
    .line 61
    if-nez v4, :cond_0

    .line 62
    .line 63
    new-instance v4, Ljava/util/ArrayList;

    .line 64
    .line 65
    iget-object v5, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 68
    .line 69
    .line 70
    iput-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 71
    .line 72
    const/4 v4, 0x1

    .line 73
    iput-boolean v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 74
    .line 75
    :cond_0
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 76
    .line 77
    new-instance v4, Landroid/graphics/Path;

    .line 78
    .line 79
    invoke-direct {v4, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    :cond_1
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->k(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    .line 87
    .line 88
    iput-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 89
    .line 90
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 91
    .line 92
    return-void

    .line 93
    :catchall_0
    move-exception p1

    .line 94
    iput-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 95
    .line 96
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 97
    .line 98
    throw p1

    .line 99
    :cond_2
    const-string p0, "No current page, call #processChildStream(PDContentStream, PDPage) instead"

    .line 100
    .line 101
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    return-void
.end method

.method public final m(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)Lcom/tom_roush/pdfbox/pdmodel/PDResources;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 2
    .line 3
    invoke-interface {p1}, Lcom/tom_roush/pdfbox/contentstream/PDContentStream;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_0
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 13
    .line 14
    if-eqz p1, :cond_1

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_1
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 18
    .line 19
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 24
    .line 25
    if-nez p1, :cond_2

    .line 26
    .line 27
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 28
    .line 29
    invoke-direct {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 30
    .line 31
    .line 32
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 33
    .line 34
    :cond_2
    :goto_0
    return-object v0
.end method

.method public final n()Ljava/util/Deque;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayDeque;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    invoke-direct {v1, v2}, Ljava/util/ArrayDeque;-><init>(I)V

    .line 7
    .line 8
    .line 9
    iput-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 10
    .line 11
    invoke-interface {v0}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-interface {v1, p0}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public o(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;)V
    .locals 10

    .line 1
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    if-eqz p1, :cond_1

    .line 16
    .line 17
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    const/4 v3, 0x0

    .line 22
    cmpl-float v2, v2, v3

    .line 23
    .line 24
    if-lez v2, :cond_1

    .line 25
    .line 26
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    cmpl-float v2, v2, v3

    .line 31
    .line 32
    if-lez v2, :cond_1

    .line 33
    .line 34
    if-eqz v1, :cond_1

    .line 35
    .line 36
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    cmpl-float v2, v2, v3

    .line 41
    .line 42
    if-lez v2, :cond_1

    .line 43
    .line 44
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    cmpl-float v2, v2, v3

    .line 49
    .line 50
    if-lez v2, :cond_1

    .line 51
    .line 52
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->m(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->n()Ljava/util/Deque;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    new-instance v5, Landroid/graphics/RectF;

    .line 65
    .line 66
    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->t(Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/Path;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    const/4 v7, 0x1

    .line 74
    invoke-virtual {v6, v5, v7}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 78
    .line 79
    .line 80
    move-result v6

    .line 81
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 82
    .line 83
    .line 84
    move-result v8

    .line 85
    invoke-static {v6, v8}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 86
    .line 87
    .line 88
    move-result-object v6

    .line 89
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 90
    .line 91
    .line 92
    move-result v8

    .line 93
    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    div-float/2addr v8, v9

    .line 98
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 99
    .line 100
    .line 101
    move-result p1

    .line 102
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    .line 103
    .line 104
    .line 105
    move-result v9

    .line 106
    div-float/2addr p1, v9

    .line 107
    invoke-static {v8, p1}, Lcom/tom_roush/pdfbox/util/Matrix;->f(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    invoke-virtual {p1, v6, v6}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 112
    .line 113
    .line 114
    iget p1, v5, Landroid/graphics/RectF;->left:F

    .line 115
    .line 116
    neg-float p1, p1

    .line 117
    iget v5, v5, Landroid/graphics/RectF;->top:F

    .line 118
    .line 119
    neg-float v5, v5

    .line 120
    invoke-static {p1, v5}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    invoke-virtual {p1, v6, v6}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/util/Matrix;->m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 132
    .line 133
    .line 134
    move-result-object v4

    .line 135
    iput-object p1, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 136
    .line 137
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 138
    .line 139
    .line 140
    move-result-object v4

    .line 141
    iget-object v5, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 142
    .line 143
    invoke-virtual {v1, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->t(Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/Path;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    iget-boolean v5, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 148
    .line 149
    if-nez v5, :cond_0

    .line 150
    .line 151
    new-instance v5, Ljava/util/ArrayList;

    .line 152
    .line 153
    iget-object v6, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 154
    .line 155
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 156
    .line 157
    .line 158
    iput-object v5, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 159
    .line 160
    iput-boolean v7, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 161
    .line 162
    :cond_0
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 163
    .line 164
    new-instance v5, Landroid/graphics/Path;

    .line 165
    .line 166
    invoke-direct {v5, v1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/util/Matrix;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 173
    .line 174
    .line 175
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->k(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 176
    .line 177
    .line 178
    iput-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 179
    .line 180
    iput-object v2, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 181
    .line 182
    return-void

    .line 183
    :catchall_0
    move-exception p1

    .line 184
    iput-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 185
    .line 186
    iput-object v2, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 187
    .line 188
    throw p1

    .line 189
    :cond_1
    return-void
.end method

.method public p(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;)V
    .locals 0

    .line 1
    invoke-virtual {p2, p3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->I(I)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public q(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 8
    .line 9
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 10
    .line 11
    if-nez v1, :cond_1

    .line 12
    .line 13
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v3, 0x0

    .line 17
    invoke-virtual {v0, v1, v3, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    int-to-long v0, v0

    .line 22
    const-wide/16 v2, 0x0

    .line 23
    .line 24
    cmp-long v0, v0, v2

    .line 25
    .line 26
    if-lez v0, :cond_0

    .line 27
    .line 28
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->j(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V

    .line 29
    .line 30
    .line 31
    :cond_0
    return-void

    .line 32
    :cond_1
    const-string p0, "There is an open OutputStream associated with this COSStream. It must be closed before querying the length of this COSStream."

    .line 33
    .line 34
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_2
    const-string p0, "No current page, call #processChildStream(PDContentStream, PDPage) instead"

    .line 39
    .line 40
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public r(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;)V
    .locals 1

    .line 1
    instance-of v0, p2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->u(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;ILcom/tom_roush/pdfbox/util/Vector;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->p(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final s([B)V
    .locals 14

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 6
    .line 7
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->m:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 8
    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    const-string v2, "PdfBox-Android"

    .line 12
    .line 13
    const-string v3, "No current font, will use default"

    .line 14
    .line 15
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->C:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 19
    .line 20
    :cond_0
    iget v7, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->n:F

    .line 21
    .line 22
    iget v3, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->k:F

    .line 23
    .line 24
    const/high16 v4, 0x42c80000    # 100.0f

    .line 25
    .line 26
    div-float v10, v3, v4

    .line 27
    .line 28
    iget v11, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->c:F

    .line 29
    .line 30
    new-instance v3, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 31
    .line 32
    mul-float v4, v7, v10

    .line 33
    .line 34
    const/4 v8, 0x0

    .line 35
    iget v9, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->p:F

    .line 36
    .line 37
    const/4 v5, 0x0

    .line 38
    const/4 v6, 0x0

    .line 39
    invoke-direct/range {v3 .. v9}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 40
    .line 41
    .line 42
    new-instance v4, Ljava/io/ByteArrayInputStream;

    .line 43
    .line 44
    invoke-direct {v4, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 45
    .line 46
    .line 47
    :goto_0
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    if-lez p1, :cond_4

    .line 52
    .line 53
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->H(Ljava/io/ByteArrayInputStream;)I

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    .line 62
    .line 63
    .line 64
    move-result v6

    .line 65
    sub-int/2addr p1, v6

    .line 66
    const/4 v6, 0x1

    .line 67
    const/4 v8, 0x0

    .line 68
    if-ne p1, v6, :cond_1

    .line 69
    .line 70
    const/16 p1, 0x20

    .line 71
    .line 72
    if-ne v5, p1, :cond_1

    .line 73
    .line 74
    iget p1, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->j:F

    .line 75
    .line 76
    add-float/2addr p1, v8

    .line 77
    goto :goto_1

    .line 78
    :cond_1
    move p1, v8

    .line 79
    :goto_1
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 80
    .line 81
    iget-object v9, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 82
    .line 83
    invoke-virtual {v3, v9}, Lcom/tom_roush/pdfbox/util/Matrix;->m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 84
    .line 85
    .line 86
    move-result-object v9

    .line 87
    invoke-virtual {v9, v6}, Lcom/tom_roush/pdfbox/util/Matrix;->m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 88
    .line 89
    .line 90
    move-result-object v6

    .line 91
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->F()Z

    .line 92
    .line 93
    .line 94
    move-result v9

    .line 95
    if-eqz v9, :cond_2

    .line 96
    .line 97
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->t(I)Lcom/tom_roush/pdfbox/util/Vector;

    .line 98
    .line 99
    .line 100
    move-result-object v9

    .line 101
    iget v12, v9, Lcom/tom_roush/pdfbox/util/Vector;->a:F

    .line 102
    .line 103
    iget v9, v9, Lcom/tom_roush/pdfbox/util/Vector;->b:F

    .line 104
    .line 105
    invoke-static {v12, v9}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 106
    .line 107
    .line 108
    move-result-object v9

    .line 109
    invoke-virtual {v9, v6, v6}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 110
    .line 111
    .line 112
    :cond_2
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->q(I)Lcom/tom_roush/pdfbox/util/Vector;

    .line 113
    .line 114
    .line 115
    move-result-object v9

    .line 116
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->I(I)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p0, v6, v2, v5, v9}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->r(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->F()Z

    .line 123
    .line 124
    .line 125
    move-result v5

    .line 126
    if-eqz v5, :cond_3

    .line 127
    .line 128
    iget v5, v9, Lcom/tom_roush/pdfbox/util/Vector;->b:F

    .line 129
    .line 130
    mul-float/2addr v5, v7

    .line 131
    add-float/2addr v5, v11

    .line 132
    add-float/2addr v5, p1

    .line 133
    goto :goto_2

    .line 134
    :cond_3
    iget v5, v9, Lcom/tom_roush/pdfbox/util/Vector;->a:F

    .line 135
    .line 136
    mul-float/2addr v5, v7

    .line 137
    add-float/2addr v5, v11

    .line 138
    add-float/2addr v5, p1

    .line 139
    mul-float/2addr v5, v10

    .line 140
    move v13, v8

    .line 141
    move v8, v5

    .line 142
    move v5, v13

    .line 143
    :goto_2
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 144
    .line 145
    invoke-static {v8, v5}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 146
    .line 147
    .line 148
    move-result-object v5

    .line 149
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v5, p1, p1}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 153
    .line 154
    .line 155
    goto :goto_0

    .line 156
    :cond_4
    return-void
.end method

.method public t(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->l(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public u(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;ILcom/tom_roush/pdfbox/util/Vector;)V
    .locals 2

    .line 1
    sget-object p4, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 2
    .line 3
    invoke-virtual {p2, p3, p4}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->J(ILcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2, p3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->Q(I)Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    if-eqz p2, :cond_1

    .line 11
    .line 12
    iget-object p3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 13
    .line 14
    if-eqz p3, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->m(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 17
    .line 18
    .line 19
    move-result-object p3

    .line 20
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->n()Ljava/util/Deque;

    .line 21
    .line 22
    .line 23
    move-result-object p4

    .line 24
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iput-object p1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 29
    .line 30
    iget-object v0, p2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 31
    .line 32
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-virtual {v0, p1, p1}, Lcom/tom_roush/pdfbox/util/Matrix;->n(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 37
    .line 38
    .line 39
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 40
    .line 41
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 42
    .line 43
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 47
    .line 48
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 49
    .line 50
    new-instance v1, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 51
    .line 52
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>()V

    .line 53
    .line 54
    .line 55
    iput-object v1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 56
    .line 57
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->k(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    .line 59
    .line 60
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 61
    .line 62
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 63
    .line 64
    iput-object p4, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 65
    .line 66
    iput-object p3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 67
    .line 68
    return-void

    .line 69
    :catchall_0
    move-exception p2

    .line 70
    iput-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 71
    .line 72
    iput-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->c:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 73
    .line 74
    iput-object p4, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->d:Ljava/util/Deque;

    .line 75
    .line 76
    iput-object p3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 77
    .line 78
    throw p2

    .line 79
    :cond_0
    const-string p0, "No current page, call #processChildStream(PDContentStream, PDPage) instead"

    .line 80
    .line 81
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    :cond_1
    return-void
.end method

.method public final v(F)F
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    aget v0, p0, v0

    .line 11
    .line 12
    const/4 v1, 0x3

    .line 13
    aget v1, p0, v1

    .line 14
    .line 15
    add-float/2addr v0, v1

    .line 16
    const/4 v1, 0x4

    .line 17
    aget v1, p0, v1

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    aget p0, p0, v2

    .line 21
    .line 22
    add-float/2addr v1, p0

    .line 23
    mul-float/2addr v0, v0

    .line 24
    mul-float/2addr v1, v1

    .line 25
    add-float/2addr v1, v0

    .line 26
    float-to-double v0, v1

    .line 27
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    .line 28
    .line 29
    mul-double/2addr v0, v2

    .line 30
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    .line 31
    .line 32
    .line 33
    move-result-wide v0

    .line 34
    double-to-float p0, v0

    .line 35
    mul-float/2addr p1, p0

    .line 36
    return p1
.end method

.method public final w(FF)Landroid/graphics/PointF;
    .locals 2

    .line 1
    const/4 v0, 0x2

    .line 2
    new-array v0, v0, [F

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    aput p1, v0, v1

    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    aput p2, v0, p1

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {p0, v0, v0}, Li3;->i([F[F)V

    .line 21
    .line 22
    .line 23
    new-instance p0, Landroid/graphics/PointF;

    .line 24
    .line 25
    aget p2, v0, v1

    .line 26
    .line 27
    aget p1, v0, p1

    .line 28
    .line 29
    invoke-direct {p0, p2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 30
    .line 31
    .line 32
    return-object p0
.end method
