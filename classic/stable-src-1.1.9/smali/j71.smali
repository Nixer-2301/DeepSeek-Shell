.class public final Lj71;
.super La71;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final b:Lyw0;

.field public final synthetic c:I

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILyw0;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, La71;-><init>(I)V

    iput-object p2, p0, Lj71;->b:Lyw0;

    return-void
.end method

.method public constructor <init>(La80;Lyw0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lj71;->c:I

    .line 3
    .line 4
    const/4 v0, 0x4

    .line 5
    invoke-direct {p0, v0, p2}, Lj71;-><init>(ILyw0;)V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Lj71;->d:Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Lc71;Lyw0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lj71;->c:I

    const/4 v0, 0x3

    .line 12
    invoke-direct {p0, v0, p2}, Lj71;-><init>(ILyw0;)V

    iput-object p1, p0, Lj71;->d:Ljava/lang/Object;

    return-void
.end method

.method private final bridge synthetic h(Lqz0;Z)V
    .locals 0

    .line 1
    return-void
.end method

.method private final bridge synthetic i(Lqz0;Z)V
    .locals 0

    .line 1
    return-void
.end method


# virtual methods
.method public final a(Lr61;)[Lhv;
    .locals 1

    .line 1
    iget v0, p0, Lj71;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lj71;->d:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object p1, p1, Lr61;->n:Ljava/util/HashMap;

    .line 9
    .line 10
    check-cast p0, La80;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    check-cast p0, Lc71;

    .line 17
    .line 18
    if-nez p0, :cond_0

    .line 19
    .line 20
    const/4 p0, 0x0

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    iget-object p0, p0, Lc71;->a:Lb8;

    .line 23
    .line 24
    iget-object p0, p0, Lb8;->l:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, [Lhv;

    .line 27
    .line 28
    :goto_0
    return-object p0

    .line 29
    :pswitch_0
    check-cast p0, Lc71;

    .line 30
    .line 31
    iget-object p0, p0, Lc71;->a:Lb8;

    .line 32
    .line 33
    iget-object p0, p0, Lb8;->l:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast p0, [Lhv;

    .line 36
    .line 37
    return-object p0

    .line 38
    nop

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Lr61;)Z
    .locals 1

    .line 1
    iget v0, p0, Lj71;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lj71;->d:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object p1, p1, Lr61;->n:Ljava/util/HashMap;

    .line 9
    .line 10
    check-cast p0, La80;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    check-cast p0, Lc71;

    .line 17
    .line 18
    if-eqz p0, :cond_0

    .line 19
    .line 20
    iget-object p0, p0, Lc71;->a:Lb8;

    .line 21
    .line 22
    iget-boolean p0, p0, Lb8;->j:Z

    .line 23
    .line 24
    if-eqz p0, :cond_0

    .line 25
    .line 26
    const/4 p0, 0x1

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 p0, 0x0

    .line 29
    :goto_0
    return p0

    .line 30
    :pswitch_0
    check-cast p0, Lc71;

    .line 31
    .line 32
    iget-object p0, p0, Lc71;->a:Lb8;

    .line 33
    .line 34
    iget-boolean p0, p0, Lb8;->j:Z

    .line 35
    .line 36
    return p0

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c(Lcom/google/android/gms/common/api/Status;)V
    .locals 1

    .line 1
    new-instance v0, Lh4;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lh4;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lj71;->b:Lyw0;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lyw0;->c(Ljava/lang/Exception;)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final d(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lj71;->b:Lyw0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lyw0;->c(Ljava/lang/Exception;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final bridge synthetic e(Lqz0;Z)V
    .locals 0

    .line 1
    iget p0, p0, Lj71;->c:I

    .line 2
    .line 3
    return-void
.end method

.method public final f(Lr61;)V
    .locals 1

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lj71;->j(Lr61;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_0
    move-exception p1

    .line 6
    iget-object p0, p0, Lj71;->b:Lyw0;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lyw0;->c(Ljava/lang/Exception;)Z

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :catch_1
    move-exception p1

    .line 13
    invoke-static {p1}, La71;->g(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p0, p1}, Lj71;->c(Lcom/google/android/gms/common/api/Status;)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :catch_2
    move-exception p1

    .line 22
    invoke-static {p1}, La71;->g(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {p0, v0}, Lj71;->c(Lcom/google/android/gms/common/api/Status;)V

    .line 27
    .line 28
    .line 29
    throw p1
.end method

.method public final j(Lr61;)V
    .locals 4

    .line 1
    iget v0, p0, Lj71;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p1, Lr61;->n:Ljava/util/HashMap;

    .line 7
    .line 8
    iget-object v1, p0, Lj71;->d:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, La80;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Lc71;

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    iget-object p1, p1, Lr61;->j:Lzz;

    .line 21
    .line 22
    iget-object p0, p0, Lj71;->b:Lyw0;

    .line 23
    .line 24
    iget-object v1, v0, Lc71;->b:Ly31;

    .line 25
    .line 26
    iget-object v1, v1, Ly31;->j:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v1, Lae;

    .line 29
    .line 30
    iget-object v1, v1, Lae;->c:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Loy2;

    .line 33
    .line 34
    invoke-virtual {v1, p1, p0}, Loy2;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    iget-object p0, v0, Lc71;->a:Lb8;

    .line 38
    .line 39
    iget-object p0, p0, Lb8;->k:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p0, Lpg0;

    .line 42
    .line 43
    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, Lpg0;->b:Ljava/lang/Object;

    .line 45
    .line 46
    iput-object p1, p0, Lpg0;->c:Ljava/lang/Object;

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    iget-object p0, p0, Lj71;->b:Lyw0;

    .line 50
    .line 51
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 52
    .line 53
    iget-object p0, p0, Lyw0;->a:Lwz2;

    .line 54
    .line 55
    invoke-virtual {p0, p1}, Lwz2;->i(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    :goto_0
    return-void

    .line 59
    :pswitch_0
    iget-object v0, p0, Lj71;->d:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v0, Lc71;

    .line 62
    .line 63
    iget-object v1, v0, Lc71;->a:Lb8;

    .line 64
    .line 65
    iget-object v2, p1, Lr61;->j:Lzz;

    .line 66
    .line 67
    iget-object p0, p0, Lj71;->b:Lyw0;

    .line 68
    .line 69
    iget-object v3, v1, Lb8;->m:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast v3, Lae;

    .line 72
    .line 73
    iget-object v3, v3, Lae;->b:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast v3, Liw1;

    .line 76
    .line 77
    invoke-virtual {v3, v2, p0}, Liw1;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    iget-object p0, v1, Lb8;->k:Ljava/lang/Object;

    .line 81
    .line 82
    check-cast p0, Lpg0;

    .line 83
    .line 84
    iget-object p0, p0, Lpg0;->c:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast p0, La80;

    .line 87
    .line 88
    if-eqz p0, :cond_1

    .line 89
    .line 90
    iget-object p1, p1, Lr61;->n:Ljava/util/HashMap;

    .line 91
    .line 92
    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    :cond_1
    return-void

    .line 96
    nop

    .line 97
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
