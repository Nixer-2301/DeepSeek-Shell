.class public Lcom/tom_roush/fontbox/ttf/HeaderTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public f:I

.field public g:S

.field public h:S

.field public i:S

.field public j:S

.field public k:I

.field public l:S


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 0

    .line 1
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->m()F

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->m()F

    .line 5
    .line 6
    .line 7
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 8
    .line 9
    .line 10
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 11
    .line 12
    .line 13
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 14
    .line 15
    .line 16
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->f:I

    .line 21
    .line 22
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->n()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->n()V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    iput-short p1, p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->g:S

    .line 33
    .line 34
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    iput-short p1, p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->h:S

    .line 39
    .line 40
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    iput-short p1, p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->i:S

    .line 45
    .line 46
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    iput-short p1, p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->j:S

    .line 51
    .line 52
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->k:I

    .line 57
    .line 58
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 59
    .line 60
    .line 61
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 62
    .line 63
    .line 64
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iput-short p1, p0, Lcom/tom_roush/fontbox/ttf/HeaderTable;->l:S

    .line 69
    .line 70
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 71
    .line 72
    .line 73
    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 75
    .line 76
    return-void
.end method
