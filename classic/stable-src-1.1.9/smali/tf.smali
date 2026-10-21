.class public final Ltf;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:I

.field public b:J

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Ltf;->a:I

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltf;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(ILjava/net/URL;J)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Ltf;->a:I

    .line 27
    iput-object p2, p0, Ltf;->c:Ljava/lang/Object;

    .line 28
    iput-wide p3, p0, Ltf;->b:J

    return-void
.end method

.method public constructor <init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    rem-int/lit8 v0, p2, 0x5a

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    iput-object p1, p0, Ltf;->c:Ljava/lang/Object;

    .line 9
    .line 10
    iput p2, p0, Ltf;->a:I

    .line 11
    .line 12
    iput-wide p3, p0, Ltf;->b:J

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    const-string p0, "rotation must be a multiple of 90"

    .line 16
    .line 17
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const/4 p0, 0x0

    .line 21
    throw p0
.end method


# virtual methods
.method public a(Ljava/io/InputStream;I)I
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    if-gtz p2, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    iget-wide v1, p0, Ltf;->b:J

    .line 6
    .line 7
    int-to-long v3, p2

    .line 8
    add-long/2addr v3, v1

    .line 9
    const-wide/16 v5, 0x1

    .line 10
    .line 11
    sub-long/2addr v3, v5

    .line 12
    invoke-virtual {p0, v3, v4}, Ltf;->d(J)V

    .line 13
    .line 14
    .line 15
    const/16 v3, 0x9

    .line 16
    .line 17
    shr-long v3, v1, v3

    .line 18
    .line 19
    long-to-int v3, v3

    .line 20
    const-wide/16 v4, 0x1ff

    .line 21
    .line 22
    and-long/2addr v1, v4

    .line 23
    long-to-int v1, v1

    .line 24
    move v2, v0

    .line 25
    :goto_0
    if-lez p2, :cond_3

    .line 26
    .line 27
    iget-object v4, p0, Ltf;->c:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v4, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    check-cast v4, [B

    .line 36
    .line 37
    rsub-int v5, v1, 0x200

    .line 38
    .line 39
    invoke-static {v5, p2}, Ljava/lang/Math;->min(II)I

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    sub-int/2addr p2, v5

    .line 44
    add-int/2addr v2, v5

    .line 45
    :goto_1
    if-lez v5, :cond_2

    .line 46
    .line 47
    invoke-virtual {p1, v4, v1, v5}, Ljava/io/InputStream;->read([BII)I

    .line 48
    .line 49
    .line 50
    move-result v6

    .line 51
    if-gez v6, :cond_1

    .line 52
    .line 53
    iget-wide v0, p0, Ltf;->b:J

    .line 54
    .line 55
    sub-int/2addr p2, v2

    .line 56
    int-to-long p1, p2

    .line 57
    sub-long/2addr v0, p1

    .line 58
    iput-wide v0, p0, Ltf;->b:J

    .line 59
    .line 60
    return v2

    .line 61
    :cond_1
    sub-int/2addr v5, v6

    .line 62
    add-int/2addr v1, v6

    .line 63
    goto :goto_1

    .line 64
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 65
    .line 66
    move v1, v0

    .line 67
    goto :goto_0

    .line 68
    :cond_3
    return v2
.end method

.method public b(J)I
    .locals 2

    .line 1
    iget-wide v0, p0, Ltf;->b:J

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-ltz v0, :cond_0

    .line 6
    .line 7
    const/4 p0, -0x1

    .line 8
    return p0

    .line 9
    :cond_0
    iget-object p0, p0, Ltf;->c:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Ljava/util/ArrayList;

    .line 12
    .line 13
    const/16 v0, 0x9

    .line 14
    .line 15
    shr-long v0, p1, v0

    .line 16
    .line 17
    long-to-int v0, v0

    .line 18
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, [B

    .line 23
    .line 24
    const-wide/16 v0, 0x1ff

    .line 25
    .line 26
    and-long/2addr p1, v0

    .line 27
    long-to-int p1, p1

    .line 28
    aget-byte p0, p0, p1

    .line 29
    .line 30
    and-int/lit16 p0, p0, 0xff

    .line 31
    .line 32
    return p0
.end method

.method public c(JII[B)I
    .locals 4

    .line 1
    array-length v0, p5

    .line 2
    sub-int/2addr v0, p3

    .line 3
    if-gt p4, v0, :cond_3

    .line 4
    .line 5
    if-ltz p4, :cond_3

    .line 6
    .line 7
    if-ltz p3, :cond_3

    .line 8
    .line 9
    if-nez p4, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return p0

    .line 13
    :cond_0
    iget-wide v0, p0, Ltf;->b:J

    .line 14
    .line 15
    cmp-long v2, p1, v0

    .line 16
    .line 17
    if-ltz v2, :cond_1

    .line 18
    .line 19
    const/4 p0, -0x1

    .line 20
    return p0

    .line 21
    :cond_1
    int-to-long v2, p4

    .line 22
    add-long/2addr v2, p1

    .line 23
    cmp-long v2, v2, v0

    .line 24
    .line 25
    if-lez v2, :cond_2

    .line 26
    .line 27
    sub-long/2addr v0, p1

    .line 28
    long-to-int p4, v0

    .line 29
    :cond_2
    iget-object p0, p0, Ltf;->c:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p0, Ljava/util/ArrayList;

    .line 32
    .line 33
    const/16 v0, 0x9

    .line 34
    .line 35
    shr-long v0, p1, v0

    .line 36
    .line 37
    long-to-int v0, v0

    .line 38
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    check-cast p0, [B

    .line 43
    .line 44
    const-wide/16 v0, 0x1ff

    .line 45
    .line 46
    and-long/2addr p1, v0

    .line 47
    long-to-int p1, p1

    .line 48
    rsub-int p2, p1, 0x200

    .line 49
    .line 50
    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    .line 51
    .line 52
    .line 53
    move-result p2

    .line 54
    invoke-static {p0, p1, p5, p3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    .line 56
    .line 57
    return p2

    .line 58
    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    .line 59
    .line 60
    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    .line 61
    .line 62
    .line 63
    throw p0
.end method

.method public d(J)V
    .locals 4

    .line 1
    const/16 v0, 0x9

    .line 2
    .line 3
    shr-long v0, p1, v0

    .line 4
    .line 5
    long-to-int v0, v0

    .line 6
    iget-object v1, p0, Ltf;->c:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v1, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    sub-int/2addr v0, v2

    .line 15
    add-int/lit8 v0, v0, 0x1

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    :goto_0
    if-ge v2, v0, :cond_0

    .line 19
    .line 20
    const/16 v3, 0x200

    .line 21
    .line 22
    new-array v3, v3, [B

    .line 23
    .line 24
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    add-int/lit8 v2, v2, 0x1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    const-wide/16 v0, 0x1

    .line 31
    .line 32
    add-long/2addr p1, v0

    .line 33
    iput-wide p1, p0, Ltf;->b:J

    .line 34
    .line 35
    return-void
.end method
