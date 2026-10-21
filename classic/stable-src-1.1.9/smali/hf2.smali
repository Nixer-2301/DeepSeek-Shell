.class public abstract Lhf2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Ljava/nio/ByteBuffer;Lfk1;)Lud1;
    .locals 6

    .line 1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    .line 2
    .line 3
    .line 4
    move-result-object v1

    .line 5
    iget p0, p1, Lfk1;->l:I

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    if-eq p0, v0, :cond_2

    .line 9
    .line 10
    const/4 v2, 0x3

    .line 11
    const/4 v3, 0x2

    .line 12
    if-eq p0, v3, :cond_1

    .line 13
    .line 14
    if-eq p0, v2, :cond_0

    .line 15
    .line 16
    :goto_0
    move v5, v0

    .line 17
    goto :goto_1

    .line 18
    :cond_0
    move v5, v3

    .line 19
    goto :goto_1

    .line 20
    :cond_1
    move v5, v2

    .line 21
    goto :goto_1

    .line 22
    :cond_2
    const/4 v0, 0x4

    .line 23
    goto :goto_0

    .line 24
    :goto_1
    new-instance v4, Lwe1;

    .line 25
    .line 26
    iget p0, p1, Lfk1;->j:I

    .line 27
    .line 28
    iget v0, p1, Lfk1;->k:I

    .line 29
    .line 30
    invoke-direct {v4, p0, v0}, Lwe1;-><init>(II)V

    .line 31
    .line 32
    .line 33
    iget-wide p0, p1, Lfk1;->m:J

    .line 34
    .line 35
    const-wide/16 v2, 0x3e8

    .line 36
    .line 37
    mul-long/2addr v2, p0

    .line 38
    new-instance v0, Lud1;

    .line 39
    .line 40
    invoke-direct/range {v0 .. v5}, Lud1;-><init>([BJLwe1;I)V

    .line 41
    .line 42
    .line 43
    return-object v0
.end method
