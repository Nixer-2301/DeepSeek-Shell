.class public Lcom/tom_roush/pdfbox/rendering/PageDrawer;
.super Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/rendering/PageDrawer$TransparencyGroup;
    }
.end annotation


# instance fields
.field public final i:Lcom/tom_roush/pdfbox/rendering/PDFRenderer;

.field public j:Landroid/graphics/Paint;

.field public k:Landroid/graphics/Canvas;

.field public l:Li3;

.field public m:F

.field public n:F

.field public o:Landroid/graphics/Path;

.field public p:Landroid/graphics/Region;

.field public q:I

.field public r:Ljava/util/ArrayList;

.field public final s:Ljava/util/HashMap;

.field public final t:Landroid/graphics/PointF;

.field public final u:Ljava/util/ArrayDeque;

.field public v:I

.field public final w:Lcom/tom_roush/pdfbox/rendering/RenderDestination;

.field public x:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/rendering/PageDrawerParameters;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lcom/tom_roush/pdfbox/rendering/PageDrawerParameters;->b:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Landroid/graphics/Path;

    .line 7
    .line 8
    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->q:I

    .line 15
    .line 16
    new-instance v0, Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->s:Ljava/util/HashMap;

    .line 22
    .line 23
    new-instance v0, Landroid/graphics/PointF;

    .line 24
    .line 25
    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->t:Landroid/graphics/PointF;

    .line 29
    .line 30
    new-instance v0, Ljava/util/ArrayDeque;

    .line 31
    .line 32
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->u:Ljava/util/ArrayDeque;

    .line 36
    .line 37
    new-instance v0, Lcom/tom_roush/pdfbox/rendering/PageDrawer$1;

    .line 38
    .line 39
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->x:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;

    .line 43
    .line 44
    iget-object p1, p1, Lcom/tom_roush/pdfbox/rendering/PageDrawerParameters;->a:Lcom/tom_roush/pdfbox/rendering/PDFRenderer;

    .line 45
    .line 46
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->i:Lcom/tom_roush/pdfbox/rendering/PDFRenderer;

    .line 47
    .line 48
    sget-object p1, Lcom/tom_roush/pdfbox/rendering/RenderDestination;->c:Lcom/tom_roush/pdfbox/rendering/RenderDestination;

    .line 49
    .line 50
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->w:Lcom/tom_roush/pdfbox/rendering/RenderDestination;

    .line 51
    .line 52
    return-void
.end method

