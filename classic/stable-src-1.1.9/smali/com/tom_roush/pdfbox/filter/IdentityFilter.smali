.class final Lcom/tom_roush/pdfbox/filter/IdentityFilter;
.super Lcom/tom_roush/pdfbox/filter/Filter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/filter/DecodeResult;
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 5
    .line 6
    .line 7
    new-instance p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 8
    .line 9
    invoke-direct {p0, p3}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lcom/tom_roush/pdfbox/io/IOUtils;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 5
    .line 6
    .line 7
    return-void
.end method
