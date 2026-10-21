.class public Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public c:F

.field public j:F

.field public k:F

.field public l:F

.field public m:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

.field public n:F

.field public o:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingMode;

.field public p:F


# virtual methods
.method public final a()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;
    .locals 0

    .line 1
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    return-object p0

    .line 8
    :catch_0
    move-exception p0

    .line 9
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 10
    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
