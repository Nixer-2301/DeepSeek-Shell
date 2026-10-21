.class public final Lbe0;
.super Lf40;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final o:Ljava/io/InputStream;

.field public final p:Ltf;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lf40;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ltf;

    .line 5
    .line 6
    invoke-direct {v0}, Ltf;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lbe0;->p:Ltf;

    .line 10
    .line 11
    iput-object p1, p0, Lbe0;->o:Ljava/io/InputStream;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lf40;->a()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lf40;->m:Z

    .line 6
    .line 7
    iget-object p0, p0, Lbe0;->p:Ltf;

    .line 8
    .line 9
    iget-object v0, p0, Ltf;->c:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 14
    .line 15
    .line 16
    const-wide/16 v0, 0x0

    .line 17
    .line 18
    iput-wide v0, p0, Ltf;->b:J

    .line 19
    .line 20
    return-void
.end method

.method public final read()I
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lf40;->l:I

    .line 3
    .line 4
    iget-wide v0, p0, Lf40;->j:J

    .line 5
    .line 6
    iget-object v2, p0, Lbe0;->p:Ltf;

    .line 7
    .line 8
    iget-wide v3, v2, Ltf;->b:J

    .line 9
    .line 10
    cmp-long v5, v0, v3

    .line 11
    .line 12
    const-wide/16 v6, 0x1

    .line 13
    .line 14
    if-ltz v5, :cond_0

    .line 15
    .line 16
    sub-long/2addr v0, v3

    .line 17
    add-long/2addr v0, v6

    .line 18
    long-to-int v0, v0

    .line 19
    iget-object v1, p0, Lbe0;->o:Ljava/io/InputStream;

    .line 20
    .line 21
    invoke-virtual {v2, v1, v0}, Ltf;->a(Ljava/io/InputStream;I)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-ge v1, v0, :cond_0

    .line 26
    .line 27
    const/4 p0, -0x1

    .line 28
    return p0

    .line 29
    :cond_0
    iget-wide v0, p0, Lf40;->j:J

    .line 30
    .line 31
    invoke-virtual {v2, v0, v1}, Ltf;->b(J)I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-ltz v0, :cond_1

    .line 36
    .line 37
    iget-wide v1, p0, Lf40;->j:J

    .line 38
    .line 39
    add-long/2addr v1, v6

    .line 40
    iput-wide v1, p0, Lf40;->j:J

    .line 41
    .line 42
    :cond_1
    return v0
.end method

.method public final read([BII)I
    .locals 9

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lf40;->l:I

    .line 44
    iget-wide v0, p0, Lf40;->j:J

    .line 45
    iget-object v2, p0, Lbe0;->p:Ltf;

    iget-wide v3, v2, Ltf;->b:J

    cmp-long v5, v0, v3

    if-ltz v5, :cond_0

    sub-long/2addr v0, v3

    int-to-long v3, p3

    add-long/2addr v0, v3

    long-to-int v0, v0

    .line 46
    iget-object v1, p0, Lbe0;->o:Ljava/io/InputStream;

    invoke-virtual {v2, v1, v0}, Ltf;->a(Ljava/io/InputStream;I)I

    .line 47
    :cond_0
    iget-object v3, p0, Lbe0;->p:Ltf;

    iget-wide v4, p0, Lf40;->j:J

    move-object v8, p1

    move v6, p2

    move v7, p3

    invoke-virtual/range {v3 .. v8}, Ltf;->c(JII[B)I

    move-result p1

    if-lez p1, :cond_1

    .line 48
    iget-wide p2, p0, Lf40;->j:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lf40;->j:J

    :cond_1
    return p1
.end method
