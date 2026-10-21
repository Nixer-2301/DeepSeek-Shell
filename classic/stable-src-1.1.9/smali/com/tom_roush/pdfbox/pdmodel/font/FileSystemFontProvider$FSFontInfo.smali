.class Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;
.super Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FSFontInfo"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

.field public final c:Lcom/tom_roush/pdfbox/pdmodel/font/CIDSystemInfo;

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:Lcom/tom_roush/pdfbox/pdmodel/font/PDPanoseClassification;

.field public final j:Ljava/io/File;

.field public final k:Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;


# direct methods
.method public constructor <init>(Ljava/io/File;Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/CIDSystemInfo;IIIII[BLcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->j:Ljava/io/File;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->b:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->a:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->c:Lcom/tom_roush/pdfbox/pdmodel/font/CIDSystemInfo;

    .line 11
    .line 12
    iput p5, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->d:I

    .line 13
    .line 14
    iput p6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->e:I

    .line 15
    .line 16
    iput p7, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->f:I

    .line 17
    .line 18
    iput p8, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->g:I

    .line 19
    .line 20
    iput p9, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->h:I

    .line 21
    .line 22
    if-eqz p10, :cond_0

    .line 23
    .line 24
    array-length p1, p10

    .line 25
    const/16 p2, 0xa

    .line 26
    .line 27
    if-lt p1, p2, :cond_0

    .line 28
    .line 29
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDPanoseClassification;

    .line 30
    .line 31
    invoke-direct {p1, p10}, Lcom/tom_roush/pdfbox/pdmodel/font/PDPanoseClassification;-><init>([B)V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 p1, 0x0

    .line 36
    :goto_0
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->i:Lcom/tom_roush/pdfbox/pdmodel/font/PDPanoseClassification;

    .line 37
    .line 38
    iput-object p11, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->k:Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;

    .line 39
    .line 40
    return-void
.end method

.method public static b(Ljava/io/File;Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/OpenTypeFont;
    .locals 7

    .line 1
    const-string v0, "PdfBox-Android"

    .line 2
    .line 3
    const-string v1, "Font "

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    const-string v4, ".ttc"

    .line 15
    .line 16
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, 0x0

    .line 21
    if-eqz v3, :cond_3

    .line 22
    .line 23
    new-instance v3, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;

    .line 24
    .line 25
    invoke-direct {v3, p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    .line 27
    .line 28
    :goto_0
    :try_start_1
    iget v5, v3, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->j:I

    .line 29
    .line 30
    if-ge v4, v5, :cond_1

    .line 31
    .line 32
    invoke-virtual {v3, v4}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->b(I)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    invoke-virtual {v5}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->getName()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v6
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 44
    if-eqz v6, :cond_0

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    move-object v5, v2

    .line 51
    :goto_1
    if-eqz v5, :cond_2

    .line 52
    .line 53
    :try_start_2
    check-cast v5, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 54
    .line 55
    return-object v5

    .line 56
    :catch_0
    move-exception p1

    .line 57
    goto :goto_2

    .line 58
    :cond_2
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->close()V

    .line 59
    .line 60
    .line 61
    new-instance v3, Ljava/io/IOException;

    .line 62
    .line 63
    new-instance v4, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    const-string p1, " not found in "

    .line 72
    .line 73
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-direct {v3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw v3

    .line 87
    :catch_1
    move-exception p1

    .line 88
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 93
    .line 94
    .line 95
    invoke-virtual {v3}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->close()V

    .line 96
    .line 97
    .line 98
    return-object v2

    .line 99
    :cond_3
    new-instance p1, Lcom/tom_roush/fontbox/ttf/OTFParser;

    .line 100
    .line 101
    const/4 v1, 0x1

    .line 102
    invoke-direct {p1, v4, v1}, Lcom/tom_roush/fontbox/ttf/TTFParser;-><init>(ZZ)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1, p0}, Lcom/tom_roush/fontbox/ttf/OTFParser;->g(Ljava/io/File;)Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 106
    .line 107
    .line 108
    move-result-object p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 109
    return-object p0

    .line 110
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    .line 111
    .line 112
    const-string v3, "Could not load font file: "

    .line 113
    .line 114
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 125
    .line 126
    .line 127
    return-object v2
.end method

.method public static c(Ljava/io/File;Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
    .locals 5

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, ".ttc"

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    const/4 v1, 0x0

    .line 16
    if-eqz v0, :cond_3

    .line 17
    .line 18
    new-instance v0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;-><init>(Ljava/io/File;)V

    .line 21
    .line 22
    .line 23
    :goto_0
    :try_start_0
    iget v2, v0, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->j:I

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    if-ge v1, v2, :cond_1

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->b(I)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->getName()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    if-eqz v4, :cond_0

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    move-object v2, v3

    .line 47
    :goto_1
    if-eqz v2, :cond_2

    .line 48
    .line 49
    return-object v2

    .line 50
    :cond_2
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->close()V

    .line 51
    .line 52
    .line 53
    const-string v0, "Font "

    .line 54
    .line 55
    const-string v1, " not found in "

    .line 56
    .line 57
    invoke-static {v0, p1, v1, p0}, Lw9;->f(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    return-object v3

    .line 61
    :catch_0
    move-exception p0

    .line 62
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeCollection;->close()V

    .line 63
    .line 64
    .line 65
    throw p0

    .line 66
    :cond_3
    new-instance p1, Lcom/tom_roush/fontbox/ttf/TTFParser;

    .line 67
    .line 68
    const/4 v0, 0x1

    .line 69
    invoke-direct {p1, v1, v0}, Lcom/tom_roush/fontbox/ttf/TTFParser;-><init>(ZZ)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, p0}, Lcom/tom_roush/fontbox/ttf/TTFParser;->c(Ljava/io/File;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    return-object p0
.end method


# virtual methods
.method public final declared-synchronized a()Lcom/tom_roush/fontbox/FontBoxFont;
    .locals 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->k:Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;

    .line 3
    .line 4
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;->b:Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;

    .line 5
    .line 6
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 7
    .line 8
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Ljava/lang/ref/SoftReference;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lcom/tom_roush/fontbox/FontBoxFont;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    move-object v0, v1

    .line 25
    :goto_0
    if-eqz v0, :cond_1

    .line 26
    .line 27
    monitor-exit p0

    .line 28
    return-object v0

    .line 29
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->b:Lcom/tom_roush/pdfbox/pdmodel/font/FontFormat;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_4

    .line 36
    .line 37
    const/4 v2, 0x1

    .line 38
    if-eq v0, v2, :cond_3

    .line 39
    .line 40
    const/4 v2, 0x2

    .line 41
    if-ne v0, v2, :cond_2

    .line 42
    .line 43
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->j:Ljava/io/File;

    .line 44
    .line 45
    const-string v2, "Could not load font file: "
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 46
    .line 47
    :try_start_2
    new-instance v3, Ljava/io/FileInputStream;

    .line 48
    .line 49
    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 50
    .line 51
    .line 52
    :try_start_3
    invoke-static {v3}, Lcom/tom_roush/fontbox/type1/Type1Font;->e(Ljava/io/FileInputStream;)Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 53
    .line 54
    .line 55
    move-result-object v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 56
    goto :goto_2

    .line 57
    :catchall_0
    move-exception v0

    .line 58
    move-object v1, v3

    .line 59
    goto :goto_3

    .line 60
    :catch_0
    move-exception v4

    .line 61
    goto :goto_1

    .line 62
    :catchall_1
    move-exception v0

    .line 63
    goto :goto_3

    .line 64
    :catch_1
    move-exception v4

    .line 65
    move-object v3, v1

    .line 66
    :goto_1
    :try_start_4
    const-string v5, "PdfBox-Android"

    .line 67
    .line 68
    new-instance v6, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-static {v5, v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 81
    .line 82
    .line 83
    :goto_2
    :try_start_5
    invoke-static {v3}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 84
    .line 85
    .line 86
    goto :goto_4

    .line 87
    :goto_3
    invoke-static {v1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 88
    .line 89
    .line 90
    throw v0

    .line 91
    :catchall_2
    move-exception v0

    .line 92
    goto :goto_5

    .line 93
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    .line 94
    .line 95
    const-string v1, "can\'t happen"

    .line 96
    .line 97
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    throw v0

    .line 101
    :cond_3
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->a:Ljava/lang/String;

    .line 102
    .line 103
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->j:Ljava/io/File;

    .line 104
    .line 105
    invoke-static {v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->b(Ljava/io/File;Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    goto :goto_4

    .line 110
    :cond_4
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->a:Ljava/lang/String;

    .line 111
    .line 112
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->j:Ljava/io/File;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 113
    .line 114
    :try_start_6
    invoke-static {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->c(Ljava/io/File;Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 115
    .line 116
    .line 117
    move-result-object v1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 118
    goto :goto_4

    .line 119
    :catch_2
    move-exception v0

    .line 120
    :try_start_7
    const-string v3, "PdfBox-Android"

    .line 121
    .line 122
    new-instance v4, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    const-string v5, "Could not load font file: "

    .line 125
    .line 126
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v2

    .line 136
    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    .line 138
    .line 139
    :goto_4
    if-eqz v1, :cond_5

    .line 140
    .line 141
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->k:Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;

    .line 142
    .line 143
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;->b:Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;

    .line 144
    .line 145
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 146
    .line 147
    new-instance v2, Ljava/lang/ref/SoftReference;

    .line 148
    .line 149
    invoke-direct {v2, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v0, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 153
    .line 154
    .line 155
    :cond_5
    monitor-exit p0

    .line 156
    return-object v1

    .line 157
    :goto_5
    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 158
    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, " "

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider$FSFontInfo;->j:Ljava/io/File;

    .line 19
    .line 20
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0
.end method
