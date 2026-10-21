.class Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/io/RandomAccess;


# instance fields
.field public final c:I

.field public j:Lcom/tom_roush/pdfbox/io/ScratchFile;

.field public k:J

.field public l:I

.field public m:J

.field public n:[B

.field public o:I

.field public p:Z

.field public q:[I

.field public r:I


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/io/ScratchFile;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-wide/16 v0, 0x0

    .line 5
    .line 6
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->p:Z

    .line 10
    .line 11
    const/16 v1, 0x10

    .line 12
    .line 13
    new-array v1, v1, [I

    .line 14
    .line 15
    iput-object v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 16
    .line 17
    iput v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->r:I

    .line 18
    .line 19
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/io/ScratchFile;->b()V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 23
    .line 24
    const/16 p1, 0x1000

    .line 25
    .line 26
    iput p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c:I

    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->b()V

    .line 29
    .line 30
    .line 31
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 5
    .line 6
    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 7
    .line 8
    int-to-long v2, v2

    .line 9
    add-long/2addr v0, v2

    .line 10
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 11
    .line 12
    cmp-long p0, v0, v2

    .line 13
    .line 14
    if-ltz p0, :cond_0

    .line 15
    .line 16
    const/4 p0, 0x1

    .line 17
    return p0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return p0
.end method

.method public final b()V
    .locals 7

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->r:I

    .line 2
    .line 3
    add-int/lit8 v1, v0, 0x1

    .line 4
    .line 5
    iget-object v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 6
    .line 7
    array-length v3, v2

    .line 8
    const/4 v4, 0x0

    .line 9
    if-lt v1, v3, :cond_2

    .line 10
    .line 11
    array-length v1, v2

    .line 12
    mul-int/lit8 v1, v1, 0x2

    .line 13
    .line 14
    array-length v3, v2

    .line 15
    if-ge v1, v3, :cond_1

    .line 16
    .line 17
    array-length v1, v2

    .line 18
    const v3, 0x7fffffff

    .line 19
    .line 20
    .line 21
    if-eq v1, v3, :cond_0

    .line 22
    .line 23
    move v1, v3

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const-string p0, "Maximum buffer size reached."

    .line 26
    .line 27
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    :goto_0
    new-array v1, v1, [I

    .line 32
    .line 33
    invoke-static {v2, v4, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 34
    .line 35
    .line 36
    iput-object v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 37
    .line 38
    :cond_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 39
    .line 40
    iget-object v1, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->k:Ljava/util/BitSet;

    .line 41
    .line 42
    monitor-enter v1

    .line 43
    :try_start_0
    iget-object v2, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->k:Ljava/util/BitSet;

    .line 44
    .line 45
    invoke-virtual {v2, v4}, Ljava/util/BitSet;->nextSetBit(I)I

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    if-gez v2, :cond_4

    .line 50
    .line 51
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/io/ScratchFile;->d()V

    .line 52
    .line 53
    .line 54
    iget-object v2, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->k:Ljava/util/BitSet;

    .line 55
    .line 56
    invoke-virtual {v2, v4}, Ljava/util/BitSet;->nextSetBit(I)I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-ltz v2, :cond_3

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_3
    new-instance p0, Ljava/io/IOException;

    .line 64
    .line 65
    const-string v0, "Maximum allowed scratch file memory exceeded."

    .line 66
    .line 67
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    throw p0

    .line 71
    :catchall_0
    move-exception p0

    .line 72
    goto :goto_2

    .line 73
    :cond_4
    :goto_1
    iget-object v3, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->k:Ljava/util/BitSet;

    .line 74
    .line 75
    invoke-virtual {v3, v2}, Ljava/util/BitSet;->clear(I)V

    .line 76
    .line 77
    .line 78
    iget v3, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->j:I

    .line 79
    .line 80
    if-lt v2, v3, :cond_5

    .line 81
    .line 82
    add-int/lit8 v3, v2, 0x1

    .line 83
    .line 84
    iput v3, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->j:I

    .line 85
    .line 86
    :cond_5
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 88
    .line 89
    iget v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->r:I

    .line 90
    .line 91
    aput v2, v0, v1

    .line 92
    .line 93
    iput v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 94
    .line 95
    int-to-long v2, v1

    .line 96
    iget v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c:I

    .line 97
    .line 98
    int-to-long v5, v0

    .line 99
    mul-long/2addr v2, v5

    .line 100
    iput-wide v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 101
    .line 102
    add-int/lit8 v1, v1, 0x1

    .line 103
    .line 104
    iput v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->r:I

    .line 105
    .line 106
    new-array v0, v0, [B

    .line 107
    .line 108
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 109
    .line 110
    iput v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 111
    .line 112
    return-void

    .line 113
    :goto_2
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 114
    throw p0
.end method

.method public final c()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFile;->b()V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    const-string p0, "Buffer already closed"

    .line 10
    .line 11
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final close()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-object v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 6
    .line 7
    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->r:I

    .line 8
    .line 9
    iget-object v3, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->k:Ljava/util/BitSet;

    .line 10
    .line 11
    monitor-enter v3

    .line 12
    const/4 v4, 0x0

    .line 13
    move v5, v4

    .line 14
    :goto_0
    const/4 v6, 0x0

    .line 15
    if-ge v5, v2, :cond_1

    .line 16
    .line 17
    :try_start_0
    aget v7, v1, v5

    .line 18
    .line 19
    if-ltz v7, :cond_0

    .line 20
    .line 21
    iget v8, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->j:I

    .line 22
    .line 23
    if-ge v7, v8, :cond_0

    .line 24
    .line 25
    iget-object v8, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->k:Ljava/util/BitSet;

    .line 26
    .line 27
    invoke-virtual {v8, v7}, Ljava/util/BitSet;->get(I)Z

    .line 28
    .line 29
    .line 30
    move-result v8

    .line 31
    if-nez v8, :cond_0

    .line 32
    .line 33
    iget-object v8, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->k:Ljava/util/BitSet;

    .line 34
    .line 35
    invoke-virtual {v8, v7}, Ljava/util/BitSet;->set(I)V

    .line 36
    .line 37
    .line 38
    iget v8, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->m:I

    .line 39
    .line 40
    if-ge v7, v8, :cond_0

    .line 41
    .line 42
    iget-object v8, v0, Lcom/tom_roush/pdfbox/io/ScratchFile;->l:[[B

    .line 43
    .line 44
    aput-object v6, v8, v7

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :catchall_0
    move-exception p0

    .line 48
    goto :goto_2

    .line 49
    :cond_0
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    iput-object v6, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 54
    .line 55
    iput-object v6, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 56
    .line 57
    iput-object v6, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 58
    .line 59
    const-wide/16 v0, 0x0

    .line 60
    .line 61
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 62
    .line 63
    const/4 v2, -0x1

    .line 64
    iput v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 65
    .line 66
    iput v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 67
    .line 68
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 69
    .line 70
    return-void

    .line 71
    :goto_2
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    throw p0

    .line 73
    :cond_2
    return-void
.end method

.method public final d(Z)Z
    .locals 8

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c:I

    .line 5
    .line 6
    if-lt v0, v2, :cond_3

    .line 7
    .line 8
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->p:Z

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 14
    .line 15
    iget-object v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 16
    .line 17
    iget v5, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 18
    .line 19
    aget v4, v4, v5

    .line 20
    .line 21
    iget-object v5, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 22
    .line 23
    invoke-virtual {v0, v4, v5}, Lcom/tom_roush/pdfbox/io/ScratchFile;->n(I[B)V

    .line 24
    .line 25
    .line 26
    iput-boolean v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->p:Z

    .line 27
    .line 28
    :cond_0
    iget v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 29
    .line 30
    add-int/2addr v0, v1

    .line 31
    iget v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->r:I

    .line 32
    .line 33
    if-ge v0, v4, :cond_1

    .line 34
    .line 35
    iget-object p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 36
    .line 37
    iget-object v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 38
    .line 39
    iput v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 40
    .line 41
    aget v0, v4, v0

    .line 42
    .line 43
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/io/ScratchFile;->m(I)[B

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    iput-object p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 48
    .line 49
    iget p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 50
    .line 51
    int-to-long v4, p1

    .line 52
    int-to-long v6, v2

    .line 53
    mul-long/2addr v4, v6

    .line 54
    iput-wide v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 55
    .line 56
    iput v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 57
    .line 58
    return v1

    .line 59
    :cond_1
    if-eqz p1, :cond_2

    .line 60
    .line 61
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->b()V

    .line 62
    .line 63
    .line 64
    return v1

    .line 65
    :cond_2
    return v3

    .line 66
    :cond_3
    return v1
.end method

.method public final finalize()V
    .locals 1

    .line 1
    :try_start_0
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2
    .line 3
    .line 4
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :catchall_0
    move-exception v0

    .line 9
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 10
    .line 11
    .line 12
    throw v0
.end method

.method public final getPosition()J
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 5
    .line 6
    iget p0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 7
    .line 8
    int-to-long v2, p0

    .line 9
    add-long/2addr v0, v2

    .line 10
    return-wide v0
.end method

.method public final isClosed()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final length()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final read()I
    .locals 4

    .line 68
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c()V

    .line 69
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    .line 70
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->d(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 71
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    iget v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    aget-byte p0, v0, v1

    and-int/lit16 p0, p0, 0xff

    return p0

    .line 72
    :cond_1
    const-string p0, "Unexpectedly no bytes available for read in buffer."

    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final read([BII)I
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 5
    .line 6
    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 7
    .line 8
    int-to-long v2, v2

    .line 9
    add-long/2addr v0, v2

    .line 10
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 11
    .line 12
    cmp-long v4, v0, v2

    .line 13
    .line 14
    if-ltz v4, :cond_0

    .line 15
    .line 16
    const/4 p0, -0x1

    .line 17
    return p0

    .line 18
    :cond_0
    int-to-long v4, p3

    .line 19
    sub-long/2addr v2, v0

    .line 20
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    long-to-int p3, v0

    .line 25
    const/4 v0, 0x0

    .line 26
    move v1, v0

    .line 27
    :goto_0
    if-lez p3, :cond_2

    .line 28
    .line 29
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->d(Z)Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-eqz v2, :cond_1

    .line 34
    .line 35
    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c:I

    .line 36
    .line 37
    iget v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 38
    .line 39
    sub-int/2addr v2, v3

    .line 40
    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    iget-object v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 45
    .line 46
    iget v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 47
    .line 48
    invoke-static {v3, v4, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 49
    .line 50
    .line 51
    iget v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 52
    .line 53
    add-int/2addr v3, v2

    .line 54
    iput v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 55
    .line 56
    add-int/2addr v1, v2

    .line 57
    add-int/2addr p2, v2

    .line 58
    sub-int/2addr p3, v2

    .line 59
    goto :goto_0

    .line 60
    :cond_1
    const-string p0, "Unexpectedly no bytes available for read in buffer."

    .line 61
    .line 62
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    const/4 p0, 0x0

    .line 66
    return p0

    .line 67
    :cond_2
    return v1
.end method

.method public final seek(J)V
    .locals 8

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 5
    .line 6
    cmp-long v0, p1, v0

    .line 7
    .line 8
    if-gtz v0, :cond_4

    .line 9
    .line 10
    const-wide/16 v0, 0x0

    .line 11
    .line 12
    cmp-long v2, p1, v0

    .line 13
    .line 14
    if-ltz v2, :cond_3

    .line 15
    .line 16
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 17
    .line 18
    cmp-long v4, p1, v2

    .line 19
    .line 20
    iget v5, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c:I

    .line 21
    .line 22
    if-ltz v4, :cond_0

    .line 23
    .line 24
    int-to-long v6, v5

    .line 25
    add-long/2addr v6, v2

    .line 26
    cmp-long v4, p1, v6

    .line 27
    .line 28
    if-gtz v4, :cond_0

    .line 29
    .line 30
    sub-long/2addr p1, v2

    .line 31
    long-to-int p1, p1

    .line 32
    iput p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 33
    .line 34
    return-void

    .line 35
    :cond_0
    iget-boolean v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->p:Z

    .line 36
    .line 37
    if-eqz v2, :cond_1

    .line 38
    .line 39
    iget-object v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 40
    .line 41
    iget-object v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 42
    .line 43
    iget v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 44
    .line 45
    aget v3, v3, v4

    .line 46
    .line 47
    iget-object v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 48
    .line 49
    invoke-virtual {v2, v3, v4}, Lcom/tom_roush/pdfbox/io/ScratchFile;->n(I[B)V

    .line 50
    .line 51
    .line 52
    const/4 v2, 0x0

    .line 53
    iput-boolean v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->p:Z

    .line 54
    .line 55
    :cond_1
    int-to-long v2, v5

    .line 56
    div-long v4, p1, v2

    .line 57
    .line 58
    long-to-int v4, v4

    .line 59
    rem-long v5, p1, v2

    .line 60
    .line 61
    cmp-long v0, v5, v0

    .line 62
    .line 63
    if-nez v0, :cond_2

    .line 64
    .line 65
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 66
    .line 67
    cmp-long v0, p1, v0

    .line 68
    .line 69
    if-nez v0, :cond_2

    .line 70
    .line 71
    add-int/lit8 v4, v4, -0x1

    .line 72
    .line 73
    :cond_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->j:Lcom/tom_roush/pdfbox/io/ScratchFile;

    .line 74
    .line 75
    iget-object v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->q:[I

    .line 76
    .line 77
    aget v1, v1, v4

    .line 78
    .line 79
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/io/ScratchFile;->m(I)[B

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 84
    .line 85
    iput v4, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->l:I

    .line 86
    .line 87
    int-to-long v0, v4

    .line 88
    mul-long/2addr v0, v2

    .line 89
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 90
    .line 91
    sub-long/2addr p1, v0

    .line 92
    long-to-int p1, p1

    .line 93
    iput p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 94
    .line 95
    return-void

    .line 96
    :cond_3
    const-string p0, "Negative seek offset: "

    .line 97
    .line 98
    invoke-static {p1, p2, p0}, Lw9;->g(JLjava/lang/String;)V

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :cond_4
    invoke-static {}, Lw9;->a()V

    .line 103
    .line 104
    .line 105
    return-void
.end method

.method public final write(I)V
    .locals 8

    .line 52
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c()V

    const/4 v0, 0x1

    .line 53
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->d(Z)Z

    .line 54
    iget-object v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    int-to-byte p1, p1

    aput-byte p1, v1, v2

    .line 55
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->p:Z

    .line 56
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    int-to-long v4, v3

    add-long/2addr v4, v0

    iget-wide v6, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    cmp-long p1, v4, v6

    if-lez p1, :cond_0

    int-to-long v2, v3

    add-long/2addr v0, v2

    .line 57
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    :cond_0
    return-void
.end method

.method public final write([B)V
    .locals 2

    const/4 v0, 0x0

    .line 51
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->write([BII)V

    return-void
.end method

.method public final write([BII)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c()V

    .line 2
    .line 3
    .line 4
    :goto_0
    if-lez p3, :cond_0

    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->d(Z)Z

    .line 8
    .line 9
    .line 10
    iget v1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->c:I

    .line 11
    .line 12
    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 13
    .line 14
    sub-int/2addr v1, v2

    .line 15
    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    iget-object v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->n:[B

    .line 20
    .line 21
    iget v3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 22
    .line 23
    invoke-static {p1, p2, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 24
    .line 25
    .line 26
    iget v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 27
    .line 28
    add-int/2addr v2, v1

    .line 29
    iput v2, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 30
    .line 31
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->p:Z

    .line 32
    .line 33
    add-int/2addr p2, v1

    .line 34
    sub-int/2addr p3, v1

    .line 35
    goto :goto_0

    .line 36
    :cond_0
    iget-wide p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->m:J

    .line 37
    .line 38
    iget p3, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->o:I

    .line 39
    .line 40
    int-to-long v0, p3

    .line 41
    add-long/2addr p1, v0

    .line 42
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 43
    .line 44
    cmp-long p3, p1, v0

    .line 45
    .line 46
    if-lez p3, :cond_1

    .line 47
    .line 48
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/io/ScratchFileBuffer;->k:J

    .line 49
    .line 50
    :cond_1
    return-void
.end method
