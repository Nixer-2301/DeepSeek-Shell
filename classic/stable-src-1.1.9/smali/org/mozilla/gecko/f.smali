.class public final Lorg/mozilla/gecko/f;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static c:Lorg/mozilla/gecko/f;


# instance fields
.field public a:Ldz;

.field public final b:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Ldz;->k:Ldz;

    .line 5
    .line 6
    iput-object v0, p0, Lorg/mozilla/gecko/f;->a:Ldz;

    .line 7
    .line 8
    new-instance v0, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/gecko/f;->b:Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-virtual {p0}, Lorg/mozilla/gecko/f;->c()Z

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public static a()Lorg/mozilla/gecko/f;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/f;->c:Lorg/mozilla/gecko/f;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/gecko/f;

    .line 6
    .line 7
    invoke-direct {v0}, Lorg/mozilla/gecko/f;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lorg/mozilla/gecko/f;->c:Lorg/mozilla/gecko/f;

    .line 11
    .line 12
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/f;->c:Lorg/mozilla/gecko/f;

    .line 13
    .line 14
    return-object v0
.end method

.method public static b(II)Ldz;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eqz p1, :cond_1

    .line 3
    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 p1, 0x0

    .line 8
    goto :goto_1

    .line 9
    :cond_1
    :goto_0
    move p1, v0

    .line 10
    :goto_1
    if-ne p0, v0, :cond_3

    .line 11
    .line 12
    if-eqz p1, :cond_2

    .line 13
    .line 14
    sget-object p0, Ldz;->k:Ldz;

    .line 15
    .line 16
    return-object p0

    .line 17
    :cond_2
    sget-object p0, Ldz;->l:Ldz;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_3
    const/4 v0, 0x2

    .line 21
    if-ne p0, v0, :cond_5

    .line 22
    .line 23
    if-eqz p1, :cond_4

    .line 24
    .line 25
    sget-object p0, Ldz;->n:Ldz;

    .line 26
    .line 27
    return-object p0

    .line 28
    :cond_4
    sget-object p0, Ldz;->o:Ldz;

    .line 29
    .line 30
    return-object p0

    .line 31
    :cond_5
    sget-object p0, Ldz;->j:Ldz;

    .line 32
    .line 33
    return-object p0
.end method


# virtual methods
.method public final c()Z
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->s:Lkx;

    .line 10
    .line 11
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->t:I

    .line 12
    .line 13
    invoke-interface {v0, v1}, Lkx;->c(I)Landroid/graphics/Rect;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-lt v2, v1, :cond_1

    .line 26
    .line 27
    const/4 v1, 0x2

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    const/4 v1, 0x1

    .line 30
    :goto_0
    sget v2, Lorg/mozilla/gecko/GeckoAppShell;->t:I

    .line 31
    .line 32
    invoke-interface {v0, v2}, Lkx;->b(I)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    invoke-static {v1, v0}, Lorg/mozilla/gecko/f;->b(II)Ldz;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/f;->d(Ldz;)Z

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    return p0
.end method

.method public final declared-synchronized d(Ldz;)Z
    .locals 4

    .line 1
    const-string v0, "updating to new orientation "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-short p1, p1, Ldz;->c:S

    .line 5
    .line 6
    sget-object v1, Ldz;->k:Ldz;

    .line 7
    .line 8
    iget-short v2, v1, Ldz;->c:S

    .line 9
    .line 10
    and-int/2addr v2, p1

    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_0
    sget-object v2, Ldz;->l:Ldz;

    .line 15
    .line 16
    iget-short v3, v2, Ldz;->c:S

    .line 17
    .line 18
    and-int/2addr v3, p1

    .line 19
    if-eqz v3, :cond_1

    .line 20
    .line 21
    :goto_0
    move-object v1, v2

    .line 22
    goto :goto_1

    .line 23
    :cond_1
    sget-object v2, Ldz;->n:Ldz;

    .line 24
    .line 25
    iget-short v3, v2, Ldz;->c:S

    .line 26
    .line 27
    and-int/2addr v3, p1

    .line 28
    if-eqz v3, :cond_2

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_2
    sget-object v2, Ldz;->o:Ldz;

    .line 32
    .line 33
    iget-short v3, v2, Ldz;->c:S

    .line 34
    .line 35
    and-int/2addr p1, v3

    .line 36
    if-eqz p1, :cond_3

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_3
    :goto_1
    iget-object p1, p0, Lorg/mozilla/gecko/f;->a:Ldz;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    if-ne p1, v1, :cond_4

    .line 42
    .line 43
    monitor-exit p0

    .line 44
    const/4 p0, 0x0

    .line 45
    return p0

    .line 46
    :cond_4
    :try_start_1
    iput-object v1, p0, Lorg/mozilla/gecko/f;->a:Ldz;

    .line 47
    .line 48
    const-string p1, "GeckoScreenOrientation"

    .line 49
    .line 50
    new-instance v1, Ljava/lang/StringBuilder;

    .line 51
    .line 52
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    iget-object v0, p0, Lorg/mozilla/gecko/f;->a:Ldz;

    .line 56
    .line 57
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    iget-object p1, p0, Lorg/mozilla/gecko/f;->a:Ldz;

    .line 68
    .line 69
    new-instance v0, Lua;

    .line 70
    .line 71
    invoke-direct {v0, p0, p1}, Lua;-><init>(Lorg/mozilla/gecko/f;Ldz;)V

    .line 72
    .line 73
    .line 74
    sget-object p1, Lux0;->a:Ljava/lang/Thread;

    .line 75
    .line 76
    invoke-static {p1}, Lux0;->d(Ljava/lang/Thread;)Z

    .line 77
    .line 78
    .line 79
    move-result p1

    .line 80
    if-eqz p1, :cond_5

    .line 81
    .line 82
    invoke-virtual {v0}, Lua;->run()V

    .line 83
    .line 84
    .line 85
    goto :goto_2

    .line 86
    :cond_5
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 87
    .line 88
    .line 89
    :goto_2
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 90
    .line 91
    .line 92
    monitor-exit p0

    .line 93
    const/4 p0, 0x1

    .line 94
    return p0

    .line 95
    :catchall_0
    move-exception p1

    .line 96
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 97
    throw p1
.end method
