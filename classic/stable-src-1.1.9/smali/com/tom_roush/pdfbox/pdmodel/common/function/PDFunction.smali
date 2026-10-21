.class public abstract Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

.field public final j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public k:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public l:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public m:I

.field public n:I


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 6
    .line 7
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 10
    .line 11
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 12
    .line 13
    const/4 v0, -0x1

    .line 14
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->m:I

    .line 15
    .line 16
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->n:I

    .line 17
    .line 18
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 23
    .line 24
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 25
    .line 26
    invoke-direct {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 27
    .line 28
    .line 29
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 30
    .line 31
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 32
    .line 33
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 34
    .line 35
    invoke-virtual {p1, p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_0
    if-eqz p1, :cond_1

    .line 40
    .line 41
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 42
    .line 43
    :cond_1
    return-void
.end method

.method public static a(FFF)F
    .locals 1

    .line 1
    cmpg-float v0, p0, p1

    .line 2
    .line 3
    if-gez v0, :cond_0

    .line 4
    .line 5
    return p1

    .line 6
    :cond_0
    cmpl-float p1, p0, p2

    .line 7
    .line 8
    if-lez p1, :cond_1

    .line 9
    .line 10
    return p2

    .line 11
    :cond_1
    return p0
.end method

.method public static e(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->m2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-ne p0, v0, :cond_0

    .line 5
    .line 6
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionTypeIdentity;

    .line 7
    .line 8
    invoke-direct {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 9
    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 17
    .line 18
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 19
    .line 20
    :cond_1
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 21
    .line 22
    if-nez v0, :cond_3

    .line 23
    .line 24
    new-instance v0, Ljava/io/IOException;

    .line 25
    .line 26
    if-nez p0, :cond_2

    .line 27
    .line 28
    const-string p0, "(null)"

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    :goto_0
    const-string v1, "Error: Function must be a Dictionary, but is "

    .line 40
    .line 41
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    throw v0

    .line 49
    :cond_3
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 50
    .line 51
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->Y1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 52
    .line 53
    const/4 v2, -0x1

    .line 54
    invoke-virtual {p0, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eqz v0, :cond_7

    .line 59
    .line 60
    const/4 v2, 0x2

    .line 61
    if-eq v0, v2, :cond_6

    .line 62
    .line 63
    const/4 v2, 0x3

    .line 64
    if-eq v0, v2, :cond_5

    .line 65
    .line 66
    const/4 v2, 0x4

    .line 67
    if-ne v0, v2, :cond_4

    .line 68
    .line 69
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType4;

    .line 70
    .line 71
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType4;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 72
    .line 73
    .line 74
    return-object v0

    .line 75
    :cond_4
    const-string p0, "Error: Unknown function type "

    .line 76
    .line 77
    invoke-static {v0, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_5
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;

    .line 86
    .line 87
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 88
    .line 89
    .line 90
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 91
    .line 92
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 93
    .line 94
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 95
    .line 96
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->r:[Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 97
    .line 98
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->s:[F

    .line 99
    .line 100
    return-object v0

    .line 101
    :cond_6
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType2;

    .line 102
    .line 103
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType2;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 104
    .line 105
    .line 106
    return-object v0

    .line 107
    :cond_7
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;

    .line 108
    .line 109
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 110
    .line 111
    .line 112
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 113
    .line 114
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 115
    .line 116
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 117
    .line 118
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->r:[[I

    .line 119
    .line 120
    return-object v0
.end method

.method public static l(FFFFF)F
    .locals 0

    .line 1
    sub-float/2addr p0, p1

    .line 2
    sub-float/2addr p4, p3

    .line 3
    mul-float/2addr p4, p0

    .line 4
    sub-float/2addr p2, p1

    .line 5
    div-float/2addr p4, p2

    .line 6
    add-float/2addr p4, p3

    .line 7
    return p4
.end method


# virtual methods
.method public final c([F)[F
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-lez v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    array-length v0, p0

    .line 20
    div-int/lit8 v0, v0, 0x2

    .line 21
    .line 22
    new-array v1, v0, [F

    .line 23
    .line 24
    const/4 v2, 0x0

    .line 25
    :goto_0
    if-ge v2, v0, :cond_0

    .line 26
    .line 27
    shl-int/lit8 v3, v2, 0x1

    .line 28
    .line 29
    aget v4, p1, v2

    .line 30
    .line 31
    aget v5, p0, v3

    .line 32
    .line 33
    add-int/lit8 v3, v3, 0x1

    .line 34
    .line 35
    aget v3, p0, v3

    .line 36
    .line 37
    invoke-static {v4, v5, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->a(FFF)F

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    aput v3, v1, v2

    .line 42
    .line 43
    add-int/lit8 v2, v2, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    return-object v1

    .line 47
    :cond_1
    return-object p1
.end method

.method public abstract f([F)[F
.end method

.method public final bridge synthetic g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final h()Lcom/tom_roush/pdfbox/cos/COSDictionary;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 9
    .line 10
    return-object p0
.end method

.method public abstract i()I
.end method

.method public final j()I
    .locals 2

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->n:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-ne v0, v1, :cond_1

    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->n:I

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    div-int/lit8 v0, v0, 0x2

    .line 23
    .line 24
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->n:I

    .line 25
    .line 26
    :cond_1
    :goto_0
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->n:I

    .line 27
    .line 28
    return p0
.end method

.method public k()Lcom/tom_roush/pdfbox/cos/COSArray;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->d4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 16
    .line 17
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 18
    .line 19
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 20
    .line 21
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "FunctionType"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->i()I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method
