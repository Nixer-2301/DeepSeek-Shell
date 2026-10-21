.class public Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public f:[J


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 6

    .line 1
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->o()Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_3

    .line 6
    .line 7
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->p()I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    const/4 v1, 0x1

    .line 12
    add-int/2addr p1, v1

    .line 13
    new-array v2, p1, [J

    .line 14
    .line 15
    iput-object v2, p0, Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;->f:[J

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    :goto_0
    if-ge v2, p1, :cond_2

    .line 19
    .line 20
    iget-short v3, v0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->l:S

    .line 21
    .line 22
    if-nez v3, :cond_0

    .line 23
    .line 24
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;->f:[J

    .line 25
    .line 26
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    mul-int/lit8 v4, v4, 0x2

    .line 31
    .line 32
    int-to-long v4, v4

    .line 33
    aput-wide v4, v3, v2

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_0
    if-ne v3, v1, :cond_1

    .line 37
    .line 38
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;->f:[J

    .line 39
    .line 40
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 41
    .line 42
    .line 43
    move-result-wide v4

    .line 44
    aput-wide v4, v3, v2

    .line 45
    .line 46
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    const-string p0, "Error:TTF.loca unknown offset format."

    .line 50
    .line 51
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_2
    iput-boolean v1, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 56
    .line 57
    return-void

    .line 58
    :cond_3
    const-string p0, "Could not get head table"

    .line 59
    .line 60
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    return-void
.end method
