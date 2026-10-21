.class public final Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;
.implements Lcom/tom_roush/pdfbox/contentstream/PDContentStream;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

.field public final j:Lcom/tom_roush/pdfbox/cos/COSStream;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;Lcom/tom_roush/pdfbox/cos/COSStream;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->j:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final c()Ljava/io/InputStream;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->j:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 2
    .line 3
    sget-object v0, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->i4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->j:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    iget-object v2, v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 6
    .line 7
    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    const-string p0, "Using resources dictionary found in charproc entry"

    .line 14
    .line 15
    const-string v2, "PdfBox-Android"

    .line 16
    .line 17
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    const-string p0, "This should have been in the font or in the page dictionary"

    .line 21
    .line 22
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 26
    .line 27
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 32
    .line 33
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 38
    .line 39
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->v:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 40
    .line 41
    if-nez v1, :cond_1

    .line 42
    .line 43
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 44
    .line 45
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 50
    .line 51
    if-eqz v1, :cond_1

    .line 52
    .line 53
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 54
    .line 55
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 56
    .line 57
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->z:Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;

    .line 58
    .line 59
    invoke-direct {v1, v0, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;)V

    .line 60
    .line 61
    .line 62
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->v:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 63
    .line 64
    :cond_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->v:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 65
    .line 66
    return-object p0
.end method

.method public final f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->L1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 16
    .line 17
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 18
    .line 19
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 20
    .line 21
    .line 22
    return-object v0

    .line 23
    :cond_0
    const/4 p0, 0x0

    .line 24
    return-object p0
.end method

.method public final g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->j:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 2
    .line 3
    return-object p0
.end method

.method public final h()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;

    .line 7
    .line 8
    invoke-direct {v1, p0}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;-><init>(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    :goto_0
    if-eqz p0, :cond_3

    .line 16
    .line 17
    instance-of v2, p0, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 18
    .line 19
    if-eqz v2, :cond_2

    .line 20
    .line 21
    check-cast p0, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 22
    .line 23
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a:Ljava/lang/String;

    .line 24
    .line 25
    const-string v1, "d1"

    .line 26
    .line 27
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-eqz p0, :cond_3

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    const/4 v1, 0x6

    .line 38
    if-ne p0, v1, :cond_3

    .line 39
    .line 40
    const/4 p0, 0x0

    .line 41
    :goto_1
    if-ge p0, v1, :cond_1

    .line 42
    .line 43
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    instance-of v2, v2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 48
    .line 49
    if-nez v2, :cond_0

    .line 50
    .line 51
    goto :goto_2

    .line 52
    :cond_0
    add-int/lit8 p0, p0, 0x1

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_1
    const/4 p0, 0x2

    .line 56
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 61
    .line 62
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 63
    .line 64
    .line 65
    move-result p0

    .line 66
    const/4 v1, 0x3

    .line 67
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 72
    .line 73
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 78
    .line 79
    const/4 v3, 0x4

    .line 80
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 85
    .line 86
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    sub-float/2addr v3, p0

    .line 91
    const/4 v4, 0x5

    .line 92
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 97
    .line 98
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    sub-float/2addr v0, v1

    .line 103
    invoke-direct {v2, p0, v1, v3, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 104
    .line 105
    .line 106
    return-object v2

    .line 107
    :cond_2
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 108
    .line 109
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    goto :goto_0

    .line 117
    :cond_3
    :goto_2
    const/4 p0, 0x0

    .line 118
    return-object p0
.end method
