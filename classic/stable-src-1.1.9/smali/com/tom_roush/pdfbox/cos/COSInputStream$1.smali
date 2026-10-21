.class Lcom/tom_roush/pdfbox/cos/COSInputStream$1;
.super Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic k:Lcom/tom_roush/pdfbox/io/RandomAccess;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/io/RandomAccessRead;Lcom/tom_roush/pdfbox/io/RandomAccess;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/tom_roush/pdfbox/cos/COSInputStream$1;->k:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessInputStream;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessRead;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSInputStream$1;->k:Lcom/tom_roush/pdfbox/io/RandomAccess;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
