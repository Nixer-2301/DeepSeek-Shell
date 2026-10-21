.class Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Line;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public constructor <init>(Landroid/graphics/Point;Landroid/graphics/Point;[F[F)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, [F->clone()Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p4}, [F->clone()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    iget p0, p1, Landroid/graphics/Point;->x:I

    .line 11
    .line 12
    iget p1, p1, Landroid/graphics/Point;->y:I

    .line 13
    .line 14
    iget p3, p2, Landroid/graphics/Point;->x:I

    .line 15
    .line 16
    iget p2, p2, Landroid/graphics/Point;->y:I

    .line 17
    .line 18
    new-instance p4, Ljava/util/HashSet;

    .line 19
    .line 20
    const/4 v0, 0x3

    .line 21
    invoke-direct {p4, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 22
    .line 23
    .line 24
    sub-int v0, p3, p0

    .line 25
    .line 26
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    sub-int v1, p2, p1

    .line 31
    .line 32
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    const/4 v2, -0x1

    .line 37
    const/4 v3, 0x1

    .line 38
    if-ge p0, p3, :cond_0

    .line 39
    .line 40
    move v4, v3

    .line 41
    goto :goto_0

    .line 42
    :cond_0
    move v4, v2

    .line 43
    :goto_0
    if-ge p1, p2, :cond_1

    .line 44
    .line 45
    move v2, v3

    .line 46
    :cond_1
    sub-int v3, v0, v1

    .line 47
    .line 48
    :cond_2
    :goto_1
    new-instance v5, Landroid/graphics/Point;

    .line 49
    .line 50
    invoke-direct {v5, p0, p1}, Landroid/graphics/Point;-><init>(II)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    if-ne p0, p3, :cond_3

    .line 57
    .line 58
    if-ne p1, p2, :cond_3

    .line 59
    .line 60
    return-void

    .line 61
    :cond_3
    mul-int/lit8 v5, v3, 0x2

    .line 62
    .line 63
    neg-int v6, v1

    .line 64
    if-le v5, v6, :cond_4

    .line 65
    .line 66
    sub-int/2addr v3, v1

    .line 67
    add-int/2addr p0, v4

    .line 68
    :cond_4
    if-ge v5, v0, :cond_2

    .line 69
    .line 70
    add-int/2addr v3, v0

    .line 71
    add-int/2addr p1, v2

    .line 72
    goto :goto_1
.end method
