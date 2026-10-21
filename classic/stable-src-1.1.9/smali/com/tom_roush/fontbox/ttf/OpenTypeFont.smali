.class public Lcom/tom_roush/fontbox/ttf/OpenTypeFont;
.super Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public o:Z


# virtual methods
.method public final B(F)V
    .locals 1

    .line 1
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const v0, 0x469ea8a9

    .line 6
    .line 7
    .line 8
    if-ne p1, v0, :cond_0

    .line 9
    .line 10
    const/4 p1, 0x1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p1, 0x0

    .line 13
    :goto_0
    iput-boolean p1, p0, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;->o:Z

    .line 14
    .line 15
    return-void
.end method

.method public final C()Lcom/tom_roush/fontbox/ttf/CFFTable;
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;->o:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-string v0, "CFF "

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lcom/tom_roush/fontbox/ttf/CFFTable;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    const-string p0, "TTF fonts do not have a CFF table"

    .line 15
    .line 16
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return-object p0
.end method

.method public final b()Lcom/tom_roush/fontbox/ttf/GlyphTable;
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;->o:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-super {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->b()Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    const-string p0, "OTF fonts do not have a glyf table"

    .line 11
    .line 12
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return-object p0
.end method

.method public final n(Ljava/lang/String;)Landroid/graphics/Path;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;->C()Lcom/tom_roush/fontbox/ttf/CFFTable;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/CFFTable;->f:Lcom/tom_roush/fontbox/cff/CFFFont;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFFont;->e(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method
