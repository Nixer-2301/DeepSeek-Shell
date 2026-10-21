.class public final Lmm0;
.super Lc1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lmm0;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:Llq1;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lzu1;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lzu1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lmm0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 2

    .line 1
    invoke-static {p4}, Lxa2;->f(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    array-length v0, p4

    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {p4, v1, v0}, Lmq1;->k([BII)Llq1;

    .line 7
    .line 8
    .line 9
    move-result-object p4

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    invoke-static {p4}, Lxa2;->f(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iput-object p4, p0, Lmm0;->c:Llq1;

    .line 17
    .line 18
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lmm0;->j:Ljava/lang/String;

    .line 22
    .line 23
    iput-object p2, p0, Lmm0;->k:Ljava/lang/String;

    .line 24
    .line 25
    invoke-static {p3}, Lxa2;->f(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    iput-object p3, p0, Lmm0;->l:Ljava/lang/String;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Lmm0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Lmm0;

    .line 7
    .line 8
    iget-object v0, p0, Lmm0;->c:Llq1;

    .line 9
    .line 10
    iget-object v1, p1, Lmm0;->c:Llq1;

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
    iget-object v0, p0, Lmm0;->j:Ljava/lang/String;

    .line 19
    .line 20
    iget-object v1, p1, Lmm0;->j:Ljava/lang/String;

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
    iget-object v0, p0, Lmm0;->k:Ljava/lang/String;

    .line 29
    .line 30
    iget-object v1, p1, Lmm0;->k:Ljava/lang/String;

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
    iget-object p0, p0, Lmm0;->l:Ljava/lang/String;

    .line 39
    .line 40
    iget-object p1, p1, Lmm0;->l:Ljava/lang/String;

    .line 41
    .line 42
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-eqz p0, :cond_1

    .line 47
    .line 48
    const/4 p0, 0x1

    .line 49
    return p0

    .line 50
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 51
    return p0
.end method

.method public final hashCode()I
    .locals 3

    .line 1
    iget-object v0, p0, Lmm0;->k:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lmm0;->l:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Lmm0;->c:Llq1;

    .line 6
    .line 7
    iget-object p0, p0, Lmm0;->j:Ljava/lang/String;

    .line 8
    .line 9
    filled-new-array {v2, p0, v0, v1}, [Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 8

    .line 1
    iget-object v0, p0, Lmm0;->c:Llq1;

    .line 2
    .line 3
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/16 v1, 0xb

    .line 8
    .line 9
    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    iget-object v3, p0, Lmm0;->j:Ljava/lang/String;

    .line 22
    .line 23
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    iget-object v5, p0, Lmm0;->k:Ljava/lang/String;

    .line 32
    .line 33
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    iget-object p0, p0, Lmm0;->l:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v7

    .line 47
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 48
    .line 49
    .line 50
    move-result v7

    .line 51
    add-int/lit8 v2, v2, 0x2d

    .line 52
    .line 53
    add-int/2addr v2, v4

    .line 54
    add-int/2addr v2, v1

    .line 55
    add-int/2addr v2, v6

    .line 56
    add-int/lit8 v2, v2, 0x12

    .line 57
    .line 58
    add-int/2addr v2, v7

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    add-int/lit8 v2, v2, 0x2

    .line 62
    .line 63
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 64
    .line 65
    .line 66
    const-string v2, "PublicKeyCredentialUserEntity{\n id="

    .line 67
    .line 68
    const-string v4, ", \n name=\'"

    .line 69
    .line 70
    invoke-static {v1, v2, v0, v4, v3}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    const-string v0, "\', \n icon=\'"

    .line 74
    .line 75
    const-string v2, "\', \n displayName=\'"

    .line 76
    .line 77
    invoke-static {v1, v0, v5, v2, p0}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const-string p0, "\'}"

    .line 81
    .line 82
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0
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
    iget-object v0, p0, Lmm0;->c:Llq1;

    .line 8
    .line 9
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {p1, v1, v0}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x3

    .line 18
    iget-object v1, p0, Lmm0;->j:Ljava/lang/String;

    .line 19
    .line 20
    invoke-static {p1, v0, v1}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const/4 v0, 0x4

    .line 24
    iget-object v1, p0, Lmm0;->k:Ljava/lang/String;

    .line 25
    .line 26
    invoke-static {p1, v0, v1}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const/4 v0, 0x5

    .line 30
    iget-object p0, p0, Lmm0;->l:Ljava/lang/String;

    .line 31
    .line 32
    invoke-static {p1, v0, p0}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-static {p1, p2}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 36
    .line 37
    .line 38
    return-void
.end method
