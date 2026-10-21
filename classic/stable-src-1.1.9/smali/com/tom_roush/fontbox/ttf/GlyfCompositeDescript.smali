.class public Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;
.super Lcom/tom_roush/fontbox/ttf/GlyfDescript;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final b:Ljava/util/ArrayList;

.field public final c:Ljava/util/HashMap;

.field public final d:Lcom/tom_roush/fontbox/ttf/GlyphTable;

.field public e:Z

.field public f:Z

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/ttf/TTFDataStream;Lcom/tom_roush/fontbox/ttf/GlyphTable;)V
    .locals 4

    .line 1
    const/4 v0, -0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/tom_roush/fontbox/ttf/GlyfDescript;-><init>(S)V

    .line 3
    .line 4
    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 11
    .line 12
    new-instance v1, Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    iput-boolean v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->e:Z

    .line 21
    .line 22
    iput-boolean v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->f:Z

    .line 23
    .line 24
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->g:I

    .line 25
    .line 26
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->h:I

    .line 27
    .line 28
    iput-object p2, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->d:Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 29
    .line 30
    :cond_0
    new-instance p2, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 31
    .line 32
    invoke-direct {p2, p1}, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;-><init>(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V

    .line 33
    .line 34
    .line 35
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    iget-short p2, p2, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->e:S

    .line 41
    .line 42
    and-int/lit8 v0, p2, 0x20

    .line 43
    .line 44
    if-nez v0, :cond_0

    .line 45
    .line 46
    and-int/lit16 p2, p2, 0x100

    .line 47
    .line 48
    if-eqz p2, :cond_1

    .line 49
    .line 50
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 51
    .line 52
    .line 53
    move-result p2

    .line 54
    invoke-virtual {p1, p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->u(I)[I

    .line 55
    .line 56
    .line 57
    :cond_1
    iget-object p1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 60
    .line 61
    .line 62
    move-result p2

    .line 63
    :cond_2
    :goto_0
    if-ge v1, p2, :cond_3

    .line 64
    .line 65
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    add-int/lit8 v1, v1, 0x1

    .line 70
    .line 71
    check-cast v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 72
    .line 73
    :try_start_0
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 74
    .line 75
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->d:Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 76
    .line 77
    invoke-virtual {v2, v0}, Lcom/tom_roush/fontbox/ttf/GlyphTable;->b(I)Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    if-eqz v2, :cond_2

    .line 82
    .line 83
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 84
    .line 85
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    iget-object v2, v2, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 90
    .line 91
    invoke-virtual {v3, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    .line 93
    .line 94
    goto :goto_0

    .line 95
    :catch_0
    move-exception v0

    .line 96
    const-string v2, "PdfBox-Android"

    .line 97
    .line 98
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v3

    .line 102
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 103
    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_3
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->f:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->e:Z

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    const-string p0, "PdfBox-Android"

    .line 11
    .line 12
    const-string v0, "Circular reference in GlyfCompositeDesc"

    .line 13
    .line 14
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_1
    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->e:Z

    .line 20
    .line 21
    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    const/4 v3, 0x0

    .line 28
    move v4, v3

    .line 29
    move v5, v4

    .line 30
    move v6, v5

    .line 31
    :cond_2
    :goto_0
    if-ge v6, v2, :cond_3

    .line 32
    .line 33
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v7

    .line 37
    add-int/lit8 v6, v6, 0x1

    .line 38
    .line 39
    check-cast v7, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 40
    .line 41
    iput v4, v7, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->a:I

    .line 42
    .line 43
    iput v5, v7, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->b:I

    .line 44
    .line 45
    iget v7, v7, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 46
    .line 47
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    iget-object v8, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 52
    .line 53
    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v7

    .line 57
    check-cast v7, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 58
    .line 59
    if-eqz v7, :cond_2

    .line 60
    .line 61
    invoke-interface {v7}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->a()V

    .line 62
    .line 63
    .line 64
    invoke-interface {v7}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->b()I

    .line 65
    .line 66
    .line 67
    move-result v8

    .line 68
    add-int/2addr v4, v8

    .line 69
    invoke-interface {v7}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->c()I

    .line 70
    .line 71
    .line 72
    move-result v7

    .line 73
    add-int/2addr v5, v7

    .line 74
    goto :goto_0

    .line 75
    :cond_3
    iput-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->f:Z

    .line 76
    .line 77
    iput-boolean v3, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->e:Z

    .line 78
    .line 79
    return-void
.end method

.method public final b()I
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->f:Z

    .line 2
    .line 3
    const-string v1, "PdfBox-Android"

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const-string v0, "getPointCount called on unresolved GlyfCompositeDescript"

    .line 8
    .line 9
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    :cond_0
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->g:I

    .line 13
    .line 14
    if-gez v0, :cond_2

    .line 15
    .line 16
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    invoke-static {v2, v0}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 24
    .line 25
    iget v2, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 26
    .line 27
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 32
    .line 33
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    check-cast v2, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 38
    .line 39
    if-nez v2, :cond_1

    .line 40
    .line 41
    new-instance v2, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v3, "GlyphDescription for index "

    .line 44
    .line 45
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 49
    .line 50
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v0, " is null, returning 0"

    .line 54
    .line 55
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    const/4 v0, 0x0

    .line 66
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->g:I

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_1
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->a:I

    .line 70
    .line 71
    invoke-interface {v2}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->b()I

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    add-int/2addr v1, v0

    .line 76
    iput v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->g:I

    .line 77
    .line 78
    :cond_2
    :goto_0
    iget p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->g:I

    .line 79
    .line 80
    return p0
.end method

.method public final c()I
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->f:Z

    .line 2
    .line 3
    const-string v1, "PdfBox-Android"

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const-string v0, "getContourCount called on unresolved GlyfCompositeDescript"

    .line 8
    .line 9
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    :cond_0
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->h:I

    .line 13
    .line 14
    if-gez v0, :cond_2

    .line 15
    .line 16
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    invoke-static {v2, v0}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 24
    .line 25
    iget v2, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 26
    .line 27
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 32
    .line 33
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    check-cast v2, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 38
    .line 39
    if-nez v2, :cond_1

    .line 40
    .line 41
    new-instance v2, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v3, "missing glyph description for index "

    .line 44
    .line 45
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 49
    .line 50
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->h:I

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->b:I

    .line 65
    .line 66
    invoke-interface {v2}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->c()I

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    add-int/2addr v1, v0

    .line 71
    iput v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->h:I

    .line 72
    .line 73
    :cond_2
    :goto_0
    iget p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->h:I

    .line 74
    .line 75
    return p0
.end method

.method public final d(I)S
    .locals 5

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->i(I)Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v1, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 8
    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 20
    .line 21
    iget v1, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->a:I

    .line 22
    .line 23
    sub-int/2addr p1, v1

    .line 24
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->d(I)S

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->f(I)S

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    int-to-double v1, v1

    .line 33
    iget-wide v3, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->g:D

    .line 34
    .line 35
    mul-double/2addr v1, v3

    .line 36
    int-to-double p0, p0

    .line 37
    iget-wide v3, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->j:D

    .line 38
    .line 39
    mul-double/2addr p0, v3

    .line 40
    add-double/2addr p0, v1

    .line 41
    double-to-float p0, p0

    .line 42
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    iget p1, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->k:I

    .line 47
    .line 48
    add-int/2addr p0, p1

    .line 49
    int-to-short p0, p0

    .line 50
    return p0

    .line 51
    :cond_0
    const/4 p0, 0x0

    .line 52
    return p0
.end method

.method public final e()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final f(I)S
    .locals 5

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->i(I)Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v1, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 8
    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 20
    .line 21
    iget v1, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->a:I

    .line 22
    .line 23
    sub-int/2addr p1, v1

    .line 24
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->d(I)S

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->f(I)S

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    int-to-double v1, v1

    .line 33
    iget-wide v3, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->i:D

    .line 34
    .line 35
    mul-double/2addr v1, v3

    .line 36
    int-to-double p0, p0

    .line 37
    iget-wide v3, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->h:D

    .line 38
    .line 39
    mul-double/2addr p0, v3

    .line 40
    add-double/2addr p0, v1

    .line 41
    double-to-float p0, p0

    .line 42
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    iget p1, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->l:I

    .line 47
    .line 48
    add-int/2addr p0, p1

    .line 49
    int-to-short p0, p0

    .line 50
    return p0

    .line 51
    :cond_0
    const/4 p0, 0x0

    .line 52
    return p0
.end method

.method public final g(I)I
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    move v3, v2

    .line 9
    :cond_0
    iget-object v4, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 10
    .line 11
    if-ge v3, v1, :cond_1

    .line 12
    .line 13
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    add-int/lit8 v3, v3, 0x1

    .line 18
    .line 19
    check-cast v5, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 20
    .line 21
    iget v6, v5, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 22
    .line 23
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object v6

    .line 27
    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    check-cast v6, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 32
    .line 33
    iget v7, v5, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->b:I

    .line 34
    .line 35
    if-gt v7, p1, :cond_0

    .line 36
    .line 37
    if-eqz v6, :cond_0

    .line 38
    .line 39
    invoke-interface {v6}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->c()I

    .line 40
    .line 41
    .line 42
    move-result v6

    .line 43
    add-int/2addr v6, v7

    .line 44
    if-ge p1, v6, :cond_0

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_1
    const/4 v5, 0x0

    .line 48
    :goto_0
    if-eqz v5, :cond_2

    .line 49
    .line 50
    iget p0, v5, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 51
    .line 52
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-virtual {v4, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    check-cast p0, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 61
    .line 62
    iget v0, v5, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->b:I

    .line 63
    .line 64
    sub-int/2addr p1, v0

    .line 65
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->g(I)I

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    iget p1, v5, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->a:I

    .line 70
    .line 71
    add-int/2addr p0, p1

    .line 72
    return p0

    .line 73
    :cond_2
    return v2
.end method

.method public final h(I)B
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->i(I)Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v1, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 8
    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 20
    .line 21
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->a:I

    .line 22
    .line 23
    sub-int/2addr p1, v0

    .line 24
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->h(I)B

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    return p0

    .line 29
    :cond_0
    const/4 p0, 0x0

    .line 30
    return p0
.end method

.method public final i(I)Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->b:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    :cond_0
    if-ge v2, v1, :cond_1

    .line 9
    .line 10
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    add-int/lit8 v2, v2, 0x1

    .line 15
    .line 16
    check-cast v3, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;

    .line 17
    .line 18
    iget v4, v3, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->f:I

    .line 19
    .line 20
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    iget-object v5, p0, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;->c:Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    check-cast v4, Lcom/tom_roush/fontbox/ttf/GlyphDescription;

    .line 31
    .line 32
    iget v5, v3, Lcom/tom_roush/fontbox/ttf/GlyfCompositeComp;->a:I

    .line 33
    .line 34
    if-gt v5, p1, :cond_0

    .line 35
    .line 36
    if-eqz v4, :cond_0

    .line 37
    .line 38
    invoke-interface {v4}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->b()I

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    add-int/2addr v4, v5

    .line 43
    if-ge p1, v4, :cond_0

    .line 44
    .line 45
    return-object v3

    .line 46
    :cond_1
    const/4 p0, 0x0

    .line 47
    return-object p0
.end method
