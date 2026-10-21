.class public final Lbh2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lh13;

.field public final c:Lav0;

.field public final d:Lv13;

.field public final e:Lh5;

.field public final f:Lh5;

.field public final g:Ljava/lang/Object;

.field public final h:Ltm2;

.field public i:Ljava/util/List;


# direct methods
.method public constructor <init>(Lav0;Lh13;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lh5;

    .line 5
    .line 6
    new-instance v1, Lqz0;

    .line 7
    .line 8
    invoke-direct {v1, p0}, Lqz0;-><init>(Lbh2;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {v0, v1}, Lh5;-><init>(Ln13;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lbh2;->f:Lh5;

    .line 15
    .line 16
    new-instance v0, Ljava/lang/Object;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lbh2;->g:Ljava/lang/Object;

    .line 22
    .line 23
    new-instance v1, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v1, p0, Lbh2;->i:Ljava/util/List;

    .line 29
    .line 30
    iput-object p1, p0, Lbh2;->c:Lav0;

    .line 31
    .line 32
    iput-object p2, p0, Lbh2;->b:Lh13;

    .line 33
    .line 34
    iget-object p2, p1, Lav0;->a:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p2, Ljava/lang/String;

    .line 37
    .line 38
    iput-object p2, p0, Lbh2;->a:Ljava/lang/String;

    .line 39
    .line 40
    new-instance p2, Lh5;

    .line 41
    .line 42
    new-instance v1, Lb62;

    .line 43
    .line 44
    invoke-direct {v1, p1}, Lb62;-><init>(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-direct {p2, v1}, Lh5;-><init>(Ln13;)V

    .line 48
    .line 49
    .line 50
    iput-object p2, p0, Lbh2;->e:Lh5;

    .line 51
    .line 52
    new-instance p1, Lv13;

    .line 53
    .line 54
    invoke-direct {p1}, Lv13;-><init>()V

    .line 55
    .line 56
    .line 57
    iput-object p1, p0, Lbh2;->d:Lv13;

    .line 58
    .line 59
    new-instance p1, Ltm2;

    .line 60
    .line 61
    const/16 p2, 0x14

    .line 62
    .line 63
    invoke-direct {p1, p2}, Ltm2;-><init>(I)V

    .line 64
    .line 65
    .line 66
    iput-object p1, p0, Lbh2;->h:Ltm2;

    .line 67
    .line 68
    new-instance p1, Ln62;

    .line 69
    .line 70
    const/4 p2, 0x3

    .line 71
    invoke-direct {p1, p0, p2}, Ln62;-><init>(Ljava/lang/Object;I)V

    .line 72
    .line 73
    .line 74
    monitor-enter v0

    .line 75
    :try_start_0
    iget-object p0, p0, Lbh2;->i:Ljava/util/List;

    .line 76
    .line 77
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    monitor-exit v0

    .line 81
    return-void

    .line 82
    :catchall_0
    move-exception p0

    .line 83
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    throw p0
.end method
