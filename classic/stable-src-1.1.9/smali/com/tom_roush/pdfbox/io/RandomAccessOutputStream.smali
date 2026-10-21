.class public Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;
.super Ljava/io/OutputStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/io/RandomAccessWrite;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/io/RandomAccessWrite;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessWrite;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final write(I)V
    .locals 0

    .line 8
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessWrite;

    invoke-interface {p0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessWrite;->write(I)V

    return-void
.end method

.method public final write([B)V
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessWrite;

    invoke-interface {p0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessWrite;->write([B)V

    return-void
.end method

.method public final write([BII)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessOutputStream;->c:Lcom/tom_roush/pdfbox/io/RandomAccessWrite;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2, p3}, Lcom/tom_roush/pdfbox/io/RandomAccessWrite;->write([BII)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
