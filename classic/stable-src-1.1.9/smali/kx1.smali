.class public final synthetic Lkx1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ln13;
.implements Lwp2;
.implements Lio0;


# instance fields
.field public final synthetic c:I

.field public final j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lkx1;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lkx1;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lkx1;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljv;

    .line 4
    .line 5
    check-cast p2, Lyw0;

    .line 6
    .line 7
    check-cast p1, Lro2;

    .line 8
    .line 9
    new-instance v0, Luv1;

    .line 10
    .line 11
    const/4 v1, 0x2

    .line 12
    invoke-direct {v0, p0, p2, v1}, Luv1;-><init>(Ljv;Lyw0;I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Ltc;->h()Landroid/os/IInterface;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lnt2;

    .line 20
    .line 21
    invoke-static {}, Lkg2;->a()Lo4;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p0}, Ll61;->l()Landroid/os/Parcel;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    sget-object v1, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 30
    .line 31
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 32
    .line 33
    .line 34
    const/4 v0, 0x1

    .line 35
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 36
    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    invoke-virtual {p1, p2, v0}, Lo4;->writeToParcel(Landroid/os/Parcel;I)V

    .line 40
    .line 41
    .line 42
    const/4 p1, 0x3

    .line 43
    invoke-virtual {p0, p2, p1}, Ll61;->N(Landroid/os/Parcel;I)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public g()Ljava/lang/Object;
    .locals 5

    .line 1
    iget-object p0, p0, Lkx1;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lpb2;

    .line 4
    .line 5
    iget-object v0, p0, Lpb2;->c:Lwp2;

    .line 6
    .line 7
    invoke-interface {v0}, Lwp2;->g()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lk23;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, Lpb2;->b:Lwp2;

    .line 17
    .line 18
    invoke-interface {v1}, Lwp2;->g()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Li02;

    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    iget-object v1, v1, Li02;->a:Lnw1;

    .line 28
    .line 29
    invoke-static {}, Lbc;->b()Lbc;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    new-instance v3, Ly71;

    .line 34
    .line 35
    const/16 v4, 0x1b

    .line 36
    .line 37
    invoke-direct {v3, v1, v4}, Ly71;-><init>(Ljava/lang/Object;I)V

    .line 38
    .line 39
    .line 40
    iput-object v3, v2, Lbc;->d:Ljava/lang/Object;

    .line 41
    .line 42
    sget-object v3, Ltv1;->c:Lhv;

    .line 43
    .line 44
    filled-new-array {v3}, [Lhv;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    iput-object v3, v2, Lbc;->e:Ljava/lang/Object;

    .line 49
    .line 50
    const/4 v3, 0x0

    .line 51
    iput-boolean v3, v2, Lbc;->b:Z

    .line 52
    .line 53
    invoke-virtual {v2}, Lbc;->a()Lbc;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-virtual {v1, v3, v2}, Lb00;->b(ILbc;)Lwz2;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-static {v1}, Li02;->b(Lwz2;)Lm03;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    sget-object v2, Lgt1;->m:Lgt1;

    .line 66
    .line 67
    sget v3, Lo03;->t:I

    .line 68
    .line 69
    new-instance v3, Ln03;

    .line 70
    .line 71
    const-class v4, La02;

    .line 72
    .line 73
    invoke-direct {v3, v1, v4, v2}, Lo03;-><init>(Lg23;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    invoke-static {v0, v3}, Lpm2;->a(Ljava/util/concurrent/Executor;Lw13;)Ljava/util/concurrent/Executor;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    invoke-interface {v1, v3, v2}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 81
    .line 82
    .line 83
    new-instance v1, Ls52;

    .line 84
    .line 85
    const/4 v2, 0x2

    .line 86
    invoke-direct {v1, p0, v2}, Ls52;-><init>(Ljava/lang/Object;I)V

    .line 87
    .line 88
    .line 89
    sget p0, Lj13;->s:I

    .line 90
    .line 91
    new-instance p0, Li13;

    .line 92
    .line 93
    invoke-direct {p0, v3, v1}, Lj13;-><init>(Lg23;Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    invoke-static {v0, p0}, Lpm2;->a(Ljava/util/concurrent/Executor;Lw13;)Ljava/util/concurrent/Executor;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {v3, p0, v1}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 101
    .line 102
    .line 103
    new-instance v1, Lua;

    .line 104
    .line 105
    const/16 v2, 0x19

    .line 106
    .line 107
    invoke-direct {v1, p0, v2}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 108
    .line 109
    .line 110
    invoke-interface {p0, v1, v0}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 111
    .line 112
    .line 113
    return-object p0
.end method

.method public zza()Lg23;
    .locals 8

    .line 1
    iget v0, p0, Lkx1;->c:I

    .line 2
    .line 3
    sget-object v1, Lr13;->c:Lr13;

    .line 4
    .line 5
    iget-object p0, p0, Lkx1;->j:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lav0;

    .line 11
    .line 12
    iget-object v0, p0, Lav0;->d:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, Ll23;

    .line 15
    .line 16
    iget-object v2, p0, Lav0;->b:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v2, Lg23;

    .line 19
    .line 20
    invoke-static {v2}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, Landroid/net/Uri;

    .line 25
    .line 26
    :try_start_0
    invoke-virtual {p0, v2}, Lav0;->b(Landroid/net/Uri;)Lr23;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-static {v2}, Lnm2;->a(Ljava/lang/Object;)Lc23;

    .line 31
    .line 32
    .line 33
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    goto :goto_2

    .line 35
    :catch_0
    move-exception v2

    .line 36
    iget-object v3, p0, Lav0;->f:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v3, Lmp2;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    instance-of v4, v2, Lbe2;

    .line 44
    .line 45
    if-nez v4, :cond_2

    .line 46
    .line 47
    invoke-virtual {v2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    instance-of v4, v4, Lbe2;

    .line 52
    .line 53
    if-eqz v4, :cond_0

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_0
    iget-object v3, v3, Lmp2;->c:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v3, Lek2;

    .line 59
    .line 60
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    instance-of v4, v4, Llr1;

    .line 68
    .line 69
    const/4 v5, 0x5

    .line 70
    if-nez v4, :cond_1

    .line 71
    .line 72
    new-instance v1, Lb23;

    .line 73
    .line 74
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1, v2}, Lx03;->e(Ljava/lang/Throwable;)Z

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_1
    iget-object v3, v3, Lek2;->a:Lr23;

    .line 82
    .line 83
    invoke-static {v3}, Lnm2;->a(Ljava/lang/Object;)Lc23;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    new-instance v4, Lzh2;

    .line 88
    .line 89
    const/4 v6, 0x2

    .line 90
    invoke-direct {v4, p0, v6}, Lzh2;-><init>(Lav0;I)V

    .line 91
    .line 92
    .line 93
    sget v6, Lco2;->a:I

    .line 94
    .line 95
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    new-instance v7, Lh52;

    .line 100
    .line 101
    invoke-direct {v7, v5, v6, v4}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    invoke-static {v3, v7, v0}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 105
    .line 106
    .line 107
    move-result-object v3

    .line 108
    new-instance v4, Ln62;

    .line 109
    .line 110
    const/4 v6, 0x4

    .line 111
    invoke-direct {v4, v2, v6}, Ln62;-><init>(Ljava/lang/Object;I)V

    .line 112
    .line 113
    .line 114
    const-class v2, Ljava/io/IOException;

    .line 115
    .line 116
    invoke-static {v3, v2, v4, v1}, Lnm2;->b(Lg23;Ljava/lang/Class;Lo13;Ljava/util/concurrent/Executor;)Lm03;

    .line 117
    .line 118
    .line 119
    move-result-object v1

    .line 120
    :goto_0
    new-instance v2, Lzh2;

    .line 121
    .line 122
    const/4 v3, 0x1

    .line 123
    invoke-direct {v2, p0, v3}, Lzh2;-><init>(Lav0;I)V

    .line 124
    .line 125
    .line 126
    sget p0, Lco2;->a:I

    .line 127
    .line 128
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    new-instance v3, Lh52;

    .line 133
    .line 134
    invoke-direct {v3, v5, p0, v2}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 135
    .line 136
    .line 137
    invoke-static {v1, v3, v0}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    goto :goto_2

    .line 142
    :cond_2
    :goto_1
    new-instance p0, Lb23;

    .line 143
    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    .line 146
    .line 147
    invoke-virtual {p0, v2}, Lx03;->e(Ljava/lang/Throwable;)Z

    .line 148
    .line 149
    .line 150
    :goto_2
    return-object p0

    .line 151
    :pswitch_0
    check-cast p0, Ljava/util/concurrent/Callable;

    .line 152
    .line 153
    new-instance v0, Lo23;

    .line 154
    .line 155
    invoke-direct {v0, p0}, Lo23;-><init>(Ljava/util/concurrent/Callable;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v1, v0}, Lr13;->execute(Ljava/lang/Runnable;)V

    .line 159
    .line 160
    .line 161
    return-object v0

    .line 162
    nop

    .line 163
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
