.class public final Lup0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lwe0;
.implements Lsc;
.implements Lds0;
.implements Lev;
.implements Lnv0;
.implements Lml0;
.implements Lik;
.implements Lhs0;
.implements Lo80;
.implements Lqx0;
.implements Lo2;
.implements Llw0;
.implements Lmi0;
.implements Lio0;


# static fields
.field public static k:Lup0;

.field public static final l:Lvp0;

.field public static final m:Ljava/lang/Object;

.field public static n:Lup0;

.field public static final o:Ljava/lang/Object;

.field public static volatile p:Lht2;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Lvp0;

    .line 2
    .line 3
    const/4 v4, 0x0

    .line 4
    const/4 v5, 0x0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-direct/range {v0 .. v5}, Lvp0;-><init>(IZZII)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lup0;->l:Lvp0;

    .line 12
    .line 13
    new-instance v0, Ljava/lang/Object;

    .line 14
    .line 15
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 16
    .line 17
    .line 18
    sput-object v0, Lup0;->m:Ljava/lang/Object;

    .line 19
    .line 20
    new-instance v0, Ljava/lang/Object;

    .line 21
    .line 22
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    sput-object v0, Lup0;->o:Ljava/lang/Object;

    .line 26
    .line 27
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Lup0;->c:I

    sparse-switch p1, :sswitch_data_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    .line 113
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/ArrayDeque;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object p1, p0, Lup0;->j:Ljava/lang/Object;

    return-void

    .line 114
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lup0;->j:Ljava/lang/Object;

    return-void

    .line 116
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    new-instance p1, Lij0;

    invoke-direct {p1}, Lij0;-><init>()V

    iput-object p1, p0, Lup0;->j:Ljava/lang/Object;

    return-void

    .line 118
    :sswitch_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lup0;->j:Ljava/lang/Object;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xa -> :sswitch_3
        0x10 -> :sswitch_2
        0x12 -> :sswitch_1
        0x1c -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>(Landroid/content/Context;Ls72;)V
    .locals 4

    const/4 v0, 0x2

    iput v0, p0, Lup0;->c:I

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Ls72;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    invoke-virtual {p2}, Ls72;->s()Ljava/lang/String;

    move-result-object p2

    .line 123
    sget-object v0, Lby1;->a:Ljava/lang/Boolean;

    .line 124
    const-string v0, "#"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 125
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/2addr v1, v2

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 126
    invoke-static {v3, p2, v0, p1}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 127
    :cond_0
    const-string p0, "The passed in package cannot already have a subpackage: "

    invoke-virtual {p0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 128
    :cond_1
    invoke-virtual {p2}, Ls72;->s()Ljava/lang/String;

    move-result-object p1

    .line 129
    :goto_0
    iput-object p1, p0, Lup0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lup0;->c:I

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lt71;

    .line 131
    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 132
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 133
    iput-object v0, p0, Lup0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, Lup0;->c:I

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    new-instance v0, Los;

    invoke-direct {v0, p1}, Los;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Lup0;->j:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 112
    iput p2, p0, Lup0;->c:I

    iput-object p1, p0, Lup0;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lk70;)V
    .locals 1

    const/16 v0, 0x18

    iput v0, p0, Lup0;->c:I

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lup0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ltc;)V
    .locals 1

    const/4 v0, 0x6

    iput v0, p0, Lup0;->c:I

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lup0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ly71;)V
    .locals 2

    const/16 v0, 0x13

    iput v0, p0, Lup0;->c:I

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    new-instance v0, Lor1;

    const/16 v1, 0x10

    invoke-direct {v0, p1, v1}, Lor1;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lup0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ly71;Lcv2;)V
    .locals 1

    const/16 v0, 0x1b

    iput v0, p0, Lup0;->c:I

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lup0;->j:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 5

    .line 1
    const/4 v0, 0x7

    .line 2
    iput v0, p0, Lup0;->c:I

    .line 3
    .line 4
    sget v0, Lle;->a:I

    .line 5
    .line 6
    new-instance v0, Lm;

    .line 7
    .line 8
    invoke-direct {v0, p1}, Lm;-><init>([B)V

    .line 9
    .line 10
    .line 11
    const-string p1, "Malformed content."

    .line 12
    .line 13
    :try_start_0
    invoke-virtual {v0}, Lm;->m()Lv;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-static {v0}, Lqj;->i(Lv;)Lqj;

    .line 18
    .line 19
    .line 20
    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2

    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    :try_start_1
    iget-object v0, v0, Lqj;->j:Lv;

    .line 27
    .line 28
    invoke-static {v0}, Lzs;->i(Lv;)Lzs;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iget-object v1, v0, Lzs;->j:Lyi0;

    .line 33
    .line 34
    iget-object v1, v0, Lzs;->k:Lz;

    .line 35
    .line 36
    iget-object v0, v0, Lzs;->l:Lys;

    .line 37
    .line 38
    iget-object v2, v0, Lys;->j:Ls3;

    .line 39
    .line 40
    new-instance v3, Lie;

    .line 41
    .line 42
    iget-object v4, v0, Lys;->k:Ls;

    .line 43
    .line 44
    iget-object v4, v4, Ls;->c:[B

    .line 45
    .line 46
    invoke-direct {v3, v4}, Lie;-><init>([B)V

    .line 47
    .line 48
    .line 49
    new-instance v4, Ly71;

    .line 50
    .line 51
    iget-object v0, v0, Lys;->c:Lr;

    .line 52
    .line 53
    invoke-direct {v4, v0, v3}, Ly71;-><init>(Lr;Lie;)V

    .line 54
    .line 55
    .line 56
    invoke-static {v1, v2, v4}, Lyx1;->a(Lz;Ls3;Ly71;)Lvn0;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    iput-object v0, p0, Lup0;->j:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    .line 61
    .line 62
    return-void

    .line 63
    :catch_0
    move-exception p0

    .line 64
    goto :goto_0

    .line 65
    :catch_1
    move-exception p0

    .line 66
    goto :goto_1

    .line 67
    :goto_0
    new-instance v0, Lge;

    .line 68
    .line 69
    invoke-direct {v0, p1, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 70
    .line 71
    .line 72
    throw v0

    .line 73
    :goto_1
    new-instance v0, Lge;

    .line 74
    .line 75
    invoke-direct {v0, p1, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 76
    .line 77
    .line 78
    throw v0

    .line 79
    :cond_0
    :try_start_2
    new-instance p0, Lge;

    .line 80
    .line 81
    const-string v0, "No content found."

    .line 82
    .line 83
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 87
    :catch_2
    move-exception p0

    .line 88
    goto :goto_2

    .line 89
    :catch_3
    move-exception p0

    .line 90
    goto :goto_3

    .line 91
    :goto_2
    new-instance v0, Lge;

    .line 92
    .line 93
    invoke-direct {v0, p1, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 94
    .line 95
    .line 96
    throw v0

    .line 97
    :goto_3
    new-instance v0, Lge;

    .line 98
    .line 99
    invoke-direct {v0, p1, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 100
    .line 101
    .line 102
    throw v0

    .line 103
    :catch_4
    move-exception p0

    .line 104
    new-instance p1, Lge;

    .line 105
    .line 106
    const-string v0, "IOException reading content."

    .line 107
    .line 108
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 109
    .line 110
    .line 111
    throw p1
.end method

.method public static declared-synchronized A()Lup0;
    .locals 3

    .line 1
    const-class v0, Lup0;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lup0;->k:Lup0;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lup0;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-direct {v1, v2}, Lup0;-><init>(I)V

    .line 12
    .line 13
    .line 14
    sput-object v1, Lup0;->k:Lup0;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :catchall_0
    move-exception v1

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    :goto_0
    sget-object v1, Lup0;->k:Lup0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    .line 21
    monitor-exit v0

    .line 22
    return-object v1

    .line 23
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    throw v1
.end method

.method public static B()Lup0;
    .locals 4

    .line 1
    sget-object v0, Lup0;->m:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lup0;->n:Lup0;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Landroid/os/HandlerThread;

    .line 9
    .line 10
    const-string v2, "MLHandler"

    .line 11
    .line 12
    const/16 v3, 0x9

    .line 13
    .line 14
    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    new-instance v2, Lup0;

    .line 25
    .line 26
    invoke-direct {v2, v1}, Lup0;-><init>(Landroid/os/Looper;)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lup0;->n:Lup0;

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception v1

    .line 33
    goto :goto_1

    .line 34
    :cond_0
    :goto_0
    sget-object v1, Lup0;->n:Lup0;

    .line 35
    .line 36
    monitor-exit v0

    .line 37
    return-object v1

    .line 38
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    throw v1
.end method

.method public static G(Ljava/util/concurrent/Callable;)Lwz2;
    .locals 4

    .line 1
    new-instance v0, Lyw0;

    .line 2
    .line 3
    invoke-direct {v0}, Lyw0;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ll2;

    .line 7
    .line 8
    const/16 v2, 0x10

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-direct {v1, p0, v0, v2, v3}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 12
    .line 13
    .line 14
    sget-object p0, Lm92;->c:Lm92;

    .line 15
    .line 16
    invoke-virtual {p0, v1}, Lm92;->execute(Ljava/lang/Runnable;)V

    .line 17
    .line 18
    .line 19
    iget-object p0, v0, Lyw0;->a:Lwz2;

    .line 20
    .line 21
    return-object p0
.end method


# virtual methods
.method public C(Ljava/lang/Exception;)V
    .locals 3

    .line 1
    const-string v0, "MediaCodecAudioRenderer"

    .line 2
    .line 3
    const-string v1, "Audio sink error"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lac0;

    .line 11
    .line 12
    iget-object p0, p0, Lac0;->Q0:Lm5;

    .line 13
    .line 14
    iget-object v0, p0, Lm5;->j:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Landroid/os/Handler;

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    new-instance v1, Lg9;

    .line 21
    .line 22
    const/16 v2, 0x8

    .line 23
    .line 24
    invoke-direct {v1, p0, p1, v2}, Lg9;-><init>(Lm5;Ljava/lang/Object;I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 28
    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public D(Lnf;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lcf;

    .line 4
    .line 5
    invoke-static {v0}, Lcf;->a(Lcf;)V

    .line 6
    .line 7
    .line 8
    const-string v0, "CameraCapturer"

    .line 9
    .line 10
    iget-object v1, p0, Lup0;->j:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, Lcf;

    .line 13
    .line 14
    iget v1, v1, Lcf;->s:I

    .line 15
    .line 16
    const/4 v2, 0x3

    .line 17
    const/4 v3, 0x2

    .line 18
    const/4 v4, 0x1

    .line 19
    if-eq v1, v4, :cond_2

    .line 20
    .line 21
    if-eq v1, v3, :cond_1

    .line 22
    .line 23
    if-eq v1, v2, :cond_0

    .line 24
    .line 25
    const-string v1, "null"

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const-string v1, "IN_PROGRESS"

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const-string v1, "PENDING"

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    const-string v1, "IDLE"

    .line 35
    .line 36
    :goto_0
    const-string v5, "Create session done. Switch state: "

    .line 37
    .line 38
    invoke-virtual {v5, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-static {v3, v0, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    iget-object v0, p0, Lup0;->j:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v0, Lcf;

    .line 48
    .line 49
    iget-object v1, v0, Lcf;->c:Landroid/os/Handler;

    .line 50
    .line 51
    iget-object v0, v0, Lcf;->f:Lj3;

    .line 52
    .line 53
    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 54
    .line 55
    .line 56
    iget-object v0, p0, Lup0;->j:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v0, Lcf;

    .line 59
    .line 60
    iget-object v0, v0, Lcf;->k:Ljava/lang/Object;

    .line 61
    .line 62
    monitor-enter v0

    .line 63
    :try_start_0
    iget-object v1, p0, Lup0;->j:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v1, Lcf;

    .line 66
    .line 67
    iget-object v1, v1, Lcf;->i:Lorg/webrtc/videoengine/VideoCaptureAndroid;

    .line 68
    .line 69
    iput-boolean v4, v1, Lorg/webrtc/videoengine/VideoCaptureAndroid;->f:Z

    .line 70
    .line 71
    iget-object v1, v1, Lorg/webrtc/videoengine/VideoCaptureAndroid;->e:Ljava/util/concurrent/CountDownLatch;

    .line 72
    .line 73
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 74
    .line 75
    .line 76
    iget-object v1, p0, Lup0;->j:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast v1, Lcf;

    .line 79
    .line 80
    const/4 v5, 0x0

    .line 81
    iput-boolean v5, v1, Lcf;->l:Z

    .line 82
    .line 83
    iput-object p1, v1, Lcf;->m:Lnf;

    .line 84
    .line 85
    new-instance p1, Lb6;

    .line 86
    .line 87
    iget-object v6, v1, Lcf;->j:Lew0;

    .line 88
    .line 89
    iget-object v7, v1, Lcf;->b:Lof;

    .line 90
    .line 91
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 92
    .line 93
    .line 94
    new-instance v7, Lua;

    .line 95
    .line 96
    invoke-direct {v7, p1, v3}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 97
    .line 98
    .line 99
    iput-object v7, p1, Lb6;->d:Ljava/lang/Object;

    .line 100
    .line 101
    if-eqz v6, :cond_5

    .line 102
    .line 103
    iput-object v6, p1, Lb6;->c:Ljava/lang/Object;

    .line 104
    .line 105
    iput v5, p1, Lb6;->a:I

    .line 106
    .line 107
    iput v5, p1, Lb6;->b:I

    .line 108
    .line 109
    iget-object v6, v6, Lew0;->b:Landroid/os/Handler;

    .line 110
    .line 111
    const-wide/16 v8, 0x7d0

    .line 112
    .line 113
    invoke-virtual {v6, v7, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 114
    .line 115
    .line 116
    iput-object p1, v1, Lcf;->t:Lb6;

    .line 117
    .line 118
    iget-object p1, p0, Lup0;->j:Ljava/lang/Object;

    .line 119
    .line 120
    check-cast p1, Lcf;

    .line 121
    .line 122
    iput-boolean v5, p1, Lcf;->u:Z

    .line 123
    .line 124
    iget-object p1, p1, Lcf;->k:Ljava/lang/Object;

    .line 125
    .line 126
    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 127
    .line 128
    .line 129
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 130
    .line 131
    check-cast p0, Lcf;

    .line 132
    .line 133
    iget p1, p0, Lcf;->s:I

    .line 134
    .line 135
    if-ne p1, v2, :cond_3

    .line 136
    .line 137
    iput v4, p0, Lcf;->s:I

    .line 138
    .line 139
    goto :goto_1

    .line 140
    :catchall_0
    move-exception p0

    .line 141
    goto :goto_2

    .line 142
    :cond_3
    if-ne p1, v3, :cond_4

    .line 143
    .line 144
    iput v4, p0, Lcf;->s:I

    .line 145
    .line 146
    invoke-static {p0}, Lcf;->b(Lcf;)V

    .line 147
    .line 148
    .line 149
    :cond_4
    :goto_1
    monitor-exit v0

    .line 150
    return-void

    .line 151
    :cond_5
    const-string p0, "SurfaceTextureHelper is null"

    .line 152
    .line 153
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    const/4 p0, 0x0

    .line 157
    throw p0

    .line 158
    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    throw p0
.end method

.method public E(ILjava/lang/String;)V
    .locals 6

    .line 1
    const-string p1, "Opening camera failed, retry: "

    .line 2
    .line 3
    const-string v0, "Opening camera failed, passing: "

    .line 4
    .line 5
    iget-object v1, p0, Lup0;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lcf;

    .line 8
    .line 9
    invoke-static {v1}, Lcf;->a(Lcf;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lup0;->j:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lcf;

    .line 15
    .line 16
    iget-object v2, v1, Lcf;->c:Landroid/os/Handler;

    .line 17
    .line 18
    iget-object v1, v1, Lcf;->f:Lj3;

    .line 19
    .line 20
    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lup0;->j:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v1, Lcf;

    .line 26
    .line 27
    iget-object v1, v1, Lcf;->k:Ljava/lang/Object;

    .line 28
    .line 29
    monitor-enter v1

    .line 30
    :try_start_0
    iget-object v2, p0, Lup0;->j:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v2, Lcf;

    .line 33
    .line 34
    iget-object v2, v2, Lcf;->i:Lorg/webrtc/videoengine/VideoCaptureAndroid;

    .line 35
    .line 36
    const/4 v3, 0x0

    .line 37
    iput-boolean v3, v2, Lorg/webrtc/videoengine/VideoCaptureAndroid;->f:Z

    .line 38
    .line 39
    iget-object v2, v2, Lorg/webrtc/videoengine/VideoCaptureAndroid;->e:Ljava/util/concurrent/CountDownLatch;

    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 42
    .line 43
    .line 44
    iget-object v2, p0, Lup0;->j:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v2, Lcf;

    .line 47
    .line 48
    iget v4, v2, Lcf;->r:I

    .line 49
    .line 50
    const/4 v5, 0x1

    .line 51
    sub-int/2addr v4, v5

    .line 52
    iput v4, v2, Lcf;->r:I

    .line 53
    .line 54
    const/4 v2, 0x3

    .line 55
    if-gtz v4, :cond_0

    .line 56
    .line 57
    const-string p1, "CameraCapturer"

    .line 58
    .line 59
    new-instance v4, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p2

    .line 71
    invoke-static {v2, p1, p2}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    iget-object p1, p0, Lup0;->j:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast p1, Lcf;

    .line 77
    .line 78
    iput-boolean v3, p1, Lcf;->l:Z

    .line 79
    .line 80
    iget-object p1, p1, Lcf;->k:Ljava/lang/Object;

    .line 81
    .line 82
    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 83
    .line 84
    .line 85
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 86
    .line 87
    check-cast p0, Lcf;

    .line 88
    .line 89
    iget p1, p0, Lcf;->s:I

    .line 90
    .line 91
    if-eq p1, v5, :cond_1

    .line 92
    .line 93
    iput v5, p0, Lcf;->s:I

    .line 94
    .line 95
    goto :goto_0

    .line 96
    :catchall_0
    move-exception p0

    .line 97
    goto :goto_1

    .line 98
    :cond_0
    const-string v0, "CameraCapturer"

    .line 99
    .line 100
    new-instance v3, Ljava/lang/StringBuilder;

    .line 101
    .line 102
    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    invoke-static {v2, v0, p1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast p0, Lcf;

    .line 118
    .line 119
    const/16 p1, 0x1f4

    .line 120
    .line 121
    invoke-virtual {p0, p1}, Lcf;->d(I)V

    .line 122
    .line 123
    .line 124
    :cond_1
    :goto_0
    monitor-exit v1

    .line 125
    return-void

    .line 126
    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    throw p0
.end method

.method public F()V
    .locals 11

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lj10;

    .line 4
    .line 5
    iget v0, p0, Lj10;->z:I

    .line 6
    .line 7
    add-int/lit8 v0, v0, -0x1

    .line 8
    .line 9
    iput v0, p0, Lj10;->z:I

    .line 10
    .line 11
    if-lez v0, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object v0, p0, Lj10;->B:[Lk20;

    .line 15
    .line 16
    array-length v1, v0

    .line 17
    const/4 v2, 0x0

    .line 18
    move v3, v2

    .line 19
    move v4, v3

    .line 20
    :goto_0
    if-ge v3, v1, :cond_1

    .line 21
    .line 22
    aget-object v5, v0, v3

    .line 23
    .line 24
    invoke-virtual {v5}, Lk20;->c()V

    .line 25
    .line 26
    .line 27
    iget-object v5, v5, Lk20;->Q:Lzy0;

    .line 28
    .line 29
    iget v5, v5, Lzy0;->a:I

    .line 30
    .line 31
    add-int/2addr v4, v5

    .line 32
    add-int/lit8 v3, v3, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    new-array v0, v4, [Lyy0;

    .line 36
    .line 37
    iget-object v1, p0, Lj10;->B:[Lk20;

    .line 38
    .line 39
    array-length v3, v1

    .line 40
    move v4, v2

    .line 41
    move v5, v4

    .line 42
    :goto_1
    if-ge v4, v3, :cond_3

    .line 43
    .line 44
    aget-object v6, v1, v4

    .line 45
    .line 46
    invoke-virtual {v6}, Lk20;->c()V

    .line 47
    .line 48
    .line 49
    iget-object v7, v6, Lk20;->Q:Lzy0;

    .line 50
    .line 51
    iget v7, v7, Lzy0;->a:I

    .line 52
    .line 53
    move v8, v2

    .line 54
    :goto_2
    if-ge v8, v7, :cond_2

    .line 55
    .line 56
    add-int/lit8 v9, v5, 0x1

    .line 57
    .line 58
    invoke-virtual {v6}, Lk20;->c()V

    .line 59
    .line 60
    .line 61
    iget-object v10, v6, Lk20;->Q:Lzy0;

    .line 62
    .line 63
    invoke-virtual {v10, v8}, Lzy0;->a(I)Lyy0;

    .line 64
    .line 65
    .line 66
    move-result-object v10

    .line 67
    aput-object v10, v0, v5

    .line 68
    .line 69
    add-int/lit8 v8, v8, 0x1

    .line 70
    .line 71
    move v5, v9

    .line 72
    goto :goto_2

    .line 73
    :cond_2
    add-int/lit8 v4, v4, 0x1

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_3
    new-instance v1, Lzy0;

    .line 77
    .line 78
    invoke-direct {v1, v0}, Lzy0;-><init>([Lyy0;)V

    .line 79
    .line 80
    .line 81
    iput-object v1, p0, Lj10;->A:Lzy0;

    .line 82
    .line 83
    iget-object v0, p0, Lj10;->y:Lrb0;

    .line 84
    .line 85
    invoke-virtual {v0, p0}, Lrb0;->e(Lid0;)V

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public H()V
    .locals 4

    .line 1
    iget-object v0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayDeque;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-virtual {p0}, Lup0;->J()J

    .line 17
    .line 18
    .line 19
    move-result-wide v1

    .line 20
    new-instance p0, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v3, "data item not completed, stackSize: "

    .line 23
    .line 24
    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string v0, " scope: "

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    new-instance v0, Ljava/io/IOException;

    .line 43
    .line 44
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw v0
.end method

.method public I(J)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lup0;->J()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    cmp-long p0, v0, p1

    .line 6
    .line 7
    if-eqz p0, :cond_2

    .line 8
    .line 9
    const-wide/16 v2, -0x1

    .line 10
    .line 11
    cmp-long p0, v0, v2

    .line 12
    .line 13
    if-eqz p0, :cond_1

    .line 14
    .line 15
    const-wide/16 v2, -0x2

    .line 16
    .line 17
    cmp-long p0, v0, v2

    .line 18
    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    move-wide v0, v2

    .line 23
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    const-string v2, "expected non-string scope or scope "

    .line 26
    .line 27
    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string p1, " but found "

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    new-instance p1, Ljava/io/IOException;

    .line 46
    .line 47
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw p1

    .line 51
    :cond_2
    :goto_0
    return-void
.end method

.method public J()J
    .locals 2

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayDeque;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    const-wide/16 v0, 0x0

    .line 12
    .line 13
    return-wide v0

    .line 14
    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Ljava/lang/Long;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    return-wide v0
.end method

.method public a(J)Lv40;
    .locals 4

    .line 1
    invoke-virtual {p0, p1, p2}, Lup0;->z(J)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    sget-object p0, Lv40;->j:Ls40;

    .line 8
    .line 9
    sget-object p0, Lzn0;->m:Lzn0;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Ljava/util/ArrayList;

    .line 15
    .line 16
    add-int/lit8 v0, v0, -0x1

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Ljk;

    .line 23
    .line 24
    iget-wide v0, p0, Ljk;->d:J

    .line 25
    .line 26
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    cmp-long v2, v0, v2

    .line 32
    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    cmp-long p1, p1, v0

    .line 36
    .line 37
    if-gez p1, :cond_1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    sget-object p0, Lv40;->j:Ls40;

    .line 41
    .line 42
    sget-object p0, Lzn0;->m:Lzn0;

    .line 43
    .line 44
    return-object p0

    .line 45
    :cond_2
    :goto_0
    iget-object p0, p0, Ljk;->a:Lv40;

    .line 46
    .line 47
    return-object p0
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    check-cast p2, Lyw0;

    .line 2
    .line 3
    check-cast p1, Lbx1;

    .line 4
    .line 5
    sget v0, Lnw1;->k:I

    .line 6
    .line 7
    new-instance v0, Luv1;

    .line 8
    .line 9
    invoke-direct {v0, p2}, Luv1;-><init>(Lyw0;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Ltc;->h()Landroid/os/IInterface;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Lzw1;

    .line 17
    .line 18
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Llz1;

    .line 21
    .line 22
    :try_start_0
    invoke-virtual {p0}, Lcr1;->g()I

    .line 23
    .line 24
    .line 25
    move-result p2

    .line 26
    new-array v1, p2, [B

    .line 27
    .line 28
    sget-boolean v2, Lsq1;->b:Z

    .line 29
    .line 30
    new-instance v2, Lqq1;

    .line 31
    .line 32
    invoke-direct {v2, v1, p2}, Lqq1;-><init>([BI)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, v2}, Lcr1;->m(Lsq1;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v2}, Lsq1;->c()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Ll61;->l()Landroid/os/Parcel;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    sget-object p2, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 46
    .line 47
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 51
    .line 52
    .line 53
    const/16 p2, 0x1f

    .line 54
    .line 55
    invoke-virtual {p1, p0, p2}, Ll61;->N(Landroid/os/Parcel;I)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :catch_0
    move-exception p0

    .line 60
    const-class p1, Llz1;

    .line 61
    .line 62
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 67
    .line 68
    .line 69
    move-result p2

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    add-int/lit8 p2, p2, 0x48

    .line 73
    .line 74
    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 75
    .line 76
    .line 77
    const-string p2, "Serializing "

    .line 78
    .line 79
    const-string v1, " to a byte array threw an IOException (should never happen)."

    .line 80
    .line 81
    invoke-static {v0, p2, p1, v1}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-static {p1, p0}, Ls31;->g(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public b(Lhe0;Z)V
    .locals 8

    .line 1
    iget v0, p0, Lup0;->c:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lf5;

    .line 10
    .line 11
    invoke-virtual {p1}, Lhe0;->k()Lhe0;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const/4 v2, 0x1

    .line 16
    if-eq v0, p1, :cond_0

    .line 17
    .line 18
    move v3, v2

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    move v3, v1

    .line 21
    :goto_0
    if-eqz v3, :cond_1

    .line 22
    .line 23
    move-object p1, v0

    .line 24
    :cond_1
    iget-object v4, p0, Lf5;->M:[Le5;

    .line 25
    .line 26
    if-eqz v4, :cond_2

    .line 27
    .line 28
    array-length v5, v4

    .line 29
    goto :goto_1

    .line 30
    :cond_2
    move v5, v1

    .line 31
    :goto_1
    if-ge v1, v5, :cond_4

    .line 32
    .line 33
    aget-object v6, v4, v1

    .line 34
    .line 35
    if-eqz v6, :cond_3

    .line 36
    .line 37
    iget-object v7, v6, Le5;->h:Lhe0;

    .line 38
    .line 39
    if-ne v7, p1, :cond_3

    .line 40
    .line 41
    goto :goto_2

    .line 42
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_4
    const/4 v6, 0x0

    .line 46
    :goto_2
    if-eqz v6, :cond_6

    .line 47
    .line 48
    if-eqz v3, :cond_5

    .line 49
    .line 50
    iget p1, v6, Le5;->a:I

    .line 51
    .line 52
    invoke-virtual {p0, p1, v6, v0}, Lf5;->g(ILe5;Lhe0;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, v6, v2}, Lf5;->j(Le5;Z)V

    .line 56
    .line 57
    .line 58
    goto :goto_3

    .line 59
    :cond_5
    invoke-virtual {p0, v6, p2}, Lf5;->j(Le5;Z)V

    .line 60
    .line 61
    .line 62
    :cond_6
    :goto_3
    return-void

    .line 63
    :pswitch_0
    instance-of v0, p1, Lcv0;

    .line 64
    .line 65
    if-eqz v0, :cond_7

    .line 66
    .line 67
    move-object v0, p1

    .line 68
    check-cast v0, Lcv0;

    .line 69
    .line 70
    iget-object v0, v0, Lcv0;->z:Lhe0;

    .line 71
    .line 72
    invoke-virtual {v0}, Lhe0;->k()Lhe0;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-virtual {v0, v1}, Lhe0;->c(Z)V

    .line 77
    .line 78
    .line 79
    :cond_7
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast p0, Landroidx/appcompat/widget/a;

    .line 82
    .line 83
    iget-object p0, p0, Lwc;->m:Lwe0;

    .line 84
    .line 85
    if-eqz p0, :cond_8

    .line 86
    .line 87
    invoke-interface {p0, p1, p2}, Lwe0;->b(Lhe0;Z)V

    .line 88
    .line 89
    .line 90
    :cond_8
    return-void

    .line 91
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public c(Les0;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lj10;

    .line 4
    .line 5
    iget-object p1, p0, Lj10;->y:Lrb0;

    .line 6
    .line 7
    invoke-virtual {p1, p0}, Lrb0;->c(Les0;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public clear()V
    .locals 0

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public d(Ljs0;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Landroid/content/Intent;

    .line 6
    .line 7
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lup0;->o()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 15
    .line 16
    .line 17
    invoke-virtual {p2}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->getAndroidFlag()I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    or-int/lit8 p0, p0, 0x1

    .line 22
    .line 23
    invoke-static {v0, v1, p1, p0}, Lls0;->a(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    return p0
.end method

.method public f(Lq80;JJZ)V
    .locals 12

    .line 1
    check-cast p1, Lrj0;

    .line 2
    .line 3
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lnu0;

    .line 6
    .line 7
    iget-boolean v0, p0, Lnu0;->j:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    move-wide/from16 v2, p4

    .line 13
    .line 14
    invoke-static {p1, p2, p3, v2, v3}, Lnu0;->a(Lrj0;JJ)Ln80;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object p0, p0, Lnu0;->f:Ljq;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 29
    .line 30
    .line 31
    move-result-wide v8

    .line 32
    new-instance v2, Lbd0;

    .line 33
    .line 34
    const/16 v3, 0x8

    .line 35
    .line 36
    const/4 v4, -0x1

    .line 37
    const/4 v5, 0x0

    .line 38
    const/4 v6, 0x0

    .line 39
    const/4 v7, 0x0

    .line 40
    move-wide v10, v8

    .line 41
    invoke-direct/range {v2 .. v11}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 42
    .line 43
    .line 44
    new-instance v0, Lod0;

    .line 45
    .line 46
    const/4 v1, 0x1

    .line 47
    invoke-direct {v0, p0, p1, v2, v1}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0, v0}, Ljq;->a(Lkj;)V

    .line 51
    .line 52
    .line 53
    return-void
.end method

.method public g(Lq80;JJI)V
    .locals 12

    .line 1
    check-cast p1, Lrj0;

    .line 2
    .line 3
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lnu0;

    .line 6
    .line 7
    iget-boolean v0, p0, Lnu0;->j:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    move-wide/from16 v2, p4

    .line 13
    .line 14
    invoke-static {p1, p2, p3, v2, v3}, Lnu0;->a(Lrj0;JJ)Ln80;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object p0, p0, Lnu0;->f:Ljq;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 29
    .line 30
    .line 31
    move-result-wide v8

    .line 32
    new-instance v2, Lbd0;

    .line 33
    .line 34
    const/16 v3, 0x8

    .line 35
    .line 36
    const/4 v4, -0x1

    .line 37
    const/4 v5, 0x0

    .line 38
    const/4 v6, 0x0

    .line 39
    const/4 v7, 0x0

    .line 40
    move-wide v10, v8

    .line 41
    invoke-direct/range {v2 .. v11}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 42
    .line 43
    .line 44
    new-instance v0, Lnd0;

    .line 45
    .line 46
    move/from16 v1, p6

    .line 47
    .line 48
    invoke-direct {v0, p0, p1, v2, v1}, Lnd0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, v0}, Ljq;->a(Lkj;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method

.method public h(J)J
    .locals 11

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const-wide/high16 v1, -0x8000000000000000L

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    return-wide v1

    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    check-cast v3, Ljk;

    .line 20
    .line 21
    iget-wide v3, v3, Ljk;->b:J

    .line 22
    .line 23
    cmp-long v3, p1, v3

    .line 24
    .line 25
    if-gez v3, :cond_1

    .line 26
    .line 27
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Ljk;

    .line 32
    .line 33
    iget-wide p0, p0, Ljk;->b:J

    .line 34
    .line 35
    return-wide p0

    .line 36
    :cond_1
    const/4 v0, 0x1

    .line 37
    move v3, v0

    .line 38
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    if-ge v3, v4, :cond_4

    .line 48
    .line 49
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    check-cast v4, Ljk;

    .line 54
    .line 55
    iget-wide v7, v4, Ljk;->b:J

    .line 56
    .line 57
    iget-wide v9, v4, Ljk;->b:J

    .line 58
    .line 59
    cmp-long v4, p1, v7

    .line 60
    .line 61
    if-gez v4, :cond_3

    .line 62
    .line 63
    sub-int/2addr v3, v0

    .line 64
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    check-cast p0, Ljk;

    .line 69
    .line 70
    iget-wide v0, p0, Ljk;->d:J

    .line 71
    .line 72
    cmp-long p0, v0, v5

    .line 73
    .line 74
    if-eqz p0, :cond_2

    .line 75
    .line 76
    cmp-long p0, v0, p1

    .line 77
    .line 78
    if-lez p0, :cond_2

    .line 79
    .line 80
    cmp-long p0, v0, v9

    .line 81
    .line 82
    if-gez p0, :cond_2

    .line 83
    .line 84
    return-wide v0

    .line 85
    :cond_2
    return-wide v9

    .line 86
    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_4
    invoke-static {p0}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    check-cast p0, Ljk;

    .line 94
    .line 95
    iget-wide v3, p0, Ljk;->d:J

    .line 96
    .line 97
    cmp-long p0, v3, v5

    .line 98
    .line 99
    if-eqz p0, :cond_5

    .line 100
    .line 101
    cmp-long p0, p1, v3

    .line 102
    .line 103
    if-gez p0, :cond_5

    .line 104
    .line 105
    return-wide v3

    .line 106
    :cond_5
    return-wide v1
.end method

.method public i()Ljava/lang/Object;
    .locals 5

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lk9;

    .line 4
    .line 5
    iget-object v0, p0, Lk9;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Lfq0;

    .line 8
    .line 9
    invoke-virtual {v0}, Lfq0;->b()Landroid/database/sqlite/SQLiteDatabase;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 14
    .line 15
    .line 16
    :try_start_0
    const-string v1, "SELECT distinct t._id, t.backend_name, t.priority, t.extras FROM transport_contexts AS t, events AS e WHERE e.context_id = t._id"

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    new-array v3, v2, [Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {v0, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    sget-object v3, Loy2;->j:Loy2;

    .line 26
    .line 27
    invoke-static {v1, v3}, Lfq0;->n(Landroid/database/Cursor;Ldq0;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Ljava/util/List;

    .line 32
    .line 33
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 37
    .line 38
    .line 39
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_0

    .line 48
    .line 49
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    check-cast v1, Lkb;

    .line 54
    .line 55
    iget-object v3, p0, Lk9;->l:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v3, Lv6;

    .line 58
    .line 59
    const/4 v4, 0x1

    .line 60
    invoke-virtual {v3, v1, v4, v2}, Lv6;->G(Lkb;IZ)V

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    const/4 p0, 0x0

    .line 65
    return-object p0

    .line 66
    :catchall_0
    move-exception p0

    .line 67
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 68
    .line 69
    .line 70
    throw p0
.end method

.method public k(Lyi;)V
    .locals 1

    .line 1
    iget v0, p1, Lyi;->j:I

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Ltc;

    .line 11
    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    move-object p1, p0

    .line 15
    check-cast p1, Lzz;

    .line 16
    .line 17
    iget-object p1, p1, Lzz;->y:Ljava/util/Set;

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    invoke-virtual {p0, v0, p1}, Ltc;->g(Lu20;Ljava/util/Set;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_1
    iget-object p0, p0, Ltc;->o:Lup0;

    .line 25
    .line 26
    if-eqz p0, :cond_2

    .line 27
    .line 28
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p0, Lf00;

    .line 31
    .line 32
    invoke-interface {p0, p1}, Lf00;->i(Lyi;)V

    .line 33
    .line 34
    .line 35
    :cond_2
    return-void
.end method

.method public l()V
    .locals 0

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrx0;

    .line 4
    .line 5
    iget-object p0, p0, Lrx0;->h:Lqx0;

    .line 6
    .line 7
    invoke-interface {p0}, Lqx0;->l()V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public m(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    .line 2
    .line 3
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lcv2;

    .line 6
    .line 7
    iget-object p0, p0, Lcv2;->c:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lyw0;

    .line 10
    .line 11
    iget-object p0, p0, Lyw0;->a:Lwz2;

    .line 12
    .line 13
    invoke-virtual {p0}, Lwz2;->k()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public n(Ljk;J)Z
    .locals 9

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    iget-wide v0, p1, Ljk;->b:J

    .line 6
    .line 7
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    cmp-long v4, v0, v2

    .line 13
    .line 14
    const/4 v5, 0x0

    .line 15
    const/4 v6, 0x1

    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    move v4, v6

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    move v4, v5

    .line 21
    :goto_0
    invoke-static {v4}, Lza2;->f(Z)V

    .line 22
    .line 23
    .line 24
    cmp-long v4, v0, p2

    .line 25
    .line 26
    if-gtz v4, :cond_2

    .line 27
    .line 28
    iget-wide v7, p1, Ljk;->d:J

    .line 29
    .line 30
    cmp-long v2, v7, v2

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    cmp-long v2, p2, v7

    .line 35
    .line 36
    if-gez v2, :cond_2

    .line 37
    .line 38
    :cond_1
    move v2, v6

    .line 39
    goto :goto_1

    .line 40
    :cond_2
    move v2, v5

    .line 41
    :goto_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    sub-int/2addr v3, v6

    .line 46
    :goto_2
    if-ltz v3, :cond_5

    .line 47
    .line 48
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    check-cast v4, Ljk;

    .line 53
    .line 54
    iget-wide v7, v4, Ljk;->b:J

    .line 55
    .line 56
    cmp-long v4, v0, v7

    .line 57
    .line 58
    if-ltz v4, :cond_3

    .line 59
    .line 60
    add-int/2addr v3, v6

    .line 61
    invoke-virtual {p0, v3, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    return v2

    .line 65
    :cond_3
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    check-cast v4, Ljk;

    .line 70
    .line 71
    iget-wide v7, v4, Ljk;->b:J

    .line 72
    .line 73
    cmp-long v4, v7, p2

    .line 74
    .line 75
    if-gtz v4, :cond_4

    .line 76
    .line 77
    move v2, v5

    .line 78
    :cond_4
    add-int/lit8 v3, v3, -0x1

    .line 79
    .line 80
    goto :goto_2

    .line 81
    :cond_5
    invoke-virtual {p0, v5, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    return v2
.end method

.method public o()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lorg/mozilla/gecko/process/c;

    .line 4
    .line 5
    iget-object v0, p0, Lks0;->b:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 6
    .line 7
    iget-object p0, p0, Lks0;->c:Ljava/lang/String;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    const-string p0, ""

    .line 12
    .line 13
    :cond_0
    filled-new-array {p0}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-static {v0, p0}, Lsb2;->a(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public onRelease()V
    .locals 0

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrx0;

    .line 4
    .line 5
    iget-object p0, p0, Lrx0;->h:Lqx0;

    .line 6
    .line 7
    invoke-interface {p0}, Lqx0;->onRelease()V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public p()V
    .locals 1

    .line 1
    const-string p0, "DIAGNOSTIC_PROFILE_IS_COMPRESSED"

    .line 2
    .line 3
    const-string v0, "ProfileInstaller"

    .line 4
    .line 5
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public q(Lq80;JJ)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    check-cast v1, Lrj0;

    .line 6
    .line 7
    iget-object v2, v0, Lup0;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Lnu0;

    .line 10
    .line 11
    iget-boolean v2, v2, Lnu0;->j:Z

    .line 12
    .line 13
    if-nez v2, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    iget-object v2, v1, Lrj0;->f:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v2, Llu0;

    .line 19
    .line 20
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    iget-object v3, v0, Lup0;->j:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v3, Lnu0;

    .line 26
    .line 27
    iput-object v2, v3, Lnu0;->g:Llu0;

    .line 28
    .line 29
    iget-object v3, v3, Lnu0;->c:Ltw0;

    .line 30
    .line 31
    new-instance v4, Ll7;

    .line 32
    .line 33
    const/16 v5, 0x1b

    .line 34
    .line 35
    invoke-direct {v4, v5, v0, v2}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v3, v4}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 39
    .line 40
    .line 41
    iget-object v3, v0, Lup0;->j:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v3, Lnu0;

    .line 44
    .line 45
    iget-object v4, v3, Lnu0;->d:Landroid/net/Uri;

    .line 46
    .line 47
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    iget-object v5, v2, Llu0;->c:Landroid/net/Uri;

    .line 51
    .line 52
    const/4 v6, 0x0

    .line 53
    if-nez v5, :cond_1

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_1
    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    if-eqz v7, :cond_2

    .line 61
    .line 62
    invoke-static {v7}, Lce2;->a(Ljava/lang/String;)[I

    .line 63
    .line 64
    .line 65
    move-result-object v7

    .line 66
    aget v7, v7, v6

    .line 67
    .line 68
    const/4 v8, -0x1

    .line 69
    if-eq v7, v8, :cond_2

    .line 70
    .line 71
    move-object v4, v5

    .line 72
    goto :goto_0

    .line 73
    :cond_2
    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    invoke-static {v4, v5}, Lce2;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    :goto_0
    iput-object v4, v3, Lnu0;->d:Landroid/net/Uri;

    .line 86
    .line 87
    iget-wide v2, v2, Llu0;->b:J

    .line 88
    .line 89
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    cmp-long v7, v2, v4

    .line 95
    .line 96
    if-eqz v7, :cond_3

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :cond_3
    const-wide/32 v2, 0x493e0

    .line 100
    .line 101
    .line 102
    :goto_1
    iget-object v7, v0, Lup0;->j:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v7, Lnu0;

    .line 105
    .line 106
    iget-object v7, v7, Lnu0;->h:Ltw0;

    .line 107
    .line 108
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 109
    .line 110
    .line 111
    iget-object v8, v0, Lup0;->j:Ljava/lang/Object;

    .line 112
    .line 113
    check-cast v8, Lnu0;

    .line 114
    .line 115
    new-instance v9, Lmu0;

    .line 116
    .line 117
    invoke-direct {v9, v8, v6}, Lmu0;-><init>(Lnu0;I)V

    .line 118
    .line 119
    .line 120
    iget-object v7, v7, Ltw0;->a:Landroid/os/Handler;

    .line 121
    .line 122
    invoke-virtual {v7, v9, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 123
    .line 124
    .line 125
    move-wide/from16 v2, p2

    .line 126
    .line 127
    move-wide/from16 v7, p4

    .line 128
    .line 129
    invoke-static {v1, v2, v3, v7, v8}, Lnu0;->a(Lrj0;JJ)Ln80;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    iget-object v0, v0, Lup0;->j:Ljava/lang/Object;

    .line 134
    .line 135
    check-cast v0, Lnu0;

    .line 136
    .line 137
    iget-object v0, v0, Lnu0;->f:Ljq;

    .line 138
    .line 139
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 140
    .line 141
    .line 142
    invoke-static {v4, v5}, Lb11;->T(J)J

    .line 143
    .line 144
    .line 145
    move-result-wide v13

    .line 146
    new-instance v7, Lbd0;

    .line 147
    .line 148
    const/16 v8, 0x8

    .line 149
    .line 150
    const/4 v9, -0x1

    .line 151
    const/4 v10, 0x0

    .line 152
    const/4 v11, 0x0

    .line 153
    const/4 v12, 0x0

    .line 154
    move-wide v15, v13

    .line 155
    invoke-direct/range {v7 .. v16}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 156
    .line 157
    .line 158
    new-instance v2, Lod0;

    .line 159
    .line 160
    invoke-direct {v2, v0, v1, v7, v6}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v0, v2}, Ljq;->a(Lkj;)V

    .line 164
    .line 165
    .line 166
    return-void
.end method

.method public r(ILjava/lang/Object;)V
    .locals 3

    .line 1
    packed-switch p1, :pswitch_data_0

    .line 2
    .line 3
    .line 4
    :pswitch_0
    const-string v0, ""

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :pswitch_1
    const-string v0, "RESULT_DELETE_SKIP_FILE_SUCCESS"

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :pswitch_2
    const-string v0, "RESULT_INSTALL_SKIP_FILE_SUCCESS"

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :pswitch_3
    const-string v0, "RESULT_PARSE_EXCEPTION"

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :pswitch_4
    const-string v0, "RESULT_IO_EXCEPTION"

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :pswitch_5
    const-string v0, "RESULT_BASELINE_PROFILE_NOT_FOUND"

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :pswitch_6
    const-string v0, "RESULT_DESIRED_FORMAT_UNSUPPORTED"

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :pswitch_7
    const-string v0, "RESULT_NOT_WRITABLE"

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :pswitch_8
    const-string v0, "RESULT_UNSUPPORTED_ART_VERSION"

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :pswitch_9
    const-string v0, "RESULT_ALREADY_INSTALLED"

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :pswitch_a
    const-string v0, "RESULT_INSTALL_SUCCESS"

    .line 35
    .line 36
    :goto_0
    const/4 v1, 0x6

    .line 37
    const-string v2, "ProfileInstaller"

    .line 38
    .line 39
    if-eq p1, v1, :cond_0

    .line 40
    .line 41
    const/4 v1, 0x7

    .line 42
    if-eq p1, v1, :cond_0

    .line 43
    .line 44
    const/16 v1, 0x8

    .line 45
    .line 46
    if-eq p1, v1, :cond_0

    .line 47
    .line 48
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_0
    check-cast p2, Ljava/lang/Throwable;

    .line 53
    .line 54
    invoke-static {v2, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    .line 56
    .line 57
    :goto_1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast p0, Landroidx/profileinstaller/ProfileInstallReceiver;

    .line 60
    .line 61
    invoke-virtual {p0, p1}, Landroid/content/BroadcastReceiver;->setResultCode(I)V

    .line 62
    .line 63
    .line 64
    return-void

    .line 65
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public s(J)J
    .locals 7

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    if-nez v0, :cond_7

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Ljk;

    .line 22
    .line 23
    iget-wide v3, v0, Ljk;->b:J

    .line 24
    .line 25
    cmp-long v0, p1, v3

    .line 26
    .line 27
    if-gez v0, :cond_0

    .line 28
    .line 29
    goto :goto_2

    .line 30
    :cond_0
    const/4 v0, 0x1

    .line 31
    move v3, v0

    .line 32
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-ge v3, v4, :cond_4

    .line 37
    .line 38
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    check-cast v4, Ljk;

    .line 43
    .line 44
    iget-wide v4, v4, Ljk;->b:J

    .line 45
    .line 46
    cmp-long v6, p1, v4

    .line 47
    .line 48
    if-nez v6, :cond_1

    .line 49
    .line 50
    return-wide v4

    .line 51
    :cond_1
    if-gez v6, :cond_3

    .line 52
    .line 53
    sub-int/2addr v3, v0

    .line 54
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, Ljk;

    .line 59
    .line 60
    iget-wide v3, p0, Ljk;->d:J

    .line 61
    .line 62
    cmp-long v0, v3, v1

    .line 63
    .line 64
    if-eqz v0, :cond_2

    .line 65
    .line 66
    cmp-long p1, v3, p1

    .line 67
    .line 68
    if-gtz p1, :cond_2

    .line 69
    .line 70
    return-wide v3

    .line 71
    :cond_2
    iget-wide p0, p0, Ljk;->b:J

    .line 72
    .line 73
    return-wide p0

    .line 74
    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_4
    invoke-static {p0}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    check-cast p0, Ljk;

    .line 82
    .line 83
    iget-wide v3, p0, Ljk;->d:J

    .line 84
    .line 85
    cmp-long v0, v3, v1

    .line 86
    .line 87
    if-eqz v0, :cond_6

    .line 88
    .line 89
    cmp-long p1, p1, v3

    .line 90
    .line 91
    if-gez p1, :cond_5

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_5
    return-wide v3

    .line 95
    :cond_6
    :goto_1
    iget-wide p0, p0, Ljk;->b:J

    .line 96
    .line 97
    return-wide p0

    .line 98
    :cond_7
    :goto_2
    return-wide v1
.end method

.method public t([BIILkj;)V
    .locals 11

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lij0;

    .line 4
    .line 5
    add-int/2addr p3, p2

    .line 6
    invoke-virtual {p0, p3, p1}, Lij0;->D(I[B)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p2}, Lij0;->F(I)V

    .line 10
    .line 11
    .line 12
    new-instance v5, Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 15
    .line 16
    .line 17
    :goto_0
    invoke-virtual {p0}, Lij0;->a()I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-lez p1, :cond_8

    .line 22
    .line 23
    invoke-virtual {p0}, Lij0;->a()I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    const/4 p2, 0x0

    .line 28
    const/4 p3, 0x1

    .line 29
    const/16 v0, 0x8

    .line 30
    .line 31
    if-lt p1, v0, :cond_0

    .line 32
    .line 33
    move p1, p3

    .line 34
    goto :goto_1

    .line 35
    :cond_0
    move p1, p2

    .line 36
    :goto_1
    const-string v1, "Incomplete Mp4Webvtt Top Level box header found."

    .line 37
    .line 38
    invoke-static {v1, p1}, Lza2;->e(Ljava/lang/String;Z)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0}, Lij0;->l()I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    invoke-virtual {p0}, Lij0;->l()I

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    const v2, 0x76747463

    .line 50
    .line 51
    .line 52
    if-ne v1, v2, :cond_7

    .line 53
    .line 54
    add-int/lit8 p1, p1, -0x8

    .line 55
    .line 56
    const/4 v1, 0x0

    .line 57
    move-object v2, v1

    .line 58
    move-object v3, v2

    .line 59
    :cond_1
    :goto_2
    if-lez p1, :cond_4

    .line 60
    .line 61
    if-lt p1, v0, :cond_2

    .line 62
    .line 63
    move v4, p3

    .line 64
    goto :goto_3

    .line 65
    :cond_2
    move v4, p2

    .line 66
    :goto_3
    const-string v6, "Incomplete vtt cue box header found."

    .line 67
    .line 68
    invoke-static {v6, v4}, Lza2;->e(Ljava/lang/String;Z)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0}, Lij0;->l()I

    .line 72
    .line 73
    .line 74
    move-result v4

    .line 75
    invoke-virtual {p0}, Lij0;->l()I

    .line 76
    .line 77
    .line 78
    move-result v6

    .line 79
    add-int/lit8 p1, p1, -0x8

    .line 80
    .line 81
    sub-int/2addr v4, v0

    .line 82
    iget-object v7, p0, Lij0;->a:[B

    .line 83
    .line 84
    iget v8, p0, Lij0;->b:I

    .line 85
    .line 86
    sget-object v9, Lb11;->a:Ljava/lang/String;

    .line 87
    .line 88
    new-instance v9, Ljava/lang/String;

    .line 89
    .line 90
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 91
    .line 92
    invoke-direct {v9, v7, v8, v4, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p0, v4}, Lij0;->G(I)V

    .line 96
    .line 97
    .line 98
    sub-int/2addr p1, v4

    .line 99
    const v4, 0x73747467

    .line 100
    .line 101
    .line 102
    if-ne v6, v4, :cond_3

    .line 103
    .line 104
    new-instance v3, Lm41;

    .line 105
    .line 106
    invoke-direct {v3}, Lm41;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-static {v9, v3}, Ln41;->e(Ljava/lang/String;Lm41;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v3}, Lm41;->a()Lfk;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    goto :goto_2

    .line 117
    :cond_3
    const v4, 0x7061796c

    .line 118
    .line 119
    .line 120
    if-ne v6, v4, :cond_1

    .line 121
    .line 122
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 127
    .line 128
    invoke-static {v1, v2, v4}, Ln41;->f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Landroid/text/SpannedString;

    .line 129
    .line 130
    .line 131
    move-result-object v2

    .line 132
    goto :goto_2

    .line 133
    :cond_4
    if-nez v2, :cond_5

    .line 134
    .line 135
    const-string v2, ""

    .line 136
    .line 137
    :cond_5
    if-eqz v3, :cond_6

    .line 138
    .line 139
    iput-object v2, v3, Lfk;->a:Ljava/lang/CharSequence;

    .line 140
    .line 141
    iput-object v1, v3, Lfk;->b:Landroid/graphics/Bitmap;

    .line 142
    .line 143
    invoke-virtual {v3}, Lfk;->a()Lgk;

    .line 144
    .line 145
    .line 146
    move-result-object p1

    .line 147
    goto :goto_4

    .line 148
    :cond_6
    sget-object p1, Ln41;->a:Ljava/util/regex/Pattern;

    .line 149
    .line 150
    new-instance p1, Lm41;

    .line 151
    .line 152
    invoke-direct {p1}, Lm41;-><init>()V

    .line 153
    .line 154
    .line 155
    iput-object v2, p1, Lm41;->c:Ljava/lang/CharSequence;

    .line 156
    .line 157
    invoke-virtual {p1}, Lm41;->a()Lfk;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    invoke-virtual {p1}, Lfk;->a()Lgk;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    :goto_4
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    .line 167
    .line 168
    goto/16 :goto_0

    .line 169
    .line 170
    :cond_7
    add-int/lit8 p1, p1, -0x8

    .line 171
    .line 172
    invoke-virtual {p0, p1}, Lij0;->G(I)V

    .line 173
    .line 174
    .line 175
    goto/16 :goto_0

    .line 176
    .line 177
    :cond_8
    new-instance v0, Ljk;

    .line 178
    .line 179
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    invoke-direct/range {v0 .. v5}, Ljk;-><init>(JJLjava/util/List;)V

    .line 190
    .line 191
    .line 192
    invoke-interface {p4, v0}, Lkj;->accept(Ljava/lang/Object;)V

    .line 193
    .line 194
    .line 195
    return-void
.end method

.method public u()V
    .locals 0

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrx0;

    .line 4
    .line 5
    invoke-virtual {p0}, Lrx0;->a()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public v(Lq80;JJLjava/io/IOException;I)Ll80;
    .locals 11

    .line 1
    move-object/from16 v0, p6

    .line 2
    .line 3
    sget-object v1, Lv6;->p:Ll80;

    .line 4
    .line 5
    check-cast p1, Lrj0;

    .line 6
    .line 7
    iget-object v2, p0, Lup0;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Lnu0;

    .line 10
    .line 11
    iget-boolean v3, v2, Lnu0;->j:Z

    .line 12
    .line 13
    if-nez v3, :cond_0

    .line 14
    .line 15
    return-object v1

    .line 16
    :cond_0
    instance-of v3, v0, Ls20;

    .line 17
    .line 18
    if-eqz v3, :cond_1

    .line 19
    .line 20
    move-object v3, v0

    .line 21
    check-cast v3, Ls20;

    .line 22
    .line 23
    iget v3, v3, Ls20;->k:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    const v3, 0x7fffffff

    .line 27
    .line 28
    .line 29
    :goto_0
    const/16 v4, 0x19a

    .line 30
    .line 31
    const/4 v5, 0x0

    .line 32
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    if-ne v3, v4, :cond_2

    .line 38
    .line 39
    iget-object v3, v2, Lnu0;->i:Lv6;

    .line 40
    .line 41
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    const/4 v4, 0x0

    .line 45
    invoke-virtual {v3, v4}, Lv6;->E(Lk20;)V

    .line 46
    .line 47
    .line 48
    iget-object v3, v2, Lnu0;->h:Ltw0;

    .line 49
    .line 50
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v3}, Ltw0;->e()V

    .line 54
    .line 55
    .line 56
    move-wide v8, v6

    .line 57
    goto :goto_1

    .line 58
    :cond_2
    const/16 v4, 0x1ad

    .line 59
    .line 60
    const-wide/32 v8, 0x493e0

    .line 61
    .line 62
    .line 63
    if-ne v3, v4, :cond_3

    .line 64
    .line 65
    iget-object v3, p1, Lrj0;->d:Liu0;

    .line 66
    .line 67
    iget-object v3, v3, Liu0;->d:Ljava/util/Map;

    .line 68
    .line 69
    const-string v4, "Retry-After"

    .line 70
    .line 71
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v3

    .line 75
    check-cast v3, Ljava/util/List;

    .line 76
    .line 77
    if-eqz v3, :cond_4

    .line 78
    .line 79
    :try_start_0
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    check-cast v3, Ljava/lang/String;

    .line 84
    .line 85
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 86
    .line 87
    .line 88
    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    const-wide/16 v8, 0x3e8

    .line 90
    .line 91
    mul-long/2addr v8, v3

    .line 92
    goto :goto_1

    .line 93
    :catch_0
    const-string v3, "SteeringManifestTracker"

    .line 94
    .line 95
    const-string v4, "Retry-After header string doesn\'t contain a parsable long"

    .line 96
    .line 97
    invoke-static {v3, v4}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    goto :goto_1

    .line 101
    :cond_3
    iget-object v3, v2, Lnu0;->g:Llu0;

    .line 102
    .line 103
    if-eqz v3, :cond_4

    .line 104
    .line 105
    iget-wide v3, v3, Llu0;->b:J

    .line 106
    .line 107
    cmp-long v10, v3, v6

    .line 108
    .line 109
    if-eqz v10, :cond_4

    .line 110
    .line 111
    move-wide v8, v3

    .line 112
    :cond_4
    :goto_1
    cmp-long v3, v8, v6

    .line 113
    .line 114
    const/4 v4, 0x1

    .line 115
    if-eqz v3, :cond_5

    .line 116
    .line 117
    iget-object v6, v2, Lnu0;->h:Ltw0;

    .line 118
    .line 119
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 120
    .line 121
    .line 122
    new-instance v7, Lmu0;

    .line 123
    .line 124
    invoke-direct {v7, v2, v4}, Lmu0;-><init>(Lnu0;I)V

    .line 125
    .line 126
    .line 127
    iget-object v6, v6, Ltw0;->a:Landroid/os/Handler;

    .line 128
    .line 129
    invoke-virtual {v6, v7, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 130
    .line 131
    .line 132
    :cond_5
    if-nez v3, :cond_6

    .line 133
    .line 134
    move v5, v4

    .line 135
    :cond_6
    iget-object v3, v2, Lnu0;->c:Ltw0;

    .line 136
    .line 137
    new-instance v4, Lh9;

    .line 138
    .line 139
    invoke-direct {v4, p0, v0, v5}, Lh9;-><init>(Lup0;Ljava/io/IOException;Z)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {v3, v4}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 143
    .line 144
    .line 145
    move-wide v6, p4

    .line 146
    invoke-static {p1, p2, p3, v6, v7}, Lnu0;->a(Lrj0;JJ)Ln80;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    iget-object p1, v2, Lnu0;->f:Ljq;

    .line 151
    .line 152
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 153
    .line 154
    .line 155
    const/16 v2, 0x8

    .line 156
    .line 157
    invoke-virtual {p1, p0, v2, v0, v5}, Ljq;->b(Ln80;ILjava/io/IOException;Z)V

    .line 158
    .line 159
    .line 160
    return-object v1
.end method

.method public w(Lhe0;)Z
    .locals 1

    .line 1
    iget v0, p0, Lup0;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lf5;

    .line 9
    .line 10
    invoke-virtual {p1}, Lhe0;->k()Lhe0;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    if-ne p1, v0, :cond_0

    .line 15
    .line 16
    iget-boolean v0, p0, Lf5;->G:Z

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    iget-object v0, p0, Lf5;->n:Landroid/view/Window;

    .line 21
    .line 22
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    iget-boolean p0, p0, Lf5;->R:Z

    .line 29
    .line 30
    if-nez p0, :cond_0

    .line 31
    .line 32
    const/16 p0, 0x6c

    .line 33
    .line 34
    invoke-interface {v0, p0, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 35
    .line 36
    .line 37
    :cond_0
    const/4 p0, 0x1

    .line 38
    return p0

    .line 39
    :pswitch_0
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p0, Landroidx/appcompat/widget/a;

    .line 42
    .line 43
    iget-object v0, p0, Lwc;->k:Lhe0;

    .line 44
    .line 45
    if-ne p1, v0, :cond_1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_1
    move-object v0, p1

    .line 49
    check-cast v0, Lcv0;

    .line 50
    .line 51
    iget-object v0, v0, Lcv0;->A:Lke0;

    .line 52
    .line 53
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    iget-object p0, p0, Lwc;->m:Lwe0;

    .line 57
    .line 58
    if-eqz p0, :cond_2

    .line 59
    .line 60
    invoke-interface {p0, p1}, Lwe0;->w(Lhe0;)Z

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    goto :goto_1

    .line 65
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 66
    :goto_1
    return p0

    .line 67
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public x(J)V
    .locals 5

    .line 1
    iget-object v0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lup0;->z(J)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    add-int/lit8 v1, p0, -0x1

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Ljk;

    .line 19
    .line 20
    iget-wide v1, v1, Ljk;->d:J

    .line 21
    .line 22
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    cmp-long v3, v1, v3

    .line 28
    .line 29
    if-eqz v3, :cond_1

    .line 30
    .line 31
    cmp-long p1, v1, p1

    .line 32
    .line 33
    if-ltz p1, :cond_2

    .line 34
    .line 35
    :cond_1
    add-int/lit8 p0, p0, -0x1

    .line 36
    .line 37
    :cond_2
    const/4 p1, 0x0

    .line 38
    invoke-virtual {v0, p1, p0}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public y(Lv6;)Ltf;
    .locals 18

    new-instance v0, Ltf;

    const/16 v1, 0x190

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Ltf;-><init>(ILjava/net/URL;J)V

    return-object v0

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    const-string v1, "TransportRuntime."

    .line 4
    .line 5
    move-object/from16 v2, p0

    .line 6
    .line 7
    iget-object v2, v2, Lup0;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Luf;

    .line 10
    .line 11
    iget-object v3, v0, Lv6;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v3, Ljava/net/URL;

    .line 14
    .line 15
    const-string v4, "CctTransportBackend"

    .line 16
    .line 17
    const-string v5, "Making request to: %s"

    .line 18
    .line 19
    invoke-static {v3, v4, v5}, Lq22;->a(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    check-cast v3, Ljava/net/HttpURLConnection;

    .line 27
    .line 28
    const/16 v5, 0x7530

    .line 29
    .line 30
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 31
    .line 32
    .line 33
    iget v5, v2, Luf;->g:I

    .line 34
    .line 35
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 36
    .line 37
    .line 38
    const/4 v5, 0x1

    .line 39
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 40
    .line 41
    .line 42
    const/4 v5, 0x0

    .line 43
    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 44
    .line 45
    .line 46
    const-string v5, "POST"

    .line 47
    .line 48
    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const-string v5, "User-Agent"

    .line 52
    .line 53
    const-string v6, "datatransport/2.3.3 android/"

    .line 54
    .line 55
    invoke-virtual {v3, v5, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    const-string v5, "Content-Encoding"

    .line 59
    .line 60
    const-string v6, "gzip"

    .line 61
    .line 62
    invoke-virtual {v3, v5, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    const-string v7, "application/json"

    .line 66
    .line 67
    const-string v8, "Content-Type"

    .line 68
    .line 69
    invoke-virtual {v3, v8, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    const-string v7, "Accept-Encoding"

    .line 73
    .line 74
    invoke-virtual {v3, v7, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    iget-object v7, v0, Lv6;->l:Ljava/lang/Object;

    .line 78
    .line 79
    check-cast v7, Ljava/lang/String;

    .line 80
    .line 81
    if-eqz v7, :cond_0

    .line 82
    .line 83
    const-string v9, "X-Goog-Api-Key"

    .line 84
    .line 85
    invoke-virtual {v3, v9, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    .line 89
    .line 90
    .line 91
    move-result-object v10
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lxs; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    :try_start_1
    new-instance v11, Ljava/util/zip/GZIPOutputStream;

    .line 93
    .line 94
    invoke-direct {v11, v10}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 95
    .line 96
    .line 97
    :try_start_2
    iget-object v2, v2, Luf;->a:Lup0;

    .line 98
    .line 99
    iget-object v0, v0, Lv6;->k:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast v0, Lxa;

    .line 102
    .line 103
    new-instance v13, Ljava/io/BufferedWriter;

    .line 104
    .line 105
    new-instance v12, Ljava/io/OutputStreamWriter;

    .line 106
    .line 107
    invoke-direct {v12, v11}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 108
    .line 109
    .line 110
    invoke-direct {v13, v12}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 111
    .line 112
    .line 113
    new-instance v12, Li60;

    .line 114
    .line 115
    iget-object v2, v2, Lup0;->j:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast v2, Lh60;

    .line 118
    .line 119
    iget-object v14, v2, Lh60;->c:Ljava/util/HashMap;

    .line 120
    .line 121
    iget-object v7, v2, Lh60;->j:Ljava/util/HashMap;

    .line 122
    .line 123
    iget-object v9, v2, Lh60;->k:Le60;

    .line 124
    .line 125
    iget-boolean v2, v2, Lh60;->l:Z

    .line 126
    .line 127
    move/from16 v17, v2

    .line 128
    .line 129
    move-object v15, v7

    .line 130
    move-object/from16 v16, v9

    .line 131
    .line 132
    invoke-direct/range {v12 .. v17}, Li60;-><init>(Ljava/io/Writer;Ljava/util/Map;Ljava/util/Map;Lxh0;Z)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v12, v0}, Li60;->e(Ljava/lang/Object;)Li60;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v12}, Li60;->g()V

    .line 139
    .line 140
    .line 141
    iget-object v0, v12, Li60;->b:Landroid/util/JsonWriter;

    .line 142
    .line 143
    invoke-virtual {v0}, Landroid/util/JsonWriter;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 144
    .line 145
    .line 146
    :try_start_3
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 147
    .line 148
    .line 149
    if-eqz v10, :cond_1

    .line 150
    .line 151
    :try_start_4
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/net/ConnectException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lxs; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 152
    .line 153
    .line 154
    goto :goto_1

    .line 155
    :catch_0
    move-exception v0

    .line 156
    goto/16 :goto_7

    .line 157
    .line 158
    :catch_1
    move-exception v0

    .line 159
    goto/16 :goto_7

    .line 160
    .line 161
    :catch_2
    move-exception v0

    .line 162
    :goto_0
    const-wide/16 v2, 0x0

    .line 163
    .line 164
    const/4 v6, 0x0

    .line 165
    goto/16 :goto_8

    .line 166
    .line 167
    :catch_3
    move-exception v0

    .line 168
    goto :goto_0

    .line 169
    :cond_1
    :goto_1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 170
    .line 171
    .line 172
    move-result v0

    .line 173
    const-string v2, "Status Code: "

    .line 174
    .line 175
    invoke-static {v0, v2}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v2

    .line 179
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v7

    .line 183
    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    .line 185
    .line 186
    new-instance v2, Ljava/lang/StringBuilder;

    .line 187
    .line 188
    const-string v7, "Content-Type: "

    .line 189
    .line 190
    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 191
    .line 192
    .line 193
    invoke-virtual {v3, v8}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v7

    .line 197
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v7

    .line 208
    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    .line 210
    .line 211
    new-instance v2, Ljava/lang/StringBuilder;

    .line 212
    .line 213
    const-string v7, "Content-Encoding: "

    .line 214
    .line 215
    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v7

    .line 222
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    .line 224
    .line 225
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 226
    .line 227
    .line 228
    move-result-object v2

    .line 229
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v1

    .line 233
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    .line 235
    .line 236
    const/16 v1, 0x12e

    .line 237
    .line 238
    if-eq v0, v1, :cond_9

    .line 239
    .line 240
    const/16 v1, 0x12d

    .line 241
    .line 242
    if-eq v0, v1, :cond_9

    .line 243
    .line 244
    const/16 v1, 0x133

    .line 245
    .line 246
    if-ne v0, v1, :cond_2

    .line 247
    .line 248
    goto :goto_5

    .line 249
    :cond_2
    const/16 v1, 0xc8

    .line 250
    .line 251
    if-eq v0, v1, :cond_3

    .line 252
    .line 253
    new-instance v1, Ltf;

    .line 254
    .line 255
    const-wide/16 v2, 0x0

    .line 256
    .line 257
    const/4 v4, 0x0

    .line 258
    invoke-direct {v1, v0, v4, v2, v3}, Ltf;-><init>(ILjava/net/URL;J)V

    .line 259
    .line 260
    .line 261
    return-object v1

    .line 262
    :cond_3
    invoke-virtual {v3}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 263
    .line 264
    .line 265
    move-result-object v1

    .line 266
    :try_start_5
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v2

    .line 270
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 271
    .line 272
    .line 273
    move-result v2

    .line 274
    if-eqz v2, :cond_4

    .line 275
    .line 276
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    .line 277
    .line 278
    invoke-direct {v2, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 279
    .line 280
    .line 281
    goto :goto_2

    .line 282
    :cond_4
    move-object v2, v1

    .line 283
    :goto_2
    :try_start_6
    new-instance v3, Ljava/io/BufferedReader;

    .line 284
    .line 285
    new-instance v4, Ljava/io/InputStreamReader;

    .line 286
    .line 287
    invoke-direct {v4, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 288
    .line 289
    .line 290
    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 291
    .line 292
    .line 293
    invoke-static {v3}, Lfb;->a(Ljava/io/BufferedReader;)Lfb;

    .line 294
    .line 295
    .line 296
    move-result-object v3

    .line 297
    iget-wide v3, v3, Lfb;->a:J

    .line 298
    .line 299
    new-instance v5, Ltf;

    .line 300
    .line 301
    const/4 v6, 0x0

    .line 302
    invoke-direct {v5, v0, v6, v3, v4}, Ltf;-><init>(ILjava/net/URL;J)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 303
    .line 304
    .line 305
    if-eqz v2, :cond_5

    .line 306
    .line 307
    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 308
    .line 309
    .line 310
    goto :goto_3

    .line 311
    :catchall_0
    move-exception v0

    .line 312
    goto :goto_4

    .line 313
    :cond_5
    :goto_3
    if-eqz v1, :cond_6

    .line 314
    .line 315
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 316
    .line 317
    .line 318
    :cond_6
    return-object v5

    .line 319
    :catchall_1
    move-exception v0

    .line 320
    if-eqz v2, :cond_7

    .line 321
    .line 322
    :try_start_8
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 323
    .line 324
    .line 325
    :catchall_2
    :cond_7
    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 326
    :goto_4
    if-eqz v1, :cond_8

    .line 327
    .line 328
    :try_start_a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 329
    .line 330
    .line 331
    :catchall_3
    :cond_8
    throw v0

    .line 332
    :cond_9
    :goto_5
    const-string v1, "Location"

    .line 333
    .line 334
    invoke-virtual {v3, v1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v1

    .line 338
    new-instance v2, Ltf;

    .line 339
    .line 340
    new-instance v3, Ljava/net/URL;

    .line 341
    .line 342
    invoke-direct {v3, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    const-wide/16 v4, 0x0

    .line 346
    .line 347
    invoke-direct {v2, v0, v3, v4, v5}, Ltf;-><init>(ILjava/net/URL;J)V

    .line 348
    .line 349
    .line 350
    return-object v2

    .line 351
    :catchall_4
    move-exception v0

    .line 352
    goto :goto_6

    .line 353
    :catchall_5
    move-exception v0

    .line 354
    :try_start_b
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 355
    .line 356
    .line 357
    :catchall_6
    :try_start_c
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 358
    :goto_6
    if-eqz v10, :cond_a

    .line 359
    .line 360
    :try_start_d
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 361
    .line 362
    .line 363
    :catchall_7
    :cond_a
    :try_start_e
    throw v0
    :try_end_e
    .catch Ljava/net/ConnectException; {:try_start_e .. :try_end_e} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_e .. :try_end_e} :catch_2
    .catch Lxs; {:try_start_e .. :try_end_e} :catch_1
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_0

    .line 364
    :goto_7
    const-string v2, "Couldn\'t encode request, returning with 400"

    .line 365
    .line 366
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 367
    .line 368
    .line 369
    move-result-object v1

    .line 370
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 371
    .line 372
    .line 373
    new-instance v0, Ltf;

    .line 374
    .line 375
    const/16 v1, 0x190

    .line 376
    .line 377
    const-wide/16 v2, 0x0

    .line 378
    .line 379
    const/4 v6, 0x0

    .line 380
    invoke-direct {v0, v1, v6, v2, v3}, Ltf;-><init>(ILjava/net/URL;J)V

    .line 381
    .line 382
    .line 383
    goto :goto_9

    .line 384
    :goto_8
    const-string v5, "Couldn\'t open connection, returning with 500"

    .line 385
    .line 386
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 387
    .line 388
    .line 389
    move-result-object v1

    .line 390
    invoke-static {v1, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 391
    .line 392
    .line 393
    new-instance v0, Ltf;

    .line 394
    .line 395
    const/16 v1, 0x1f4

    .line 396
    .line 397
    invoke-direct {v0, v1, v6, v2, v3}, Ltf;-><init>(ILjava/net/URL;J)V

    .line 398
    .line 399
    .line 400
    :goto_9
    return-object v0
.end method

.method public z(J)I
    .locals 3

    .line 1
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-ge v0, v1, :cond_1

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, Ljk;

    .line 17
    .line 18
    iget-wide v1, v1, Ljk;->b:J

    .line 19
    .line 20
    cmp-long v1, p1, v1

    .line 21
    .line 22
    if-gez v1, :cond_0

    .line 23
    .line 24
    return v0

    .line 25
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    return p0
.end method
