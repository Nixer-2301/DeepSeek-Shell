.class public final Lj22;
.super Lcr1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zzl:Lfr1;

.field private static final zzr:Lj22;

.field private static volatile zzs:Las1;


# instance fields
.field private zzb:I

.field private zze:Lmq1;

.field private zzf:Z

.field private zzg:Ljava/lang/String;

.field private zzh:J

.field private zzi:Lhr1;

.field private zzj:Lhr1;

.field private zzk:Ler1;

.field private zzm:Lt22;

.field private zzn:Z

.field private zzo:Z

.field private zzp:Lb22;

.field private zzq:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Luf0;

    .line 2
    .line 3
    const/16 v1, 0x12

    .line 4
    .line 5
    invoke-direct {v0, v1}, Luf0;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lj22;->zzl:Lfr1;

    .line 9
    .line 10
    new-instance v0, Lj22;

    .line 11
    .line 12
    invoke-direct {v0}, Lj22;-><init>()V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lj22;->zzr:Lj22;

    .line 16
    .line 17
    const-class v1, Lj22;

    .line 18
    .line 19
    invoke-static {v1, v0}, Lcr1;->i(Ljava/lang/Class;Lcr1;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcr1;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lmq1;->j:Llq1;

    .line 5
    .line 6
    iput-object v0, p0, Lj22;->zze:Lmq1;

    .line 7
    .line 8
    const-string v0, ""

    .line 9
    .line 10
    iput-object v0, p0, Lj22;->zzg:Ljava/lang/String;

    .line 11
    .line 12
    sget-object v0, Lcs1;->m:Lcs1;

    .line 13
    .line 14
    iput-object v0, p0, Lj22;->zzi:Lhr1;

    .line 15
    .line 16
    iput-object v0, p0, Lj22;->zzj:Lhr1;

    .line 17
    .line 18
    sget-object v0, Ldr1;->m:Ldr1;

    .line 19
    .line 20
    iput-object v0, p0, Lj22;->zzk:Ler1;

    .line 21
    .line 22
    return-void
.end method

.method public static G(Ljava/io/FileInputStream;Ltq1;)Lj22;
    .locals 1

    .line 1
    sget-object v0, Lj22;->zzr:Lj22;

    .line 2
    .line 3
    invoke-static {v0, p0, p1}, Lcr1;->l(Lcr1;Ljava/io/InputStream;Ltq1;)Lcr1;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lj22;

    .line 8
    .line 9
    return-object p0
.end method

.method public static H()Lg22;
    .locals 1

    .line 1
    sget-object v0, Lj22;->zzr:Lj22;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcr1;->d()Lar1;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lg22;

    .line 8
    .line 9
    return-object v0
.end method

.method public static I()Lj22;
    .locals 1

    .line 1
    sget-object v0, Lj22;->zzr:Lj22;

    .line 2
    .line 3
    return-object v0
.end method


# virtual methods
.method public final A()Z
    .locals 0

    .line 1
    iget p0, p0, Lj22;->zzb:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x10

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final B()Lt22;
    .locals 0

    .line 1
    iget-object p0, p0, Lj22;->zzm:Lt22;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Lt22;->u()Lt22;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_0
    return-object p0
.end method

.method public final C()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lj22;->zzn:Z

    .line 2
    .line 3
    return p0
.end method

.method public final D()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lj22;->zzo:Z

    .line 2
    .line 3
    return p0
.end method

.method public final E()Lb22;
    .locals 0

    .line 1
    iget-object p0, p0, Lj22;->zzp:Lb22;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Lb22;->t()Lb22;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_0
    return-object p0
.end method

.method public final F()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lj22;->zzq:Z

    .line 2
    .line 3
    return p0
.end method

.method public final synthetic J(J)V
    .locals 1

    .line 1
    iget v0, p0, Lj22;->zzb:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lj22;->zzb:I

    .line 6
    .line 7
    iput-wide p1, p0, Lj22;->zzh:J

    .line 8
    .line 9
    return-void
.end method

.method public final n(I)Ljava/lang/Object;
    .locals 14

    .line 1
    add-int/lit8 p1, p1, -0x1

    .line 2
    .line 3
    if-eqz p1, :cond_7

    .line 4
    .line 5
    const/4 p0, 0x2

    .line 6
    if-eq p1, p0, :cond_6

    .line 7
    .line 8
    const/4 p0, 0x3

    .line 9
    if-eq p1, p0, :cond_5

    .line 10
    .line 11
    const/4 p0, 0x4

    .line 12
    if-eq p1, p0, :cond_4

    .line 13
    .line 14
    const/4 p0, 0x5

    .line 15
    if-eq p1, p0, :cond_3

    .line 16
    .line 17
    const/4 p0, 0x6

    .line 18
    if-ne p1, p0, :cond_2

    .line 19
    .line 20
    sget-object p0, Lj22;->zzs:Las1;

    .line 21
    .line 22
    if-nez p0, :cond_1

    .line 23
    .line 24
    const-class p1, Lj22;

    .line 25
    .line 26
    monitor-enter p1

    .line 27
    :try_start_0
    sget-object p0, Lj22;->zzs:Las1;

    .line 28
    .line 29
    if-nez p0, :cond_0

    .line 30
    .line 31
    new-instance p0, Lbr1;

    .line 32
    .line 33
    sget-object v0, Lj22;->zzr:Lj22;

    .line 34
    .line 35
    invoke-direct {p0, v0}, Lbr1;-><init>(Lcr1;)V

    .line 36
    .line 37
    .line 38
    sput-object p0, Lj22;->zzs:Las1;

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :catchall_0
    move-exception v0

    .line 42
    move-object p0, v0

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    :goto_0
    monitor-exit p1

    .line 45
    return-object p0

    .line 46
    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    throw p0

    .line 48
    :cond_1
    return-object p0

    .line 49
    :cond_2
    const/4 p0, 0x0

    .line 50
    throw p0

    .line 51
    :cond_3
    sget-object p0, Lj22;->zzr:Lj22;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_4
    new-instance p0, Lg22;

    .line 55
    .line 56
    sget-object p1, Lj22;->zzr:Lj22;

    .line 57
    .line 58
    invoke-direct {p0, p1}, Lar1;-><init>(Lcr1;)V

    .line 59
    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_5
    new-instance p0, Lj22;

    .line 63
    .line 64
    invoke-direct {p0}, Lj22;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_6
    const-string v0, "zzb"

    .line 69
    .line 70
    const-string v1, "zze"

    .line 71
    .line 72
    const-string v2, "zzf"

    .line 73
    .line 74
    const-string v3, "zzg"

    .line 75
    .line 76
    const-string v4, "zzh"

    .line 77
    .line 78
    const-string v5, "zzi"

    .line 79
    .line 80
    const-string v6, "zzj"

    .line 81
    .line 82
    const-string v7, "zzk"

    .line 83
    .line 84
    sget-object v8, Lp23;->a:Lp23;

    .line 85
    .line 86
    const-string v9, "zzm"

    .line 87
    .line 88
    const-string v10, "zzn"

    .line 89
    .line 90
    const-string v11, "zzo"

    .line 91
    .line 92
    const-string v12, "zzp"

    .line 93
    .line 94
    const-string v13, "zzq"

    .line 95
    .line 96
    filled-new-array/range {v0 .. v13}, [Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    sget-object p1, Lj22;->zzr:Lj22;

    .line 101
    .line 102
    const-string v0, "\u0004\u000c\u0000\u0001\u0001\r\u000c\u0000\u0003\u0000\u0001\u100a\u0000\u0002\u1007\u0001\u0003\u1008\u0002\u0004\u1002\u0003\u0005\u001a\u0006\u001a\u0007\u082c\u0008\u1009\u0004\n\u1007\u0005\u000b\u1007\u0006\u000c\u1009\u0007\r\u1007\u0008"

    .line 103
    .line 104
    new-instance v1, Lds1;

    .line 105
    .line 106
    invoke-direct {v1, p1, v0, p0}, Lds1;-><init>(Lr23;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    return-object v1

    .line 110
    :cond_7
    const/4 p0, 0x1

    .line 111
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    return-object p0
.end method

.method public final s()Z
    .locals 1

    .line 1
    iget p0, p0, Lj22;->zzb:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    return v0

    .line 8
    :cond_0
    const/4 p0, 0x0

    .line 9
    return p0
.end method

.method public final t()Lmq1;
    .locals 0

    .line 1
    iget-object p0, p0, Lj22;->zze:Lmq1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final u()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lj22;->zzf:Z

    .line 2
    .line 3
    return p0
.end method

.method public final v()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lj22;->zzg:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final w()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lj22;->zzh:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final x()Lhr1;
    .locals 0

    .line 1
    iget-object p0, p0, Lj22;->zzi:Lhr1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final y()Lhr1;
    .locals 0

    .line 1
    iget-object p0, p0, Lj22;->zzj:Lhr1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final z()Lgr1;
    .locals 1

    .line 1
    new-instance v0, Lgr1;

    .line 2
    .line 3
    iget-object p0, p0, Lj22;->zzk:Ler1;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lgr1;-><init>(Ler1;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method
