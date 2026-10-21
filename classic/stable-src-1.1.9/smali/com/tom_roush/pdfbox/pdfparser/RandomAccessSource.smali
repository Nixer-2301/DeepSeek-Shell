.class final Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->a()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final close()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final getPosition()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 4
    .line 5
    .line 6
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 7
    .line 8
    return-wide v0
.end method

.method public final i(I[B)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final j(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final k(I)[B
    .locals 4

    .line 1
    new-array v0, p1, [B

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :cond_0
    sub-int v2, p1, v1

    .line 5
    .line 6
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 7
    .line 8
    invoke-virtual {v3, v0, v1, v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-ltz v2, :cond_1

    .line 13
    .line 14
    add-int/2addr v1, v2

    .line 15
    if-lt v1, p1, :cond_0

    .line 16
    .line 17
    return-object v0

    .line 18
    :cond_1
    invoke-static {}, Lw9;->a()V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public final peek()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->peek()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final read()I
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    move-result p0

    return p0
.end method

.method public final read([B)I
    .locals 2

    const/4 v0, 0x0

    .line 12
    array-length v1, p1

    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    invoke-virtual {p0, p1, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    move-result p0

    return p0
.end method

.method public final read([BII)I
    .locals 0

    .line 1
    const/16 p2, 0xa

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 4
    .line 5
    const/4 p3, 0x0

    .line 6
    invoke-virtual {p0, p1, p3, p2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read([BII)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0
.end method

.method public final s([B)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;->c:Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    array-length p1, p1

    .line 4
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
