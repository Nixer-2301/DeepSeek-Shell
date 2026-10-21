.class public Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;
.super Ljava/io/RandomAccessFile;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:[B

.field public j:I

.field public k:I

.field public l:J


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 1
    const-string v0, "r"

    .line 2
    .line 3
    invoke-direct {p0, p1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    .line 8
    .line 9
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 10
    .line 11
    const-wide/16 v0, 0x0

    .line 12
    .line 13
    iput-wide v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    .line 14
    .line 15
    const/16 p1, 0x4000

    .line 16
    .line 17
    new-array p1, p1, [B

    .line 18
    .line 19
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->c:[B

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public final getFilePointer()J
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    .line 2
    .line 3
    iget v2, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    .line 4
    .line 5
    int-to-long v2, v2

    .line 6
    sub-long/2addr v0, v2

    .line 7
    iget p0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 8
    .line 9
    int-to-long v2, p0

    .line 10
    add-long/2addr v0, v2

    .line 11
    return-wide v0
.end method

.method public final read()I
    .locals 7

    .line 57
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    iget v1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->c:[B

    if-lt v0, v1, :cond_1

    .line 58
    invoke-super {p0, v2}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v0

    if-ltz v0, :cond_0

    .line 59
    iget-wide v3, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    int-to-long v5, v0

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    .line 60
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    const/4 v1, 0x0

    .line 61
    iput v1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    :cond_0
    if-gez v0, :cond_1

    goto :goto_0

    .line 62
    :cond_1
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    if-nez v0, :cond_2

    :goto_0
    const/4 p0, -0x1

    return p0

    .line 63
    :cond_2
    iget v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    aget-byte p0, v2, v0

    add-int/lit16 p0, p0, 0x100

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public final read([BII)I
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget v2, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    .line 4
    .line 5
    iget v3, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 6
    .line 7
    sub-int/2addr v2, v3

    .line 8
    iget-object v4, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->c:[B

    .line 9
    .line 10
    if-gt p3, v2, :cond_0

    .line 11
    .line 12
    invoke-static {v4, v3, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 13
    .line 14
    .line 15
    iget p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 16
    .line 17
    add-int/2addr p1, p3

    .line 18
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 19
    .line 20
    add-int/2addr v1, p3

    .line 21
    return v1

    .line 22
    :cond_0
    invoke-static {v4, v3, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 23
    .line 24
    .line 25
    add-int/2addr v1, v2

    .line 26
    iget v3, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 27
    .line 28
    add-int/2addr v3, v2

    .line 29
    iput v3, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 30
    .line 31
    invoke-super {p0, v4}, Ljava/io/RandomAccessFile;->read([B)I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    if-ltz v3, :cond_1

    .line 36
    .line 37
    iget-wide v4, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    .line 38
    .line 39
    int-to-long v6, v3

    .line 40
    add-long/2addr v4, v6

    .line 41
    iput-wide v4, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    .line 42
    .line 43
    iput v3, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    .line 44
    .line 45
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 46
    .line 47
    :cond_1
    if-lez v3, :cond_2

    .line 48
    .line 49
    add-int/2addr p2, v2

    .line 50
    sub-int/2addr p3, v2

    .line 51
    goto :goto_0

    .line 52
    :cond_2
    if-nez v1, :cond_3

    .line 53
    .line 54
    const/4 p0, -0x1

    .line 55
    return p0

    .line 56
    :cond_3
    return v1
.end method

.method public final seek(J)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    .line 2
    .line 3
    sub-long/2addr v0, p1

    .line 4
    long-to-int v0, v0

    .line 5
    if-ltz v0, :cond_0

    .line 6
    .line 7
    iget v1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    .line 8
    .line 9
    if-gt v0, v1, :cond_0

    .line 10
    .line 11
    sub-int/2addr v1, v0

    .line 12
    iput v1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    invoke-super {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 16
    .line 17
    .line 18
    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->j:I

    .line 20
    .line 21
    iput p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->k:I

    .line 22
    .line 23
    invoke-super {p0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    .line 24
    .line 25
    .line 26
    move-result-wide p1

    .line 27
    iput-wide p1, p0, Lcom/tom_roush/fontbox/ttf/BufferedRandomAccessFile;->l:J

    .line 28
    .line 29
    return-void
.end method
