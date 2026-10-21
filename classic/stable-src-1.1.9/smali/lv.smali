.class public final Llv;
.super Lc1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Llv;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Llq1;

.field public final l:Llq1;

.field public final m:Z

.field public final n:Z

.field public final o:J

.field public final p:Landroid/accounts/Account;

.field public final q:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lal2;

    .line 2
    .line 3
    const/16 v1, 0x13

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lal2;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Llv;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B[BZZJLandroid/accounts/Account;Z)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p3, :cond_0

    .line 3
    .line 4
    const/4 p3, 0x0

    .line 5
    goto :goto_0

    .line 6
    :cond_0
    array-length v1, p3

    .line 7
    invoke-static {p3, v0, v1}, Lmq1;->k([BII)Llq1;

    .line 8
    .line 9
    .line 10
    move-result-object p3

    .line 11
    :goto_0
    sget-object v1, Lmq1;->j:Llq1;

    .line 12
    .line 13
    array-length v1, p4

    .line 14
    invoke-static {p4, v0, v1}, Lmq1;->k([BII)Llq1;

    .line 15
    .line 16
    .line 17
    move-result-object p4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Llv;->c:Ljava/lang/String;

    .line 22
    .line 23
    iput-object p2, p0, Llv;->j:Ljava/lang/String;

    .line 24
    .line 25
    iput-object p3, p0, Llv;->k:Llq1;

    .line 26
    .line 27
    iput-object p4, p0, Llv;->l:Llq1;

    .line 28
    .line 29
    iput-boolean p5, p0, Llv;->m:Z

    .line 30
    .line 31
    iput-boolean p6, p0, Llv;->n:Z

    .line 32
    .line 33
    iput-wide p7, p0, Llv;->o:J

    .line 34
    .line 35
    iput-object p9, p0, Llv;->p:Landroid/accounts/Account;

    .line 36
    .line 37
    iput-boolean p10, p0, Llv;->q:Z

    .line 38
    .line 39
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    instance-of v0, p1, Llv;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Llv;

    .line 7
    .line 8
    iget-object v0, p0, Llv;->c:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v1, p1, Llv;->c:Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    iget-object v0, p0, Llv;->j:Ljava/lang/String;

    .line 19
    .line 20
    iget-object v1, p1, Llv;->j:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    iget-object v0, p0, Llv;->k:Llq1;

    .line 29
    .line 30
    iget-object v1, p1, Llv;->k:Llq1;

    .line 31
    .line 32
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_1

    .line 37
    .line 38
    iget-object v0, p0, Llv;->l:Llq1;

    .line 39
    .line 40
    iget-object v1, p1, Llv;->l:Llq1;

    .line 41
    .line 42
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    iget-boolean v0, p0, Llv;->m:Z

    .line 49
    .line 50
    iget-boolean v1, p1, Llv;->m:Z

    .line 51
    .line 52
    if-ne v0, v1, :cond_1

    .line 53
    .line 54
    iget-boolean v0, p0, Llv;->n:Z

    .line 55
    .line 56
    iget-boolean v1, p1, Llv;->n:Z

    .line 57
    .line 58
    if-ne v0, v1, :cond_1

    .line 59
    .line 60
    iget-boolean v0, p0, Llv;->q:Z

    .line 61
    .line 62
    iget-boolean v1, p1, Llv;->q:Z

    .line 63
    .line 64
    if-ne v0, v1, :cond_1

    .line 65
    .line 66
    iget-wide v0, p0, Llv;->o:J

    .line 67
    .line 68
    iget-wide v2, p1, Llv;->o:J

    .line 69
    .line 70
    cmp-long v0, v0, v2

    .line 71
    .line 72
    if-nez v0, :cond_1

    .line 73
    .line 74
    iget-object p0, p0, Llv;->p:Landroid/accounts/Account;

    .line 75
    .line 76
    iget-object p1, p1, Llv;->p:Landroid/accounts/Account;

    .line 77
    .line 78
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    if-eqz p0, :cond_1

    .line 83
    .line 84
    const/4 p0, 0x1

    .line 85
    return p0

    .line 86
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 87
    return p0
.end method

.method public final hashCode()I
    .locals 10

    .line 1
    iget-boolean v0, p0, Llv;->m:Z

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object v5

    .line 7
    iget-boolean v0, p0, Llv;->n:Z

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object v6

    .line 13
    iget-boolean v0, p0, Llv;->q:Z

    .line 14
    .line 15
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 16
    .line 17
    .line 18
    move-result-object v7

    .line 19
    iget-wide v0, p0, Llv;->o:J

    .line 20
    .line 21
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 22
    .line 23
    .line 24
    move-result-object v8

    .line 25
    iget-object v9, p0, Llv;->p:Landroid/accounts/Account;

    .line 26
    .line 27
    iget-object v1, p0, Llv;->c:Ljava/lang/String;

    .line 28
    .line 29
    iget-object v2, p0, Llv;->j:Ljava/lang/String;

    .line 30
    .line 31
    iget-object v3, p0, Llv;->k:Llq1;

    .line 32
    .line 33
    iget-object v4, p0, Llv;->l:Llq1;

    .line 34
    .line 35
    filled-new-array/range {v1 .. v9}, [Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 6

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {p1, v0}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    iget-object v2, p0, Llv;->c:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {p1, v1, v2}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    iget-object v2, p0, Llv;->j:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {p1, v1, v2}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    iget-object v1, p0, Llv;->k:Llq1;

    .line 20
    .line 21
    if-nez v1, :cond_0

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    invoke-virtual {v1}, Lmq1;->m()[B

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    :goto_0
    const/4 v2, 0x3

    .line 30
    invoke-static {p1, v2, v1}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 31
    .line 32
    .line 33
    iget-object v1, p0, Llv;->l:Llq1;

    .line 34
    .line 35
    invoke-virtual {v1}, Lmq1;->m()[B

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    const/4 v2, 0x4

    .line 40
    invoke-static {p1, v2, v1}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 41
    .line 42
    .line 43
    const/4 v1, 0x5

    .line 44
    invoke-static {p1, v1, v2}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 45
    .line 46
    .line 47
    iget-boolean v1, p0, Llv;->m:Z

    .line 48
    .line 49
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    .line 51
    .line 52
    const/4 v1, 0x6

    .line 53
    invoke-static {p1, v1, v2}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 54
    .line 55
    .line 56
    iget-boolean v1, p0, Llv;->n:Z

    .line 57
    .line 58
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    .line 60
    .line 61
    const/4 v1, 0x7

    .line 62
    const/16 v3, 0x8

    .line 63
    .line 64
    invoke-static {p1, v1, v3}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 65
    .line 66
    .line 67
    iget-wide v4, p0, Llv;->o:J

    .line 68
    .line 69
    invoke-virtual {p1, v4, v5}, Landroid/os/Parcel;->writeLong(J)V

    .line 70
    .line 71
    .line 72
    iget-object v1, p0, Llv;->p:Landroid/accounts/Account;

    .line 73
    .line 74
    invoke-static {p1, v3, v1, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 75
    .line 76
    .line 77
    const/16 p2, 0x9

    .line 78
    .line 79
    invoke-static {p1, p2, v2}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 80
    .line 81
    .line 82
    iget-boolean p0, p0, Llv;->q:Z

    .line 83
    .line 84
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    .line 86
    .line 87
    invoke-static {p1, v0}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 88
    .line 89
    .line 90
    return-void
.end method
