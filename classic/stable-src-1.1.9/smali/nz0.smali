.class public final Lnz0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lkb;

.field public final b:Lws;

.field public final c:Lkz0;

.field public final d:Loz0;


# direct methods
.method public constructor <init>(Lkb;Lws;Lkz0;Loz0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lnz0;->a:Lkb;

    .line 5
    .line 6
    iput-object p2, p0, Lnz0;->b:Lws;

    .line 7
    .line 8
    iput-object p3, p0, Lnz0;->c:Lkz0;

    .line 9
    .line 10
    iput-object p4, p0, Lnz0;->d:Loz0;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a(Lab;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lnz0;->d:Loz0;

    .line 2
    .line 3
    iget-object v1, v0, Loz0;->c:Lao;

    .line 4
    .line 5
    iget-object v2, p1, Lab;->b:Lfl0;

    .line 6
    .line 7
    iget-object v3, p0, Lnz0;->a:Lkb;

    .line 8
    .line 9
    iget-object v4, v3, Lkb;->a:Ljava/lang/String;

    .line 10
    .line 11
    if-eqz v4, :cond_0

    .line 12
    .line 13
    iget-object v3, v3, Lkb;->b:[B

    .line 14
    .line 15
    new-instance v5, Lkb;

    .line 16
    .line 17
    invoke-direct {v5, v4, v3, v2}, Lkb;-><init>(Ljava/lang/String;[BLfl0;)V

    .line 18
    .line 19
    .line 20
    new-instance v2, Lh5;

    .line 21
    .line 22
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    new-instance v3, Ljava/util/HashMap;

    .line 26
    .line 27
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v3, v2, Lh5;->n:Ljava/lang/Object;

    .line 31
    .line 32
    iget-object v3, v0, Loz0;->a:Lah;

    .line 33
    .line 34
    invoke-interface {v3}, Lah;->f()J

    .line 35
    .line 36
    .line 37
    move-result-wide v3

    .line 38
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    iput-object v3, v2, Lh5;->l:Ljava/lang/Object;

    .line 43
    .line 44
    iget-object v0, v0, Loz0;->b:Lah;

    .line 45
    .line 46
    invoke-interface {v0}, Lah;->f()J

    .line 47
    .line 48
    .line 49
    move-result-wide v3

    .line 50
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    iput-object v0, v2, Lh5;->m:Ljava/lang/Object;

    .line 55
    .line 56
    const-string v0, "FIREBASE_ML_SDK"

    .line 57
    .line 58
    iput-object v0, v2, Lh5;->c:Ljava/lang/Object;

    .line 59
    .line 60
    new-instance v0, Lts;

    .line 61
    .line 62
    iget-object p1, p1, Lab;->a:Ljava/lang/Object;

    .line 63
    .line 64
    iget-object v3, p0, Lnz0;->c:Lkz0;

    .line 65
    .line 66
    invoke-interface {v3, p1}, Lkz0;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    check-cast p1, [B

    .line 71
    .line 72
    iget-object p0, p0, Lnz0;->b:Lws;

    .line 73
    .line 74
    invoke-direct {v0, p0, p1}, Lts;-><init>(Lws;[B)V

    .line 75
    .line 76
    .line 77
    iput-object v0, v2, Lh5;->k:Ljava/lang/Object;

    .line 78
    .line 79
    const/4 p0, 0x0

    .line 80
    iput-object p0, v2, Lh5;->j:Ljava/lang/Object;

    .line 81
    .line 82
    invoke-virtual {v2}, Lh5;->d()Lbb;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    iget-object p1, v1, Lao;->b:Ljava/util/concurrent/Executor;

    .line 87
    .line 88
    new-instance v0, Lzn;

    .line 89
    .line 90
    const/4 v2, 0x0

    .line 91
    invoke-direct {v0, v1, v5, p0, v2}, Lzn;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 92
    .line 93
    .line 94
    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 95
    .line 96
    .line 97
    return-void

    .line 98
    :cond_0
    const-string p0, "Null backendName"

    .line 99
    .line 100
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    return-void
.end method
