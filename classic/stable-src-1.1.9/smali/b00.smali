.class public abstract Lb00;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lup0;

.field public final d:Lm5;

.field public final e:Lg4;

.field public final f:Ln4;

.field public final g:Landroid/os/Looper;

.field public final h:I

.field public final i:Luf0;

.field public final j:Lg00;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lm5;Lg4;La00;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "Null context is not permitted."

    .line 5
    .line 6
    invoke-static {p1, v0}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    const-string v0, "Api must not be null."

    .line 10
    .line 11
    invoke-static {p2, v0}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v0, "Settings must not be null; use Settings.DEFAULT_SETTINGS instead."

    .line 15
    .line 16
    invoke-static {p4, v0}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "The provided context did not have an application context."

    .line 24
    .line 25
    invoke-static {v0, v1}, Lxa2;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lb00;->a:Landroid/content/Context;

    .line 29
    .line 30
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    const/16 v3, 0x1e

    .line 34
    .line 35
    if-lt v1, v3, :cond_0

    .line 36
    .line 37
    if-lt v1, v3, :cond_0

    .line 38
    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    goto :goto_0

    .line 44
    :cond_0
    move-object v3, v2

    .line 45
    :goto_0
    iput-object v3, p0, Lb00;->b:Ljava/lang/String;

    .line 46
    .line 47
    const/16 v4, 0x1f

    .line 48
    .line 49
    if-lt v1, v4, :cond_1

    .line 50
    .line 51
    new-instance v2, Lup0;

    .line 52
    .line 53
    invoke-virtual {p1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    const/4 v1, 0x5

    .line 58
    invoke-direct {v2, p1, v1}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 59
    .line 60
    .line 61
    :cond_1
    iput-object v2, p0, Lb00;->c:Lup0;

    .line 62
    .line 63
    iput-object p2, p0, Lb00;->d:Lm5;

    .line 64
    .line 65
    iput-object p3, p0, Lb00;->e:Lg4;

    .line 66
    .line 67
    iget-object p1, p4, La00;->b:Landroid/os/Looper;

    .line 68
    .line 69
    iput-object p1, p0, Lb00;->g:Landroid/os/Looper;

    .line 70
    .line 71
    new-instance p1, Ln4;

    .line 72
    .line 73
    invoke-direct {p1, p2, p3, v3}, Ln4;-><init>(Lm5;Lg4;Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    iput-object p1, p0, Lb00;->f:Ln4;

    .line 77
    .line 78
    new-instance p1, Lu61;

    .line 79
    .line 80
    invoke-static {v0}, Lg00;->d(Landroid/content/Context;)Lg00;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    iput-object p1, p0, Lb00;->j:Lg00;

    .line 85
    .line 86
    iget-object p2, p1, Lg00;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 87
    .line 88
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 89
    .line 90
    .line 91
    move-result p2

    .line 92
    iput p2, p0, Lb00;->h:I

    .line 93
    .line 94
    iget-object p2, p4, La00;->a:Luf0;

    .line 95
    .line 96
    iput-object p2, p0, Lb00;->i:Luf0;

    .line 97
    .line 98
    iget-object p1, p1, Lg00;->u:Lt71;

    .line 99
    .line 100
    const/4 p2, 0x7

    .line 101
    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 106
    .line 107
    .line 108
    return-void
.end method


# virtual methods
.method public final a()Lv6;
    .locals 4

    .line 1
    new-instance v0, Lv6;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v1, v2}, Lv6;-><init>(IZ)V

    .line 6
    .line 7
    .line 8
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 9
    .line 10
    iget-object v3, v0, Lv6;->j:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v3, Le7;

    .line 13
    .line 14
    if-nez v3, :cond_0

    .line 15
    .line 16
    new-instance v3, Le7;

    .line 17
    .line 18
    invoke-direct {v3, v2}, Le7;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object v3, v0, Lv6;->j:Ljava/lang/Object;

    .line 22
    .line 23
    :cond_0
    iget-object v2, v0, Lv6;->j:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v2, Le7;

    .line 26
    .line 27
    invoke-virtual {v2, v1}, Le7;->addAll(Ljava/util/Collection;)Z

    .line 28
    .line 29
    .line 30
    iget-object p0, p0, Lb00;->a:Landroid/content/Context;

    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    iput-object v1, v0, Lv6;->l:Ljava/lang/Object;

    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    iput-object p0, v0, Lv6;->k:Ljava/lang/Object;

    .line 47
    .line 48
    return-object v0
.end method

.method public final b(ILbc;)Lwz2;
    .locals 4

    .line 1
    new-instance v0, Lyw0;

    .line 2
    .line 3
    invoke-direct {v0}, Lyw0;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lb00;->j:Lg00;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    iget v2, p2, Lbc;->c:I

    .line 12
    .line 13
    invoke-virtual {v1, v0, v2, p0}, Lg00;->b(Lyw0;ILb00;)V

    .line 14
    .line 15
    .line 16
    new-instance v2, Ll71;

    .line 17
    .line 18
    iget-object v3, p0, Lb00;->i:Luf0;

    .line 19
    .line 20
    invoke-direct {v2, p1, p2, v0, v3}, Ll71;-><init>(ILbc;Lyw0;Luf0;)V

    .line 21
    .line 22
    .line 23
    iget-object p1, v1, Lg00;->q:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 24
    .line 25
    new-instance p2, Lb71;

    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    invoke-direct {p2, v2, p1, p0}, Lb71;-><init>(La71;ILb00;)V

    .line 32
    .line 33
    .line 34
    iget-object p0, v1, Lg00;->u:Lt71;

    .line 35
    .line 36
    const/4 p1, 0x4

    .line 37
    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 42
    .line 43
    .line 44
    iget-object p0, v0, Lyw0;->a:Lwz2;

    .line 45
    .line 46
    return-object p0
.end method