.method public static D(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;Ljava/util/HashSet;)Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    invoke-virtual {p1, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    goto :goto_2

    .line 12
    :cond_0
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    if-nez p0, :cond_1

    .line 22
    .line 23
    goto :goto_2

    .line 24
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->z1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 25
    .line 26
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/util/Set;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_4

    .line 39
    .line 40
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 45
    .line 46
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->f(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    if-nez v1, :cond_3

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_3
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->a:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

    .line 58
    .line 59
    if-eq v1, v2, :cond_2

    .line 60
    .line 61
    goto :goto_1

    .line 62
    :cond_4
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->p5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 63
    .line 64
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/util/Set;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    :catch_0
    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    if-eqz v1, :cond_6

    .line 77
    .line 78
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 83
    .line 84
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->k(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;

    .line 85
    .line 86
    .line 87
    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    instance-of v2, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;

    .line 89
    .line 90
    if-eqz v2, :cond_5

    .line 91
    .line 92
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;

    .line 93
    .line 94
    invoke-static {v1, p1}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->D(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;Ljava/util/HashSet;)Z

    .line 95
    .line 96
    .line 97
    move-result v1

    .line 98
    if-eqz v1, :cond_5

    .line 99
    .line 100
    :goto_1
    const/4 p0, 0x1

    .line 101
    return p0

    .line 102
    :cond_6
    :goto_2
    const/4 p0, 0x0

    .line 103
    return p0
.end method


# virtual methods
.method public final A(Lcom/tom_roush/pdfbox/rendering/Glyph2D;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;Li3;)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 8
    .line 9
    invoke-interface {p1, p3}, Lcom/tom_roush/pdfbox/rendering/Glyph2D;->a(I)Landroid/graphics/Path;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    if-eqz p1, :cond_5

    .line 14
    .line 15
    invoke-interface {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->i()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->F()Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-nez v1, :cond_0

    .line 26
    .line 27
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->E()Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-nez v1, :cond_0

    .line 32
    .line 33
    invoke-interface {p2, p3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->a(I)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_0

    .line 38
    .line 39
    invoke-interface {p2, p3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->f(I)F

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    const/4 p3, 0x0

    .line 44
    cmpl-float p3, p2, p3

    .line 45
    .line 46
    if-lez p3, :cond_0

    .line 47
    .line 48
    iget p3, p4, Lcom/tom_roush/pdfbox/util/Vector;->a:F

    .line 49
    .line 50
    const/high16 v1, 0x447a0000    # 1000.0f

    .line 51
    .line 52
    mul-float/2addr p3, v1

    .line 53
    sub-float p3, p2, p3

    .line 54
    .line 55
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    .line 56
    .line 57
    .line 58
    move-result p3

    .line 59
    float-to-double v2, p3

    .line 60
    const-wide v4, 0x3f1a36e2eb1c432dL    # 1.0E-4

    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    cmpl-double p3, v2, v4

    .line 66
    .line 67
    if-lez p3, :cond_0

    .line 68
    .line 69
    iget p3, p4, Lcom/tom_roush/pdfbox/util/Vector;->a:F

    .line 70
    .line 71
    mul-float/2addr p3, v1

    .line 72
    div-float/2addr p3, p2

    .line 73
    float-to-double p2, p3

    .line 74
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 75
    .line 76
    invoke-virtual {p5, p2, p3, v1, v2}, Li3;->f(DD)V

    .line 77
    .line 78
    .line 79
    :cond_0
    invoke-virtual {p5}, Li3;->g()Landroid/graphics/Matrix;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    invoke-virtual {p1, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->E()Z

    .line 87
    .line 88
    .line 89
    move-result p2

    .line 90
    if-eqz p2, :cond_4

    .line 91
    .line 92
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    .line 94
    .line 95
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 96
    .line 97
    if-eq v0, p2, :cond_1

    .line 98
    .line 99
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 100
    .line 101
    if-eq v0, p2, :cond_1

    .line 102
    .line 103
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->m:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 104
    .line 105
    if-eq v0, p2, :cond_1

    .line 106
    .line 107
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 108
    .line 109
    if-ne v0, p2, :cond_2

    .line 110
    .line 111
    :cond_1
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 112
    .line 113
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 114
    .line 115
    .line 116
    move-result-object p3

    .line 117
    iget-object p3, p3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 118
    .line 119
    invoke-virtual {p0, p3}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->C(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)I

    .line 120
    .line 121
    .line 122
    move-result p3

    .line 123
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 127
    .line 128
    .line 129
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 130
    .line 131
    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 132
    .line 133
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 134
    .line 135
    .line 136
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 137
    .line 138
    iget-object p3, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 139
    .line 140
    invoke-virtual {p2, p1, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 141
    .line 142
    .line 143
    :cond_2
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 144
    .line 145
    if-eq v0, p2, :cond_3

    .line 146
    .line 147
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 148
    .line 149
    if-eq v0, p2, :cond_3

    .line 150
    .line 151
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 152
    .line 153
    if-eq v0, p2, :cond_3

    .line 154
    .line 155
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 156
    .line 157
    if-ne v0, p2, :cond_4

    .line 158
    .line 159
    :cond_3
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 160
    .line 161
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 162
    .line 163
    .line 164
    move-result-object p3

    .line 165
    iget-object p3, p3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->m:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 166
    .line 167
    invoke-virtual {p0, p3}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->C(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)I

    .line 168
    .line 169
    .line 170
    move-result p3

    .line 171
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->H()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 178
    .line 179
    .line 180
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 181
    .line 182
    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 183
    .line 184
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 185
    .line 186
    .line 187
    iget-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 188
    .line 189
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 190
    .line 191
    invoke-virtual {p2, p1, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 192
    .line 193
    .line 194
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    .line 196
    .line 197
    :cond_5
    return-void
.end method

.method public final B(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V
    .locals 8

    .line 1
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 4
    .line 5
    new-instance p1, Li3;

    .line 6
    .line 7
    invoke-virtual {p2}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    const/16 v0, 0x9

    .line 15
    .line 16
    new-array v0, v0, [F

    .line 17
    .line 18
    invoke-virtual {p2, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 19
    .line 20
    .line 21
    const/4 p2, 0x0

    .line 22
    aget v1, v0, p2

    .line 23
    .line 24
    float-to-double v1, v1

    .line 25
    iput-wide v1, p1, Li3;->c:D

    .line 26
    .line 27
    const/4 v1, 0x1

    .line 28
    aget v2, v0, v1

    .line 29
    .line 30
    float-to-double v2, v2

    .line 31
    iput-wide v2, p1, Li3;->k:D

    .line 32
    .line 33
    const/4 v2, 0x2

    .line 34
    aget v3, v0, v2

    .line 35
    .line 36
    float-to-double v3, v3

    .line 37
    iput-wide v3, p1, Li3;->m:D

    .line 38
    .line 39
    const/4 v3, 0x3

    .line 40
    aget v3, v0, v3

    .line 41
    .line 42
    float-to-double v3, v3

    .line 43
    iput-wide v3, p1, Li3;->j:D

    .line 44
    .line 45
    const/4 v3, 0x4

    .line 46
    aget v3, v0, v3

    .line 47
    .line 48
    float-to-double v3, v3

    .line 49
    iput-wide v3, p1, Li3;->l:D

    .line 50
    .line 51
    const/4 v3, 0x5

    .line 52
    aget v0, v0, v3

    .line 53
    .line 54
    float-to-double v3, v0

    .line 55
    iput-wide v3, p1, Li3;->n:D

    .line 56
    .line 57
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->l:Li3;

    .line 58
    .line 59
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 60
    .line 61
    invoke-direct {v0, p1}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(Li3;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->g()F

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    iput p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->m:F

    .line 73
    .line 74
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->h()F

    .line 75
    .line 76
    .line 77
    move-result p1

    .line 78
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    iput p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->n:F

    .line 83
    .line 84
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 85
    .line 86
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 87
    .line 88
    .line 89
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 90
    .line 91
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 92
    .line 93
    .line 94
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 95
    .line 96
    const/4 v0, 0x0

    .line 97
    invoke-virtual {p3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 102
    .line 103
    .line 104
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 105
    .line 106
    const/high16 v0, 0x3f800000    # 1.0f

    .line 107
    .line 108
    const/high16 v3, -0x40800000    # -1.0f

    .line 109
    .line 110
    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 111
    .line 112
    .line 113
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 114
    .line 115
    invoke-virtual {p3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    neg-float v0, v0

    .line 120
    invoke-virtual {p3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 121
    .line 122
    .line 123
    move-result p3

    .line 124
    neg-float p3, p3

    .line 125
    invoke-virtual {p1, v0, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 126
    .line 127
    .line 128
    iget-object p1, p0, Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;->h:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 129
    .line 130
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->i(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V

    .line 131
    .line 132
    .line 133
    iget-object p3, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->x:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;

    .line 134
    .line 135
    invoke-virtual {p1, p3}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->h(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;)Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    iget-object p1, p1, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;->j:Ljava/util/ArrayList;

    .line 140
    .line 141
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 142
    .line 143
    .line 144
    move-result p3

    .line 145
    :goto_0
    if-ge p2, p3, :cond_8

    .line 146
    .line 147
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    add-int/lit8 p2, p2, 0x1

    .line 152
    .line 153
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 154
    .line 155
    const/4 v3, 0x0

    .line 156
    iput-object v3, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->p:Landroid/graphics/Region;

    .line 157
    .line 158
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 159
    .line 160
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->A1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 161
    .line 162
    const/16 v6, 0x20

    .line 163
    .line 164
    invoke-virtual {v4, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    .line 165
    .line 166
    .line 167
    move-result v4

    .line 168
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 169
    .line 170
    if-eqz v4, :cond_0

    .line 171
    .line 172
    goto :goto_0

    .line 173
    :cond_0
    invoke-virtual {v6, v5, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    .line 174
    .line 175
    .line 176
    move-result v4

    .line 177
    if-eqz v4, :cond_1

    .line 178
    .line 179
    goto :goto_0

    .line 180
    :cond_1
    invoke-virtual {v6, v5, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    .line 181
    .line 182
    .line 183
    move-result v4

    .line 184
    if-eqz v4, :cond_2

    .line 185
    .line 186
    instance-of v4, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationUnknown;

    .line 187
    .line 188
    if-eqz v4, :cond_2

    .line 189
    .line 190
    goto :goto_0

    .line 191
    :cond_2
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->t3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 192
    .line 193
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 194
    .line 195
    .line 196
    move-result-object v4

    .line 197
    instance-of v7, v4, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 198
    .line 199
    if-eqz v7, :cond_3

    .line 200
    .line 201
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 202
    .line 203
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;

    .line 204
    .line 205
    .line 206
    move-result-object v3

    .line 207
    :cond_3
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->F(Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;)Z

    .line 208
    .line 209
    .line 210
    move-result v3

    .line 211
    if-eqz v3, :cond_4

    .line 212
    .line 213
    goto :goto_0

    .line 214
    :cond_4
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->e()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;

    .line 215
    .line 216
    .line 217
    move-result-object v3

    .line 218
    if-eqz v3, :cond_5

    .line 219
    .line 220
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;->a()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;

    .line 221
    .line 222
    .line 223
    move-result-object v3

    .line 224
    if-nez v3, :cond_6

    .line 225
    .line 226
    :cond_5
    iget-object v3, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->i:Lcom/tom_roush/pdfbox/rendering/PDFRenderer;

    .line 227
    .line 228
    iget-object v3, v3, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 229
    .line 230
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->a(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V

    .line 231
    .line 232
    .line 233
    :cond_6
    const/16 v3, 0x10

    .line 234
    .line 235
    invoke-virtual {v6, v5, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    .line 236
    .line 237
    .line 238
    move-result v3

    .line 239
    if-eqz v3, :cond_7

    .line 240
    .line 241
    iget-object v3, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 242
    .line 243
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->k()I

    .line 244
    .line 245
    .line 246
    move-result v3

    .line 247
    if-eqz v3, :cond_7

    .line 248
    .line 249
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 250
    .line 251
    .line 252
    move-result-object v3

    .line 253
    iget-object v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 254
    .line 255
    invoke-virtual {v4}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    .line 256
    .line 257
    .line 258
    move-result-object v4

    .line 259
    iget-object v5, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 260
    .line 261
    iget-object v6, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->f:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 262
    .line 263
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->k()I

    .line 264
    .line 265
    .line 266
    move-result v6

    .line 267
    int-to-float v6, v6

    .line 268
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 269
    .line 270
    .line 271
    move-result v7

    .line 272
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 273
    .line 274
    .line 275
    move-result v3

    .line 276
    invoke-virtual {v5, v6, v7, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 277
    .line 278
    .line 279
    invoke-super {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->o(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;)V

    .line 280
    .line 281
    .line 282
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 283
    .line 284
    invoke-virtual {v0, v4}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 285
    .line 286
    .line 287
    goto/16 :goto_0

    .line 288
    .line 289
    :cond_7
    invoke-super {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->o(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;)V

    .line 290
    .line 291
    .line 292
    goto/16 :goto_0

    .line 293
    .line 294
    :cond_8
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 295
    .line 296
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 297
    .line 298
    .line 299
    return-void
.end method

.method public final C(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)I
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->x:D

    .line 6
    .line 7
    iget-object p0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 8
    .line 9
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->i([F)[F

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    const-wide v2, 0x406fe00000000000L    # 255.0

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    mul-double/2addr v0, v2

    .line 23
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    .line 24
    .line 25
    .line 26
    move-result-wide v0

    .line 27
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {p1}, Ljava/lang/Long;->intValue()I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    const/4 v0, 0x0

    .line 36
    aget v0, p0, v0

    .line 37
    .line 38
    const/high16 v1, 0x437f0000    # 255.0f

    .line 39
    .line 40
    mul-float/2addr v0, v1

    .line 41
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    const/4 v2, 0x1

    .line 46
    aget v2, p0, v2

    .line 47
    .line 48
    mul-float/2addr v2, v1

    .line 49
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    const/4 v3, 0x2

    .line 54
    aget p0, p0, v3

    .line 55
    .line 56
    mul-float/2addr p0, v1

    .line 57
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    .line 58
    .line 59
    .line 60
    move-result p0

    .line 61
    invoke-static {p1, v0, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    return p0
.end method

.method public final E()Z
    .locals 0

    .line 1
    iget p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->v:I

    .line 2
    .line 3
    if-gtz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final F(Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;)Z
    .locals 8

    .line 1
    instance-of v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentGroup;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eqz v0, :cond_b

    .line 6
    .line 7
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentGroup;

    .line 8
    .line 9
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->w:Lcom/tom_roush/pdfbox/rendering/RenderDestination;

    .line 10
    .line 11
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentGroup;->e(Lcom/tom_roush/pdfbox/rendering/RenderDestination;)Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentGroup$RenderState;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    if-nez v0, :cond_a

    .line 16
    .line 17
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->i:Lcom/tom_roush/pdfbox/rendering/PDFRenderer;

    .line 18
    .line 19
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 26
    .line 27
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->x3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 28
    .line 29
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 34
    .line 35
    if-nez p0, :cond_0

    .line 36
    .line 37
    const/4 p0, 0x0

    .line 38
    goto :goto_0

    .line 39
    :cond_0
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties;

    .line 40
    .line 41
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 42
    .line 43
    .line 44
    move-object p0, v0

    .line 45
    :goto_0
    if-eqz p0, :cond_9

    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties;->a()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->O:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 52
    .line 53
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 58
    .line 59
    if-nez v0, :cond_1

    .line 60
    .line 61
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_1
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;

    .line 65
    .line 66
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;->valueOf(Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    :goto_1
    sget-object v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties$BaseState;

    .line 77
    .line 78
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    xor-int/2addr v0, v2

    .line 83
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentProperties;->a()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->B3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 88
    .line 89
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 94
    .line 95
    if-eqz v4, :cond_4

    .line 96
    .line 97
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 98
    .line 99
    iget-object v3, v3, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 100
    .line 101
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 102
    .line 103
    .line 104
    move-result v4

    .line 105
    move v5, v1

    .line 106
    :cond_2
    if-ge v5, v4, :cond_4

    .line 107
    .line 108
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v6

    .line 112
    add-int/lit8 v5, v5, 0x1

    .line 113
    .line 114
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 115
    .line 116
    instance-of v7, v6, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 117
    .line 118
    if-eqz v7, :cond_3

    .line 119
    .line 120
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 121
    .line 122
    iget-object v6, v6, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 123
    .line 124
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 125
    .line 126
    goto :goto_2

    .line 127
    :cond_3
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 128
    .line 129
    :goto_2
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->c()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 130
    .line 131
    .line 132
    move-result-object v7

    .line 133
    if-ne v6, v7, :cond_2

    .line 134
    .line 135
    move v0, v2

    .line 136
    goto :goto_4

    .line 137
    :cond_4
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->z3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 138
    .line 139
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    instance-of v3, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 144
    .line 145
    if-eqz v3, :cond_7

    .line 146
    .line 147
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 148
    .line 149
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 150
    .line 151
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 152
    .line 153
    .line 154
    move-result v3

    .line 155
    move v4, v1

    .line 156
    :cond_5
    if-ge v4, v3, :cond_7

    .line 157
    .line 158
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    move-result-object v5

    .line 162
    add-int/lit8 v4, v4, 0x1

    .line 163
    .line 164
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 165
    .line 166
    instance-of v6, v5, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 167
    .line 168
    if-eqz v6, :cond_6

    .line 169
    .line 170
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 171
    .line 172
    iget-object v5, v5, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 173
    .line 174
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 175
    .line 176
    goto :goto_3

    .line 177
    :cond_6
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 178
    .line 179
    :goto_3
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->c()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 180
    .line 181
    .line 182
    move-result-object v6

    .line 183
    if-ne v5, v6, :cond_5

    .line 184
    .line 185
    move v0, v1

    .line 186
    :cond_7
    :goto_4
    if-eqz v0, :cond_8

    .line 187
    .line 188
    goto :goto_5

    .line 189
    :cond_8
    move p0, v1

    .line 190
    goto :goto_6

    .line 191
    :cond_9
    :goto_5
    move p0, v2

    .line 192
    :goto_6
    if-nez p0, :cond_17

    .line 193
    .line 194
    goto/16 :goto_8

    .line 195
    .line 196
    :cond_a
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentGroup$RenderState;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentGroup$RenderState;

    .line 197
    .line 198
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 199
    .line 200
    .line 201
    move-result p0

    .line 202
    if-eqz p0, :cond_17

    .line 203
    .line 204
    goto/16 :goto_8

    .line 205
    .line 206
    :cond_b
    instance-of v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentMembershipDictionary;

    .line 207
    .line 208
    if-eqz v0, :cond_17

    .line 209
    .line 210
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentMembershipDictionary;

    .line 211
    .line 212
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->c()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->e5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 217
    .line 218
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    if-eqz v0, :cond_c

    .line 223
    .line 224
    const-string v0, "PdfBox-Android"

    .line 225
    .line 226
    const-string v3, "/VE entry ignored in Optional Content Membership Dictionary"

    .line 227
    .line 228
    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    .line 230
    .line 231
    :cond_c
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentMembershipDictionary;->e()Ljava/util/List;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 236
    .line 237
    .line 238
    move-result v3

    .line 239
    if-eqz v3, :cond_d

    .line 240
    .line 241
    goto/16 :goto_9

    .line 242
    .line 243
    :cond_d
    new-instance v3, Ljava/util/ArrayList;

    .line 244
    .line 245
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 246
    .line 247
    .line 248
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 249
    .line 250
    .line 251
    move-result-object v0

    .line 252
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 253
    .line 254
    .line 255
    move-result v4

    .line 256
    if-eqz v4, :cond_e

    .line 257
    .line 258
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    move-result-object v4

    .line 262
    check-cast v4, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;

    .line 263
    .line 264
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->F(Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;)Z

    .line 265
    .line 266
    .line 267
    move-result v4

    .line 268
    xor-int/2addr v4, v2

    .line 269
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 270
    .line 271
    .line 272
    move-result-object v4

    .line 273
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 274
    .line 275
    .line 276
    goto :goto_7

    .line 277
    :cond_e
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/optionalcontent/PDOptionalContentMembershipDictionary;->f()Lcom/tom_roush/pdfbox/cos/COSName;

    .line 278
    .line 279
    .line 280
    move-result-object p0

    .line 281
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->y:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 282
    .line 283
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 284
    .line 285
    .line 286
    move-result p1

    .line 287
    if-eqz p1, :cond_10

    .line 288
    .line 289
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 290
    .line 291
    .line 292
    move-result p0

    .line 293
    move p1, v1

    .line 294
    :cond_f
    if-ge p1, p0, :cond_16

    .line 295
    .line 296
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    add-int/lit8 p1, p1, 0x1

    .line 301
    .line 302
    check-cast v0, Ljava/lang/Boolean;

    .line 303
    .line 304
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 305
    .line 306
    .line 307
    move-result v0

    .line 308
    if-nez v0, :cond_f

    .line 309
    .line 310
    goto :goto_9

    .line 311
    :cond_10
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->u:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 312
    .line 313
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 314
    .line 315
    .line 316
    move-result p1

    .line 317
    if-eqz p1, :cond_12

    .line 318
    .line 319
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 320
    .line 321
    .line 322
    move-result p0

    .line 323
    move p1, v1

    .line 324
    :cond_11
    if-ge p1, p0, :cond_17

    .line 325
    .line 326
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v0

    .line 330
    add-int/lit8 p1, p1, 0x1

    .line 331
    .line 332
    check-cast v0, Ljava/lang/Boolean;

    .line 333
    .line 334
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 335
    .line 336
    .line 337
    move-result v0

    .line 338
    if-nez v0, :cond_11

    .line 339
    .line 340
    goto :goto_8

    .line 341
    :cond_12
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->t:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 342
    .line 343
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 344
    .line 345
    .line 346
    move-result p0

    .line 347
    if-eqz p0, :cond_14

    .line 348
    .line 349
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 350
    .line 351
    .line 352
    move-result p0

    .line 353
    move p1, v1

    .line 354
    :cond_13
    if-ge p1, p0, :cond_17

    .line 355
    .line 356
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 357
    .line 358
    .line 359
    move-result-object v0

    .line 360
    add-int/lit8 p1, p1, 0x1

    .line 361
    .line 362
    check-cast v0, Ljava/lang/Boolean;

    .line 363
    .line 364
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 365
    .line 366
    .line 367
    move-result v0

    .line 368
    if-eqz v0, :cond_13

    .line 369
    .line 370
    goto :goto_8

    .line 371
    :cond_14
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 372
    .line 373
    .line 374
    move-result p0

    .line 375
    move p1, v1

    .line 376
    :cond_15
    if-ge p1, p0, :cond_16

    .line 377
    .line 378
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 379
    .line 380
    .line 381
    move-result-object v0

    .line 382
    add-int/lit8 p1, p1, 0x1

    .line 383
    .line 384
    check-cast v0, Ljava/lang/Boolean;

    .line 385
    .line 386
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 387
    .line 388
    .line 389
    move-result v0

    .line 390
    if-eqz v0, :cond_15

    .line 391
    .line 392
    goto :goto_9

    .line 393
    :cond_16
    :goto_8
    return v2

    .line 394
    :cond_17
    :goto_9
    return v1
.end method

.method public final G()V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v3, 0x1

    .line 13
    if-ne v1, v3, :cond_0

    .line 14
    .line 15
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Landroid/graphics/Path;

    .line 22
    .line 23
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->k:Ljava/util/IdentityHashMap;

    .line 24
    .line 25
    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v2, Landroid/graphics/Region;

    .line 30
    .line 31
    if-nez v2, :cond_2

    .line 32
    .line 33
    invoke-static {v1}, Lcom/tom_roush/pdfbox/util/GraphicsUtil;->a(Landroid/graphics/Path;)Landroid/graphics/Region;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->k:Ljava/util/IdentityHashMap;

    .line 38
    .line 39
    invoke-virtual {v0, v1, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_0
    new-instance v1, Landroid/graphics/Path;

    .line 44
    .line 45
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 46
    .line 47
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    check-cast v2, Landroid/graphics/Path;

    .line 52
    .line 53
    invoke-direct {v1, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 54
    .line 55
    .line 56
    move v2, v3

    .line 57
    :goto_0
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    if-ge v2, v4, :cond_1

    .line 64
    .line 65
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v4

    .line 71
    check-cast v4, Landroid/graphics/Path;

    .line 72
    .line 73
    sget-object v5, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;

    .line 74
    .line 75
    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 76
    .line 77
    .line 78
    add-int/lit8 v2, v2, 0x1

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_1
    invoke-static {v1}, Lcom/tom_roush/pdfbox/util/GraphicsUtil;->a(Landroid/graphics/Path;)Landroid/graphics/Region;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    new-instance v4, Ljava/util/ArrayList;

    .line 86
    .line 87
    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 88
    .line 89
    .line 90
    iput-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 91
    .line 92
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->k:Ljava/util/IdentityHashMap;

    .line 96
    .line 97
    invoke-virtual {v0, v1, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->p:Landroid/graphics/Region;

    .line 101
    .line 102
    if-eq v2, v0, :cond_5

    .line 103
    .line 104
    iget v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->q:I

    .line 105
    .line 106
    if-lt v0, v3, :cond_3

    .line 107
    .line 108
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 109
    .line 110
    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 111
    .line 112
    .line 113
    :cond_3
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 114
    .line 115
    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    iput v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->q:I

    .line 120
    .line 121
    invoke-virtual {v2}, Landroid/graphics/Region;->isEmpty()Z

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    if-nez v0, :cond_4

    .line 126
    .line 127
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 128
    .line 129
    invoke-virtual {v2}, Landroid/graphics/Region;->getBoundaryPath()Landroid/graphics/Path;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 134
    .line 135
    .line 136
    :cond_4
    iput-object v2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->p:Landroid/graphics/Region;

    .line 137
    .line 138
    :cond_5
    return-void
.end method

.method public final H()V
    .locals 9

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->r:F

    .line 6
    .line 7
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->v(F)F

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    float-to-double v2, v1

    .line 12
    const-wide/high16 v4, 0x3fd0000000000000L    # 0.25

    .line 13
    .line 14
    cmpg-double v2, v2, v4

    .line 15
    .line 16
    if-gez v2, :cond_0

    .line 17
    .line 18
    const/high16 v1, 0x3e800000    # 0.25f

    .line 19
    .line 20
    :cond_0
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->v:Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 21
    .line 22
    iget-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->j:[F

    .line 23
    .line 24
    invoke-virtual {v3}, [F->clone()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    check-cast v3, [F

    .line 29
    .line 30
    iget v4, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->c:I

    .line 31
    .line 32
    array-length v5, v3

    .line 33
    const/4 v6, 0x0

    .line 34
    if-lez v5, :cond_2

    .line 35
    .line 36
    move v5, v6

    .line 37
    :goto_0
    array-length v7, v3

    .line 38
    if-ge v5, v7, :cond_a

    .line 39
    .line 40
    aget v7, v3, v5

    .line 41
    .line 42
    const/4 v8, 0x0

    .line 43
    cmpl-float v7, v7, v8

    .line 44
    .line 45
    if-eqz v7, :cond_1

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    add-int/lit8 v5, v5, 0x1

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_2
    :goto_1
    int-to-float v3, v4

    .line 52
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;->j:[F

    .line 53
    .line 54
    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    check-cast v2, [F

    .line 59
    .line 60
    array-length v4, v2

    .line 61
    const/4 v5, 0x0

    .line 62
    if-eqz v4, :cond_5

    .line 63
    .line 64
    invoke-static {v3}, Ljava/lang/Float;->isInfinite(F)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-nez v4, :cond_5

    .line 69
    .line 70
    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    if-eqz v4, :cond_3

    .line 75
    .line 76
    goto :goto_3

    .line 77
    :cond_3
    move v4, v6

    .line 78
    :goto_2
    array-length v7, v2

    .line 79
    if-ge v4, v7, :cond_6

    .line 80
    .line 81
    aget v7, v2, v4

    .line 82
    .line 83
    invoke-static {v7}, Ljava/lang/Float;->isInfinite(F)Z

    .line 84
    .line 85
    .line 86
    move-result v7

    .line 87
    if-nez v7, :cond_5

    .line 88
    .line 89
    aget v7, v2, v4

    .line 90
    .line 91
    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    .line 92
    .line 93
    .line 94
    move-result v7

    .line 95
    if-eqz v7, :cond_4

    .line 96
    .line 97
    goto :goto_3

    .line 98
    :cond_4
    add-int/lit8 v4, v4, 0x1

    .line 99
    .line 100
    goto :goto_2

    .line 101
    :cond_5
    :goto_3
    move-object v2, v5

    .line 102
    goto :goto_6

    .line 103
    :cond_6
    :goto_4
    array-length v4, v2

    .line 104
    if-ge v6, v4, :cond_8

    .line 105
    .line 106
    aget v4, v2, v6

    .line 107
    .line 108
    invoke-virtual {p0, v4}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->v(F)F

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    iget v5, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->m:F

    .line 113
    .line 114
    const/high16 v7, 0x3f000000    # 0.5f

    .line 115
    .line 116
    cmpg-float v5, v5, v7

    .line 117
    .line 118
    if-gez v5, :cond_7

    .line 119
    .line 120
    const v5, 0x3e4ccccd    # 0.2f

    .line 121
    .line 122
    .line 123
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    .line 124
    .line 125
    .line 126
    move-result v4

    .line 127
    aput v4, v2, v6

    .line 128
    .line 129
    goto :goto_5

    .line 130
    :cond_7
    const v5, 0x3d7df3b6    # 0.062f

    .line 131
    .line 132
    .line 133
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    .line 134
    .line 135
    .line 136
    move-result v4

    .line 137
    aput v4, v2, v6

    .line 138
    .line 139
    :goto_5
    add-int/lit8 v6, v6, 0x1

    .line 140
    .line 141
    goto :goto_4

    .line 142
    :cond_8
    :goto_6
    invoke-virtual {p0, v3}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->v(F)F

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    iget-object v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 147
    .line 148
    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 149
    .line 150
    .line 151
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 152
    .line 153
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->s:Landroid/graphics/Paint$Cap;

    .line 154
    .line 155
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 156
    .line 157
    .line 158
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 159
    .line 160
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->t:Landroid/graphics/Paint$Join;

    .line 161
    .line 162
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 163
    .line 164
    .line 165
    iget v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->u:F

    .line 166
    .line 167
    const/high16 v1, 0x3f800000    # 1.0f

    .line 168
    .line 169
    cmpg-float v1, v0, v1

    .line 170
    .line 171
    if-gez v1, :cond_9

    .line 172
    .line 173
    new-instance v1, Ljava/lang/StringBuilder;

    .line 174
    .line 175
    const-string v4, "Miter limit must be >= 1, value "

    .line 176
    .line 177
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    const-string v0, " is ignored"

    .line 184
    .line 185
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    const-string v1, "PdfBox-Android"

    .line 193
    .line 194
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    .line 196
    .line 197
    const/high16 v0, 0x41200000    # 10.0f

    .line 198
    .line 199
    :cond_9
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 200
    .line 201
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    .line 202
    .line 203
    .line 204
    if-eqz v2, :cond_a

    .line 205
    .line 206
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 207
    .line 208
    new-instance v0, Landroid/graphics/DashPathEffect;

    .line 209
    .line 210
    invoke-direct {v0, v2, v3}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 214
    .line 215
    .line 216
    :cond_a
    return-void
.end method

.method public final b(Lcom/tom_roush/pdfbox/cos/COSName;)V
    .locals 7

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->v:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-lez v0, :cond_0

    .line 5
    .line 6
    add-int/2addr v0, v1

    .line 7
    iput v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->v:I

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    if-eqz p1, :cond_6

    .line 11
    .line 12
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;->h:Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    if-nez v2, :cond_1

    .line 19
    .line 20
    goto :goto_2

    .line 21
    :cond_1
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->Y3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 29
    .line 30
    invoke-virtual {v0, v2, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->i(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j:Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;

    .line 35
    .line 36
    const/4 v5, 0x0

    .line 37
    if-eqz v4, :cond_3

    .line 38
    .line 39
    if-eqz v3, :cond_3

    .line 40
    .line 41
    move-object v6, v4

    .line 42
    check-cast v6, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 43
    .line 44
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->f:Ljava/util/HashMap;

    .line 45
    .line 46
    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    check-cast v6, Ljava/lang/ref/SoftReference;

    .line 51
    .line 52
    if-eqz v6, :cond_2

    .line 53
    .line 54
    invoke-virtual {v6}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    check-cast v6, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_2
    move-object v6, v5

    .line 62
    :goto_0
    if-eqz v6, :cond_3

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_3
    invoke-virtual {v0, v2, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 70
    .line 71
    if-eqz v0, :cond_4

    .line 72
    .line 73
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 74
    .line 75
    invoke-static {p1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;

    .line 76
    .line 77
    .line 78
    move-result-object v5

    .line 79
    :cond_4
    if-eqz v4, :cond_5

    .line 80
    .line 81
    if-eqz v3, :cond_5

    .line 82
    .line 83
    check-cast v4, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 84
    .line 85
    iget-object p1, v4, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->f:Ljava/util/HashMap;

    .line 86
    .line 87
    new-instance v0, Ljava/lang/ref/SoftReference;

    .line 88
    .line 89
    invoke-direct {v0, v5}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    :cond_5
    move-object v6, v5

    .line 96
    :goto_1
    invoke-virtual {p0, v6}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->F(Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;)Z

    .line 97
    .line 98
    .line 99
    move-result p1

    .line 100
    if-eqz p1, :cond_6

    .line 101
    .line 102
    iput v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->v:I

    .line 103
    .line 104
    :cond_6
    :goto_2
    return-void
.end method

.method public final c()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->r:Ljava/util/ArrayList;

    .line 10
    .line 11
    return-void
.end method

.method public final e()V
    .locals 1

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->v:I

    .line 2
    .line 3
    if-lez v0, :cond_0

    .line 4
    .line 5
    add-int/lit8 v0, v0, -0x1

    .line 6
    .line 7
    iput v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->v:I

    .line 8
    .line 9
    :cond_0
    return-void
.end method

.method public final f()V
    .locals 6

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
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->m:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 13
    .line 14
    if-eq v1, v2, :cond_1

    .line 15
    .line 16
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 17
    .line 18
    if-eq v1, v2, :cond_1

    .line 19
    .line 20
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 21
    .line 22
    if-eq v1, v2, :cond_1

    .line 23
    .line 24
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->p:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 25
    .line 26
    if-ne v1, v2, :cond_0

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    return-void

    .line 30
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->r:Ljava/util/ArrayList;

    .line 31
    .line 32
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-nez v1, :cond_4

    .line 37
    .line 38
    new-instance v1, Landroid/graphics/Path;

    .line 39
    .line 40
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 41
    .line 42
    .line 43
    sget-object v2, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    .line 44
    .line 45
    invoke-virtual {v1, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 46
    .line 47
    .line 48
    iget-object v2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->r:Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    const/4 v4, 0x0

    .line 55
    :goto_1
    if-ge v4, v3, :cond_2

    .line 56
    .line 57
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    add-int/lit8 v4, v4, 0x1

    .line 62
    .line 63
    check-cast v5, Landroid/graphics/Path;

    .line 64
    .line 65
    invoke-virtual {v1, v5}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 66
    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    iget-boolean v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 70
    .line 71
    if-nez v2, :cond_3

    .line 72
    .line 73
    new-instance v2, Ljava/util/ArrayList;

    .line 74
    .line 75
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 76
    .line 77
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 78
    .line 79
    .line 80
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 81
    .line 82
    const/4 v2, 0x1

    .line 83
    iput-boolean v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z

    .line 84
    .line 85
    :cond_3
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 86
    .line 87
    new-instance v2, Landroid/graphics/Path;

    .line 88
    .line 89
    invoke-direct {v2, v1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    new-instance v0, Ljava/util/ArrayList;

    .line 96
    .line 97
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .line 99
    .line 100
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->r:Ljava/util/ArrayList;

    .line 101
    .line 102
    const/4 v0, 0x0

    .line 103
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->p:Landroid/graphics/Region;

    .line 104
    .line 105
    :cond_4
    return-void
.end method

.method public final p(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;)V
    .locals 6

    .line 1
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    .line 2
    .line 3
    .line 4
    move-result-object v5

    .line 5
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v5, p1}, Li3;->a(Li3;)V

    .line 14
    .line 15
    .line 16
    iget-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->s:Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Lcom/tom_roush/pdfbox/rendering/Glyph2D;

    .line 23
    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    :goto_0
    move-object v2, p2

    .line 27
    move v3, p3

    .line 28
    move-object v4, p4

    .line 29
    move-object v1, v0

    .line 30
    move-object v0, p0

    .line 31
    goto :goto_3

    .line 32
    :cond_0
    instance-of v1, p2, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;

    .line 33
    .line 34
    if-eqz v1, :cond_1

    .line 35
    .line 36
    move-object v0, p2

    .line 37
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;

    .line 38
    .line 39
    new-instance v1, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;

    .line 40
    .line 41
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 42
    .line 43
    const/4 v3, 0x0

    .line 44
    invoke-direct {v1, v2, v0, v3}, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;Z)V

    .line 45
    .line 46
    .line 47
    iput-object v0, v1, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;

    .line 48
    .line 49
    :goto_1
    move-object v0, v1

    .line 50
    goto :goto_2

    .line 51
    :cond_1
    instance-of v1, p2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 52
    .line 53
    if-eqz v1, :cond_2

    .line 54
    .line 55
    move-object v0, p2

    .line 56
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 57
    .line 58
    new-instance v1, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;

    .line 59
    .line 60
    invoke-direct {v1, v0}, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;-><init>(Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;)V

    .line 61
    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_2
    instance-of v1, p2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1CFont;

    .line 65
    .line 66
    if-eqz v1, :cond_3

    .line 67
    .line 68
    move-object v0, p2

    .line 69
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1CFont;

    .line 70
    .line 71
    new-instance v1, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;

    .line 72
    .line 73
    invoke-direct {v1, v0}, Lcom/tom_roush/pdfbox/rendering/Type1Glyph2D;-><init>(Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;)V

    .line 74
    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_3
    instance-of v1, p2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 78
    .line 79
    if-eqz v1, :cond_8

    .line 80
    .line 81
    move-object v1, p2

    .line 82
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 83
    .line 84
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->r:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;

    .line 85
    .line 86
    instance-of v3, v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;

    .line 87
    .line 88
    if-eqz v3, :cond_4

    .line 89
    .line 90
    new-instance v0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;

    .line 91
    .line 92
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;

    .line 93
    .line 94
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 95
    .line 96
    const/4 v3, 0x1

    .line 97
    invoke-direct {v0, v2, v1, v3}, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;Z)V

    .line 98
    .line 99
    .line 100
    iput-object v1, v0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;

    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_4
    instance-of v1, v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;

    .line 104
    .line 105
    if-eqz v1, :cond_5

    .line 106
    .line 107
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;

    .line 108
    .line 109
    new-instance v0, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;

    .line 110
    .line 111
    invoke-direct {v0, v2}, Lcom/tom_roush/pdfbox/rendering/CIDType0Glyph2D;-><init>(Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;)V

    .line 112
    .line 113
    .line 114
    :cond_5
    :goto_2
    if-eqz v0, :cond_6

    .line 115
    .line 116
    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    :cond_6
    if-eqz v0, :cond_7

    .line 120
    .line 121
    goto :goto_0

    .line 122
    :goto_3
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->A(Lcom/tom_roush/pdfbox/rendering/Glyph2D;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;Li3;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :catch_0
    move-exception v0

    .line 127
    move-object p0, v0

    .line 128
    const-string p1, "Could not draw glyph for code "

    .line 129
    .line 130
    const-string p2, " at position ("

    .line 131
    .line 132
    invoke-static {v3, p1, p2}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    iget-wide p2, v5, Li3;->m:D

    .line 137
    .line 138
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    const-string p2, ","

    .line 142
    .line 143
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    iget-wide p2, v5, Li3;->n:D

    .line 147
    .line 148
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    const-string p2, ")"

    .line 152
    .line 153
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    const-string p2, "PdfBox-Android"

    .line 161
    .line 162
    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    .line 164
    .line 165
    return-void

    .line 166
    :cond_7
    move-object v2, p2

    .line 167
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 168
    .line 169
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object p1

    .line 173
    new-instance p2, Ljava/lang/StringBuilder;

    .line 174
    .line 175
    const-string p3, "No font for "

    .line 176
    .line 177
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object p1

    .line 187
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    throw p0

    .line 191
    :cond_8
    move-object v2, p2

    .line 192
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object p0

    .line 200
    const-string p1, "Bad font type: "

    .line 201
    .line 202
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object p0

    .line 206
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    return-void
.end method

.method public final q(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    .locals 2

    .line 1
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->t3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 16
    .line 17
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v0, 0x0

    .line 23
    :goto_0
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->F(Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->E()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_2

    .line 35
    .line 36
    new-instance v0, Landroid/graphics/Path;

    .line 37
    .line 38
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 39
    .line 40
    invoke-direct {v0, v1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 41
    .line 42
    .line 43
    new-instance v1, Landroid/graphics/Path;

    .line 44
    .line 45
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 46
    .line 47
    .line 48
    iput-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 49
    .line 50
    invoke-super {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->q(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V

    .line 51
    .line 52
    .line 53
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 54
    .line 55
    :cond_2
    :goto_1
    return-void
.end method

.method public final t(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;)V
    .locals 10

    .line 1
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->t3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    instance-of v2, v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 17
    .line 18
    invoke-static {v1}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    move-object v1, v3

    .line 24
    :goto_0
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->F(Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_1

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->E()Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-nez v1, :cond_2

    .line 36
    .line 37
    :goto_1
    return-void

    .line 38
    :cond_2
    new-instance v1, Lcom/tom_roush/pdfbox/rendering/PageDrawer$TransparencyGroup;

    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 45
    .line 46
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    invoke-virtual {v4, v2}, Lcom/tom_roush/pdfbox/util/Matrix;->m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    if-nez v4, :cond_3

    .line 62
    .line 63
    const-string v4, "PdfBox-Android"

    .line 64
    .line 65
    const-string v5, "transparency group ignored because BBox is null"

    .line 66
    .line 67
    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 71
    .line 72
    invoke-direct {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>()V

    .line 73
    .line 74
    .line 75
    :cond_3
    invoke-virtual {v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->t(Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/Path;

    .line 76
    .line 77
    .line 78
    iget-object v2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->l:Li3;

    .line 79
    .line 80
    iget v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->m:F

    .line 81
    .line 82
    float-to-double v4, v4

    .line 83
    iget v6, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->n:F

    .line 84
    .line 85
    float-to-double v6, v6

    .line 86
    invoke-static {v4, v5, v6, v7}, Li3;->d(DD)Li3;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    iput-object v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->l:Li3;

    .line 91
    .line 92
    iget-object v4, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 93
    .line 94
    if-nez v4, :cond_4

    .line 95
    .line 96
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 97
    .line 98
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->b2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 99
    .line 100
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 101
    .line 102
    .line 103
    move-result-object v4

    .line 104
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 105
    .line 106
    if-eqz v4, :cond_4

    .line 107
    .line 108
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 109
    .line 110
    invoke-direct {v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 111
    .line 112
    .line 113
    iput-object v5, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 114
    .line 115
    :cond_4
    iget-object v4, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 116
    .line 117
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 118
    .line 119
    .line 120
    move-result-object v5

    .line 121
    iget-object v6, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 122
    .line 123
    iget-object v7, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 124
    .line 125
    const/4 v8, 0x0

    .line 126
    if-nez v7, :cond_5

    .line 127
    .line 128
    sget-object v7, Lcom/tom_roush/pdfbox/cos/COSName;->P0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 129
    .line 130
    iget-object v9, v6, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 131
    .line 132
    invoke-interface {v9, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result v9

    .line 136
    if-eqz v9, :cond_5

    .line 137
    .line 138
    invoke-virtual {v6, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 139
    .line 140
    .line 141
    move-result-object v6

    .line 142
    invoke-static {v6, v5, v8}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 143
    .line 144
    .line 145
    move-result-object v5

    .line 146
    iput-object v5, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 147
    .line 148
    :cond_5
    iget-object v4, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 149
    .line 150
    if-nez v4, :cond_6

    .line 151
    .line 152
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 153
    .line 154
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->b2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 155
    .line 156
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 161
    .line 162
    if-eqz v0, :cond_6

    .line 163
    .line 164
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 165
    .line 166
    invoke-direct {v4, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 167
    .line 168
    .line 169
    iput-object v4, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 170
    .line 171
    :cond_6
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;

    .line 172
    .line 173
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroupAttributes;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 174
    .line 175
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->h2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 176
    .line 177
    invoke-virtual {v0, v4, v3, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 178
    .line 179
    .line 180
    move-result v0

    .line 181
    iget-object v3, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->u:Ljava/util/ArrayDeque;

    .line 182
    .line 183
    if-nez v0, :cond_8

    .line 184
    .line 185
    new-instance v0, Ljava/util/HashSet;

    .line 186
    .line 187
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 188
    .line 189
    .line 190
    invoke-static {p1, v0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->D(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;Ljava/util/HashSet;)Z

    .line 191
    .line 192
    .line 193
    move-result v0

    .line 194
    if-eqz v0, :cond_8

    .line 195
    .line 196
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 197
    .line 198
    .line 199
    move-result v0

    .line 200
    if-eqz v0, :cond_7

    .line 201
    .line 202
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->i:Lcom/tom_roush/pdfbox/rendering/PDFRenderer;

    .line 203
    .line 204
    iget-object v0, v0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->c:Landroid/graphics/Bitmap;

    .line 205
    .line 206
    goto :goto_2

    .line 207
    :cond_7
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    check-cast v0, Lcom/tom_roush/pdfbox/rendering/PageDrawer$TransparencyGroup;

    .line 212
    .line 213
    :cond_8
    :goto_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 214
    .line 215
    new-instance v4, Landroid/graphics/Path;

    .line 216
    .line 217
    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 218
    .line 219
    .line 220
    iput-object v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 221
    .line 222
    iget-object v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 223
    .line 224
    const/4 v5, 0x1

    .line 225
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 226
    .line 227
    .line 228
    :try_start_0
    invoke-virtual {v3, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->l(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDTransparencyGroup;)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 235
    .line 236
    .line 237
    move-result p1

    .line 238
    if-nez p1, :cond_9

    .line 239
    .line 240
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 241
    .line 242
    .line 243
    goto :goto_3

    .line 244
    :catchall_0
    move-exception p1

    .line 245
    goto :goto_4

    .line 246
    :cond_9
    :goto_3
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 247
    .line 248
    iput-object v2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->l:Li3;

    .line 249
    .line 250
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 251
    .line 252
    .line 253
    new-instance p1, Li3;

    .line 254
    .line 255
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->l:Li3;

    .line 256
    .line 257
    invoke-direct {p1, v0}, Li3;-><init>(Li3;)V

    .line 258
    .line 259
    .line 260
    iget v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->m:F

    .line 261
    .line 262
    float-to-double v0, v0

    .line 263
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 264
    .line 265
    div-double v0, v2, v0

    .line 266
    .line 267
    iget v4, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->n:F

    .line 268
    .line 269
    float-to-double v4, v4

    .line 270
    div-double/2addr v2, v4

    .line 271
    invoke-virtual {p1, v0, v1, v2, v3}, Li3;->f(DD)V

    .line 272
    .line 273
    .line 274
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 275
    .line 276
    .line 277
    move-result-object p0

    .line 278
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 279
    .line 280
    .line 281
    return-void

    .line 282
    :goto_4
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 283
    .line 284
    iput-object v2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->l:Li3;

    .line 285
    .line 286
    throw p1
.end method

.method public final u(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;ILcom/tom_roush/pdfbox/util/Vector;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 8
    .line 9
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;->l:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    invoke-super {p0, p1, p2, p3, p4}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->u(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;ILcom/tom_roush/pdfbox/util/Vector;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final x(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;)V
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    instance-of v2, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;

    .line 6
    .line 7
    if-eqz v2, :cond_1

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;

    .line 11
    .line 12
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 13
    .line 14
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 15
    .line 16
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->t3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 17
    .line 18
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    instance-of v3, v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 23
    .line 24
    if-eqz v3, :cond_0

    .line 25
    .line 26
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 27
    .line 28
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const/4 v2, 0x0

    .line 34
    :goto_0
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->F(Lcom/tom_roush/pdfbox/pdmodel/documentinterchange/markedcontent/PDPropertyList;)Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-eqz v2, :cond_1

    .line 39
    .line 40
    goto/16 :goto_b

    .line 41
    .line 42
    :cond_1
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->E()Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-nez v2, :cond_2

    .line 47
    .line 48
    goto/16 :goto_b

    .line 49
    .line 50
    :cond_2
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 55
    .line 56
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->v()Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-nez v3, :cond_3

    .line 65
    .line 66
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->m()Landroid/graphics/Bitmap;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    new-instance v4, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 71
    .line 72
    invoke-direct {v4, v2}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(Li3;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/util/Matrix;->g()F

    .line 80
    .line 81
    .line 82
    move-result v6

    .line 83
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    .line 88
    .line 89
    .line 90
    move-result v6

    .line 91
    if-lt v5, v6, :cond_3

    .line 92
    .line 93
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    .line 94
    .line 95
    .line 96
    move-result v3

    .line 97
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/util/Matrix;->h()F

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 102
    .line 103
    .line 104
    move-result v4

    .line 105
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    .line 106
    .line 107
    .line 108
    move-result v4

    .line 109
    :cond_3
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 110
    .line 111
    .line 112
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->n()Z

    .line 113
    .line 114
    .line 115
    move-result v3

    .line 116
    const/4 v4, 0x1

    .line 117
    if-eqz v3, :cond_4

    .line 118
    .line 119
    goto/16 :goto_a

    .line 120
    .line 121
    :cond_4
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->m()Landroid/graphics/Bitmap;

    .line 122
    .line 123
    .line 124
    move-result-object v3

    .line 125
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 126
    .line 127
    .line 128
    new-instance v5, Li3;

    .line 129
    .line 130
    invoke-direct {v5, v2}, Li3;-><init>(Li3;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    .line 134
    .line 135
    .line 136
    move-result v2

    .line 137
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    .line 138
    .line 139
    .line 140
    move-result v6

    .line 141
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    .line 142
    .line 143
    int-to-double v9, v2

    .line 144
    div-double/2addr v7, v9

    .line 145
    const-wide/high16 v9, -0x4010000000000000L    # -1.0

    .line 146
    .line 147
    int-to-double v11, v6

    .line 148
    div-double/2addr v9, v11

    .line 149
    invoke-virtual {v5, v7, v8, v9, v10}, Li3;->f(DD)V

    .line 150
    .line 151
    .line 152
    neg-int v7, v6

    .line 153
    int-to-double v7, v7

    .line 154
    const-wide/16 v9, 0x0

    .line 155
    .line 156
    invoke-static {v9, v10, v7, v8}, Li3;->e(DD)Li3;

    .line 157
    .line 158
    .line 159
    move-result-object v7

    .line 160
    invoke-virtual {v5, v7}, Li3;->a(Li3;)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 164
    .line 165
    .line 166
    move-result-object v7

    .line 167
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->w:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDSoftMask;

    .line 168
    .line 169
    if-eqz v7, :cond_5

    .line 170
    .line 171
    new-instance v3, Landroid/graphics/RectF;

    .line 172
    .line 173
    int-to-float v2, v2

    .line 174
    int-to-float v5, v6

    .line 175
    const/4 v6, 0x0

    .line 176
    invoke-direct {v3, v6, v6, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 177
    .line 178
    .line 179
    goto/16 :goto_a

    .line 180
    .line 181
    :cond_5
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->y:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 186
    .line 187
    instance-of v6, v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 188
    .line 189
    if-nez v6, :cond_7

    .line 190
    .line 191
    instance-of v7, v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 192
    .line 193
    if-eqz v7, :cond_6

    .line 194
    .line 195
    goto :goto_2

    .line 196
    :cond_6
    :goto_1
    move-object/from16 v18, v5

    .line 197
    .line 198
    goto/16 :goto_9

    .line 199
    .line 200
    :cond_7
    :goto_2
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    .line 201
    .line 202
    .line 203
    move-result v7

    .line 204
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    .line 205
    .line 206
    .line 207
    move-result v8

    .line 208
    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 209
    .line 210
    invoke-static {v7, v8, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 211
    .line 212
    .line 213
    move-result-object v7

    .line 214
    const/16 v8, 0x100

    .line 215
    .line 216
    const/4 v9, 0x0

    .line 217
    if-eqz v6, :cond_8

    .line 218
    .line 219
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 220
    .line 221
    invoke-virtual {v2, v9}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 222
    .line 223
    .line 224
    move-result-object v6

    .line 225
    invoke-static {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->e(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 226
    .line 227
    .line 228
    move-result-object v6

    .line 229
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 230
    .line 231
    .line 232
    move-result-object v10

    .line 233
    invoke-static {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->e(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 234
    .line 235
    .line 236
    move-result-object v10

    .line 237
    const/4 v11, 0x2

    .line 238
    invoke-virtual {v2, v11}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->e(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    new-array v11, v8, [Ljava/lang/Integer;

    .line 247
    .line 248
    new-array v12, v8, [Ljava/lang/Integer;

    .line 249
    .line 250
    new-array v8, v8, [Ljava/lang/Integer;

    .line 251
    .line 252
    goto :goto_3

    .line 253
    :cond_8
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->e(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 254
    .line 255
    .line 256
    move-result-object v6

    .line 257
    new-array v11, v8, [Ljava/lang/Integer;

    .line 258
    .line 259
    move-object v2, v6

    .line 260
    move-object v10, v2

    .line 261
    move-object v8, v11

    .line 262
    move-object v12, v8

    .line 263
    :goto_3
    new-array v13, v4, [F

    .line 264
    .line 265
    move v14, v9

    .line 266
    :goto_4
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    .line 267
    .line 268
    .line 269
    move-result v15

    .line 270
    if-ge v14, v15, :cond_d

    .line 271
    .line 272
    move v15, v9

    .line 273
    move/from16 v16, v15

    .line 274
    .line 275
    :goto_5
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    .line 276
    .line 277
    .line 278
    move-result v9

    .line 279
    if-ge v15, v9, :cond_c

    .line 280
    .line 281
    invoke-virtual {v3, v14, v15}, Landroid/graphics/Bitmap;->getPixel(II)I

    .line 282
    .line 283
    .line 284
    move-result v9

    .line 285
    shr-int/lit8 v4, v9, 0x10

    .line 286
    .line 287
    and-int/lit16 v4, v4, 0xff

    .line 288
    .line 289
    shr-int/lit8 v1, v9, 0x8

    .line 290
    .line 291
    and-int/lit16 v1, v1, 0xff

    .line 292
    .line 293
    move-object/from16 v17, v3

    .line 294
    .line 295
    and-int/lit16 v3, v9, 0xff

    .line 296
    .line 297
    aget-object v18, v11, v4

    .line 298
    .line 299
    const/high16 v19, 0x437f0000    # 255.0f

    .line 300
    .line 301
    if-eqz v18, :cond_9

    .line 302
    .line 303
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    .line 304
    .line 305
    .line 306
    move-result v4

    .line 307
    move-object/from16 v18, v5

    .line 308
    .line 309
    goto :goto_6

    .line 310
    :cond_9
    move-object/from16 v18, v5

    .line 311
    .line 312
    int-to-float v5, v4

    .line 313
    div-float v5, v5, v19

    .line 314
    .line 315
    aput v5, v13, v16

    .line 316
    .line 317
    invoke-virtual {v6, v13}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->f([F)[F

    .line 318
    .line 319
    .line 320
    move-result-object v5

    .line 321
    aget v5, v5, v16

    .line 322
    .line 323
    mul-float v5, v5, v19

    .line 324
    .line 325
    float-to-int v5, v5

    .line 326
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 327
    .line 328
    .line 329
    move-result-object v20

    .line 330
    aput-object v20, v11, v4

    .line 331
    .line 332
    move v4, v5

    .line 333
    :goto_6
    aget-object v5, v12, v1

    .line 334
    .line 335
    if-eqz v5, :cond_a

    .line 336
    .line 337
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 338
    .line 339
    .line 340
    move-result v1

    .line 341
    goto :goto_7

    .line 342
    :cond_a
    int-to-float v5, v1

    .line 343
    div-float v5, v5, v19

    .line 344
    .line 345
    aput v5, v13, v16

    .line 346
    .line 347
    invoke-virtual {v10, v13}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->f([F)[F

    .line 348
    .line 349
    .line 350
    move-result-object v5

    .line 351
    aget v5, v5, v16

    .line 352
    .line 353
    mul-float v5, v5, v19

    .line 354
    .line 355
    float-to-int v5, v5

    .line 356
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 357
    .line 358
    .line 359
    move-result-object v20

    .line 360
    aput-object v20, v12, v1

    .line 361
    .line 362
    move v1, v5

    .line 363
    :goto_7
    aget-object v5, v8, v3

    .line 364
    .line 365
    if-eqz v5, :cond_b

    .line 366
    .line 367
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 368
    .line 369
    .line 370
    move-result v3

    .line 371
    goto :goto_8

    .line 372
    :cond_b
    int-to-float v5, v3

    .line 373
    div-float v5, v5, v19

    .line 374
    .line 375
    aput v5, v13, v16

    .line 376
    .line 377
    invoke-virtual {v2, v13}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->f([F)[F

    .line 378
    .line 379
    .line 380
    move-result-object v5

    .line 381
    aget v5, v5, v16

    .line 382
    .line 383
    mul-float v5, v5, v19

    .line 384
    .line 385
    float-to-int v5, v5

    .line 386
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 387
    .line 388
    .line 389
    move-result-object v19

    .line 390
    aput-object v19, v8, v3

    .line 391
    .line 392
    move v3, v5

    .line 393
    :goto_8
    const/high16 v5, -0x1000000

    .line 394
    .line 395
    and-int/2addr v5, v9

    .line 396
    shl-int/lit8 v4, v4, 0x10

    .line 397
    .line 398
    or-int/2addr v4, v5

    .line 399
    shl-int/lit8 v1, v1, 0x8

    .line 400
    .line 401
    or-int/2addr v1, v4

    .line 402
    or-int/2addr v1, v3

    .line 403
    invoke-virtual {v7, v14, v15, v1}, Landroid/graphics/Bitmap;->setPixel(III)V

    .line 404
    .line 405
    .line 406
    add-int/lit8 v15, v15, 0x1

    .line 407
    .line 408
    move-object/from16 v1, p1

    .line 409
    .line 410
    move-object/from16 v3, v17

    .line 411
    .line 412
    move-object/from16 v5, v18

    .line 413
    .line 414
    const/4 v4, 0x1

    .line 415
    goto/16 :goto_5

    .line 416
    .line 417
    :cond_c
    move-object/from16 v17, v3

    .line 418
    .line 419
    move-object/from16 v18, v5

    .line 420
    .line 421
    add-int/lit8 v14, v14, 0x1

    .line 422
    .line 423
    move-object/from16 v1, p1

    .line 424
    .line 425
    move/from16 v9, v16

    .line 426
    .line 427
    const/4 v4, 0x1

    .line 428
    goto/16 :goto_4

    .line 429
    .line 430
    :cond_d
    move-object v3, v7

    .line 431
    goto/16 :goto_1

    .line 432
    .line 433
    :goto_9
    iget-object v1, v0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 434
    .line 435
    invoke-virtual/range {v18 .. v18}, Li3;->g()Landroid/graphics/Matrix;

    .line 436
    .line 437
    .line 438
    move-result-object v2

    .line 439
    iget-object v4, v0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 440
    .line 441
    invoke-virtual {v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 442
    .line 443
    .line 444
    :goto_a
    invoke-interface/range {p1 .. p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->v()Z

    .line 445
    .line 446
    .line 447
    move-result v1

    .line 448
    if-nez v1, :cond_e

    .line 449
    .line 450
    iget-object v0, v0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 451
    .line 452
    const/4 v1, 0x1

    .line 453
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 454
    .line 455
    .line 456
    :cond_e
    :goto_b
    return-void
.end method

.method public final y(Landroid/graphics/Path$FillType;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 11
    .line 12
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->C(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 25
    .line 26
    .line 27
    new-instance p1, Landroid/graphics/RectF;

    .line 28
    .line 29
    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 33
    .line 34
    const/4 v1, 0x1

    .line 35
    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 36
    .line 37
    .line 38
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 39
    .line 40
    new-instance v2, Landroid/graphics/RectF;

    .line 41
    .line 42
    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v2}, Landroid/graphics/Path;->isRect(Landroid/graphics/RectF;)Z

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    const/4 v2, 0x0

    .line 50
    if-eqz v0, :cond_0

    .line 51
    .line 52
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    const/high16 v3, 0x3f800000    # 1.0f

    .line 57
    .line 58
    cmpl-float v0, v0, v3

    .line 59
    .line 60
    if-lez v0, :cond_0

    .line 61
    .line 62
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    cmpl-float p1, p1, v3

    .line 67
    .line 68
    if-lez p1, :cond_0

    .line 69
    .line 70
    move p1, v1

    .line 71
    goto :goto_0

    .line 72
    :cond_0
    move p1, v2

    .line 73
    :goto_0
    if-eqz p1, :cond_1

    .line 74
    .line 75
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 76
    .line 77
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 78
    .line 79
    .line 80
    :cond_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->E()Z

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    if-eqz v0, :cond_2

    .line 85
    .line 86
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 87
    .line 88
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 89
    .line 90
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 91
    .line 92
    .line 93
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 94
    .line 95
    iget-object v2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 96
    .line 97
    iget-object v3, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 98
    .line 99
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 100
    .line 101
    .line 102
    :cond_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 103
    .line 104
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 105
    .line 106
    .line 107
    if-eqz p1, :cond_3

    .line 108
    .line 109
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 110
    .line 111
    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 112
    .line 113
    .line 114
    :cond_3
    return-void
.end method

.method public final z()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->E()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->H()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 11
    .line 12
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->m:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 24
    .line 25
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->C(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->G()V

    .line 33
    .line 34
    .line 35
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->k:Landroid/graphics/Canvas;

    .line 36
    .line 37
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 38
    .line 39
    iget-object v2, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->j:Landroid/graphics/Paint;

    .line 40
    .line 41
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 42
    .line 43
    .line 44
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->o:Landroid/graphics/Path;

    .line 45
    .line 46
    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    .line 47
    .line 48
    .line 49
    return-void
.end method
