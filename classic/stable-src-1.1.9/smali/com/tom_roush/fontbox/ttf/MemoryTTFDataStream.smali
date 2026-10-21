.class Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;
.super Lcom/tom_roush/fontbox/ttf/TTFDataStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public c:[B

.field public j:I


# virtual methods
.method public final b()J
    .locals 2

    .line 1
    iget p0, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    .line 2
    .line 3
    int-to-long v0, p0

    .line 4
    return-wide v0
.end method

.method public final c()Ljava/io/InputStream;
    .locals 1

    .line 1
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->c:[B

    .line 4
    .line 5
    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final close()V
    .locals 0

    .line 1
    return-void
.end method

.method public final d()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->c:[B

    .line 2
    .line 3
    array-length p0, p0

    .line 4
    int-to-long v0, p0

    .line 5
    return-wide v0
.end method

.method public final o()J
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->y()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    int-to-long v0, v0

    .line 6
    const/16 v2, 0x20

    .line 7
    .line 8
    shl-long/2addr v0, v2

    .line 9
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->y()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    int-to-long v2, p0

    .line 14
    const-wide v4, 0xffffffffL

    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    and-long/2addr v2, v4

    .line 20
    add-long/2addr v0, v2

    .line 21
    return-wide v0
.end method

.method public final p()S
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    or-int v1, v0, p0

    .line 10
    .line 11
    if-ltz v1, :cond_0

    .line 12
    .line 13
    shl-int/lit8 v0, v0, 0x8

    .line 14
    .line 15
    add-int/2addr v0, p0

    .line 16
    int-to-short p0, v0

    .line 17
    return p0

    .line 18
    :cond_0
    invoke-static {}, Lw9;->a()V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return p0
.end method

.method public final read()I
    .locals 3

    .line 27
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->c:[B

    array-length v2, v1

    if-lt v0, v2, :cond_0

    const/4 p0, -0x1

    return p0

    .line 28
    :cond_0
    aget-byte v1, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 29
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    add-int/lit16 v1, v1, 0x100

    .line 30
    rem-int/lit16 v1, v1, 0x100

    return v1
.end method

.method public final read([BII)I
    .locals 3

    .line 1
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->c:[B

    .line 4
    .line 5
    array-length v2, v1

    .line 6
    if-ge v0, v2, :cond_0

    .line 7
    .line 8
    array-length v2, v1

    .line 9
    sub-int/2addr v2, v0

    .line 10
    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    .line 11
    .line 12
    .line 13
    move-result p3

    .line 14
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    .line 15
    .line 16
    invoke-static {v1, v0, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 17
    .line 18
    .line 19
    iget p1, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    .line 20
    .line 21
    add-int/2addr p1, p3

    .line 22
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    .line 23
    .line 24
    return p3

    .line 25
    :cond_0
    const/4 p0, -0x1

    .line 26
    return p0
.end method

.method public final seek(J)V
    .locals 2

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-ltz v0, :cond_0

    .line 6
    .line 7
    const-wide/32 v0, 0x7fffffff

    .line 8
    .line 9
    .line 10
    cmp-long v0, p1, v0

    .line 11
    .line 12
    if-gtz v0, :cond_0

    .line 13
    .line 14
    long-to-int p1, p1

    .line 15
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    const-string p0, "Illegal seek position: "

    .line 19
    .line 20
    invoke-static {p1, p2, p0}, Lw9;->g(JLjava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final w()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    or-int v1, v0, p0

    .line 10
    .line 11
    if-ltz v1, :cond_0

    .line 12
    .line 13
    shl-int/lit8 v0, v0, 0x8

    .line 14
    .line 15
    add-int/2addr v0, p0

    .line 16
    return v0

    .line 17
    :cond_0
    invoke-static {}, Lw9;->a()V

    .line 18
    .line 19
    .line 20
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final y()I
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->read()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    or-int v3, v0, v1

    .line 18
    .line 19
    or-int/2addr v3, v2

    .line 20
    or-int/2addr v3, p0

    .line 21
    if-ltz v3, :cond_0

    .line 22
    .line 23
    shl-int/lit8 v0, v0, 0x18

    .line 24
    .line 25
    shl-int/lit8 v1, v1, 0x10

    .line 26
    .line 27
    add-int/2addr v0, v1

    .line 28
    shl-int/lit8 v1, v2, 0x8

    .line 29
    .line 30
    add-int/2addr v0, v1

    .line 31
    add-int/2addr v0, p0

    .line 32
    return v0

    .line 33
    :cond_0
    invoke-static {}, Lw9;->a()V

    .line 34
    .line 35
    .line 36
    const/4 p0, 0x0

    .line 37
    return p0
.end method
