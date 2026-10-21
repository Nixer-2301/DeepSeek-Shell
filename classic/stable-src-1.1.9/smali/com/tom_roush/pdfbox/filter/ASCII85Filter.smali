.class final Lcom/tom_roush/pdfbox/filter/ASCII85Filter;
.super Lcom/tom_roush/pdfbox/filter/Filter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    :try_start_0
    new-instance p4, Lcom/tom_roush/pdfbox/filter/ASCII85InputStream;

    .line 3
    .line 4
    invoke-direct {p4, p1}, Lcom/tom_roush/pdfbox/filter/ASCII85InputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 5
    .line 6
    .line 7
    :try_start_1
    invoke-static {p4, p2}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 11
    .line 12
    .line 13
    invoke-static {p4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 14
    .line 15
    .line 16
    new-instance p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 17
    .line 18
    invoke-direct {p0, p3}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 19
    .line 20
    .line 21
    return-object p0

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_0

    .line 24
    :catchall_1
    move-exception p1

    .line 25
    move-object p4, p0

    .line 26
    move-object p0, p1

    .line 27
    :goto_0
    invoke-static {p4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 28
    .line 29
    .line 30
    throw p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 0

    .line 1
    new-instance p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 4
    .line 5
    .line 6
    const/16 p3, 0x48

    .line 7
    .line 8
    iput p3, p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->c:I

    .line 9
    .line 10
    iput p3, p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->m:I

    .line 11
    .line 12
    const/4 p3, 0x0

    .line 13
    iput p3, p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->j:I

    .line 14
    .line 15
    const/4 p3, 0x4

    .line 16
    new-array p3, p3, [B

    .line 17
    .line 18
    iput-object p3, p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->k:[B

    .line 19
    .line 20
    const/4 p3, 0x5

    .line 21
    new-array p3, p3, [B

    .line 22
    .line 23
    iput-object p3, p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->l:[B

    .line 24
    .line 25
    const/4 p3, 0x1

    .line 26
    iput-boolean p3, p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->n:Z

    .line 27
    .line 28
    const/16 p3, 0x7e

    .line 29
    .line 30
    iput-char p3, p0, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->o:C

    .line 31
    .line 32
    invoke-static {p1, p0}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/filter/ASCII85OutputStream;->close()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 39
    .line 40
    .line 41
    return-void
.end method
