.class public Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public c:Z

.field public j:Ljava/util/ArrayList;

.field public k:Ljava/util/IdentityHashMap;

.field public l:Lcom/tom_roush/pdfbox/util/Matrix;

.field public m:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

.field public n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

.field public o:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

.field public p:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

.field public q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

.field public r:F

.field public s:Landroid/graphics/Paint$Cap;

.field public t:Landroid/graphics/Paint$Join;

.field public u:F

.field public v:Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

.field public w:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDSoftMask;

.field public x:D

.field public y:Lcom/tom_roush/pdfbox/cos/COSBase;


# virtual methods
.method public final a()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;
    .locals 2

    .line 1
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 6
    .line 7
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 8
    .line 9
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 14
    .line 15
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 16
    .line 17
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/util/Matrix;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 22
    .line 23
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->m:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 24
    .line 25
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->m:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 26
    .line 27
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 28
    .line 29
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->n:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 30
    .line 31
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->v:Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 32
    .line 33
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->v:Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 34
    .line 35
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 36
    .line 37
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->j:Ljava/util/ArrayList;

    .line 38
    .line 39
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->k:Ljava/util/IdentityHashMap;

    .line 40
    .line 41
    iput-object p0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->k:Ljava/util/IdentityHashMap;

    .line 42
    .line 43
    const/4 p0, 0x0

    .line 44
    iput-boolean p0, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->c:Z
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    .line 46
    return-object v0

    .line 47
    :catch_0
    move-exception p0

    .line 48
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 49
    .line 50
    .line 51
    const/4 p0, 0x0

    .line 52
    return-object p0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
