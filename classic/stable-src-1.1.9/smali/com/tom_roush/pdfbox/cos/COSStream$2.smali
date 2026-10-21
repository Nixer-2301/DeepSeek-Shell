.class Lcom/tom_roush/pdfbox/cos/COSStream$2;
.super Ljava/io/FilterOutputStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic c:Lcom/tom_roush/pdfbox/cos/COSStream;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSStream;Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/tom_roush/pdfbox/cos/COSStream$2;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 3

    .line 1
    invoke-super {p0}, Ljava/io/FilterOutputStream;->close()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 5
    .line 6
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSStream$2;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->j:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 9
    .line 10
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/io/RandomAccessRead;->length()J

    .line 11
    .line 12
    .line 13
    move-result-wide v1

    .line 14
    long-to-int v1, v1

    .line 15
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 16
    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 20
    .line 21
    return-void
.end method

.method public final write([BII)V
    .locals 0

    .line 1
    iget-object p0, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
