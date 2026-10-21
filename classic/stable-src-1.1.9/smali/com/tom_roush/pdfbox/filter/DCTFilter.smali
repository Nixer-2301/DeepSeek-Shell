.class final Lcom/tom_roush/pdfbox/filter/DCTFilter;
.super Lcom/tom_roush/pdfbox/filter/Filter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 0

    .line 1
    sget-object p0, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 2
    .line 3
    invoke-static {p1, p2}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 4
    .line 5
    .line 6
    new-instance p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 7
    .line 8
    invoke-direct {p0, p3}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 9
    .line 10
    .line 11
    return-object p0
.end method

.method public final b(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;ILcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 5
    .line 6
    invoke-direct {p0, p3}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 7
    .line 8
    .line 9
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "DCTFilter encoding not implemented, use the JPEGFactory methods instead"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method
