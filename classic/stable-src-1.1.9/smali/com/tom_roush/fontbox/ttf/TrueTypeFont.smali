.class public Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/fontbox/FontBoxFont;
.implements Ljava/io/Closeable;


# instance fields
.field public c:I

.field public j:I

.field public final k:Ljava/util/HashMap;

.field public final l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

.field public m:Ljava/util/HashMap;

.field public final n:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->c:I

    .line 6
    .line 7
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->j:I

    .line 8
    .line 9
    new-instance v0, Ljava/util/HashMap;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->k:Ljava/util/HashMap;

    .line 15
    .line 16
    new-instance v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->n:Ljava/util/ArrayList;

    .line 22
    .line 23
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public final A(Lcom/tom_roush/fontbox/ttf/TTFTable;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 5
    .line 6
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->b()J

    .line 7
    .line 8
    .line 9
    move-result-wide v1

    .line 10
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 11
    .line 12
    iget-wide v4, p1, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 13
    .line 14
    invoke-virtual {v3, v4, v5}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 15
    .line 16
    .line 17
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 18
    .line 19
    invoke-virtual {p1, p0, v3}, Lcom/tom_roush/fontbox/ttf/TTFTable;->a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 23
    .line 24
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 25
    .line 26
    .line 27
    monitor-exit v0

    .line 28
    return-void

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    throw p0
.end method

.method public B(F)V
    .locals 0

    .line 1
    return-void
.end method

.method public b()Lcom/tom_roush/fontbox/ttf/GlyphTable;
    .locals 1

    .line 1
    const-string v0, "glyf"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 8
    .line 9
    return-object p0
.end method

.method public final c()Ljava/util/List;
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->y()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    int-to-float p0, p0

    .line 6
    const/high16 v0, 0x447a0000    # 1000.0f

    .line 7
    .line 8
    div-float/2addr v0, p0

    .line 9
    const p0, 0x3a83126f    # 0.001f

    .line 10
    .line 11
    .line 12
    mul-float/2addr v0, p0

    .line 13
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    const/4 v1, 0x0

    .line 18
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    const/4 v3, 0x6

    .line 27
    new-array v3, v3, [Ljava/lang/Number;

    .line 28
    .line 29
    aput-object p0, v3, v1

    .line 30
    .line 31
    const/4 p0, 0x1

    .line 32
    aput-object v2, v3, p0

    .line 33
    .line 34
    const/4 p0, 0x2

    .line 35
    aput-object v2, v3, p0

    .line 36
    .line 37
    const/4 p0, 0x3

    .line 38
    aput-object v0, v3, p0

    .line 39
    .line 40
    const/4 p0, 0x4

    .line 41
    aput-object v2, v3, p0

    .line 42
    .line 43
    const/4 p0, 0x5

    .line 44
    aput-object v2, v3, p0

    .line 45
    .line 46
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public final close()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final d()Lcom/tom_roush/fontbox/util/BoundingBox;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->o()Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-short v1, v0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->g:S

    .line 6
    .line 7
    iget-short v2, v0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->i:S

    .line 8
    .line 9
    iget-short v3, v0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->h:S

    .line 10
    .line 11
    iget-short v0, v0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->j:S

    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->y()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    int-to-float p0, p0

    .line 18
    const/high16 v4, 0x447a0000    # 1000.0f

    .line 19
    .line 20
    div-float/2addr v4, p0

    .line 21
    new-instance p0, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 22
    .line 23
    int-to-float v1, v1

    .line 24
    mul-float/2addr v1, v4

    .line 25
    int-to-float v3, v3

    .line 26
    mul-float/2addr v3, v4

    .line 27
    int-to-float v2, v2

    .line 28
    mul-float/2addr v2, v4

    .line 29
    int-to-float v0, v0

    .line 30
    mul-float/2addr v0, v4

    .line 31
    invoke-direct {p0, v1, v3, v2, v0}, Lcom/tom_roush/fontbox/util/BoundingBox;-><init>(FFFF)V

    .line 32
    .line 33
    .line 34
    return-object p0
.end method

.method public final finalize()V
    .locals 0

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->close()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final g(Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "name"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/tom_roush/fontbox/ttf/NamingTable;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/NamingTable;->h:Ljava/lang/String;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return-object p0
.end method

.method public final m(Ljava/lang/String;)F
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const-string v0, "hmtx"

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;->b(I)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/16 p0, 0xfa

    .line 21
    .line 22
    :goto_0
    int-to-float p0, p0

    .line 23
    return p0
.end method

.method public n(Ljava/lang/String;)Landroid/graphics/Path;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->b()Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphTable;->b(I)Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    new-instance p0, Landroid/graphics/Path;

    .line 16
    .line 17
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 18
    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_0
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/GlyphData;->a()Landroid/graphics/Path;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public final o()Lcom/tom_roush/fontbox/ttf/HeaderTable;
    .locals 1

    .line 1
    const-string v0, "head"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 8
    .line 9
    return-object p0
.end method

.method public final p()I
    .locals 2

    .line 1
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->c:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-ne v0, v1, :cond_1

    .line 5
    .line 6
    const-string v0, "maxp"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;->f:I

    .line 17
    .line 18
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->c:I

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->c:I

    .line 23
    .line 24
    :cond_1
    :goto_0
    iget p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->c:I

    .line 25
    .line 26
    return p0
.end method

.method public final r()Ljava/io/InputStream;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->c()Ljava/io/InputStream;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final t()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->d()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    :try_start_0
    const-string v0, "name"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/tom_roush/fontbox/ttf/NamingTable;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/NamingTable;->h:Ljava/lang/String;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    const-string p0, "(null)"
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    .line 16
    return-object p0

    .line 17
    :catch_0
    move-exception p0

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    const-string v1, "(null - "

    .line 21
    .line 22
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    const-string p0, ")"

    .line 33
    .line 34
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0
.end method

.method public final declared-synchronized u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->k:Ljava/util/HashMap;

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    check-cast p1, Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    iget-boolean v0, p1, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 13
    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->A(Lcom/tom_roush/fontbox/ttf/TTFTable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catchall_0
    move-exception p1

    .line 21
    goto :goto_1

    .line 22
    :cond_0
    :goto_0
    monitor-exit p0

    .line 23
    return-object p1

    .line 24
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    throw p1
.end method

.method public final declared-synchronized v(Lcom/tom_roush/fontbox/ttf/TTFTable;)[B
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 3
    .line 4
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->b()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 9
    .line 10
    iget-wide v3, p1, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 11
    .line 12
    invoke-virtual {v2, v3, v4}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 13
    .line 14
    .line 15
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 16
    .line 17
    iget-wide v3, p1, Lcom/tom_roush/fontbox/ttf/TTFTable;->c:J

    .line 18
    .line 19
    long-to-int p1, v3

    .line 20
    invoke-virtual {v2, p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->g(I)[B

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 25
    .line 26
    invoke-virtual {v2, v0, v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    .line 28
    .line 29
    monitor-exit p0

    .line 30
    return-object p1

    .line 31
    :catchall_0
    move-exception p1

    .line 32
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    throw p1
.end method

.method public final w(Z)Lcom/tom_roush/fontbox/ttf/CmapSubtable;
    .locals 4

    .line 1
    const-string v0, "cmap"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/tom_roush/fontbox/ttf/CmapTable;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    return-object v1

    .line 15
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->getName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    .line 22
    .line 23
    const-string v1, "The TrueType font "

    .line 24
    .line 25
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    const-string p0, " does not contain a \'cmap\' table"

    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw p1

    .line 44
    :cond_1
    const/4 p0, 0x4

    .line 45
    const/4 v2, 0x0

    .line 46
    invoke-virtual {v0, v2, p0}, Lcom/tom_roush/fontbox/ttf/CmapTable;->b(II)Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    const/4 v3, 0x3

    .line 51
    if-nez p0, :cond_2

    .line 52
    .line 53
    const/16 p0, 0xa

    .line 54
    .line 55
    invoke-virtual {v0, v3, p0}, Lcom/tom_roush/fontbox/ttf/CmapTable;->b(II)Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    :cond_2
    if-nez p0, :cond_3

    .line 60
    .line 61
    invoke-virtual {v0, v2, v3}, Lcom/tom_roush/fontbox/ttf/CmapTable;->b(II)Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    :cond_3
    if-nez p0, :cond_4

    .line 66
    .line 67
    const/4 p0, 0x1

    .line 68
    invoke-virtual {v0, v3, p0}, Lcom/tom_roush/fontbox/ttf/CmapTable;->b(II)Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    :cond_4
    if-nez p0, :cond_5

    .line 73
    .line 74
    invoke-virtual {v0, v3, v2}, Lcom/tom_roush/fontbox/ttf/CmapTable;->b(II)Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    :cond_5
    if-nez p0, :cond_7

    .line 79
    .line 80
    if-nez p1, :cond_6

    .line 81
    .line 82
    iget-object p1, v0, Lcom/tom_roush/fontbox/ttf/CmapTable;->f:[Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 83
    .line 84
    array-length v0, p1

    .line 85
    if-lez v0, :cond_7

    .line 86
    .line 87
    aget-object p0, p1, v2

    .line 88
    .line 89
    return-object p0

    .line 90
    :cond_6
    const-string p0, "The TrueType font does not contain a Unicode cmap"

    .line 91
    .line 92
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    return-object v1

    .line 96
    :cond_7
    return-object p0
.end method

.method public final x(Z)Lcom/tom_roush/fontbox/ttf/CmapLookup;
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->w(Z)Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->n:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    const-string v1, "GSUB"

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;

    .line 20
    .line 21
    if-eqz p0, :cond_0

    .line 22
    .line 23
    new-instance v1, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;

    .line 24
    .line 25
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-direct {v1, p1, p0, v0}, Lcom/tom_roush/fontbox/ttf/SubstitutingCmapLookup;-><init>(Lcom/tom_roush/fontbox/ttf/CmapSubtable;Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;Ljava/util/List;)V

    .line 30
    .line 31
    .line 32
    return-object v1

    .line 33
    :cond_0
    return-object p1
.end method

.method public final y()I
    .locals 2

    .line 1
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->j:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-ne v0, v1, :cond_1

    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->o()Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget v0, v0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->f:I

    .line 13
    .line 14
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->j:I

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->j:I

    .line 19
    .line 20
    :cond_1
    :goto_0
    iget p0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->j:I

    .line 21
    .line 22
    return p0
.end method

.method public final z(Ljava/lang/String;)I
    .locals 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->m:Ljava/util/HashMap;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    const-string v0, "post"

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Lcom/tom_roush/fontbox/ttf/PostScriptTable;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    const-string v0, "post"

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Lcom/tom_roush/fontbox/ttf/PostScriptTable;

    .line 24
    .line 25
    iget-object v0, v0, Lcom/tom_roush/fontbox/ttf/PostScriptTable;->i:[Ljava/lang/String;

    .line 26
    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    new-instance v2, Ljava/util/HashMap;

    .line 30
    .line 31
    array-length v3, v0

    .line 32
    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    .line 33
    .line 34
    .line 35
    iput-object v2, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->m:Ljava/util/HashMap;

    .line 36
    .line 37
    move v2, v1

    .line 38
    :goto_0
    array-length v3, v0

    .line 39
    if-ge v2, v3, :cond_1

    .line 40
    .line 41
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->m:Ljava/util/HashMap;

    .line 42
    .line 43
    aget-object v4, v0, v2

    .line 44
    .line 45
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :catchall_0
    move-exception p1

    .line 56
    goto/16 :goto_3

    .line 57
    .line 58
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    .line 59
    .line 60
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 61
    .line 62
    .line 63
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->m:Ljava/util/HashMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    .line 65
    :cond_1
    monitor-exit p0

    .line 66
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->m:Ljava/util/HashMap;

    .line 67
    .line 68
    if-eqz v0, :cond_2

    .line 69
    .line 70
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    check-cast v0, Ljava/lang/Integer;

    .line 75
    .line 76
    if-eqz v0, :cond_2

    .line 77
    .line 78
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    if-lez v2, :cond_2

    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    const-string v3, "maxp"

    .line 89
    .line 90
    invoke-virtual {p0, v3}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    check-cast v3, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;

    .line 95
    .line 96
    iget v3, v3, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;->f:I

    .line 97
    .line 98
    if-ge v2, v3, :cond_2

    .line 99
    .line 100
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 101
    .line 102
    .line 103
    move-result p0

    .line 104
    return p0

    .line 105
    :cond_2
    const-string v0, "uni"

    .line 106
    .line 107
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 108
    .line 109
    .line 110
    move-result v0

    .line 111
    const/4 v2, -0x1

    .line 112
    if-eqz v0, :cond_6

    .line 113
    .line 114
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 115
    .line 116
    .line 117
    move-result v0

    .line 118
    const/4 v3, 0x7

    .line 119
    if-ne v0, v3, :cond_6

    .line 120
    .line 121
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    new-instance v3, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    .line 129
    .line 130
    const/4 v4, 0x3

    .line 131
    :goto_1
    add-int/lit8 v5, v4, 0x4

    .line 132
    .line 133
    if-gt v5, v0, :cond_5

    .line 134
    .line 135
    :try_start_1
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v4

    .line 139
    const/16 v6, 0x10

    .line 140
    .line 141
    invoke-static {v4, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 142
    .line 143
    .line 144
    move-result v4

    .line 145
    const v6, 0xd7ff

    .line 146
    .line 147
    .line 148
    if-le v4, v6, :cond_3

    .line 149
    .line 150
    const v6, 0xe000

    .line 151
    .line 152
    .line 153
    if-lt v4, v6, :cond_4

    .line 154
    .line 155
    :cond_3
    int-to-char v4, v4

    .line 156
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    :cond_4
    move v4, v5

    .line 160
    goto :goto_1

    .line 161
    :cond_5
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 166
    .line 167
    .line 168
    move-result v0

    .line 169
    if-nez v0, :cond_7

    .line 170
    .line 171
    :catch_0
    :cond_6
    move p1, v2

    .line 172
    goto :goto_2

    .line 173
    :cond_7
    invoke-virtual {p1, v1}, Ljava/lang/String;->codePointAt(I)I

    .line 174
    .line 175
    .line 176
    move-result p1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 177
    :goto_2
    if-le p1, v2, :cond_8

    .line 178
    .line 179
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->x(Z)Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 180
    .line 181
    .line 182
    move-result-object p0

    .line 183
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/CmapLookup;->a(I)I

    .line 184
    .line 185
    .line 186
    move-result p0

    .line 187
    return p0

    .line 188
    :cond_8
    return v1

    .line 189
    :goto_3
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 190
    throw p1
.end method
