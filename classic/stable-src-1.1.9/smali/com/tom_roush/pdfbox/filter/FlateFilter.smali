.class final Lcom/tom_roush/pdfbox/filter/FlateFilter;
.super Lcom/tom_roush/pdfbox/filter/Filter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static e(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 7

    .line 1
    const/16 v0, 0x800

    .line 2
    .line 3
    new-array v0, v0, [B

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-lez v1, :cond_4

    .line 16
    .line 17
    new-instance v2, Ljava/util/zip/Inflater;

    .line 18
    .line 19
    const/4 v3, 0x1

    .line 20
    invoke-direct {v2, v3}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 21
    .line 22
    .line 23
    const/4 v4, 0x0

    .line 24
    invoke-virtual {v2, v0, v4, v1}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 25
    .line 26
    .line 27
    const/16 v1, 0x400

    .line 28
    .line 29
    new-array v1, v1, [B

    .line 30
    .line 31
    move v5, v4

    .line 32
    :goto_0
    :try_start_0
    invoke-virtual {v2, v1}, Ljava/util/zip/Inflater;->inflate([B)I

    .line 33
    .line 34
    .line 35
    move-result v6
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    if-eqz v6, :cond_0

    .line 37
    .line 38
    :try_start_1
    invoke-virtual {p1, v1, v4, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 39
    .line 40
    .line 41
    move v5, v3

    .line 42
    goto :goto_0

    .line 43
    :catchall_0
    move-exception p0

    .line 44
    goto :goto_2

    .line 45
    :cond_0
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->finished()Z

    .line 46
    .line 47
    .line 48
    move-result v6

    .line 49
    if-nez v6, :cond_2

    .line 50
    .line 51
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->needsDictionary()Z

    .line 52
    .line 53
    .line 54
    move-result v6

    .line 55
    if-nez v6, :cond_2

    .line 56
    .line 57
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    .line 58
    .line 59
    .line 60
    move-result v6

    .line 61
    if-nez v6, :cond_1

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_1
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    invoke-virtual {v2, v0, v4, v6}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 69
    .line 70
    .line 71
    goto :goto_0

    .line 72
    :catch_0
    move-exception p0

    .line 73
    if-eqz v5, :cond_3

    .line 74
    .line 75
    const-string p0, "PdfBox-Android"

    .line 76
    .line 77
    const-string v0, "FlateFilter: premature end of stream due to a DataFormatException"

    .line 78
    .line 79
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 80
    .line 81
    .line 82
    :cond_2
    :goto_1
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->end()V

    .line 83
    .line 84
    .line 85
    goto :goto_3

    .line 86
    :cond_3
    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 87
    :goto_2
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->end()V

    .line 88
    .line 89
    .line 90
    throw p0

    .line 91
    :cond_4
    :goto_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 92
    .line 93
    .line 94
    return-void
.end method


# virtual methods
.method public final a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 0

    .line 1
    invoke-static {p3, p4}, Lcom/tom_roush/pdfbox/filter/Filter;->d(Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    :try_start_0
    invoke-static {p2, p0}, Lcom/tom_roush/pdfbox/filter/Predictor;->a(Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)Ljava/io/OutputStream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-static {p1, p0}, Lcom/tom_roush/pdfbox/filter/FlateFilter;->e(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    .line 12
    new-instance p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 13
    .line 14
    invoke-direct {p0, p3}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 15
    .line 16
    .line 17
    return-object p0

    .line 18
    :catch_0
    move-exception p0

    .line 19
    const-string p1, "PdfBox-Android"

    .line 20
    .line 21
    const-string p2, "FlateFilter: stop reading corrupt stream due to a DataFormatException"

    .line 22
    .line 23
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    new-instance p1, Ljava/io/IOException;

    .line 27
    .line 28
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 29
    .line 30
    .line 31
    throw p1
.end method

.method public final c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 2

    .line 1
    const/4 p0, -0x1

    .line 2
    :try_start_0
    const-string p3, "com.tom_roush.pdfbox.filter.deflatelevel"

    .line 3
    .line 4
    const-string v0, "-1"

    .line 5
    .line 6
    invoke-static {p3, v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p3

    .line 10
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result p3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    goto :goto_0

    .line 15
    :catch_0
    move-exception p3

    .line 16
    const-string v0, "PdfBox-Android"

    .line 17
    .line 18
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-static {v0, v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    .line 24
    .line 25
    move p3, p0

    .line 26
    :goto_0
    const/16 v0, 0x9

    .line 27
    .line 28
    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    .line 29
    .line 30
    .line 31
    move-result p3

    .line 32
    invoke-static {p0, p3}, Ljava/lang/Math;->max(II)I

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    new-instance p3, Ljava/util/zip/Deflater;

    .line 37
    .line 38
    invoke-direct {p3, p0}, Ljava/util/zip/Deflater;-><init>(I)V

    .line 39
    .line 40
    .line 41
    new-instance p0, Ljava/util/zip/DeflaterOutputStream;

    .line 42
    .line 43
    invoke-direct {p0, p2, p3}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V

    .line 44
    .line 45
    .line 46
    invoke-static {p1, p0}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/util/zip/DeflaterOutputStream;->close()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p3}, Ljava/util/zip/Deflater;->end()V

    .line 56
    .line 57
    .line 58
    return-void
.end method
