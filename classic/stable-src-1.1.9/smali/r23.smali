.class public abstract Lr23;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field protected transient zza:I


# virtual methods
.method public final a(Ljava/io/OutputStream;)V
    .locals 2

    .line 1
    check-cast p0, Lcr1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcr1;->g()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sget-boolean v1, Lsq1;->b:Z

    .line 8
    .line 9
    const/16 v1, 0x1000

    .line 10
    .line 11
    if-le v0, v1, :cond_0

    .line 12
    .line 13
    move v0, v1

    .line 14
    :cond_0
    new-instance v1, Lrq1;

    .line 15
    .line 16
    invoke-direct {v1, p1, v0}, Lrq1;-><init>(Ljava/io/OutputStream;I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v1}, Lcr1;->m(Lsq1;)V

    .line 20
    .line 21
    .line 22
    iget p0, v1, Lrq1;->e:I

    .line 23
    .line 24
    if-lez p0, :cond_1

    .line 25
    .line 26
    invoke-virtual {v1}, Lrq1;->D()V

    .line 27
    .line 28
    .line 29
    :cond_1
    return-void
.end method

.method public abstract b(Les1;)I
.end method
