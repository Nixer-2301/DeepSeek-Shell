.class public Lcom/tom_roush/pdfbox/pdmodel/PDDocument;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/cos/COSDocument;

.field public j:Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

.field public final k:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

.field public l:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

.field public final m:Ljava/util/HashSet;

.field public final n:Ljava/util/HashSet;

.field public final o:Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    new-array v1, v1, [F

    .line 5
    .line 6
    fill-array-data v1, :array_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->i([F)[F

    .line 10
    .line 11
    .line 12
    :try_start_0
    const-string v0, "0"

    .line 13
    .line 14
    invoke-static {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->z(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 15
    .line 16
    .line 17
    const-string v0, "1"

    .line 18
    .line 19
    invoke-static {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->z(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSNumber;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    .line 21
    .line 22
    :catch_0
    return-void

    .line 23
    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDocument;Lcom/tom_roush/pdfbox/io/RandomAccessRead;Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashSet;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->m:Ljava/util/HashSet;

    .line 10
    .line 11
    new-instance v0, Ljava/util/HashSet;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->n:Ljava/util/HashSet;

    .line 17
    .line 18
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 19
    .line 20
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->o:Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 24
    .line 25
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 26
    .line 27
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->k:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

    .line 28
    .line 29
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->l:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 30
    .line 31
    return-void
.end method

.method public static d([B)Lcom/tom_roush/pdfbox/pdmodel/PDDocument;
    .locals 5

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/io/MemoryUsageSetting;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/io/MemoryUsageSetting;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 7
    .line 8
    invoke-direct {v1, v0}, Lcom/tom_roush/pdfbox/io/ScratchFile;-><init>(Lcom/tom_roush/pdfbox/io/MemoryUsageSetting;)V

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;-><init>([B)V

    .line 14
    .line 15
    .line 16
    new-instance p0, Lcom/tom_roush/pdfbox/pdfparser/PDFParser;

    .line 17
    .line 18
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 22
    .line 23
    .line 24
    iget-wide v2, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 25
    .line 26
    iput-wide v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->j:J

    .line 27
    .line 28
    const-string v0, "com.tom_roush.pdfbox.pdfparser.nonSequentialPDFParser.eofLookupRange"

    .line 29
    .line 30
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    if-eqz v0, :cond_0

    .line 35
    .line 36
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    const/16 v3, 0xf

    .line 41
    .line 42
    if-le v2, v3, :cond_0

    .line 43
    .line 44
    iput v2, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->t:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :catch_0
    new-instance v2, Ljava/lang/StringBuilder;

    .line 48
    .line 49
    const-string v3, "System property com.tom_roush.pdfbox.pdfparser.nonSequentialPDFParser.eofLookupRange does not contain an integer value, but: \'"

    .line 50
    .line 51
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    const-string v0, "\'"

    .line 58
    .line 59
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    const-string v2, "PdfBox-Android"

    .line 67
    .line 68
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    :cond_0
    :goto_0
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 72
    .line 73
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDocument;-><init>(Lcom/tom_roush/pdfbox/io/ScratchFile;)V

    .line 74
    .line 75
    .line 76
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 77
    .line 78
    const/4 v0, 0x0

    .line 79
    :try_start_1
    const-string v1, "%PDF-"

    .line 80
    .line 81
    const-string v2, "1.4"

    .line 82
    .line 83
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->J(Ljava/lang/String;Ljava/lang/String;)Z

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    if-nez v1, :cond_2

    .line 88
    .line 89
    const-string v1, "%FDF-"

    .line 90
    .line 91
    const-string v2, "1.0"

    .line 92
    .line 93
    invoke-virtual {p0, v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->J(Ljava/lang/String;Ljava/lang/String;)Z

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    if-eqz v1, :cond_1

    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_1
    new-instance v1, Ljava/io/IOException;

    .line 101
    .line 102
    const-string v2, "Error: Header doesn\'t contain versioninfo"

    .line 103
    .line 104
    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    throw v1

    .line 108
    :catchall_0
    move-exception v1

    .line 109
    goto :goto_2

    .line 110
    :cond_2
    :goto_1
    iget-boolean v1, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->l:Z

    .line 111
    .line 112
    if-nez v1, :cond_3

    .line 113
    .line 114
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdfparser/PDFParser;->V()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 115
    .line 116
    .line 117
    :cond_3
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 118
    .line 119
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 120
    .line 121
    if-eqz v2, :cond_6

    .line 122
    .line 123
    if-eqz v2, :cond_5

    .line 124
    .line 125
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->g:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 126
    .line 127
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/COSParser;->f:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 128
    .line 129
    invoke-direct {v1, v2, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;-><init>(Lcom/tom_roush/pdfbox/cos/COSDocument;Lcom/tom_roush/pdfbox/io/RandomAccessRead;Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;)V

    .line 130
    .line 131
    .line 132
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 133
    .line 134
    if-eqz p0, :cond_4

    .line 135
    .line 136
    return-object v1

    .line 137
    :cond_4
    const-string p0, "You must parse the document first before calling getEncryption()"

    .line 138
    .line 139
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    return-object v0

    .line 143
    :cond_5
    const-string p0, "You must parse the document first before calling getAccessPermission()"

    .line 144
    .line 145
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    return-object v0

    .line 149
    :cond_6
    const-string p0, "You must parse the document first before calling getDocument()"

    .line 150
    .line 151
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    return-object v0

    .line 155
    :goto_2
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 156
    .line 157
    if-eqz v2, :cond_7

    .line 158
    .line 159
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 160
    .line 161
    .line 162
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 163
    .line 164
    :cond_7
    throw v1
.end method


# virtual methods
.method public final b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 8
    .line 9
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->m4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    instance-of v1, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 16
    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 20
    .line 21
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 22
    .line 23
    invoke-direct {v1, v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V

    .line 24
    .line 25
    .line 26
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 30
    .line 31
    invoke-direct {v0, p0}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V

    .line 32
    .line 33
    .line 34
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 35
    .line 36
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 37
    .line 38
    return-object p0
.end method

.method public final c()F
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 2
    .line 3
    iget v0, v0, Lcom/tom_roush/pdfbox/cos/COSDocument;->c:F

    .line 4
    .line 5
    const v1, 0x3fb33333    # 1.4f

    .line 6
    .line 7
    .line 8
    cmpl-float v1, v0, v1

    .line 9
    .line 10
    if-ltz v1, :cond_1

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 17
    .line 18
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->f5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 19
    .line 20
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    if-eqz p0, :cond_0

    .line 25
    .line 26
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 27
    .line 28
    .line 29
    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    goto :goto_0

    .line 31
    :catch_0
    move-exception p0

    .line 32
    const-string v1, "PdfBox-Android"

    .line 33
    .line 34
    const-string v2, "Can\'t extract the version number of the document catalog."

    .line 35
    .line 36
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 37
    .line 38
    .line 39
    :cond_0
    const/high16 p0, -0x40800000    # -1.0f

    .line 40
    .line 41
    :goto_0
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    return p0

    .line 46
    :cond_1
    return v0
.end method

.method public final close()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 2
    .line 3
    iget-boolean v1, v0, Lcom/tom_roush/pdfbox/cos/COSDocument;->o:Z

    .line 4
    .line 5
    if-nez v1, :cond_3

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    const-string v2, "COSDocument"

    .line 9
    .line 10
    invoke-static {v0, v2, v1}, Lcom/tom_roush/pdfbox/io/IOUtils;->a(Ljava/io/Closeable;Ljava/lang/String;Ljava/io/IOException;)Ljava/io/IOException;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->k:Lcom/tom_roush/pdfbox/io/RandomAccessRead;

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    const-string v2, "RandomAccessRead pdfSource"

    .line 19
    .line 20
    invoke-static {v1, v2, v0}, Lcom/tom_roush/pdfbox/io/IOUtils;->a(Ljava/io/Closeable;Ljava/lang/String;Ljava/io/IOException;)Ljava/io/IOException;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->n:Ljava/util/HashSet;

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_1

    .line 35
    .line 36
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    check-cast v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 41
    .line 42
    const-string v2, "TrueTypeFont"

    .line 43
    .line 44
    invoke-static {v1, v2, v0}, Lcom/tom_roush/pdfbox/io/IOUtils;->a(Ljava/io/Closeable;Ljava/lang/String;Ljava/io/IOException;)Ljava/io/IOException;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    if-nez v0, :cond_2

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_2
    throw v0

    .line 53
    :cond_3
    :goto_1
    return-void
.end method
