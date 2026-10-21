.class public final Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public final j:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

.field public final k:[B


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;[BLcom/tom_roush/pdfbox/pdmodel/PDResources;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 5
    .line 6
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->j:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->a()Ljava/util/List;

    .line 9
    .line 10
    .line 11
    move-result-object p3

    .line 12
    const/4 v0, 0x0

    .line 13
    if-eqz p3, :cond_2

    .line 14
    .line 15
    check-cast p3, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 16
    .line 17
    iget-object p3, p3, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;->j:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_0
    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 27
    .line 28
    invoke-direct {v1, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 29
    .line 30
    .line 31
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .line 32
    .line 33
    array-length p2, p2

    .line 34
    invoke-direct {v2, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 35
    .line 36
    .line 37
    const/4 p2, 0x0

    .line 38
    :goto_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-ge p2, v3, :cond_1

    .line 43
    .line 44
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 45
    .line 46
    .line 47
    sget-object v0, Lcom/tom_roush/pdfbox/filter/FilterFactory;->b:Lcom/tom_roush/pdfbox/filter/FilterFactory;

    .line 48
    .line 49
    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    check-cast v3, Ljava/lang/String;

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    invoke-static {v3}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 59
    .line 60
    .line 61
    move-result-object v3

    .line 62
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/filter/FilterFactory;->a(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/filter/Filter;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/tom_roush/pdfbox/filter/Filter;->a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 71
    .line 72
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 73
    .line 74
    .line 75
    move-result-object v3

    .line 76
    invoke-direct {v1, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 77
    .line 78
    .line 79
    add-int/lit8 p2, p2, 0x1

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_1
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->k:[B

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_2
    :goto_1
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->k:[B

    .line 90
    .line 91
    :goto_2
    if-eqz v0, :cond_3

    .line 92
    .line 93
    iget-object p0, v0, Lcom/tom_roush/pdfbox/filter/DecodeResult;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 94
    .line 95
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 96
    .line 97
    .line 98
    :cond_3
    return-void
.end method

.method public static c(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 1

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->j4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->h1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->z0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->e1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->a2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 24
    .line 25
    invoke-virtual {v0, p0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->f1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 32
    .line 33
    :cond_2
    return-object p0
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 4

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->A1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->D1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->G(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    instance-of v2, v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 16
    .line 17
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 18
    .line 19
    iget-object v3, v0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 20
    .line 21
    invoke-direct {v2, v3, v0, p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;-><init>(Ljava/lang/Comparable;Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 22
    .line 23
    .line 24
    return-object v2

    .line 25
    :cond_0
    instance-of p0, v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 26
    .line 27
    if-eqz p0, :cond_2

    .line 28
    .line 29
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 30
    .line 31
    new-instance p0, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    const/4 v1, 0x0

    .line 37
    :goto_0
    iget-object v2, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-ge v1, v2, :cond_1

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 50
    .line 51
    iget-object v2, v2, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    add-int/lit8 v1, v1, 0x1

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_1
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 60
    .line 61
    invoke-direct {v1, p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;-><init>(Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 62
    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_2
    const/4 p0, 0x0

    .line 66
    return-object p0
.end method

.method public final b()I
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->c2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->e2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    const/4 v2, -0x1

    .line 6
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 7
    .line 8
    invoke-virtual {p0, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0
.end method

.method public final d()I
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->i5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->k5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    const/4 v2, -0x1

    .line 6
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 7
    .line 8
    invoke-virtual {p0, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0
.end method

.method public final g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    return-object p0
.end method

.method public final isEmpty()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->k:[B

    .line 2
    .line 3
    array-length p0, p0

    .line 4
    if-nez p0, :cond_0

    .line 5
    .line 6
    const/4 p0, 0x1

    .line 7
    return p0

    .line 8
    :cond_0
    const/4 p0, 0x0

    .line 9
    return p0
.end method

.method public final m()Landroid/graphics/Bitmap;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    invoke-static {p0, v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->e(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;ILcom/tom_roush/pdfbox/cos/COSArray;)Landroid/graphics/Bitmap;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final n()Z
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->p2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->r2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 7
    .line 8
    invoke-virtual {p0, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0
.end method

.method public final p()I
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->n()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->b0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->T:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 12
    .line 13
    const/4 v2, -0x1

    .line 14
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 15
    .line 16
    invoke-virtual {p0, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    return p0
.end method

.method public final r(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Ljava/io/InputStream;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->x()Ljava/io/InputStream;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final u()Lcom/tom_roush/pdfbox/cos/COSArray;
    .locals 2

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->Q0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->V0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->G(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 12
    .line 13
    return-object p0
.end method

.method public final v()Z
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->h2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->w2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 7
    .line 8
    invoke-virtual {p0, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0
.end method

.method public final w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;
    .locals 7

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->P0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    invoke-virtual {v2, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->G(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const/4 v1, 0x0

    .line 12
    if-eqz v0, :cond_4

    .line 13
    .line 14
    instance-of v2, v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 15
    .line 16
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->j:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-static {v0, p0, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0

    .line 30
    :cond_0
    instance-of v2, v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 31
    .line 32
    if-eqz v2, :cond_3

    .line 33
    .line 34
    move-object v2, v0

    .line 35
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 36
    .line 37
    iget-object v4, v2, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    const/4 v6, 0x1

    .line 44
    if-le v5, v6, :cond_3

    .line 45
    .line 46
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->h2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 51
    .line 52
    invoke-virtual {v5, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    if-nez v5, :cond_2

    .line 57
    .line 58
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->t2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 59
    .line 60
    invoke-virtual {v5, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v5

    .line 64
    if-eqz v5, :cond_1

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_1
    const-string p0, "Illegal type of inline image color space: "

    .line 68
    .line 69
    invoke-static {v0, p0}, Llq;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    return-object v1

    .line 73
    :cond_2
    :goto_0
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 74
    .line 75
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 76
    .line 77
    .line 78
    iget-object v1, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 79
    .line 80
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 81
    .line 82
    .line 83
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->t2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 84
    .line 85
    invoke-virtual {v0, v3, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->F(ILcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    invoke-static {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-virtual {v0, v6, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->F(ILcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 97
    .line 98
    .line 99
    invoke-static {v0, p0, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    return-object p0

    .line 104
    :cond_3
    const-string p0, "Illegal type of object for inline image color space: "

    .line 105
    .line 106
    invoke-static {v0, p0}, Llq;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    return-object v1

    .line 110
    :cond_4
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->n()Z

    .line 111
    .line 112
    .line 113
    move-result p0

    .line 114
    if-eqz p0, :cond_5

    .line 115
    .line 116
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 117
    .line 118
    return-object p0

    .line 119
    :cond_5
    const-string p0, "could not determine inline image color space"

    .line 120
    .line 121
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    return-object v1
.end method

.method public final x()Ljava/io/InputStream;
    .locals 1

    .line 1
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->k:[B

    .line 4
    .line 5
    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final y()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDInlineImage;->a()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_4

    .line 6
    .line 7
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 8
    .line 9
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;->j:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    goto :goto_1

    .line 18
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->T0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 19
    .line 20
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-nez v0, :cond_3

    .line 27
    .line 28
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->U0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 29
    .line 30
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->o0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 40
    .line 41
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-nez v0, :cond_2

    .line 48
    .line 49
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->p0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 50
    .line 51
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result p0

    .line 57
    if-eqz p0, :cond_4

    .line 58
    .line 59
    :cond_2
    const-string p0, "tiff"

    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_3
    :goto_0
    const-string p0, "jpg"

    .line 63
    .line 64
    return-object p0

    .line 65
    :cond_4
    :goto_1
    const-string p0, "png"

    .line 66
    .line 67
    return-object p0
.end method
