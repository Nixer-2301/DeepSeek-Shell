.class public Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;
.super Lcom/tom_roush/pdfbox/pdfparser/BaseParser;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;
    }
.end annotation


# instance fields
.field public final e:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

.field public final f:[I

.field public g:Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/cos/COSDocument;Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;)V
    .locals 2

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/InputStreamSource;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 4
    .line 5
    invoke-virtual {p1, v1}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/InputStreamSource;-><init>(Ljava/io/InputStream;)V

    .line 10
    .line 11
    .line 12
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;-><init>(Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;)V

    .line 13
    .line 14
    .line 15
    const/4 v0, 0x3

    .line 16
    new-array v0, v0, [I

    .line 17
    .line 18
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->f:[I

    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->g:Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;

    .line 22
    .line 23
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 24
    .line 25
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->e:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;

    .line 26
    .line 27
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->w(Lcom/tom_roush/pdfbox/cos/COSStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :catch_0
    move-exception p1

    .line 32
    iget-object p2, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 33
    .line 34
    if-eqz p2, :cond_0

    .line 35
    .line 36
    invoke-interface {p2}, Ljava/io/Closeable;->close()V

    .line 37
    .line 38
    .line 39
    :cond_0
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 40
    .line 41
    throw p1
.end method

.method public static x([BII)J
    .locals 7

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    :goto_0
    if-ge v2, p2, :cond_0

    .line 5
    .line 6
    add-int v3, v2, p1

    .line 7
    .line 8
    aget-byte v3, p0, v3

    .line 9
    .line 10
    int-to-long v3, v3

    .line 11
    const-wide/16 v5, 0xff

    .line 12
    .line 13
    and-long/2addr v3, v5

    .line 14
    sub-int v5, p2, v2

    .line 15
    .line 16
    add-int/lit8 v5, v5, -0x1

    .line 17
    .line 18
    mul-int/lit8 v5, v5, 0x8

    .line 19
    .line 20
    shl-long/2addr v3, v5

    .line 21
    add-long/2addr v0, v3

    .line 22
    add-int/lit8 v2, v2, 0x1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    return-wide v0
.end method


# virtual methods
.method public final w(Lcom/tom_roush/pdfbox/cos/COSStream;)V
    .locals 7

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->i5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_5

    .line 8
    .line 9
    iget-object v1, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const/4 v2, 0x3

    .line 16
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->f:[I

    .line 17
    .line 18
    if-ne v1, v2, :cond_4

    .line 19
    .line 20
    const/4 v1, 0x0

    .line 21
    move v4, v1

    .line 22
    :goto_0
    if-ge v4, v2, :cond_0

    .line 23
    .line 24
    invoke-virtual {v0, v4, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->A(II)I

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    aput v5, v3, v4

    .line 29
    .line 30
    add-int/lit8 v4, v4, 0x1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    aget v0, v3, v1

    .line 34
    .line 35
    if-ltz v0, :cond_3

    .line 36
    .line 37
    const/4 v0, 0x1

    .line 38
    aget v2, v3, v0

    .line 39
    .line 40
    if-ltz v2, :cond_3

    .line 41
    .line 42
    const/4 v2, 0x2

    .line 43
    aget v4, v3, v2

    .line 44
    .line 45
    if-ltz v4, :cond_3

    .line 46
    .line 47
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->s2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 48
    .line 49
    invoke-virtual {p1, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    if-nez v4, :cond_1

    .line 54
    .line 55
    new-instance v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 56
    .line 57
    invoke-direct {v4}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 58
    .line 59
    .line 60
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSInteger;->l:Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 61
    .line 62
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 63
    .line 64
    .line 65
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->z4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 66
    .line 67
    const/4 v6, 0x0

    .line 68
    invoke-virtual {p1, v5, v6, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    int-to-long v5, p1

    .line 73
    invoke-static {v5, v6}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-virtual {v4, p1}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 78
    .line 79
    .line 80
    :cond_1
    iget-object p1, v4, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 81
    .line 82
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    if-eqz v1, :cond_2

    .line 87
    .line 88
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 89
    .line 90
    .line 91
    move-result p1

    .line 92
    rem-int/2addr p1, v2

    .line 93
    if-eq p1, v0, :cond_2

    .line 94
    .line 95
    new-instance p1, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;

    .line 96
    .line 97
    invoke-direct {p1, v4}, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 98
    .line 99
    .line 100
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser;->g:Lcom/tom_roush/pdfbox/pdfparser/PDFXrefStreamParser$ObjectNumbers;

    .line 101
    .line 102
    return-void

    .line 103
    :cond_2
    const-string p0, "Wrong number of values for /Index array in XRef: "

    .line 104
    .line 105
    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-static {p1, p0}, Lw9;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_3
    const-string p0, "Incorrect /W array in XRef: "

    .line 114
    .line 115
    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    invoke-static {p1, p0}, Lw9;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    return-void

    .line 123
    :cond_4
    const-string p0, "Wrong number of values for /W array in XRef: "

    .line 124
    .line 125
    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    invoke-static {p1, p0}, Lw9;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    return-void

    .line 133
    :cond_5
    const-string p0, "/W array is missing in Xref stream"

    .line 134
    .line 135
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    return-void
.end method
