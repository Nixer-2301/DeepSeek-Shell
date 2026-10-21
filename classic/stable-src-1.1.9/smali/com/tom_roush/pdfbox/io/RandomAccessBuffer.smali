.class public Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/io/RandomAccess;
.implements Ljava/lang/Cloneable;


# instance fields
.field public c:I

.field public j:Ljava/util/ArrayList;

.field public k:[B

.field public l:J

.field public m:I

.field public n:J

.field public o:I

.field public p:I


# direct methods
.method public constructor <init>([B)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x400

    .line 5
    .line 6
    iput v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 18
    .line 19
    array-length v1, p1

    .line 20
    iput v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 21
    .line 22
    iput-object p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    const-wide/16 v2, 0x0

    .line 28
    .line 29
    iput-wide v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 30
    .line 31
    const/4 p1, 0x0

    .line 32
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 33
    .line 34
    int-to-long v0, v1

    .line 35
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 36
    .line 37
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 38
    .line 39
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 40
    .line 41
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 5
    .line 6
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 7
    .line 8
    cmp-long p0, v0, v2

    .line 9
    .line 10
    if-ltz p0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x1

    .line 13
    return p0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0
.end method

.method public final c()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const-string p0, "RandomAccessBuffer already closed"

    .line 7
    .line 8
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final clone()Ljava/lang/Object;
    .locals 9

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 2
    .line 3
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const/16 v2, 0x400

    .line 9
    .line 10
    iput v2, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    iput-object v2, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 14
    .line 15
    new-instance v3, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v3, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 21
    .line 22
    iput v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 23
    .line 24
    new-array v1, v1, [B

    .line 25
    .line 26
    iput-object v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 27
    .line 28
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    const-wide/16 v3, 0x0

    .line 32
    .line 33
    iput-wide v3, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 34
    .line 35
    const/4 v1, 0x0

    .line 36
    iput v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 37
    .line 38
    iput-wide v3, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 39
    .line 40
    iput v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 41
    .line 42
    iput v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 43
    .line 44
    new-instance v3, Ljava/util/ArrayList;

    .line 45
    .line 46
    iget-object v4, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 47
    .line 48
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 53
    .line 54
    .line 55
    iput-object v3, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 56
    .line 57
    iget-object v3, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    move v5, v1

    .line 64
    :goto_0
    if-ge v5, v4, :cond_0

    .line 65
    .line 66
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    add-int/lit8 v5, v5, 0x1

    .line 71
    .line 72
    check-cast v6, [B

    .line 73
    .line 74
    array-length v7, v6

    .line 75
    new-array v7, v7, [B

    .line 76
    .line 77
    array-length v8, v6

    .line 78
    invoke-static {v6, v1, v7, v1, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 79
    .line 80
    .line 81
    iget-object v6, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 82
    .line 83
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 88
    .line 89
    if-eqz v1, :cond_1

    .line 90
    .line 91
    iget-object v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 92
    .line 93
    const/4 v2, 0x1

    .line 94
    invoke-static {v2, v1}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    check-cast v1, [B

    .line 99
    .line 100
    iput-object v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_1
    iput-object v2, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 104
    .line 105
    :goto_1
    iget-wide v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 106
    .line 107
    iput-wide v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 108
    .line 109
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 110
    .line 111
    iput v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 112
    .line 113
    iget-wide v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 114
    .line 115
    iput-wide v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 116
    .line 117
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 118
    .line 119
    iput v1, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 120
    .line 121
    iget p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 122
    .line 123
    iput p0, v0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 124
    .line 125
    return-object v0
.end method

.method public final close()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 3
    .line 4
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 7
    .line 8
    .line 9
    const-wide/16 v0, 0x0

    .line 10
    .line 11
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    iput v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 15
    .line 16
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 17
    .line 18
    iput v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 19
    .line 20
    return-void
.end method

.method public final d()V
    .locals 2

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 2
    .line 3
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 4
    .line 5
    if-le v0, v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->g()V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 12
    .line 13
    new-array v0, v0, [B

    .line 14
    .line 15
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 16
    .line 17
    iget-object v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 24
    .line 25
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 26
    .line 27
    add-int/lit8 v0, v0, 0x1

    .line 28
    .line 29
    iput v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 30
    .line 31
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 32
    .line 33
    add-int/lit8 v0, v0, 0x1

    .line 34
    .line 35
    iput v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 36
    .line 37
    return-void
.end method

.method public final g()V
    .locals 2

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 2
    .line 3
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 4
    .line 5
    if-eq v0, v1, :cond_0

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    iput v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 9
    .line 10
    iget-object v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 11
    .line 12
    add-int/lit8 v0, v0, 0x1

    .line 13
    .line 14
    iput v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 15
    .line 16
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, [B

    .line 21
    .line 22
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 23
    .line 24
    return-void

    .line 25
    :cond_0
    const-string p0, "No more chunks available, end of buffer reached"

    .line 26
    .line 27
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public final getPosition()J
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 5
    .line 6
    return-wide v0
.end method

.method public final isClosed()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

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
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 5
    .line 6
    return-wide v0
.end method

.method public final m([BII)I
    .locals 6

    .line 1
    int-to-long v0, p3

    .line 2
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 3
    .line 4
    iget-wide v4, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 5
    .line 6
    sub-long/2addr v2, v4

    .line 7
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    long-to-int p3, v0

    .line 12
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 13
    .line 14
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 15
    .line 16
    sub-int/2addr v0, v1

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return p0

    .line 21
    :cond_0
    iget-object v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 22
    .line 23
    if-lt p3, v0, :cond_1

    .line 24
    .line 25
    invoke-static {v2, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    .line 27
    .line 28
    iget p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 29
    .line 30
    add-int/2addr p1, v0

    .line 31
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 32
    .line 33
    iget-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 34
    .line 35
    int-to-long v1, v0

    .line 36
    add-long/2addr p1, v1

    .line 37
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 38
    .line 39
    return v0

    .line 40
    :cond_1
    invoke-static {v2, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 41
    .line 42
    .line 43
    iget p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 44
    .line 45
    add-int/2addr p1, p3

    .line 46
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 47
    .line 48
    iget-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 49
    .line 50
    int-to-long v0, p3

    .line 51
    add-long/2addr p1, v0

    .line 52
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 53
    .line 54
    return p3
.end method

.method public final n(I)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 5
    .line 6
    .line 7
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 8
    .line 9
    int-to-long v2, p1

    .line 10
    sub-long/2addr v0, v2

    .line 11
    invoke-virtual {p0, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->seek(J)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final peek()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->read()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, -0x1

    .line 6
    if-eq v0, v1, :cond_0

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n(I)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return v0
.end method

.method public final read()I
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 5
    .line 6
    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 7
    .line 8
    cmp-long v0, v0, v2

    .line 9
    .line 10
    if-ltz v0, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 14
    .line 15
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 16
    .line 17
    if-lt v0, v1, :cond_2

    .line 18
    .line 19
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 20
    .line 21
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 22
    .line 23
    if-lt v0, v1, :cond_1

    .line 24
    .line 25
    :goto_0
    const/4 p0, -0x1

    .line 26
    return p0

    .line 27
    :cond_1
    iget-object v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 28
    .line 29
    add-int/lit8 v0, v0, 0x1

    .line 30
    .line 31
    iput v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 32
    .line 33
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, [B

    .line 38
    .line 39
    iput-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 40
    .line 41
    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 43
    .line 44
    :cond_2
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 45
    .line 46
    const-wide/16 v2, 0x1

    .line 47
    .line 48
    add-long/2addr v0, v2

    .line 49
    iput-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 50
    .line 51
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 52
    .line 53
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 54
    .line 55
    add-int/lit8 v2, v1, 0x1

    .line 56
    .line 57
    iput v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 58
    .line 59
    aget-byte p0, v0, v1

    .line 60
    .line 61
    and-int/lit16 p0, p0, 0xff

    .line 62
    .line 63
    return p0
.end method

.method public final read([BII)I
    .locals 5

    .line 64
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 65
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    iget-wide v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 66
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m([BII)I

    move-result v0

    :cond_1
    :goto_0
    if-ge v0, p3, :cond_2

    .line 67
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 68
    iget-wide v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 69
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 70
    iget-wide v3, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x7fffffff

    .line 71
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    if-lez v1, :cond_2

    add-int v1, p2, v0

    sub-int v2, p3, v0

    .line 72
    invoke-virtual {p0, p1, v1, v2}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m([BII)I

    move-result v1

    add-int/2addr v0, v1

    .line 73
    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    iget v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    if-ne v1, v2, :cond_1

    .line 74
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->g()V

    goto :goto_0

    :cond_2
    return v0
.end method

.method public final seek(J)V
    .locals 4

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, 0x0

    .line 7
    .line 8
    cmp-long v1, p1, v1

    .line 9
    .line 10
    if-ltz v1, :cond_1

    .line 11
    .line 12
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 13
    .line 14
    iget-wide v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 15
    .line 16
    cmp-long v1, p1, v1

    .line 17
    .line 18
    if-gez v1, :cond_0

    .line 19
    .line 20
    int-to-long v0, v0

    .line 21
    div-long v2, p1, v0

    .line 22
    .line 23
    long-to-int v2, v2

    .line 24
    iput v2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 25
    .line 26
    rem-long/2addr p1, v0

    .line 27
    long-to-int p1, p1

    .line 28
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 29
    .line 30
    iget-object p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 31
    .line 32
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    check-cast p1, [B

    .line 37
    .line 38
    iput-object p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 39
    .line 40
    return-void

    .line 41
    :cond_0
    iget p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->p:I

    .line 42
    .line 43
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->o:I

    .line 44
    .line 45
    iget-object p2, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->j:Ljava/util/ArrayList;

    .line 46
    .line 47
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    check-cast p1, [B

    .line 52
    .line 53
    iput-object p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 54
    .line 55
    iget-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 56
    .line 57
    int-to-long v0, v0

    .line 58
    rem-long/2addr p1, v0

    .line 59
    long-to-int p1, p1

    .line 60
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 61
    .line 62
    return-void

    .line 63
    :cond_1
    const-string p0, "Invalid position "

    .line 64
    .line 65
    invoke-static {p1, p2, p0}, Lw9;->g(JLjava/lang/String;)V

    .line 66
    .line 67
    .line 68
    return-void
.end method

.method public final write(I)V
    .locals 11

    .line 108
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 109
    iget v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    iget v1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    const-string v2, "RandomAccessBuffer overflow"

    const-wide/32 v3, 0x7fffffff

    if-lt v0, v1, :cond_1

    .line 110
    iget-wide v5, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    int-to-long v7, v1

    add-long/2addr v5, v7

    cmp-long v0, v5, v3

    if-gez v0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->d()V

    goto :goto_0

    .line 112
    :cond_0
    invoke-static {v2}, Lky0;->g(Ljava/lang/String;)V

    return-void

    .line 113
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    iget v5, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    int-to-byte p1, p1

    aput-byte p1, v0, v5

    .line 114
    iget-wide v7, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    const-wide/16 v9, 0x1

    add-long/2addr v7, v9

    iput-wide v7, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 115
    iget-wide v9, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    cmp-long p1, v7, v9

    if-lez p1, :cond_2

    .line 116
    iput-wide v7, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    :cond_2
    if-lt v6, v1, :cond_4

    int-to-long v0, v1

    add-long/2addr v7, v0

    cmp-long p1, v7, v3

    if-gez p1, :cond_3

    .line 117
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->d()V

    return-void

    .line 118
    :cond_3
    invoke-static {v2}, Lky0;->g(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public final write([B)V
    .locals 2

    const/4 v0, 0x0

    .line 107
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->write([BII)V

    return-void
.end method

.method public final write([BII)V
    .locals 9

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 5
    .line 6
    int-to-long v2, p3

    .line 7
    add-long/2addr v0, v2

    .line 8
    iget v4, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->c:I

    .line 9
    .line 10
    iget v5, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 11
    .line 12
    sub-int v6, v4, v5

    .line 13
    .line 14
    if-lt p3, v6, :cond_3

    .line 15
    .line 16
    const-wide/32 v7, 0x7fffffff

    .line 17
    .line 18
    .line 19
    cmp-long v0, v0, v7

    .line 20
    .line 21
    if-gtz v0, :cond_2

    .line 22
    .line 23
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 24
    .line 25
    invoke-static {p1, p2, v0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    .line 27
    .line 28
    add-int/2addr p2, v6

    .line 29
    sub-int/2addr p3, v6

    .line 30
    int-to-long v0, p3

    .line 31
    long-to-int p3, v0

    .line 32
    div-int/2addr p3, v4

    .line 33
    const/4 v5, 0x0

    .line 34
    :goto_0
    if-ge v5, p3, :cond_0

    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->d()V

    .line 37
    .line 38
    .line 39
    iget-object v6, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 40
    .line 41
    iget v7, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 42
    .line 43
    invoke-static {p1, p2, v6, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    .line 45
    .line 46
    add-int/2addr p2, v4

    .line 47
    add-int/lit8 v5, v5, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    int-to-long v5, p3

    .line 51
    int-to-long v7, v4

    .line 52
    mul-long/2addr v5, v7

    .line 53
    sub-long/2addr v0, v5

    .line 54
    const-wide/16 v4, 0x0

    .line 55
    .line 56
    cmp-long p3, v0, v4

    .line 57
    .line 58
    if-ltz p3, :cond_4

    .line 59
    .line 60
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->d()V

    .line 61
    .line 62
    .line 63
    if-lez p3, :cond_1

    .line 64
    .line 65
    iget-object p3, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 66
    .line 67
    iget v4, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 68
    .line 69
    long-to-int v5, v0

    .line 70
    invoke-static {p1, p2, p3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    .line 72
    .line 73
    :cond_1
    long-to-int p1, v0

    .line 74
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_2
    const-string p0, "RandomAccessBuffer overflow"

    .line 78
    .line 79
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_3
    iget-object v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->k:[B

    .line 84
    .line 85
    invoke-static {p1, p2, v0, v5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 86
    .line 87
    .line 88
    iget p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 89
    .line 90
    add-int/2addr p1, p3

    .line 91
    iput p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->m:I

    .line 92
    .line 93
    :cond_4
    :goto_1
    iget-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 94
    .line 95
    add-long/2addr p1, v2

    .line 96
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->l:J

    .line 97
    .line 98
    iget-wide v0, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 99
    .line 100
    cmp-long p3, p1, v0

    .line 101
    .line 102
    if-lez p3, :cond_5

    .line 103
    .line 104
    iput-wide p1, p0, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;->n:J

    .line 105
    .line 106
    :cond_5
    return-void
.end method
