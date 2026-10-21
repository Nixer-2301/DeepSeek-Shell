.class public Lcom/tom_roush/fontbox/ttf/GlyphTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public f:[Lcom/tom_roush/fontbox/ttf/GlyphData;

.field public g:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

.field public h:Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;

.field public i:I

.field public j:I

.field public k:Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 1

    .line 1
    const-string v0, "loca"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;

    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->h:Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;

    .line 10
    .line 11
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->p()I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->i:I

    .line 16
    .line 17
    const/16 v0, 0x1388

    .line 18
    .line 19
    if-ge p1, v0, :cond_0

    .line 20
    .line 21
    new-array p1, p1, [Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 22
    .line 23
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->f:[Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 24
    .line 25
    :cond_0
    iput-object p2, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->g:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 26
    .line 27
    iget-object p1, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->e:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 28
    .line 29
    const-string p2, "hmtx"

    .line 30
    .line 31
    invoke-virtual {p1, p2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    check-cast p1, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 36
    .line 37
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->k:Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 38
    .line 39
    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 41
    .line 42
    return-void
.end method

.method public final b(I)Lcom/tom_roush/fontbox/ttf/GlyphData;
    .locals 9

    .line 1
    if-ltz p1, :cond_4

    .line 2
    .line 3
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->i:I

    .line 4
    .line 5
    if-lt p1, v0, :cond_0

    .line 6
    .line 7
    goto :goto_2

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->f:[Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    aget-object v0, v0, p1

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    return-object v0

    .line 17
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->g:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 18
    .line 19
    monitor-enter v0

    .line 20
    :try_start_0
    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->h:Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;

    .line 21
    .line 22
    iget-object v1, v1, Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;->f:[J

    .line 23
    .line 24
    aget-wide v2, v1, p1

    .line 25
    .line 26
    add-int/lit8 v4, p1, 0x1

    .line 27
    .line 28
    aget-wide v4, v1, v4

    .line 29
    .line 30
    cmp-long v2, v2, v4

    .line 31
    .line 32
    if-nez v2, :cond_2

    .line 33
    .line 34
    new-instance v1, Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 35
    .line 36
    invoke-direct {v1}, Lcom/tom_roush/fontbox/ttf/GlyphData;-><init>()V

    .line 37
    .line 38
    .line 39
    new-instance v2, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;

    .line 40
    .line 41
    invoke-direct {v2}, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v2, v1, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :catchall_0
    move-exception p0

    .line 48
    goto :goto_1

    .line 49
    :cond_2
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->g:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 50
    .line 51
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->b()J

    .line 52
    .line 53
    .line 54
    move-result-wide v2

    .line 55
    iget-object v4, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->g:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 56
    .line 57
    iget-wide v5, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 58
    .line 59
    aget-wide v7, v1, p1

    .line 60
    .line 61
    add-long/2addr v5, v7

    .line 62
    invoke-virtual {v4, v5, v6}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphTable;->c(I)Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    iget-object v4, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->g:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 70
    .line 71
    invoke-virtual {v4, v2, v3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 72
    .line 73
    .line 74
    :goto_0
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->f:[Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 75
    .line 76
    if-eqz v2, :cond_3

    .line 77
    .line 78
    aget-object v3, v2, p1

    .line 79
    .line 80
    if-nez v3, :cond_3

    .line 81
    .line 82
    iget v3, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->j:I

    .line 83
    .line 84
    const/16 v4, 0x64

    .line 85
    .line 86
    if-ge v3, v4, :cond_3

    .line 87
    .line 88
    aput-object v1, v2, p1

    .line 89
    .line 90
    add-int/lit8 v3, v3, 0x1

    .line 91
    .line 92
    iput v3, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->j:I

    .line 93
    .line 94
    :cond_3
    monitor-exit v0

    .line 95
    return-object v1

    .line 96
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    throw p0

    .line 98
    :cond_4
    :goto_2
    const/4 p0, 0x0

    .line 99
    return-object p0
.end method

.method public final c(I)Lcom/tom_roush/fontbox/ttf/GlyphData;
    .locals 5

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/fontbox/ttf/GlyphData;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->k:Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object v3, v1, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;->g:[S

    .line 13
    .line 14
    array-length v4, v3

    .line 15
    if-nez v4, :cond_1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    iget v2, v1, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;->i:I

    .line 19
    .line 20
    if-ge p1, v2, :cond_2

    .line 21
    .line 22
    aget-short v2, v3, p1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_2
    iget-object v1, v1, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;->h:[S

    .line 26
    .line 27
    sub-int/2addr p1, v2

    .line 28
    aget-short v2, v1, p1

    .line 29
    .line 30
    :goto_0
    iget-object p1, p0, Lcom/tom_roush/fontbox/ttf/GlyphTable;->g:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 31
    .line 32
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    iput-short v1, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->b:S

    .line 37
    .line 38
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    iput-short v1, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->a:S

    .line 43
    .line 44
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 51
    .line 52
    .line 53
    iget-short v1, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->a:S

    .line 54
    .line 55
    iget-short v3, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->b:S

    .line 56
    .line 57
    if-ltz v3, :cond_3

    .line 58
    .line 59
    sub-int/2addr v2, v1

    .line 60
    int-to-short p0, v2

    .line 61
    new-instance v1, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;

    .line 62
    .line 63
    invoke-direct {v1, v3, p1, p0}, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;-><init>(SLcom/tom_roush/fontbox/ttf/TTFDataStream;S)V

    .line 64
    .line 65
    .line 66
    iput-object v1, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_3
    new-instance v1, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;

    .line 70
    .line 71
    invoke-direct {v1, p1, p0}, Lcom/tom_roush/fontbox/ttf/GlyfCompositeDescript;-><init>(Lcom/tom_roush/fontbox/ttf/TTFDataStream;Lcom/tom_roush/fontbox/ttf/GlyphTable;)V

    .line 72
    .line 73
    .line 74
    iput-object v1, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 75
    .line 76
    :goto_1
    iget-object p0, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 77
    .line 78
    invoke-interface {p0}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->e()Z

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    if-eqz p0, :cond_4

    .line 83
    .line 84
    iget-object p0, v0, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 85
    .line 86
    invoke-interface {p0}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->a()V

    .line 87
    .line 88
    .line 89
    :cond_4
    return-object v0
.end method
