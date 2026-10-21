.class public final Lsr2;
.super Lc1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lsr2;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:J

.field public final j:Llq1;

.field public final k:Llq1;

.field public final l:Llq1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lal2;

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    invoke-direct {v0, v1}, Lal2;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lsr2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(J[B[B[B)V
    .locals 2

    .line 1
    invoke-static {p3}, Lxa2;->f(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    array-length v0, p3

    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {p3, v1, v0}, Lmq1;->k([BII)Llq1;

    .line 7
    .line 8
    .line 9
    move-result-object p3

    .line 10
    invoke-static {p4}, Lxa2;->f(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    array-length v0, p4

    .line 14
    invoke-static {p4, v1, v0}, Lmq1;->k([BII)Llq1;

    .line 15
    .line 16
    .line 17
    move-result-object p4

    .line 18
    invoke-static {p5}, Lxa2;->f(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    array-length v0, p5

    .line 22
    invoke-static {p5, v1, v0}, Lmq1;->k([BII)Llq1;

    .line 23
    .line 24
    .line 25
    move-result-object p5

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-wide p1, p0, Lsr2;->c:J

    .line 30
    .line 31
    invoke-static {p3}, Lxa2;->f(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    iput-object p3, p0, Lsr2;->j:Llq1;

    .line 35
    .line 36
    invoke-static {p4}, Lxa2;->f(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    iput-object p4, p0, Lsr2;->k:Llq1;

    .line 40
    .line 41
    invoke-static {p5}, Lxa2;->f(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    iput-object p5, p0, Lsr2;->l:Llq1;

    .line 45
    .line 46
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    instance-of v0, p1, Lsr2;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Lsr2;

    .line 7
    .line 8
    iget-wide v0, p0, Lsr2;->c:J

    .line 9
    .line 10
    iget-wide v2, p1, Lsr2;->c:J

    .line 11
    .line 12
    cmp-long v0, v0, v2

    .line 13
    .line 14
    if-nez v0, :cond_1

    .line 15
    .line 16
    iget-object v0, p0, Lsr2;->j:Llq1;

    .line 17
    .line 18
    iget-object v1, p1, Lsr2;->j:Llq1;

    .line 19
    .line 20
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    iget-object v0, p0, Lsr2;->k:Llq1;

    .line 27
    .line 28
    iget-object v1, p1, Lsr2;->k:Llq1;

    .line 29
    .line 30
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    iget-object p0, p0, Lsr2;->l:Llq1;

    .line 37
    .line 38
    iget-object p1, p1, Lsr2;->l:Llq1;

    .line 39
    .line 40
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    if-eqz p0, :cond_1

    .line 45
    .line 46
    const/4 p0, 0x1

    .line 47
    return p0

    .line 48
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 49
    return p0
.end method

.method public final hashCode()I
    .locals 3

    .line 1
    iget-wide v0, p0, Lsr2;->c:J

    .line 2
    .line 3
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lsr2;->k:Llq1;

    .line 8
    .line 9
    iget-object v2, p0, Lsr2;->l:Llq1;

    .line 10
    .line 11
    iget-object p0, p0, Lsr2;->j:Llq1;

    .line 12
    .line 13
    filled-new-array {v0, p0, v1, v2}, [Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    const/16 p2, 0x4f45

    .line 2
    .line 3
    invoke-static {p1, p2}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    const/4 v0, 0x1

    .line 8
    const/16 v1, 0x8

    .line 9
    .line 10
    invoke-static {p1, v0, v1}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 11
    .line 12
    .line 13
    iget-wide v0, p0, Lsr2;->c:J

    .line 14
    .line 15
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lsr2;->j:Llq1;

    .line 19
    .line 20
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const/4 v1, 0x2

    .line 25
    invoke-static {p1, v1, v0}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lsr2;->k:Llq1;

    .line 29
    .line 30
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    const/4 v1, 0x3

    .line 35
    invoke-static {p1, v1, v0}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Lsr2;->l:Llq1;

    .line 39
    .line 40
    invoke-virtual {p0}, Lmq1;->m()[B

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    const/4 v0, 0x4

    .line 45
    invoke-static {p1, v0, p0}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 46
    .line 47
    .line 48
    invoke-static {p1, p2}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 49
    .line 50
    .line 51
    return-void
.end method
