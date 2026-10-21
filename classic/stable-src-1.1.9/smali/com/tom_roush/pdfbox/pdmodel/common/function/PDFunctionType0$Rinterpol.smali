.class Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Rinterpol"
.end annotation


# instance fields
.field public final a:[F

.field public final b:[I

.field public final c:[I

.field public final d:I

.field public final e:I

.field public final synthetic f:Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;[F[I[I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->f:Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;

    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->j()I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->e:I

    .line 11
    .line 12
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->a:[F

    .line 13
    .line 14
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->b:[I

    .line 15
    .line 16
    iput-object p4, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->c:[I

    .line 17
    .line 18
    array-length p1, p2

    .line 19
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->d:I

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public final a([I)I
    .locals 5

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->f:Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    array-length v0, p1

    .line 12
    add-int/lit8 v1, v0, -0x2

    .line 13
    .line 14
    const/4 v2, 0x1

    .line 15
    move v3, v2

    .line 16
    :goto_0
    if-ltz v1, :cond_0

    .line 17
    .line 18
    int-to-float v3, v3

    .line 19
    aget v4, p0, v1

    .line 20
    .line 21
    mul-float/2addr v3, v4

    .line 22
    float-to-int v3, v3

    .line 23
    add-int/lit8 v1, v1, -0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    sub-int/2addr v0, v2

    .line 27
    const/4 v1, 0x0

    .line 28
    :goto_1
    if-ltz v0, :cond_2

    .line 29
    .line 30
    aget v2, p1, v0

    .line 31
    .line 32
    mul-int/2addr v2, v3

    .line 33
    add-int/2addr v1, v2

    .line 34
    add-int/lit8 v2, v0, -0x1

    .line 35
    .line 36
    if-ltz v2, :cond_1

    .line 37
    .line 38
    int-to-float v3, v3

    .line 39
    aget v2, p0, v2

    .line 40
    .line 41
    div-float/2addr v3, v2

    .line 42
    float-to-int v2, v3

    .line 43
    move v3, v2

    .line 44
    :cond_1
    add-int/lit8 v0, v0, -0x1

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_2
    return v1
.end method

.method public final b()[[I
    .locals 12

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->f:Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->r:[[I

    .line 4
    .line 5
    if-nez v0, :cond_5

    .line 6
    .line 7
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->m:I

    .line 8
    .line 9
    const/4 v1, 0x2

    .line 10
    const/4 v2, -0x1

    .line 11
    if-ne v0, v2, :cond_1

    .line 12
    .line 13
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->l1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 22
    .line 23
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 28
    .line 29
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 30
    .line 31
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 32
    .line 33
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    div-int/2addr v0, v1

    .line 40
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->m:I

    .line 41
    .line 42
    :cond_1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->m:I

    .line 43
    .line 44
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->j()I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    const/4 v5, 0x0

    .line 53
    const/4 v6, 0x1

    .line 54
    move v7, v5

    .line 55
    move v8, v6

    .line 56
    :goto_0
    if-ge v7, v0, :cond_2

    .line 57
    .line 58
    invoke-virtual {v4, v7, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->A(II)I

    .line 59
    .line 60
    .line 61
    move-result v9

    .line 62
    mul-int/2addr v8, v9

    .line 63
    add-int/lit8 v7, v7, 0x1

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_2
    new-array v0, v1, [I

    .line 67
    .line 68
    aput v3, v0, v6

    .line 69
    .line 70
    aput v8, v0, v5

    .line 71
    .line 72
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 73
    .line 74
    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    check-cast v0, [[I

    .line 79
    .line 80
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->r:[[I

    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->W:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 87
    .line 88
    const/4 v4, 0x0

    .line 89
    invoke-virtual {v0, v1, v4, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    :try_start_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 94
    .line 95
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->a()Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    new-instance v2, Lbe0;

    .line 100
    .line 101
    invoke-direct {v2, v1}, Lbe0;-><init>(Ljava/io/InputStream;)V

    .line 102
    .line 103
    .line 104
    move v4, v5

    .line 105
    move v6, v4

    .line 106
    :goto_1
    if-ge v4, v8, :cond_4

    .line 107
    .line 108
    move v7, v5

    .line 109
    :goto_2
    if-ge v7, v3, :cond_3

    .line 110
    .line 111
    iget-object v9, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->r:[[I

    .line 112
    .line 113
    aget-object v9, v9, v6

    .line 114
    .line 115
    invoke-virtual {v2, v0}, Lf40;->c(I)J

    .line 116
    .line 117
    .line 118
    move-result-wide v10

    .line 119
    long-to-int v10, v10

    .line 120
    aput v10, v9, v7

    .line 121
    .line 122
    add-int/lit8 v7, v7, 0x1

    .line 123
    .line 124
    goto :goto_2

    .line 125
    :catch_0
    move-exception v0

    .line 126
    goto :goto_3

    .line 127
    :cond_3
    add-int/lit8 v6, v6, 0x1

    .line 128
    .line 129
    add-int/lit8 v4, v4, 0x1

    .line 130
    .line 131
    goto :goto_1

    .line 132
    :cond_4
    invoke-virtual {v2}, Lbe0;->close()V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 136
    .line 137
    .line 138
    goto :goto_4

    .line 139
    :goto_3
    const-string v1, "PdfBox-Android"

    .line 140
    .line 141
    const-string v2, "IOException while reading the sample values of this function."

    .line 142
    .line 143
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    .line 145
    .line 146
    :cond_5
    :goto_4
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->r:[[I

    .line 147
    .line 148
    return-object p0
.end method

.method public final c(I[I)[F
    .locals 11

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->e:I

    .line 2
    .line 3
    new-array v1, v0, [F

    .line 4
    .line 5
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->a:[F

    .line 6
    .line 7
    array-length v3, v2

    .line 8
    add-int/lit8 v3, v3, -0x1

    .line 9
    .line 10
    const/4 v4, 0x0

    .line 11
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->c:[I

    .line 12
    .line 13
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->b:[I

    .line 14
    .line 15
    if-ne p1, v3, :cond_1

    .line 16
    .line 17
    aget v3, v6, p1

    .line 18
    .line 19
    aget v7, v5, p1

    .line 20
    .line 21
    if-ne v3, v7, :cond_0

    .line 22
    .line 23
    aput v3, p2, p1

    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->b()[[I

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->a([I)I

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    aget-object p0, p1, p0

    .line 34
    .line 35
    :goto_0
    if-ge v4, v0, :cond_3

    .line 36
    .line 37
    aget p1, p0, v4

    .line 38
    .line 39
    int-to-float p1, p1

    .line 40
    aput p1, v1, v4

    .line 41
    .line 42
    add-int/lit8 v4, v4, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_0
    aput v3, p2, p1

    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->b()[[I

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->a([I)I

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    aget-object v3, v3, v7

    .line 56
    .line 57
    aget v7, v5, p1

    .line 58
    .line 59
    aput v7, p2, p1

    .line 60
    .line 61
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->b()[[I

    .line 62
    .line 63
    .line 64
    move-result-object v7

    .line 65
    invoke-virtual {p0, p2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->a([I)I

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    aget-object p0, v7, p0

    .line 70
    .line 71
    :goto_1
    if-ge v4, v0, :cond_3

    .line 72
    .line 73
    aget p2, v2, p1

    .line 74
    .line 75
    aget v7, v6, p1

    .line 76
    .line 77
    int-to-float v7, v7

    .line 78
    aget v8, v5, p1

    .line 79
    .line 80
    int-to-float v8, v8

    .line 81
    aget v9, v3, v4

    .line 82
    .line 83
    int-to-float v9, v9

    .line 84
    aget v10, p0, v4

    .line 85
    .line 86
    int-to-float v10, v10

    .line 87
    invoke-static {p2, v7, v8, v9, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l(FFFFF)F

    .line 88
    .line 89
    .line 90
    move-result p2

    .line 91
    aput p2, v1, v4

    .line 92
    .line 93
    add-int/lit8 v4, v4, 0x1

    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_1
    aget v3, v6, p1

    .line 97
    .line 98
    aget v7, v5, p1

    .line 99
    .line 100
    if-ne v3, v7, :cond_2

    .line 101
    .line 102
    aput v3, p2, p1

    .line 103
    .line 104
    add-int/lit8 p1, p1, 0x1

    .line 105
    .line 106
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->c(I[I)[F

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    return-object p0

    .line 111
    :cond_2
    aput v3, p2, p1

    .line 112
    .line 113
    add-int/lit8 v3, p1, 0x1

    .line 114
    .line 115
    invoke-virtual {p0, v3, p2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->c(I[I)[F

    .line 116
    .line 117
    .line 118
    move-result-object v7

    .line 119
    aget v8, v5, p1

    .line 120
    .line 121
    aput v8, p2, p1

    .line 122
    .line 123
    invoke-virtual {p0, v3, p2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->c(I[I)[F

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    :goto_2
    if-ge v4, v0, :cond_3

    .line 128
    .line 129
    aget p2, v2, p1

    .line 130
    .line 131
    aget v3, v6, p1

    .line 132
    .line 133
    int-to-float v3, v3

    .line 134
    aget v8, v5, p1

    .line 135
    .line 136
    int-to-float v8, v8

    .line 137
    aget v9, v7, v4

    .line 138
    .line 139
    aget v10, p0, v4

    .line 140
    .line 141
    invoke-static {p2, v3, v8, v9, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l(FFFFF)F

    .line 142
    .line 143
    .line 144
    move-result p2

    .line 145
    aput p2, v1, v4

    .line 146
    .line 147
    add-int/lit8 v4, v4, 0x1

    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_3
    return-object v1
.end method
